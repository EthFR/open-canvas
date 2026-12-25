  ;; Function 1019
  ;; Initial table slot: 26
  (func $fn_1019 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 68
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 10
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i32.load offset=32
      local.set 6
      local.get 4
      f64.load offset=36 align=4
      local.set 14
      local.get 4
      i32.load offset=44
      local.set 8
      local.get 4
      i64.load offset=48 align=4
      local.set 12
      local.get 4
      i64.load offset=56 align=4
      local.set 13
      local.get 4
      i32.load offset=64
      local.set 9
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 5
        global.set 0
        local.get 2
        i32.const 0
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 13
        i64.const 12884901888
        i64.ne
        local.tee 8
        select
        local.set 2
      end
      block  ;; label = @2
        block (result f64)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      br_table 0 (;@9;) 1 (;@8;) 3 (;@6;)
                    end
                    call $fn_853
                    local.tee 10
                    f64.convert_i64_s
                    br 5 (;@3;)
                  end
                  local.get 3
                  i64.load
                  local.tee 10
                  i64.const -4294967296
                  i64.lt_u
                  local.set 2
                end
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    br_if 1 (;@7;)
                    local.get 10
                    i32.wrap_i64
                    local.tee 6
                    i32.load16_u offset=6
                    i32.const 10
                    i32.ne
                    local.tee 2
                    br_if 1 (;@7;)
                    local.get 6
                    i64.load offset=32
                    local.tee 12
                    i64.const 32
                    i64.shr_u
                    local.tee 11
                    i64.const 0
                    i64.ne
                    local.get 11
                    i32.wrap_i64
                    i32.const 9
                    i32.add
                    i32.const 17
                    i32.lt_u
                    local.tee 3
                    i32.and
                    local.tee 2
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.eqz
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    local.get 12
                    call $fn_73
                    i32.const 0
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    br_if 3 (;@5;)
                    br 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  i32.const 2
                  call $fn_346
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 10
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 10
                  i64.store offset=56
                  local.get 10
                  i64.const 32
                  i64.shr_u
                  i64.const 4294967291
                  i64.sub
                  local.tee 12
                  i64.const -2
                  i64.ge_u
                  local.set 2
                end
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 5
                  i32.const 56
                  i32.add
                  global.get 1
                  select
                  local.set 2
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 6
                    local.get 2
                    call $fn_852
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 12
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    call $fn_20
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    i64.const -4294967296
                    i64.and
                    local.tee 10
                    i64.const 25769803776
                    i64.eq
                    local.tee 2
                    br_if 3 (;@5;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    local.get 12
                    call $fn_105
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.eqz
                    local.tee 2
                    br_if 4 (;@4;)
                    br 3 (;@5;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  local.get 10
                  call $fn_105
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.eqz
                  local.tee 2
                  br_if 3 (;@4;)
                  br 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.const 56
                memory.fill
                local.get 5
                i64.const 4607182418800017408
                i64.store offset=16
                local.get 2
                i32.const 0
                local.get 2
                i32.const 0
                i32.gt_s
                select
                local.tee 2
                i32.const 7
                i32.ge_s
                local.set 8
                i32.const 7
                local.get 2
                local.get 8
                select
                local.set 8
              end
              loop  ;; label = @6
                local.get 2
                local.get 6
                local.get 8
                i32.ne
                global.get 1
                select
                local.tee 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 3
                    i32.shl
                    local.set 2
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 2
                    local.get 5
                    i32.add
                    local.set 9
                    local.get 2
                    local.get 3
                    i32.add
                    local.tee 2
                    i64.load
                    local.set 10
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 9
                    local.get 10
                    call $fn_73
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.eqz
                    local.tee 2
                    br_if 2 (;@6;)
                    br 3 (;@5;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 1
                call $fn_851
                br 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              local.set 1
              br 3 (;@2;)
            end
          end
          global.get 1
          if (result f64)  ;; label = @4
            local.get 14
          else
            local.get 5
            f64.load
            local.tee 14
            f64.trunc
            f64.const 0x0p+0 (;=0;)
            f64.add
            f64.const nan (;=nan;)
            local.get 14
            f64.abs
            f64.const 0x1.eb208c2dcp+52 (;=8.64e+15;)
            f64.le
            local.tee 2
            select
          end
        end
        local.set 14
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 10
          call $fn_87
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 25769803776
          i64.eq
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            block (result i64)  ;; label = @5
              block  ;; label = @6
                local.get 14
                f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                f64.le
                local.get 14
                f64.const -0x1p+31 (;=-2.14748e+09;)
                f64.ge
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 14
                  i64.reinterpret_f64
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 14
                i64.reinterpret_f64
                local.tee 1
                local.get 14
                i32.trunc_sat_f64_s
                local.tee 6
                f64.convert_i32_s
                i64.reinterpret_f64
                i64.ne
                br_if 0 (;@6;)
                local.get 6
                i64.extend_i32_u
                br 1 (;@5;)
              end
              i64.const -42949672960
              local.get 1
              i64.const 9221120279990763520
              i64.sub
              local.get 14
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
            end
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            local.get 1
            call $fn_179
            drop
            i32.const 8
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 13
          i64.const 12884901888
          i64.ne
          i32.and
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 7
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            local.get 6
            local.get 6
            i32.const 19
            call $fn_850
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 10
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 10
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const -64
        i32.sub
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 10
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 6
    i32.store offset=32
    local.get 4
    local.get 14
    f64.store offset=36 align=4
    local.get 4
    local.get 8
    i32.store offset=44
    local.get 4
    local.get 12
    i64.store offset=48 align=4
    local.get 4
    local.get 13
    i64.store offset=56 align=4
    local.get 4
    local.get 9
    i32.store offset=64
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1020
  ;; Initial table slot: 25
  (func $fn_1020 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 8
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 8
        i64.const 12884901888
        i64.ne
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 6
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_279
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.load
            local.tee 1
            i64.const -38654705664
            i64.ge_u
            local.tee 3
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.tee 3
              i32.load
              i32.const 1
              i32.add
              local.set 5
              local.get 3
              local.get 5
              i32.store
            end
          end
          loop  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.const 32
                i64.shr_u
                local.tee 8
                i32.wrap_i64
                local.tee 3
                i32.const 8
                i32.sub
                i32.const -17
                i32.lt_u
                local.set 5
                i32.const 8
                local.get 3
                local.get 5
                select
                i32.const 9
                i32.add
                local.set 3
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        br_table 8 (;@2;) 5 (;@5;) 3 (;@7;) 3 (;@7;) 5 (;@5;) 5 (;@5;) 5 (;@5;) 5 (;@5;) 4 (;@6;) 0 (;@10;) 0 (;@10;) 5 (;@5;) 5 (;@5;) 5 (;@5;) 5 (;@5;) 5 (;@5;) 8 (;@2;) 2 (;@8;) 5 (;@5;)
                      end
                      local.get 1
                      i64.extend32_s
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 1
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      call $fn_412
                      i32.const 1
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.const 9221120279990763520
                    i64.add
                    local.tee 8
                    i64.const 52
                    i64.shr_u
                    local.tee 1
                    i32.wrap_i64
                    i32.const 2047
                    i32.and
                    local.tee 3
                    i32.const 2047
                    i32.ne
                    local.set 5
                  end
                  local.get 5
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      i64.const 4503599627370495
                      i64.and
                      local.tee 1
                      i64.const 0
                      i64.ne
                      local.get 3
                      i32.or
                      i32.eqz
                      local.set 5
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            i32.const 0
                            call $fn_216
                            i32.const 2
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i32.const 1023
                          i32.lt_u
                          local.tee 5
                          br_if 2 (;@9;)
                          local.get 1
                          i64.const 4503599627370496
                          i64.or
                          local.set 1
                          block (result i32)  ;; label = @12
                            local.get 3
                            i32.const 1074
                            i32.le_u
                            local.tee 5
                            if  ;; label = @13
                              i64.const -1
                              i32.const 1075
                              local.get 3
                              i32.sub
                              i64.extend_i32_u
                              local.tee 7
                              i64.shl
                              i64.const -1
                              i64.xor
                              local.get 1
                              i64.and
                              i64.const 0
                              i64.ne
                              br_if 4 (;@9;)
                              local.get 1
                              local.get 7
                              i64.shr_u
                              local.set 1
                              i32.const 0
                              br 1 (;@12;)
                            end
                            local.get 3
                            i32.const 1075
                            i32.sub
                          end
                          local.set 3
                          local.get 2
                          i32.const 0
                          i32.store
                          local.get 2
                          block (result i32)  ;; label = @12
                            i64.const 0
                            local.get 1
                            i64.sub
                            local.get 1
                            local.get 8
                            i64.const 0
                            i64.lt_s
                            select
                            local.tee 1
                            i64.const 2147483648
                            i64.add
                            i64.const 4294967295
                            i64.le_u
                            if  ;; label = @13
                              local.get 2
                              local.get 1
                              i64.store32 offset=8
                              i32.const 1
                              br 1 (;@12;)
                            end
                            local.get 2
                            local.get 1
                            i64.store offset=8 align=4
                            i32.const 2
                          end
                          local.tee 5
                          i32.store offset=4
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 3
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 2
                          local.get 3
                          call $fn_716
                          i32.const 3
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 3
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.eqz
                        local.tee 5
                        br_if 7 (;@3;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 4
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        call $fn_195
                        i32.const 4
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      br_if 7 (;@2;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 9749
                      i32.const 0
                      call $fn_51
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 6016
                    i32.const 0
                    call $fn_51
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_700
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 1
                call $fn_182
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.const -4294967296
                i64.and
                local.tee 8
                i64.const 25769803776
                i64.ne
                local.tee 3
                br_if 2 (;@4;)
                br 4 (;@2;)
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 6057
            i32.const 0
            call $fn_23
            i32.const 10
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 8
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1021
  ;; Initial table slot: 24
  (func $fn_1021 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 4
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 5
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 4
      else
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 6
        i64.const 12884901888
        i64.ne
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_279
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
      end
      local.get 2
      local.get 2
      i32.eqz
      global.get 1
      select
      local.set 2
      block (result i64)  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            local.get 3
            i64.load
            local.tee 1
            i64.const -4294967296
            i64.and
            local.tee 6
            i64.const 12884901888
            i64.eq
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_41
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.tee 6
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            drop
            local.get 1
            i32.wrap_i64
            local.set 4
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 4
          i32.const 3
          call $fn_530
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 6
        end
      end
      local.set 6
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 6
    i64.store offset=20 align=4
    local.get 5
    local.get 4
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1022
  ;; Initial table slot: 22
  (func $fn_1022 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=12
      local.set 2
      local.get 7
      i64.load offset=16 align=4
      local.set 4
      local.get 7
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        call $fn_275
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.set 4
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        local.tee 2
        if  ;; label = @3
          local.get 4
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 6
        call $fn_87
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 4
          call $fn_179
          drop
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1023
  ;; Initial table slot: 21
  (func $fn_1023 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32 i32 i32 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i64.load offset=4 align=4
      local.set 1
      local.get 7
      i64.load offset=12 align=4
      local.set 4
      local.get 7
      f64.load offset=20 align=4
      local.set 10
      local.get 7
      i32.load offset=28
      local.set 7
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 2
        i32.eqz
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 1 (;@4;)
              local.get 3
              i64.load
              local.tee 4
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 4
                i32.wrap_i64
                local.tee 2
                i32.load
                i32.const 1
                i32.add
                local.set 3
                local.get 2
                local.get 3
                i32.store
              end
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_111
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 4
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 4
              i64.const 32
              i64.shr_u
              local.tee 5
              i64.const 4294967287
              i64.ne
              if  ;; label = @6
                local.get 5
                i32.wrap_i64
                i32.const 7
                i32.ne
                br_if 2 (;@4;)
                local.get 4
                i64.const 4294967295
                i64.and
                local.set 4
                br 2 (;@4;)
              end
              block (result f64)  ;; label = @6
                local.get 4
                i32.wrap_i64
                local.tee 2
                i32.load offset=4
                local.tee 3
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  i32.load offset=8
                  f64.convert_i32_s
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 4
                i32.add
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.const 31
                i32.shr_u
                local.set 3
                local.get 7
                i32.const 12
                i32.add
                local.get 2
                call $fn_705
                local.set 5
                block (result i64)  ;; label = @7
                  local.get 7
                  i32.load offset=12
                  local.tee 2
                  i32.const 1023
                  i32.gt_s
                  if  ;; label = @8
                    i64.const 0
                    local.set 5
                    i64.const 9218868437227405312
                    br 1 (;@7;)
                  end
                  local.get 5
                  i64.const 11
                  i64.shr_u
                  i64.const 1
                  i64.and
                  local.get 5
                  i64.const 1
                  i64.and
                  local.get 5
                  i64.const 1
                  i64.shr_u
                  i64.or
                  i64.add
                  i64.const 511
                  i64.add
                  local.tee 6
                  i64.const 0
                  i64.gt_s
                  local.set 9
                  local.get 6
                  i64.const 0
                  local.get 9
                  select
                  i64.const 10
                  i64.shr_u
                  i64.const 4503599627370495
                  i64.and
                  local.set 5
                  local.get 6
                  i64.const 63
                  i64.shr_u
                  i32.wrap_i64
                  local.get 2
                  i32.add
                  i32.const 1023
                  i32.add
                  i64.extend_i32_u
                  i64.const 52
                  i64.shl
                end
                local.get 3
                i64.extend_i32_u
                i64.const 63
                i64.shl
                local.get 5
                i64.or
                i64.or
                f64.reinterpret_i64
              end
              local.set 10
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_20
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                local.get 10
                f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                f64.le
                local.get 10
                f64.const -0x1p+31 (;=-2.14748e+09;)
                f64.ge
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i64.reinterpret_f64
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 10
                i64.reinterpret_f64
                local.tee 4
                local.get 10
                i32.trunc_sat_f64_s
                local.tee 2
                f64.convert_i32_s
                i64.reinterpret_f64
                i64.ne
                br_if 0 (;@6;)
                local.get 2
                i64.extend_i32_u
                local.set 4
                br 2 (;@4;)
              end
              i64.const -42949672960
              local.get 4
              i64.const 9221120279990763520
              i64.sub
              local.get 10
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
              local.set 4
            end
          end
          global.get 1
          i32.eqz
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          i32.and
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 4
            call $fn_87
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          i32.and
          br_if 1 (;@2;)
          global.get 1
          i32.eqz
          local.get 8
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 4
            call $fn_179
            drop
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 4
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    local.get 2
    local.get 4
    i64.store offset=12 align=4
    local.get 2
    local.get 10
    f64.store offset=20 align=4
    local.get 2
    local.get 7
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1024
  ;; Initial table slot: 20
  (func $fn_1024 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 5
      local.get 4
      i64.load offset=16 align=4
      local.set 6
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      local.get 2
      local.get 2
      i32.const 0
      i32.gt_s
      global.get 1
      select
      local.tee 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 2
        else
          local.get 3
          i64.load
          local.tee 6
          i64.const -4294967297
          i64.le_u
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 7
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_38
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.wrap_i64
          local.tee 2
          i32.load
          i32.const 1
          i32.add
          local.set 3
          local.get 2
          local.get 3
          i32.store
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 64
          local.get 6
          i32.const 3
          call $fn_31
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          i64.const 12884901888
          local.get 0
          i32.const 0
          i32.lt_s
          select
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i64.load
        local.tee 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 0
          i32.load
          i32.const 1
          i32.add
          local.set 2
          local.get 0
          local.get 2
          i32.store
        end
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    local.get 2
    local.get 5
    i32.store offset=12
    local.get 2
    local.get 6
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1025
  ;; Initial table slot: 19
  (func $fn_1025 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      local.get 2
      local.get 1
      i64.const -4294967297
      i64.le_u
      global.get 1
      select
      local.tee 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 23298
          i32.const 0
          call $fn_23
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 2
        i32.load16_u offset=6
        i32.const 12
        i32.ne
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=36
          i32.const 19
          i32.ne
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 15633
          i32.const 0
          call $fn_23
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 39
        call $fn_87
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1026
  ;; Initial table slot: 8
  (func $fn_1026 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 76
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=12 align=4
      local.set 2
      local.get 6
      i32.load offset=20
      local.set 3
      local.get 6
      i32.load offset=24
      local.set 4
      local.get 6
      i32.load offset=28
      local.set 5
      local.get 6
      i32.load offset=32
      local.set 7
      local.get 6
      i32.load offset=36
      local.set 8
      local.get 6
      i32.load offset=40
      local.set 9
      local.get 6
      i32.load offset=44
      local.set 10
      local.get 6
      i32.load offset=48
      local.set 11
      local.get 6
      i32.load offset=52
      local.set 12
      local.get 6
      i32.load offset=56
      local.set 14
      local.get 6
      i32.load offset=60
      local.set 15
      local.get 6
      i32.load offset=64
      local.set 16
      local.get 6
      i32.load offset=68
      local.set 17
      local.get 6
      i32.load offset=72
      local.set 18
      local.get 6
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 8
        local.set 17
        local.get 0
        i32.load offset=16
        i32.load offset=128
        local.get 8
        local.get 1
        i32.wrap_i64
        i32.load offset=32
        local.tee 12
        i32.load offset=16
        local.tee 10
        local.get 3
        i32.add
        local.tee 14
        i32.const 3
        i32.shl
        local.tee 11
        i32.sub
        i32.gt_u
        local.set 9
      end
      block  ;; label = @2
        local.get 9
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 13
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_117
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          i32.const 0
          local.get 10
          i32.const 0
          i32.gt_s
          select
          local.set 18
          local.get 8
          local.get 11
          i32.const 15
          i32.add
          i32.const -16
          i32.and
          local.tee 9
          i32.sub
          local.tee 8
          global.set 0
          local.get 12
          i32.const 24
          i32.add
          local.set 15
        end
        loop  ;; label = @3
          local.get 16
          local.get 9
          local.get 7
          local.get 18
          i32.eq
          global.get 1
          select
          local.tee 9
          global.get 1
          select
          local.tee 16
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 7
              local.get 3
              i32.const 0
              local.get 3
              i32.const 0
              i32.gt_s
              select
              local.set 3
              local.get 8
              local.get 10
              i32.const 3
              i32.shl
              i32.add
              local.set 10
              loop  ;; label = @6
                local.get 3
                local.get 7
                i32.ne
                if  ;; label = @7
                  local.get 10
                  local.get 7
                  i32.const 3
                  i32.shl
                  local.tee 11
                  i32.add
                  local.get 4
                  local.get 11
                  i32.add
                  i64.load
                  i64.store
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 7
                  br 1 (;@6;)
                end
              end
              local.get 5
              i32.const 1
              i32.and
              local.set 3
            end
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 13
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 2
                call $fn_70
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                i64.load
                local.tee 1
                local.get 2
                local.get 3
                select
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 13
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 2
                local.get 14
                local.get 8
                call $fn_339
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 12
              i64.load
              local.set 2
              local.get 12
              i64.load offset=8
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 13
            i32.const 3
            i32.eq
            i32.or
            if (result i64)  ;; label = @5
              local.get 0
              local.get 2
              local.get 1
              local.get 14
              local.get 8
              call $fn_29
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            else
              local.get 1
            end
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 16
          i32.eqz
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          i32.and
          if  ;; label = @4
            local.get 7
            i32.const 3
            i32.shl
            local.tee 11
            local.get 8
            i32.add
            local.get 11
            local.get 15
            i32.add
            local.tee 9
            i64.load
            i64.store
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            br 1 (;@3;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 17
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i64.store offset=12 align=4
    local.get 6
    local.get 3
    i32.store offset=20
    local.get 6
    local.get 4
    i32.store offset=24
    local.get 6
    local.get 5
    i32.store offset=28
    local.get 6
    local.get 7
    i32.store offset=32
    local.get 6
    local.get 8
    i32.store offset=36
    local.get 6
    local.get 9
    i32.store offset=40
    local.get 6
    local.get 10
    i32.store offset=44
    local.get 6
    local.get 11
    i32.store offset=48
    local.get 6
    local.get 12
    i32.store offset=52
    local.get 6
    local.get 14
    i32.store offset=56
    local.get 6
    local.get 15
    i32.store offset=60
    local.get 6
    local.get 16
    i32.store offset=64
    local.get 6
    local.get 17
    i32.store offset=68
    local.get 6
    local.get 18
    i32.store offset=72
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1027
  ;; Initial table slot: 18
  (func $fn_1027 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const -64
      i32.add
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i64.load offset=28 align=4
      local.set 13
      local.get 5
      i64.load offset=36 align=4
      local.set 14
      local.get 5
      i32.load offset=44
      local.set 9
      local.get 5
      i32.load offset=48
      local.set 10
      local.get 5
      i32.load offset=52
      local.set 8
      local.get 5
      i32.load offset=56
      local.set 11
      local.get 5
      i32.load offset=60
      local.set 12
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 9
        global.set 0
        local.get 9
        i32.const 8
        i32.add
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.const 0
        call $fn_68
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if (result i32)  ;; label = @2
        local.get 6
        i32.const 40
        call $fn_54
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      else
        local.get 10
      end
      local.get 4
      i32.const -2
      i32.and
      i32.const 2
      i32.eq
      global.get 1
      select
      local.tee 10
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i32)  ;; label = @2
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 24107
          call $via_QTS_Dump_125
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 6
        end
      else
        local.get 6
      end
      local.get 9
      i32.const 8
      i32.add
      global.get 1
      select
      local.set 6
      global.get 1
      i32.eqz
      local.get 7
      i32.const 3
      i32.eq
      i32.or
      if (result i32)  ;; label = @2
        local.get 6
        i32.const 11012
        call $via_QTS_Dump_125
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      else
        local.get 10
      end
      local.get 4
      i32.const -3
      i32.and
      i32.const 1
      i32.eq
      global.get 1
      select
      local.tee 10
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i32)  ;; label = @2
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 42
          call $fn_54
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 6
        end
      else
        local.get 6
      end
      local.get 9
      i32.const 8
      i32.add
      global.get 1
      select
      local.set 6
      global.get 1
      i32.eqz
      local.get 7
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 6
        i32.const 23249
        call $via_QTS_Dump_125
        i32.const 5
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.sub
        local.tee 10
        i32.const 0
        i32.gt_s
        local.set 11
        local.get 10
        i32.const 0
        local.get 11
        select
        local.set 11
        i32.const 0
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 8
              local.get 6
              local.get 11
              i32.ne
              global.get 1
              select
              local.tee 8
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 8
                  local.get 9
                  i32.const 8
                  i32.add
                  global.get 1
                  select
                  local.set 8
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 6
                  i32.eq
                  i32.or
                  if (result i32)  ;; label = @8
                    local.get 8
                    i32.const 44
                    call $fn_54
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  else
                    local.get 8
                  end
                  local.set 8
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.const 8
                  i32.add
                  local.set 12
                  local.get 6
                  i32.const 3
                  i32.shl
                  local.get 3
                  i32.add
                  local.tee 8
                  i64.load
                  local.set 13
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 12
                  local.get 13
                  call $fn_141
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 8
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i32.eqz
                  local.tee 8
                  br_if 2 (;@5;)
                  br 3 (;@4;)
                end
              end
            end
            local.get 6
            local.get 9
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 6
            global.get 1
            i32.eqz
            local.get 7
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 6
              i32.const 24128
              call $via_QTS_Dump_125
              drop
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 2
            local.get 2
            i32.const 0
            i32.gt_s
            global.get 1
            select
            local.tee 2
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 10
                i32.const 3
                i32.shl
                i32.add
                local.tee 2
                i64.load
                local.set 13
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                local.get 13
                call $fn_141
                i32.const 9
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.const 1
              local.get 2
              select
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 9
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 2
            global.get 1
            i32.eqz
            local.get 7
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              i32.const 22496
              call $via_QTS_Dump_125
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            local.get 14
            i64.const 12884901888
            global.get 1
            select
            local.set 14
            global.get 1
            i32.eqz
            local.get 7
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              call $fn_61
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 13
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 13
              i64.const 25769803776
              i64.eq
              local.tee 2
              br_if 2 (;@3;)
              local.get 0
              i64.load offset=208
              local.set 14
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 14
              local.get 13
              i32.const 3
              i32.const -1
              call $fn_424
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 14
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 13
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 13
              call $fn_20
              i32.const 13
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 14
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 1
              i64.const -4294967296
              i64.and
              local.tee 13
              i64.const 12884901888
              i64.eq
              local.tee 2
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 14
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 63
              local.get 1
              i32.const 0
              call $fn_25
              i32.const 14
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 13
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 13
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 13
              i64.const -4294967297
              i64.gt_u
              local.set 2
            end
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 2
              select
              i32.eqz
              br_if 0 (;@5;)
              global.get 1
              i32.eqz
              local.get 7
              i32.const 15
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 13
                call $fn_20
                i32.const 15
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 16
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_399
                i32.const 16
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.eqz
                br_if 3 (;@3;)
                local.get 4
                i32.const 1
                i32.shl
                i32.load16_u offset=29264
                i32.const 3
                i32.shl
                local.tee 3
                local.get 2
                i32.load offset=56
                i32.add
                i64.load
                local.tee 13
                i64.const -38654705664
                i64.lt_u
                local.tee 2
                br_if 1 (;@5;)
                local.get 13
                i32.wrap_i64
                local.tee 2
                i32.load
                i32.const 1
                i32.add
                local.set 3
                local.get 2
                local.get 3
                i32.store
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 17
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 14
              local.get 13
              i32.const 1
              call $fn_281
              i32.const 17
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 18
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 13
              call $fn_20
              i32.const 18
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.ge_s
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            i32.load offset=8
            i32.load offset=16
            local.tee 2
            i32.const 16
            i32.add
            local.set 3
            local.get 9
            i32.load offset=12
            local.set 4
            local.get 2
            i32.load offset=4
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 19
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 2
            call_indirect (type 0)
            i32.const 19
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 14
          i64.const 12884901888
          global.get 1
          select
          local.set 14
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 20
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 20
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 14
        i64.const 25769803776
        global.get 1
        select
        local.set 14
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 32
        i32.add
        global.set 0
        local.get 14
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 13
    i64.store offset=28 align=4
    local.get 5
    local.get 14
    i64.store offset=36 align=4
    local.get 5
    local.get 9
    i32.store offset=44
    local.get 5
    local.get 10
    i32.store offset=48
    local.get 5
    local.get 8
    i32.store offset=52
    local.get 5
    local.get 11
    i32.store offset=56
    local.get 5
    local.get 12
    i32.store offset=60
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i64.const 0)
  ;; Function 1028
  ;; Initial table slot: 17
  (func $fn_1028 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.eq
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          i32.load offset=148
          i32.load offset=8
          local.get 1
          i32.wrap_i64
          i32.eq
          local.tee 2
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 1
          call $fn_87
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          return
        end
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 3
        i64.load
        local.tee 1
        i64.const -8589934592
        i64.and
        i64.const 8589934592
        i64.eq
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_104
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1029
  ;; Initial table slot: 16
  (func $fn_1029 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        call $fn_434
        local.tee 3
        i32.eqz
        local.set 5
      end
      block (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 5
            br_if 0 (;@4;)
            local.get 3
            i32.load8_u offset=16
            i32.const 1
            i32.and
            local.get 2
            i32.const 0
            i32.gt_s
            i32.or
            br_if 0 (;@4;)
            i64.const 12884901888
            local.tee 1
            local.get 3
            i32.load16_u offset=17 align=1
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 7256
          i32.const 0
          call $fn_23
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
      end
      local.set 1
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1030
  ;; Initial table slot: 233
  (func $fn_1030 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    i64.const 4294967296
    local.set 1
    local.get 3
    i64.load
    local.tee 4
    i64.const -4294967296
    i64.ge_u
    if (result i64)  ;; label = @1
      local.get 4
      i32.wrap_i64
      i32.load16_u offset=6
      i32.const 3
      i32.eq
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    else
      i64.const 4294967296
    end)
  ;; Function 1031
  ;; Initial table slot: 234
  (func $fn_1031 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i64.load offset=16 align=4
      local.set 4
      local.get 3
      i64.load offset=24 align=4
      local.set 6
      local.get 3
      i32.load offset=32
      local.set 9
      local.get 3
      i64.load offset=36 align=4
      local.set 7
      local.get 3
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 8
      end
      local.get 2
      local.get 1
      i64.const -4294967297
      i64.le_u
      global.get 1
      select
      local.tee 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 8
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_38
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 58
        local.get 1
        i32.const 0
        call $fn_25
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i64.const -4294967296
        i64.and
        local.tee 6
        i64.const 12884901888
        i64.eq
        local.set 2
      end
      block  ;; label = @2
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 162
            call $fn_52
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          call $fn_65
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i64.const -4294967296
        i64.and
        local.tee 7
        i64.const 25769803776
        i64.ne
        local.set 2
      end
      i64.const 25769803776
      local.get 9
      local.get 2
      global.get 1
      select
      local.tee 9
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        local.get 8
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 54
          local.get 1
          i32.const 0
          call $fn_25
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.and
          local.tee 6
          i64.const 12884901888
          i64.eq
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 8
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 47
              call $fn_52
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_65
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.and
          local.tee 6
          i64.const 25769803776
          i64.eq
          local.set 2
        end
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 8
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_20
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            return
          end
        end
        local.get 2
        local.get 7
        i64.const -30064771072
        i64.eq
        global.get 1
        select
        local.set 2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 4
              i32.wrap_i64
              i32.load offset=4
              i32.const 2147483647
              i32.and
              i32.eqz
              br_if 2 (;@3;)
            end
            local.get 6
            i64.const -30064771072
            i64.eq
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              i32.load offset=4
              i32.const 2147483647
              i32.and
              i32.eqz
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 24671
            local.get 4
            i32.const 24114
            call $fn_199
            i32.const 8
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 9
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 4
          local.get 1
          call $fn_280
          i32.const 9
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 1
        end
      else
        local.get 1
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      i32.and
      select
      local.set 1
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i64.store offset=16 align=4
    local.get 3
    local.get 6
    i64.store offset=24 align=4
    local.get 3
    local.get 9
    i32.store offset=32
    local.get 3
    local.get 7
    i64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1032
  ;; Initial table slot: 178
  (func $fn_1032 (type 7) (param i32 i64) (result i64)
    local.get 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 1033
  ;; Initial table slot: 237
  (func $fn_1033 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 60
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 9
      local.get 4
      i64.load offset=44 align=4
      local.set 10
      local.get 4
      i64.load offset=52 align=4
      local.set 11
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 1
        i64.const -4294967296
        i64.lt_u
        local.set 5
        i64.const 25769803776
        local.set 9
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 1
            i32.wrap_i64
            i32.load8_u offset=5
            i32.const 16
            i32.and
            i32.eqz
            local.tee 5
            br_if 1 (;@3;)
            local.get 7
            local.get 2
            i64.extend_i32_u
            local.tee 8
            i64.store offset=8
            local.get 7
            i32.const 8
            i32.add
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 1
            local.get 5
            call $fn_176
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_67
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 8
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 25769803776
        i64.eq
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.tee 5
          i64.extend_i32_u
          local.set 11
          i64.const 0
          local.set 1
        end
        block  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 1
            local.get 11
            i64.ne
            global.get 1
            select
            local.tee 5
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                i32.const 3
                i32.shl
                local.get 3
                i32.add
                i64.load
                local.tee 10
                i64.const -38654705664
                i64.ge_u
                local.tee 5
                if  ;; label = @7
                  local.get 10
                  i32.wrap_i64
                  local.tee 5
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 5
                  local.get 4
                  i32.store
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
                local.get 1
                local.get 10
                i32.const 16384
                call $fn_240
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.const 1
                i64.add
                local.set 1
                local.get 5
                i32.const 0
                i32.ge_s
                local.tee 5
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.ge_s
            if (result i64)  ;; label = @5
              local.get 2
              i64.extend_i32_u
            else
              i64.const -42949672960
              local.get 2
              f64.convert_i32_u
              i64.reinterpret_f64
              local.tee 1
              i64.const 9221120279990763520
              i64.sub
              local.get 1
              i64.const 9218868437227405312
              i64.gt_u
              local.tee 2
              select
            end
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            i32.const 50
            local.get 1
            call $fn_60
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 8
            local.set 9
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_20
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 9
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 8
    i64.store offset=24 align=4
    local.get 4
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 9
    i64.store offset=36 align=4
    local.get 4
    local.get 10
    i64.store offset=44 align=4
    local.get 4
    local.get 11
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1034
  ;; Initial table slot: 236
  (func $fn_1034 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 100
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 17
      i32.load
      local.set 0
      local.get 17
      i32.load offset=12
      local.set 2
      local.get 17
      i32.load offset=16
      local.set 3
      local.get 17
      i64.load offset=20 align=4
      local.set 4
      local.get 17
      i64.load offset=28 align=4
      local.set 5
      local.get 17
      i64.load offset=36 align=4
      local.set 6
      local.get 17
      i32.load offset=44
      local.set 16
      local.get 17
      i64.load offset=48 align=4
      local.set 8
      local.get 17
      i64.load offset=56 align=4
      local.set 9
      local.get 17
      i64.load offset=64 align=4
      local.set 10
      local.get 17
      i32.load offset=72
      local.set 18
      local.get 17
      i64.load offset=76 align=4
      local.set 11
      local.get 17
      i64.load offset=84 align=4
      local.set 12
      local.get 17
      i64.load offset=92 align=4
      local.set 13
      local.get 17
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 15
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 16
        global.set 0
        i32.const 1
        local.set 18
        local.get 3
        i64.load
        local.set 5
        local.get 2
        i32.const 2
        i32.lt_s
        local.set 14
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 13
          block (result i64)  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 14
              if  ;; label = @6
                i64.const 12884901888
                local.set 12
                i64.const 12884901888
                br 2 (;@4;)
              end
              i64.const 12884901888
              local.get 3
              i64.load offset=8
              local.tee 12
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              br_if 1 (;@4;)
              drop
              i64.const 12884901888
              local.set 11
              i64.const 12884901888
              local.set 9
              i64.const 12884901888
              local.set 8
              i64.const 12884901888
              local.set 6
              i64.const 12884901888
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 15
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              call $fn_80
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 18
            end
            global.get 1
            if (result i64)  ;; label = @5
              local.get 4
            else
              local.get 18
              br_if 2 (;@3;)
              i32.const 0
              local.set 18
              i64.const 12884901888
              local.get 2
              i32.const 2
              i32.eq
              local.tee 2
              br_if 1 (;@4;)
              drop
              local.get 3
              i64.load offset=16
            end
          end
          local.tee 4
          global.get 1
          select
          local.set 13
          global.get 1
          i32.eqz
          local.get 15
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 226
            local.get 5
            i32.const 0
            call $fn_25
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 11
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 11
            i64.const -4294967296
            i64.and
            local.tee 4
            i64.const 8589934592
            i64.eq
            local.get 4
            i64.const 12884901888
            i64.eq
            i32.or
            i32.eqz
            local.set 2
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          i64.const 25769803776
                          i64.eq
                          br_if 5 (;@6;)
                          local.get 0
                          local.get 11
                          call $fn_49
                          i32.eqz
                          local.set 2
                        end
                        local.get 2
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          local.get 15
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            i32.const 15695
                            i32.const 0
                            call $fn_23
                            i32.const 2
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          br_if 5 (;@6;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i64.const 12884901888
                          local.set 9
                          local.get 1
                          i64.const -4294967296
                          i64.lt_u
                          local.set 2
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              br_if 1 (;@12;)
                              local.get 1
                              i32.wrap_i64
                              i32.load8_u offset=5
                              i32.const 16
                              i32.and
                              i32.eqz
                              local.tee 2
                              br_if 1 (;@12;)
                            end
                            global.get 1
                            i32.eqz
                            local.get 15
                            i32.const 3
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.const 0
                              i32.const 0
                              call $fn_176
                              i32.const 3
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 4
                            end
                            global.get 1
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 15
                          i32.const 4
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            call $fn_67
                            i32.const 4
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 4
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          i64.const -4294967296
                          i64.and
                          local.tee 1
                          i64.const 25769803776
                          i64.eq
                          local.tee 2
                          br_if 6 (;@5;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 15
                        i32.const 5
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 5
                          local.get 11
                          call $fn_245
                          i32.const 5
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 6
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i64.const -4294967296
                          i64.and
                          local.tee 1
                          i64.const 25769803776
                          i64.eq
                          local.tee 2
                          if  ;; label = @12
                            i64.const 12884901888
                            local.set 8
                            br 9 (;@3;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        local.get 15
                        i32.const 6
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 6
                          i32.const 110
                          local.get 6
                          i32.const 0
                          call $fn_25
                          i32.const 6
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 8
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 8
                          i64.const -4294967296
                          i64.and
                          local.tee 1
                          i64.const 25769803776
                          i64.eq
                          local.tee 2
                          br_if 8 (;@3;)
                        end
                        loop  ;; label = @11
                          local.get 2
                          local.get 16
                          i32.const 8
                          i32.add
                          global.get 1
                          select
                          local.set 2
                          global.get 1
                          i32.eqz
                          local.get 15
                          i32.const 7
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 6
                            local.get 8
                            local.get 2
                            call $fn_58
                            i32.const 7
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 5
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            i64.const -4294967296
                            i64.and
                            local.tee 1
                            i64.const 25769803776
                            i64.eq
                            br_if 9 (;@3;)
                            local.get 16
                            i32.load offset=8
                            local.tee 2
                            br_if 5 (;@7;)
                          end
                          block  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 18
                              if  ;; label = @14
                                local.get 5
                                local.set 1
                                br 2 (;@12;)
                              end
                              local.get 16
                              local.get 5
                              i64.store offset=16
                              local.get 16
                              local.get 10
                              i64.const 4294967295
                              i64.and
                              local.tee 1
                              i64.store offset=24
                              local.get 16
                              i32.const 16
                              i32.add
                              local.set 2
                            end
                            global.get 1
                            i32.eqz
                            local.get 15
                            i32.const 8
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 12
                              local.get 13
                              i32.const 2
                              local.get 2
                              call $fn_29
                              i32.const 8
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            local.get 15
                            i32.const 9
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 5
                              call $fn_20
                              i32.const 9
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 1
                              i64.const -4294967296
                              i64.and
                              local.tee 5
                              i64.const 25769803776
                              i64.eq
                              local.tee 2
                              br_if 4 (;@9;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          local.get 15
                          i32.const 10
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 4
                            local.get 10
                            local.get 1
                            call $fn_101
                            i32.const 10
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            i32.const 0
                            i32.lt_s
                            local.tee 2
                            br_if 3 (;@9;)
                            local.get 10
                            i64.const 1
                            i64.add
                            local.set 10
                            br 1 (;@11;)
                          end
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 15
                      i32.const 11
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 5
                        call $fn_39
                        i32.const 11
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 9
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 9
                        i64.const -4294967296
                        i64.and
                        local.tee 4
                        i64.const 25769803776
                        i64.eq
                        local.tee 2
                        br_if 2 (;@8;)
                        local.get 16
                        i32.const 8
                        i32.add
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      local.get 15
                      i32.const 12
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        local.get 9
                        call $fn_57
                        i32.const 12
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        local.tee 2
                        br_if 2 (;@8;)
                        local.get 16
                        block (result i64)  ;; label = @11
                          local.get 16
                          i64.load offset=8
                          local.tee 5
                          i64.const 2147483648
                          i64.add
                          local.tee 4
                          i64.const 4294967295
                          i64.le_u
                          if  ;; label = @12
                            local.get 5
                            i64.const 4294967295
                            i64.and
                            br 1 (;@11;)
                          end
                          i64.const -42949672960
                          local.get 5
                          f64.convert_i64_s
                          i64.reinterpret_f64
                          local.tee 4
                          i64.const 9221120279990763520
                          i64.sub
                          local.get 4
                          i64.const 9223372036854775807
                          i64.and
                          local.tee 4
                          i64.const 9218868437227405312
                          i64.gt_u
                          select
                        end
                        local.tee 6
                        i64.store offset=16
                        local.get 1
                        i64.const -4294967296
                        i64.lt_u
                        local.set 2
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            br_if 1 (;@11;)
                            local.get 1
                            i32.wrap_i64
                            i32.load8_u offset=5
                            i32.const 16
                            i32.and
                            i32.eqz
                            local.tee 2
                            br_if 1 (;@11;)
                            local.get 16
                            i32.const 16
                            i32.add
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          local.get 15
                          i32.const 13
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            i32.const 1
                            local.get 2
                            call $fn_176
                            i32.const 13
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 4
                          end
                          global.get 1
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 2
                        local.get 16
                        i32.const 16
                        i32.add
                        global.get 1
                        select
                        local.set 2
                        global.get 1
                        i32.eqz
                        local.get 15
                        i32.const 14
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i64.const 12884901888
                          i32.const 1
                          local.get 2
                          call $fn_394
                          i32.const 14
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 4
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 15
                      i32.const 15
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        call $fn_20
                        i32.const 15
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        i64.const -4294967296
                        i64.and
                        local.tee 1
                        i64.const 25769803776
                        i64.eq
                        br_if 5 (;@5;)
                        local.get 5
                        i64.const 0
                        local.get 5
                        i64.const 0
                        i64.gt_s
                        local.tee 2
                        select
                        local.set 10
                        i64.const 0
                        local.set 6
                      end
                      loop  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          local.get 10
                          i64.eq
                          local.tee 2
                          if  ;; label = @12
                            i64.const 12884901888
                            local.set 8
                            i64.const 12884901888
                            local.set 6
                            br 5 (;@7;)
                          end
                          i64.const 12884901888
                          local.set 8
                        end
                        global.get 1
                        i32.eqz
                        local.get 15
                        i32.const 16
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 9
                          local.get 6
                          call $via_QTS_Dump_115
                          i32.const 16
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 5
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i64.const -4294967296
                          i64.and
                          local.tee 1
                          i64.const 25769803776
                          i64.eq
                          local.tee 2
                          br_if 7 (;@4;)
                        end
                        block  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 18
                            if  ;; label = @13
                              local.get 5
                              local.set 1
                              br 2 (;@11;)
                            end
                            local.get 16
                            local.get 5
                            i64.store offset=16
                            local.get 16
                            local.get 6
                            i64.const 4294967295
                            i64.and
                            local.tee 1
                            i64.store offset=24
                            local.get 16
                            i32.const 16
                            i32.add
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          local.get 15
                          i32.const 17
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 12
                            local.get 13
                            i32.const 2
                            local.get 2
                            call $fn_29
                            i32.const 17
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          local.get 15
                          i32.const 18
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 5
                            call $fn_20
                            i32.const 18
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            i64.const -4294967296
                            i64.and
                            local.tee 5
                            i64.const 25769803776
                            i64.eq
                            local.tee 2
                            br_if 8 (;@4;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        local.get 15
                        i32.const 19
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 4
                          local.get 6
                          local.get 1
                          call $fn_101
                          i32.const 19
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i64.const 1
                          i64.add
                          local.set 6
                          local.get 2
                          i32.const 0
                          i32.ge_s
                          local.tee 2
                          br_if 1 (;@10;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      br_if 5 (;@4;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 15
                    i32.const 20
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      i32.const 1
                      call $fn_69
                      i32.const 20
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i64.const 12884901888
                    local.set 4
                    br 3 (;@5;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i32.wrap_i64
                  local.tee 2
                  i32.const 0
                  i32.ge_s
                  if (result i64)  ;; label = @8
                    local.get 10
                    i64.const 2147483647
                    i64.and
                  else
                    i64.const -42949672960
                    local.get 2
                    f64.convert_i32_u
                    i64.reinterpret_f64
                    local.tee 1
                    i64.const 9221120279990763520
                    i64.sub
                    local.get 1
                    i64.const 9218868437227405312
                    i64.gt_u
                    local.tee 2
                    select
                  end
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 15
                i32.const 21
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.const 50
                  local.get 1
                  call $fn_60
                  i32.const 21
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  br 5 (;@2;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 9
                i64.const 12884901888
                local.set 4
              end
            end
            local.get 8
            i64.const 12884901888
            global.get 1
            select
            local.set 8
          end
          local.get 6
          i64.const 12884901888
          global.get 1
          select
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 15
        i32.const 22
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          call $fn_20
          i32.const 22
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 4
        i64.const 25769803776
        global.get 1
        select
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 15
      i32.const 23
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 9
        call $fn_20
        i32.const 23
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 15
      i32.const 24
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 11
        call $fn_20
        i32.const 24
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 15
      i32.const 25
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_20
        i32.const 25
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 15
      i32.const 26
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        call $fn_20
        i32.const 26
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 16
        i32.const 32
        i32.add
        global.set 0
        local.get 4
        return
      end
      unreachable
    end
    local.set 14
    global.get 2
    i32.load
    local.get 14
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 14
    local.get 0
    i32.store
    local.get 14
    local.get 1
    i64.store offset=4 align=4
    local.get 14
    local.get 2
    i32.store offset=12
    local.get 14
    local.get 3
    i32.store offset=16
    local.get 14
    local.get 4
    i64.store offset=20 align=4
    local.get 14
    local.get 5
    i64.store offset=28 align=4
    local.get 14
    local.get 6
    i64.store offset=36 align=4
    local.get 14
    local.get 16
    i32.store offset=44
    local.get 14
    local.get 8
    i64.store offset=48 align=4
    local.get 14
    local.get 9
    i64.store offset=56 align=4
    local.get 14
    local.get 10
    i64.store offset=64 align=4
    local.get 14
    local.get 18
    i32.store offset=72
    local.get 14
    local.get 11
    i64.store offset=76 align=4
    local.get 14
    local.get 12
    i64.store offset=84 align=4
    local.get 14
    local.get 13
    i64.store offset=92 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 100
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1035
  ;; Initial table slot: 235
  (func $fn_1035 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_214
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.get 0
        i32.const 0
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        local.get 0
        i32.const 0
        i32.lt_s
        select
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1036
  ;; Initial table slot: 7
  (func $fn_1036 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=4 align=4
      local.set 1
      local.get 5
      i64.load offset=12 align=4
      local.set 2
      local.get 5
      i32.load offset=20
      local.set 3
      local.get 5
      i32.load offset=24
      local.set 4
      local.get 5
      i32.load offset=28
      local.set 5
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 8
        call $fn_64
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      local.get 5
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 0
          i32.store
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          call $via_QTS_Eval_505
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.const 1
          global.get 1
          if (result i32)  ;; label = @4
            local.get 4
          else
            local.get 5
            local.get 3
            i32.store offset=4
            local.get 3
            i32.eqz
          end
          select
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 4
            i32.store
            br 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $via_QTS_Eval_322
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 3
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_20
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 48
            call $fn_87
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 3
            br_if 1 (;@3;)
            local.get 1
            i64.const -4294967296
            i64.ge_u
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.get 5
              i32.store offset=32
            end
            local.get 1
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 5
          call $fn_395
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 5
          local.get 0
          call_indirect (type 0)
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i64.store offset=12 align=4
    local.get 6
    local.get 3
    i32.store offset=20
    local.get 6
    local.get 4
    i32.store offset=24
    local.get 6
    local.get 5
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1037
  ;; Initial table slot: 6
  (func $fn_1037 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 80
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i64.load offset=12 align=4
      local.set 2
      local.get 6
      i32.load offset=20
      local.set 3
      local.get 6
      i32.load offset=24
      local.set 4
      local.get 6
      i32.load offset=28
      local.set 5
      local.get 6
      i32.load offset=32
      local.set 7
      local.get 6
      f64.load offset=36 align=4
      local.set 16
      local.get 6
      i32.load offset=44
      local.set 8
      local.get 6
      i32.load offset=48
      local.set 10
      local.get 6
      i32.load offset=52
      local.set 11
      local.get 6
      i32.load offset=56
      local.set 12
      local.get 6
      i32.load offset=60
      local.set 13
      local.get 6
      i32.load offset=64
      local.set 14
      local.get 6
      i32.load offset=68
      local.set 15
      local.get 6
      f64.load offset=72 align=4
      local.set 17
      local.get 6
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 7
        global.set 0
        local.get 7
        local.get 1
        i32.wrap_i64
        local.tee 10
        i32.load8_u offset=40
        local.tee 13
        i32.const 3
        i32.shl
        local.tee 14
        i32.sub
        local.tee 11
        local.get 0
        i32.load offset=16
        local.tee 12
        i32.load offset=128
        i32.lt_u
        local.set 8
      end
      block  ;; label = @2
        local.get 8
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 9
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_117
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          i32.load8_u offset=41
          local.set 11
          local.get 7
          local.get 12
          i32.load offset=148
          i32.store offset=16
          local.get 12
          local.get 7
          i32.const 16
          i32.add
          i32.store offset=148
          local.get 10
          i32.load offset=32
          local.set 8
          local.get 7
          local.get 1
          i64.store offset=24
          local.get 7
          i32.const 0
          i32.store offset=52
          local.get 7
          local.get 3
          i32.store offset=48
          block  ;; label = @4
            local.get 3
            local.get 13
            i32.ge_s
            if  ;; label = @5
              local.get 4
              local.set 0
              br 1 (;@4;)
            end
            local.get 3
            i32.const 0
            local.get 3
            i32.const 0
            i32.gt_s
            select
            local.set 6
            local.get 7
            local.get 14
            i32.const 15
            i32.add
            i32.const 4080
            i32.and
            i32.sub
            local.tee 0
            global.set 0
            loop  ;; label = @5
              local.get 6
              local.get 15
              i32.eq
              if  ;; label = @6
                local.get 3
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  local.get 13
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    i32.const 3
                    i32.shl
                    local.get 0
                    i32.add
                    i64.const 12884901888
                    i64.store
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    br 1 (;@7;)
                  end
                end
                local.get 7
                local.get 13
                i32.store offset=48
              else
                local.get 15
                i32.const 3
                i32.shl
                local.tee 14
                local.get 0
                i32.add
                local.get 4
                local.get 14
                i32.add
                i64.load
                local.tee 1
                i64.store
                local.get 15
                i32.const 1
                i32.add
                local.set 15
                br 1 (;@5;)
              end
            end
          end
          local.get 7
          local.get 0
          i32.store offset=32
          local.get 10
          i32.load offset=36
          local.set 4
        end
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
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 11
                                            br_table 12 (;@8;) 2 (;@18;) 0 (;@20;) 1 (;@19;) 0 (;@20;) 1 (;@19;) 8 (;@12;) 9 (;@11;) 4 (;@16;) 5 (;@15;) 6 (;@14;) 7 (;@13;) 10 (;@10;) 11 (;@9;)
                                          end
                                          local.get 5
                                          i32.const 1
                                          i32.and
                                          br_if 11 (;@8;)
                                          i64.const 12884901888
                                          local.set 2
                                          local.get 11
                                          i32.const 2
                                          i32.ne
                                          br_if 11 (;@8;)
                                          br 14 (;@5;)
                                        end
                                        local.get 5
                                        i32.const 1
                                        i32.and
                                        br_if 0 (;@18;)
                                        i64.const 12884901888
                                        local.set 2
                                        local.get 11
                                        i32.const 3
                                        i32.eq
                                        br_if 13 (;@5;)
                                      end
                                      local.get 10
                                      i32.load16_s offset=42
                                      local.set 5
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 9
                                    i32.const 1
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 8
                                      local.get 2
                                      local.get 3
                                      local.get 0
                                      local.get 5
                                      local.get 4
                                      call_indirect (type 5)
                                      i32.const 1
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 13 (;@3;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 9
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 8
                                    local.get 2
                                    local.get 4
                                    call_indirect (type 7)
                                    i32.const 2
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 1
                                  end
                                  global.get 1
                                  i32.eqz
                                  br_if 12 (;@3;)
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i64.load
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 9
                                i32.const 3
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 8
                                  local.get 2
                                  local.get 1
                                  local.get 4
                                  call_indirect (type 21)
                                  i32.const 3
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                br_if 11 (;@3;)
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                i32.load16_s offset=42
                                local.set 0
                              end
                              global.get 1
                              i32.eqz
                              local.get 9
                              i32.const 4
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 8
                                local.get 2
                                local.get 0
                                local.get 4
                                call_indirect (type 17)
                                i32.const 4
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 1
                              end
                              global.get 1
                              i32.eqz
                              br_if 10 (;@3;)
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i64.load
                              local.set 1
                              local.get 10
                              i32.load16_s offset=42
                              local.set 0
                            end
                            global.get 1
                            i32.eqz
                            local.get 9
                            i32.const 5
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 8
                              local.get 2
                              local.get 1
                              local.get 0
                              local.get 4
                              call_indirect (type 57)
                              i32.const 5
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            br_if 9 (;@3;)
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            i32.const 8
                            i32.add
                            local.set 3
                            local.get 0
                            i64.load
                            local.set 1
                          end
                          global.get 1
                          i32.eqz
                          local.get 9
                          i32.const 6
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 8
                            local.get 3
                            local.get 1
                            call $fn_73
                            i32.const 6
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 0
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            br_if 8 (;@4;)
                            local.get 7
                            f64.load offset=8
                            local.set 16
                          end
                          global.get 1
                          i32.eqz
                          local.get 9
                          i32.const 7
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 16
                            local.get 4
                            call_indirect (type 12)
                            i32.const 7
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 16
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 16
                            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                            f64.le
                            local.get 16
                            f64.const -0x1p+31 (;=-2.14748e+09;)
                            f64.ge
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 16
                              i64.reinterpret_f64
                              local.set 1
                              br 7 (;@6;)
                            end
                            local.get 16
                            i64.reinterpret_f64
                            local.tee 1
                            local.get 16
                            i32.trunc_sat_f64_s
                            local.tee 0
                            f64.convert_i32_s
                            i64.reinterpret_f64
                            i64.ne
                            br_if 6 (;@6;)
                            local.get 0
                            i64.extend_i32_u
                            local.set 1
                            br 9 (;@3;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          i32.const 8
                          i32.add
                          local.set 3
                          local.get 0
                          i64.load
                          local.set 2
                          i64.const 25769803776
                          local.set 1
                        end
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 8
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 8
                          local.get 3
                          local.get 2
                          call $fn_73
                          i32.const 8
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          br_if 8 (;@3;)
                          local.get 0
                          i64.load offset=8
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 9
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 8
                          local.get 7
                          local.get 2
                          call $fn_73
                          i32.const 9
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 0
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          br_if 8 (;@3;)
                          local.get 7
                          f64.load
                          local.set 17
                          local.get 7
                          f64.load offset=8
                          local.set 16
                        end
                        global.get 1
                        i32.eqz
                        local.get 9
                        i32.const 10
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 16
                          local.get 17
                          local.get 4
                          call_indirect (type 28)
                          i32.const 10
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 16
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 16
                          f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                          f64.le
                          local.get 16
                          f64.const -0x1p+31 (;=-2.14748e+09;)
                          f64.ge
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            local.get 16
                            i64.reinterpret_f64
                            local.set 1
                            br 5 (;@7;)
                          end
                          local.get 16
                          i64.reinterpret_f64
                          local.tee 1
                          local.get 16
                          i32.trunc_sat_f64_s
                          local.tee 0
                          f64.convert_i32_s
                          i64.reinterpret_f64
                          i64.ne
                          br_if 4 (;@7;)
                          local.get 0
                          i64.extend_i32_u
                          local.set 1
                          br 8 (;@3;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 10
                        i32.load16_s offset=42
                        local.set 10
                        local.get 7
                        i32.const 8
                        i32.add
                        local.set 5
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 11
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 8
                        local.get 2
                        local.get 3
                        local.get 0
                        local.get 5
                        local.get 10
                        local.get 4
                        call_indirect (type 15)
                        i32.const 11
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i64.const -4294967296
                        i64.and
                        local.tee 2
                        i64.const 25769803776
                        i64.eq
                        br_if 7 (;@3;)
                        local.get 7
                        i32.load offset=8
                        local.tee 0
                        i32.const 2
                        i32.eq
                        local.tee 3
                        br_if 7 (;@3;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 12
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 8
                        local.get 1
                        local.get 0
                        call $fn_396
                        i32.const 12
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      br_if 6 (;@3;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      call $fn_47
                      unreachable
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 13
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 8
                    local.get 2
                    local.get 3
                    local.get 0
                    local.get 4
                    call_indirect (type 2)
                    i32.const 13
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i64.const -42949672960
                  local.get 1
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 16
                  i64.reinterpret_f64
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  select
                  local.set 1
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const -42949672960
                local.get 1
                i64.const 9221120279990763520
                i64.sub
                local.get 16
                i64.reinterpret_f64
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                select
                local.set 1
                br 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 14
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 8
              i32.const 4504
              i32.const 0
              call $fn_23
              i32.const 14
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          local.get 1
          i64.const 25769803776
          global.get 1
          select
          local.set 1
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 12
          local.get 7
          i32.load offset=16
          i32.store offset=148
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const -64
        i32.sub
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i64.store offset=12 align=4
    local.get 6
    local.get 3
    i32.store offset=20
    local.get 6
    local.get 4
    i32.store offset=24
    local.get 6
    local.get 5
    i32.store offset=28
    local.get 6
    local.get 7
    i32.store offset=32
    local.get 6
    local.get 16
    f64.store offset=36 align=4
    local.get 6
    local.get 8
    i32.store offset=44
    local.get 6
    local.get 10
    i32.store offset=48
    local.get 6
    local.get 11
    i32.store offset=52
    local.get 6
    local.get 12
    i32.store offset=56
    local.get 6
    local.get 13
    i32.store offset=60
    local.get 6
    local.get 14
    i32.store offset=64
    local.get 6
    local.get 15
    i32.store offset=68
    local.get 6
    local.get 17
    f64.store offset=72 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 80
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1038
  ;; Initial table slot: 259
  (func $fn_1038 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 72
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 7
      local.get 5
      i64.load offset=28 align=4
      local.set 9
      local.get 5
      i64.load offset=36 align=4
      local.set 10
      local.get 5
      i64.load offset=44 align=4
      local.set 12
      local.get 5
      i64.load offset=52 align=4
      local.set 11
      local.get 5
      i32.load offset=60
      local.set 8
      local.get 5
      i64.load offset=64 align=4
      local.set 14
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i32.const 8
        i32.add
        local.set 8
        i64.const 12884901888
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        local.get 11
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            local.get 7
            i32.const 1
            i32.store offset=4
          end
          block  ;; label = @4
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.load
                local.set 9
                i64.const 12884901888
                local.set 10
                local.get 2
                i32.const 2
                i32.ge_s
                local.tee 2
                if (result i64)  ;; label = @7
                  local.get 3
                  i64.load offset=8
                else
                  local.get 10
                end
                local.set 10
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                call $fn_80
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.eqz
                local.tee 2
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.le_s
              local.tee 2
              if  ;; label = @6
                i64.const 12884901888
                local.set 9
                i64.const 12884901888
                local.set 10
                br 2 (;@4;)
              end
              i64.const 12884901888
              local.set 9
              i64.const 12884901888
              local.set 10
              local.get 3
              i64.load
              local.tee 1
              i64.const -4294967296
              i64.and
              local.tee 14
              i64.const 12884901888
              i64.eq
              local.tee 2
              br_if 1 (;@4;)
              local.get 7
              i32.const 4
              i32.add
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 1
              call $fn_193
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.lt_s
              local.tee 2
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            i64.const 0
            call $fn_320
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              local.get 1
              local.set 12
              br 2 (;@3;)
            end
            local.get 1
            local.set 12
            local.get 7
            i64.load offset=8
            local.set 14
            local.get 7
            i32.load offset=4
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 11
            local.get 14
            i64.const 0
            local.get 2
            local.get 9
            local.get 10
            call $fn_663
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            i64.const 0
            i64.lt_s
            br_if 1 (;@3;)
            local.get 11
            local.set 12
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 7
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 12
        call $fn_20
        i32.const 7
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 7
    i32.store offset=24
    local.get 5
    local.get 9
    i64.store offset=28 align=4
    local.get 5
    local.get 10
    i64.store offset=36 align=4
    local.get 5
    local.get 12
    i64.store offset=44 align=4
    local.get 5
    local.get 11
    i64.store offset=52 align=4
    local.get 5
    local.get 8
    i32.store offset=60
    local.get 5
    local.get 14
    i64.store offset=64 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1039
  ;; Initial table slot: 258
  (func $fn_1039 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 60
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 8
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i64.load offset=32 align=4
      local.set 9
      local.get 4
      i32.load offset=40
      local.set 6
      local.get 4
      i64.load offset=44 align=4
      local.set 10
      local.get 4
      i64.load offset=52 align=4
      local.set 11
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 24
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 1
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 6
            i64.load offset=24
            local.set 8
            local.get 3
            i64.load
            local.set 9
            local.get 6
            i32.const 8
            i32.add
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            local.get 9
            i64.const 0
            local.get 8
            local.get 8
            call $fn_102
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 3
            i64.load offset=8
            local.set 9
            local.get 6
            i32.const 16
            i32.add
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            local.get 9
            i64.const 0
            local.get 8
            local.get 8
            call $fn_102
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 6
            local.get 8
            i64.store
            local.get 8
            local.set 9
            local.get 2
            i32.const 3
            i32.lt_s
            local.set 2
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 1 (;@4;)
              local.get 8
              local.set 9
              local.get 3
              i64.load offset=16
              local.tee 10
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              local.tee 2
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              local.get 10
              i64.const 0
              local.get 8
              local.get 8
              call $fn_102
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 2 (;@3;)
              local.get 6
              i64.load
              local.set 9
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.get 6
            i64.load offset=8
            local.tee 10
            i64.sub
            local.tee 8
            local.get 9
            local.get 6
            i64.load offset=16
            local.tee 11
            i64.sub
            local.tee 9
            i64.gt_s
            local.set 2
            i32.const 1
            i32.const -1
            i32.const 1
            local.get 10
            local.get 11
            local.get 9
            local.get 8
            local.get 2
            select
            local.tee 8
            i64.add
            i64.lt_s
            select
            local.get 10
            local.get 11
            i64.le_s
            select
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 10
            local.get 11
            local.get 8
            local.get 2
            call $via_QTS_Dump_391
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          local.get 2
          i32.or
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 32
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 8
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 9
    i64.store offset=32 align=4
    local.get 4
    local.get 6
    i32.store offset=40
    local.get 4
    local.get 10
    i64.store offset=44 align=4
    local.get 4
    local.get 11
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1040
  ;; Initial table slot: 257
  (func $fn_1040 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 104
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 10
      local.get 4
      i32.load offset=32
      local.set 6
      local.get 4
      i64.load offset=36 align=4
      local.set 11
      local.get 4
      i64.load offset=44 align=4
      local.set 12
      local.get 4
      i32.load offset=52
      local.set 7
      local.get 4
      i64.load offset=56 align=4
      local.set 13
      local.get 4
      i64.load offset=64 align=4
      local.set 14
      local.get 4
      i64.load offset=72 align=4
      local.set 15
      local.get 4
      i64.load offset=80 align=4
      local.set 16
      local.get 4
      i64.load offset=88 align=4
      local.set 17
      local.get 4
      i64.load offset=96 align=4
      local.set 18
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 7
        global.set 0
        i64.const 25769803776
        local.set 12
        local.get 7
        i32.const 32
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 15
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 15
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 7
            i64.const 0
            i64.store offset=24
            local.get 2
            i32.const 0
            i32.gt_s
            local.set 5
          end
          block  ;; label = @4
            local.get 5
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 7
                i32.const 24
                i32.add
                local.set 5
                local.get 7
                i64.load offset=32
                local.set 13
                local.get 3
                i64.load
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 5
                local.get 1
                i64.const 0
                local.get 13
                local.get 13
                call $fn_102
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                br_if 3 (;@3;)
                local.get 7
                local.get 13
                local.get 7
                i64.load offset=24
                local.tee 11
                i64.sub
                local.tee 16
                i64.store offset=16
                local.get 2
                i32.const 1
                i32.eq
                local.tee 5
                br_if 2 (;@4;)
                local.get 7
                i32.const 16
                i32.add
                local.set 5
                local.get 3
                i64.load offset=8
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 5
                local.get 1
                i64.const 0
                local.get 16
                i64.const 0
                call $fn_102
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                br_if 3 (;@3;)
                local.get 7
                i64.load offset=16
                local.set 16
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i64.load offset=32
              local.set 13
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 2
            local.get 2
            local.get 2
            i32.const 2
            i32.le_s
            local.tee 5
            select
            i32.const 2
            i32.sub
            i64.extend_i32_u
            local.tee 18
            local.get 13
            i64.add
            local.tee 1
            local.get 16
            i64.sub
            local.tee 14
            i64.const 9007199254740992
            i64.ge_s
            local.set 2
          end
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 8
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 12831
              i32.const 0
              call $fn_23
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 14
            call $fn_393
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i32.const 0
              local.set 2
              i64.const 25769803776
              local.set 10
              br 3 (;@2;)
            end
            local.get 14
            i64.const 0
            i64.le_s
            if  ;; label = @5
              i32.const 0
              local.set 2
              local.get 1
              local.set 12
              i64.const 12884901888
              local.set 10
              br 3 (;@2;)
            end
            local.get 1
            i32.wrap_i64
            i32.load offset=36
            local.tee 6
            local.get 14
            i32.wrap_i64
            i32.const 3
            i32.shl
            i32.add
            local.set 2
            local.get 15
            local.get 7
            i32.const 44
            i32.add
            local.get 7
            i32.const 12
            i32.add
            call $fn_160
            local.set 5
          end
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                if  ;; label = @7
                  local.get 7
                  i64.load32_u offset=12
                  local.get 13
                  i64.eq
                  br_if 2 (;@5;)
                end
                local.get 11
                i64.const 0
                local.get 11
                i64.const 0
                i64.gt_s
                local.tee 5
                select
                local.set 17
                i64.const 0
                local.set 11
              end
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      local.get 17
                      i64.eq
                      local.tee 5
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 10
                          local.get 18
                          i64.eq
                          br_if 3 (;@8;)
                          local.get 10
                          i32.wrap_i64
                          i32.const 3
                          i32.shl
                          local.get 3
                          i32.add
                          i64.load offset=16
                          local.tee 11
                          i64.const -38654705664
                          i64.ge_u
                          if  ;; label = @12
                            local.get 11
                            i32.wrap_i64
                            local.tee 5
                            i32.load
                            i32.const 1
                            i32.add
                            local.set 4
                            local.get 5
                            local.get 4
                            i32.store
                          end
                          local.get 6
                          local.get 11
                          i64.store
                          local.get 6
                          i32.const 8
                          i32.add
                          local.set 6
                          local.get 10
                          i64.const 1
                          i64.add
                          local.set 10
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 15
                      local.get 11
                      local.get 6
                      call $via_QTS_Dump_93
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      i32.const -1
                      i32.eq
                      local.tee 5
                      br_if 3 (;@6;)
                      local.get 6
                      i32.const 8
                      i32.add
                      local.set 6
                      local.get 11
                      i64.const 1
                      i64.add
                      local.set 11
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 13
                  local.get 16
                  local.get 17
                  i64.add
                  local.tee 10
                  i64.gt_s
                  local.set 3
                  local.get 13
                  local.get 10
                  local.get 3
                  select
                  local.set 11
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    local.get 11
                    i64.eq
                    local.tee 3
                    br_if 4 (;@4;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 15
                    local.get 10
                    local.get 6
                    call $via_QTS_Dump_93
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const -1
                    i32.eq
                    local.tee 3
                    br_if 2 (;@6;)
                    local.get 6
                    i32.const 8
                    i32.add
                    local.set 6
                    local.get 10
                    i64.const 1
                    i64.add
                    local.set 10
                    br 1 (;@7;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.set 10
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 0
              local.set 12
              local.get 11
              i64.const 0
              local.get 11
              i64.const 0
              i64.gt_s
              select
              local.set 11
              local.get 7
              i32.load offset=44
              local.set 5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 10
                  local.get 11
                  i64.eq
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 12
                      local.get 18
                      i64.eq
                      br_if 2 (;@7;)
                      local.get 12
                      i32.wrap_i64
                      i32.const 3
                      i32.shl
                      local.get 3
                      i32.add
                      i64.load offset=16
                      local.tee 10
                      i64.const -38654705664
                      i64.ge_u
                      if  ;; label = @10
                        local.get 10
                        i32.wrap_i64
                        local.tee 4
                        i32.load
                        i32.const 1
                        i32.add
                        local.set 9
                        local.get 4
                        local.get 9
                        i32.store
                      end
                      local.get 6
                      local.get 10
                      i64.store
                      local.get 6
                      i32.const 8
                      i32.add
                      local.set 6
                      local.get 12
                      i64.const 1
                      i64.add
                      local.set 12
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 10
                  i32.wrap_i64
                  i32.const 3
                  i32.shl
                  local.get 5
                  i32.add
                  i64.load
                  local.tee 17
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 17
                    i32.wrap_i64
                    local.tee 4
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 9
                    local.get 4
                    local.get 9
                    i32.store
                  end
                  local.get 6
                  local.get 17
                  i64.store
                  local.get 6
                  i32.const 8
                  i32.add
                  local.set 6
                  local.get 10
                  i64.const 1
                  i64.add
                  local.set 10
                  br 1 (;@6;)
                end
              end
              local.get 13
              local.get 11
              local.get 16
              i64.add
              local.tee 12
              i64.gt_s
              local.set 3
              local.get 13
              local.get 12
              local.get 3
              select
              local.set 11
              loop  ;; label = @6
                local.get 11
                local.get 12
                i64.eq
                local.tee 3
                br_if 2 (;@4;)
                local.get 5
                local.get 12
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 10
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 10
                  i32.wrap_i64
                  local.tee 3
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 3
                  local.get 4
                  i32.store
                end
                local.get 6
                local.get 10
                i64.store
                local.get 6
                i32.const 8
                i32.add
                local.set 6
                local.get 12
                i64.const 1
                i64.add
                local.set 12
                br 0 (;@6;)
              end
              unreachable
            end
          end
          local.get 3
          local.get 2
          local.get 6
          i32.eq
          global.get 1
          select
          local.tee 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 14
              i64.const 2147483648
              i64.ge_u
              local.tee 3
              if  ;; label = @6
                i64.const -42949672960
                local.get 14
                f64.convert_i64_u
                i64.reinterpret_f64
                local.tee 10
                i64.const 9221120279990763520
                i64.sub
                local.tee 12
                local.get 10
                i64.const 9218868437227405312
                i64.gt_u
                local.tee 3
                select
                local.set 14
              end
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 50
              local.get 14
              call $fn_60
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.const 12884901888
              local.get 3
              i32.const 0
              i32.lt_s
              local.tee 3
              select
              local.set 10
              i64.const 25769803776
              local.get 1
              local.get 3
              select
              local.set 12
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 5181
            i32.const 18527
            i32.const 42495
            i32.const 18385
            call $host_b
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 10
          i32.const 0
          local.set 2
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 6
          i32.ne
          if  ;; label = @4
            local.get 6
            i64.const 12884901888
            i64.store
            local.get 6
            i32.const 8
            i32.add
            local.set 6
            br 1 (;@3;)
          end
        end
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 9
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 10
        call $fn_20
        i32.const 9
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 10
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 15
        call $fn_20
        i32.const 10
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 48
        i32.add
        global.set 0
        local.get 12
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 10
    i64.store offset=24 align=4
    local.get 4
    local.get 6
    i32.store offset=32
    local.get 4
    local.get 11
    i64.store offset=36 align=4
    local.get 4
    local.get 12
    i64.store offset=44 align=4
    local.get 4
    local.get 7
    i32.store offset=52
    local.get 4
    local.get 13
    i64.store offset=56 align=4
    local.get 4
    local.get 14
    i64.store offset=64 align=4
    local.get 4
    local.get 15
    i64.store offset=72 align=4
    local.get 4
    local.get 16
    i64.store offset=80 align=4
    local.get 4
    local.get 17
    i64.store offset=88 align=4
    local.get 4
    local.get 18
    i64.store offset=96 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 104
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1041
  ;; Initial table slot: 5
  (func $fn_1041 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i64.load offset=4 align=4
      local.set 1
      local.get 7
      i64.load offset=12 align=4
      local.set 2
      local.get 7
      i32.load offset=20
      local.set 3
      local.get 7
      i32.load offset=24
      local.set 4
      local.get 7
      i32.load offset=28
      local.set 5
      local.get 7
      i32.load offset=32
      local.set 8
      local.get 7
      i32.load offset=36
      local.set 9
      local.get 7
      i32.load offset=40
      local.set 7
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 5
        local.set 9
        block  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.wrap_i64
          local.tee 8
          i32.load16_u offset=6
          i32.const 15
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=32
          local.set 6
        end
        local.get 0
        local.set 7
        local.get 3
        local.get 6
        i32.load8_u offset=4
        local.tee 0
        i32.lt_s
        if  ;; label = @3
          i32.const 0
          local.set 8
          local.get 3
          i32.const 0
          local.get 3
          i32.const 0
          i32.gt_s
          select
          local.set 11
          local.get 5
          local.get 0
          i32.const 3
          i32.shl
          i32.const 15
          i32.add
          i32.const 4080
          i32.and
          i32.sub
          local.tee 5
          global.set 0
          loop (result i32)  ;; label = @4
            local.get 8
            local.get 11
            i32.eq
            if (result i32)  ;; label = @5
              local.get 3
              local.set 4
              loop  ;; label = @6
                local.get 0
                local.get 4
                i32.ne
                if  ;; label = @7
                  local.get 4
                  i32.const 3
                  i32.shl
                  local.get 5
                  i32.add
                  i64.const 12884901888
                  i64.store
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
              end
              local.get 5
            else
              local.get 8
              i32.const 3
              i32.shl
              local.tee 12
              local.get 5
              i32.add
              local.get 4
              local.get 12
              i32.add
              i64.load
              local.tee 1
              i64.store
              local.get 8
              i32.const 1
              i32.add
              local.set 8
              br 1 (;@4;)
            end
          end
          local.set 4
        end
        local.get 6
        i32.const 8
        i32.add
        local.set 5
        local.get 6
        i32.load
        local.set 8
        local.get 6
        i32.load16_u offset=6
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 10
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 7
        local.get 2
        local.get 3
        local.get 4
        local.get 0
        local.get 5
        local.get 8
        call_indirect (type 15)
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i64.store offset=12 align=4
    local.get 6
    local.get 3
    i32.store offset=20
    local.get 6
    local.get 4
    i32.store offset=24
    local.get 6
    local.get 5
    i32.store offset=28
    local.get 6
    local.get 8
    i32.store offset=32
    local.get 6
    local.get 9
    i32.store offset=36
    local.get 6
    local.get 7
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1042
  ;; Initial table slot: 256
  (func $fn_1042 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 112
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i64.load offset=28 align=4
      local.set 11
      local.get 5
      i32.load offset=36
      local.set 7
      local.get 5
      i64.load offset=40 align=4
      local.set 12
      local.get 5
      i64.load offset=48 align=4
      local.set 13
      local.get 5
      i64.load offset=56 align=4
      local.set 14
      local.get 5
      i64.load offset=64 align=4
      local.set 15
      local.get 5
      i64.load offset=72 align=4
      local.set 16
      local.get 5
      i64.load offset=80 align=4
      local.set 17
      local.get 5
      i64.load offset=88 align=4
      local.set 18
      local.get 5
      i64.load offset=96 align=4
      local.set 19
      local.get 5
      i32.load offset=104
      local.set 9
      local.get 5
      i32.load offset=108
      local.set 10
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 7
        global.set 0
        i64.const 12884901888
        local.set 11
        local.get 7
        i32.const 32
        i32.add
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 17
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 17
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 7
            i32.const 24
            i32.add
            local.set 6
            local.get 7
            i64.load offset=32
            local.set 12
            local.get 3
            i64.load
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 1
            i64.const 0
            local.get 12
            local.get 12
            call $fn_102
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.const 1
          local.get 6
          select
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      br_table 3 (;@6;) 0 (;@9;) 1 (;@8;)
                    end
                    local.get 12
                    local.get 7
                    i64.load offset=24
                    local.tee 1
                    i64.sub
                    local.set 16
                    i32.const 0
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 7
                  i32.const 16
                  i32.add
                  local.set 6
                  local.get 12
                  local.get 7
                  i64.load offset=24
                  i64.sub
                  local.set 18
                  local.get 3
                  i64.load offset=8
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  local.get 1
                  i64.const 0
                  local.get 18
                  i64.const 0
                  call $fn_102
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  br_if 4 (;@3;)
                  local.get 7
                  i64.load offset=16
                  local.set 16
                  local.get 2
                  i32.const 2
                  i32.sub
                  local.set 2
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                local.get 2
                i64.extend_i32_u
                i64.add
                local.get 16
                i64.sub
                local.tee 1
                i64.const 9007199254740992
                i64.lt_s
                local.tee 6
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 13217
                i32.const 0
                call $fn_23
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              local.get 12
              i64.store offset=16
              local.get 3
              i64.load offset=8
              local.tee 18
              i64.const -4294967296
              i64.and
              local.tee 13
              i64.const 12884901888
              i64.ne
              local.set 2
              local.get 12
              local.set 1
            end
            global.get 1
            i32.const 2
            i32.eq
            local.get 9
            local.get 2
            global.get 1
            select
            i32.or
            if  ;; label = @5
              local.get 2
              local.get 7
              i32.const 16
              i32.add
              global.get 1
              select
              local.set 2
              global.get 1
              i32.eqz
              local.get 8
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 18
                i64.const 0
                local.get 1
                local.get 1
                call $fn_102
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              if (result i64)  ;; label = @6
                local.get 1
              else
                local.get 2
                br_if 3 (;@3;)
                local.get 7
                i64.load offset=16
              end
              local.set 1
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 7
              i64.load offset=24
              local.tee 11
              i64.sub
              local.tee 1
              i64.const 0
              i64.gt_s
              local.set 2
              local.get 1
              i64.const 0
              local.get 2
              select
              local.set 16
              i32.const 0
              local.set 2
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 16
            i64.const 2147483648
            i64.add
            local.tee 1
            i64.const 4294967295
            i64.le_u
            local.tee 6
            if (result i64)  ;; label = @5
              local.get 16
              i64.const 4294967295
              i64.and
            else
              i64.const -42949672960
              local.get 16
              f64.convert_i64_s
              i64.reinterpret_f64
              local.tee 1
              i64.const 9221120279990763520
              i64.sub
              local.get 1
              i64.const 9223372036854775807
              i64.and
              local.tee 1
              i64.const 9218868437227405312
              i64.gt_u
              local.tee 6
              select
            end
            local.set 11
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 17
            local.get 11
            call $fn_320
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            local.tee 11
            i64.const 25769803776
            i64.eq
            local.set 6
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              br_if 1 (;@4;)
              local.get 16
              local.get 7
              i64.load offset=24
              local.tee 18
              i64.add
              local.set 15
              local.get 1
              i64.const -4294967296
              i64.lt_u
              local.tee 10
              local.get 17
              local.get 7
              i32.const 12
              i32.add
              local.get 7
              i32.const 8
              i32.add
              call $fn_160
              i32.eqz
              i32.or
              local.set 6
            end
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  br_if 1 (;@6;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 6
                  i32.load16_u offset=6
                  i32.const 2
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 18
                  local.set 11
                  local.get 6
                  i32.load8_u offset=5
                  i32.const 8
                  i32.and
                  i32.eqz
                  local.tee 6
                  br_if 2 (;@5;)
                  local.get 15
                  local.get 7
                  i64.load32_u offset=8
                  local.tee 13
                  i64.lt_s
                  local.set 6
                  local.get 15
                  local.get 13
                  local.get 6
                  select
                  local.tee 13
                  local.get 11
                  i64.lt_s
                  local.set 6
                  local.get 7
                  i32.load offset=12
                  local.set 10
                  local.get 11
                  local.get 13
                  local.get 6
                  select
                  local.get 11
                  i64.sub
                  local.set 14
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 14
                    local.get 19
                    i64.eq
                    local.tee 6
                    br_if 3 (;@5;)
                    local.get 10
                    local.get 11
                    i32.wrap_i64
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load
                    local.tee 13
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 6
                    if  ;; label = @9
                      local.get 13
                      i32.wrap_i64
                      local.tee 6
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 9
                      local.get 6
                      local.get 9
                      i32.store
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 19
                    local.get 13
                    i32.const 16384
                    call $fn_240
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 0
                    i32.lt_s
                    local.tee 6
                    br_if 4 (;@4;)
                    local.get 19
                    i64.const 1
                    i64.add
                    local.set 19
                    local.get 11
                    i64.const 1
                    i64.add
                    local.set 11
                    br 1 (;@7;)
                  end
                end
              end
              local.get 11
              local.get 18
              global.get 1
              select
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              local.get 15
              local.get 11
              local.get 15
              i64.gt_s
              local.tee 6
              select
              local.set 13
            end
            loop  ;; label = @5
              local.get 6
              local.get 11
              local.get 13
              i64.ne
              global.get 1
              select
              local.tee 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                local.get 7
                i32.const 40
                i32.add
                global.get 1
                select
                local.set 6
                global.get 1
                i32.eqz
                local.get 8
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 17
                  local.get 11
                  local.get 6
                  call $via_QTS_Dump_93
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 0
                i32.lt_s
                i32.and
                br_if 2 (;@4;)
                local.get 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i64.load offset=40
                    local.set 15
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 10
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 14
                    local.get 15
                    i32.const 16384
                    call $fn_240
                    i32.const 10
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 0
                    i32.lt_s
                    local.tee 6
                    br_if 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 14
                  i64.const 1
                  i64.add
                  local.set 14
                  local.get 11
                  i64.const 1
                  i64.add
                  local.set 11
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 14
              i64.const 2147483648
              i64.ge_u
              local.tee 6
              if  ;; label = @6
                i64.const -42949672960
                local.get 14
                f64.convert_i64_u
                i64.reinterpret_f64
                local.tee 11
                i64.const 9221120279990763520
                i64.sub
                local.get 11
                i64.const 9218868437227405312
                i64.gt_u
                local.tee 6
                select
                local.set 14
              end
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 50
              local.get 14
              call $fn_60
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 0
            i32.lt_s
            i32.and
            br_if 0 (;@4;)
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.extend_i32_u
                local.tee 15
                local.get 12
                i64.add
                local.tee 11
                local.get 16
                i64.sub
                local.set 19
                local.get 15
                local.get 16
                i64.eq
                local.set 2
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  br_if 1 (;@6;)
                  local.get 15
                  local.get 18
                  i64.add
                  local.set 14
                  local.get 12
                  local.get 16
                  local.get 18
                  i64.add
                  local.tee 11
                  i64.sub
                  local.set 13
                  i32.const -1
                  i32.const 1
                  local.get 15
                  local.get 16
                  i64.gt_s
                  select
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 17
                  local.get 14
                  local.get 11
                  local.get 13
                  local.get 2
                  call $via_QTS_Dump_391
                  i32.const 12
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  local.tee 2
                  br_if 3 (;@4;)
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    local.get 19
                    i64.le_s
                    local.tee 2
                    br_if 2 (;@6;)
                    local.get 12
                    i64.const 1
                    i64.sub
                    local.set 12
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 13
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 17
                    local.get 12
                    call $via_QTS_Dump_271
                    i32.const 13
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.ge_s
                    local.tee 2
                    br_if 1 (;@7;)
                  end
                end
                global.get 1
                i32.eqz
                br_if 2 (;@4;)
              end
              local.get 11
              i64.const 0
              global.get 1
              select
              local.set 11
              loop  ;; label = @6
                local.get 2
                local.get 11
                local.get 15
                i64.ne
                global.get 1
                select
                local.tee 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    local.get 11
                    i32.wrap_i64
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load offset=16
                    local.tee 13
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 2
                    if  ;; label = @9
                      local.get 13
                      i32.wrap_i64
                      local.tee 2
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 4
                      local.get 2
                      local.get 4
                      i32.store
                    end
                    local.get 11
                    local.get 18
                    i64.add
                    local.set 12
                    local.get 11
                    i64.const 1
                    i64.add
                    local.set 11
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 14
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 17
                    local.get 12
                    local.get 13
                    call $via_QTS_Dump_155
                    i32.const 14
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.ge_s
                    local.tee 2
                    br_if 2 (;@6;)
                    br 4 (;@4;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 19
                i64.const 2147483648
                i64.add
                i64.const 4294967295
                i64.le_u
                local.tee 2
                if (result i64)  ;; label = @7
                  local.get 19
                  i64.const 4294967295
                  i64.and
                else
                  i64.const -42949672960
                  local.get 19
                  f64.convert_i64_s
                  i64.reinterpret_f64
                  local.tee 11
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 11
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  local.tee 2
                  select
                end
                local.set 14
                local.get 1
                local.set 11
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 15
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 17
                i32.const 50
                local.get 14
                call $fn_60
                i32.const 15
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 2
              i32.const 0
              i32.lt_s
              i32.and
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 17
              local.set 11
              br 3 (;@2;)
            end
          end
          local.get 11
          local.get 1
          global.get 1
          select
          local.set 11
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 16
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 17
          call $fn_20
          i32.const 16
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 17
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 11
        call $fn_20
        i32.const 17
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 48
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 11
    i64.store offset=28 align=4
    local.get 5
    local.get 7
    i32.store offset=36
    local.get 5
    local.get 12
    i64.store offset=40 align=4
    local.get 5
    local.get 13
    i64.store offset=48 align=4
    local.get 5
    local.get 14
    i64.store offset=56 align=4
    local.get 5
    local.get 15
    i64.store offset=64 align=4
    local.get 5
    local.get 16
    i64.store offset=72 align=4
    local.get 5
    local.get 17
    i64.store offset=80 align=4
    local.get 5
    local.get 18
    i64.store offset=88 align=4
    local.get 5
    local.get 19
    i64.store offset=96 align=4
    local.get 5
    local.get 9
    i32.store offset=104
    local.get 5
    local.get 10
    i32.store offset=108
    global.get 2
    global.get 2
    i32.load
    i32.const 112
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1043
  ;; Initial table slot: 255
  (func $fn_1043 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 68
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 9
      local.get 4
      i32.load offset=32
      local.set 6
      local.get 4
      i64.load offset=36 align=4
      local.set 10
      local.get 4
      i64.load offset=44 align=4
      local.set 11
      local.get 4
      i64.load offset=52 align=4
      local.set 14
      local.get 4
      i64.load offset=60 align=4
      local.set 13
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        i64.const 12884901888
        local.set 14
        local.get 3
        i64.load
        local.tee 10
        i64.const -4294967296
        i64.and
        local.tee 9
        i64.const 12884901888
        i64.eq
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 0
            local.get 10
            call $fn_49
            local.tee 5
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 10953
            i32.const 0
            call $fn_23
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 11
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          local.set 11
          local.get 2
          i32.const 16
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_39
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 13
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 13
          call $fn_57
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 2
            i64.load offset=16
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_393
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 10
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 25769803776
              local.set 14
              br 2 (;@3;)
            end
            local.get 9
            i64.const 0
            i64.gt_s
            local.set 5
          end
          block  ;; label = @4
            local.get 5
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 10
                i32.wrap_i64
                i32.load offset=36
                local.set 6
                local.get 13
                local.get 2
                i32.const 28
                i32.add
                local.get 2
                i32.const 12
                i32.add
                call $fn_160
                i32.eqz
                local.set 5
                i64.const 0
                local.set 1
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    br_if 0 (;@8;)
                    local.get 2
                    i64.load32_u offset=12
                    local.get 9
                    i64.ne
                    local.tee 5
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=28
                    local.set 8
                    loop  ;; label = @9
                      local.get 1
                      local.get 9
                      i64.eq
                      local.tee 5
                      br_if 3 (;@6;)
                      local.get 8
                      local.get 1
                      i32.wrap_i64
                      i32.const 3
                      i32.shl
                      i32.add
                      i64.load
                      local.tee 12
                      i64.const -38654705664
                      i64.ge_u
                      if  ;; label = @10
                        local.get 12
                        i32.wrap_i64
                        local.tee 5
                        i32.load
                        i32.const 1
                        i32.add
                        local.set 4
                        local.get 5
                        local.get 4
                        i32.store
                      end
                      local.get 6
                      local.get 12
                      i64.store
                      local.get 6
                      i32.const 8
                      i32.add
                      local.set 6
                      local.get 1
                      i64.const 1
                      i64.add
                      local.set 1
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    local.get 9
                    i64.eq
                    local.tee 5
                    br_if 2 (;@6;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 13
                    local.get 1
                    local.get 6
                    call $via_QTS_Dump_93
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.const -1
                    i32.ne
                    local.tee 5
                    if  ;; label = @9
                      local.get 6
                      i32.const 8
                      i32.add
                      local.set 6
                      local.get 1
                      i64.const 1
                      i64.add
                      local.set 1
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 1
                    local.get 9
                    i64.ge_s
                    br_if 4 (;@4;)
                    local.get 6
                    i64.const 12884901888
                    i64.store
                    local.get 6
                    i32.const 8
                    i32.add
                    local.set 6
                    local.get 1
                    i64.const 1
                    i64.add
                    local.set 1
                    br 0 (;@8;)
                  end
                  unreachable
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i64.const 2147483648
                i64.ge_u
                local.tee 5
                if  ;; label = @7
                  i64.const -42949672960
                  local.get 9
                  f64.convert_i64_u
                  i64.reinterpret_f64
                  local.tee 1
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 1
                  i64.const 9218868437227405312
                  i64.gt_u
                  local.tee 5
                  select
                  local.set 9
                end
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                i32.const 50
                local.get 9
                call $fn_60
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 0
              i32.lt_s
              i32.and
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              local.get 6
              local.get 3
              call $fn_664
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 11
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            i32.and
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_20
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 10
              local.set 11
              br 2 (;@3;)
            end
          end
          local.get 14
          local.get 10
          global.get 1
          select
          local.set 14
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 8
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 9
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 11
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 9
    i64.store offset=24 align=4
    local.get 4
    local.get 6
    i32.store offset=32
    local.get 4
    local.get 10
    i64.store offset=36 align=4
    local.get 4
    local.get 11
    i64.store offset=44 align=4
    local.get 4
    local.get 14
    i64.store offset=52 align=4
    local.get 4
    local.get 13
    i64.store offset=60 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1044
  ;; Initial table slot: 68
  (func $fn_1044 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=8
      local.set 2
      local.get 6
      i32.load offset=12
      local.set 5
      local.get 6
      i64.load offset=16 align=4
      local.set 3
      local.get 6
      i32.load offset=24
      local.set 7
      local.get 6
      i32.load offset=28
      local.set 8
      local.get 6
      i32.load offset=32
      local.set 9
      local.get 6
      i32.load offset=36
      local.set 12
      local.get 6
      i32.load offset=40
      local.set 11
      local.get 6
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        local.get 2
        i32.load offset=4
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                br_if 4 (;@2;)
                local.get 2
                i32.load
                local.set 9
                local.get 2
                i32.load offset=8
                local.set 5
              end
              local.get 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 8
                  call $fn_126
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 8
                  local.get 0
                  i64.load
                  i64.store offset=16
                  local.get 8
                  local.get 1
                  i64.load
                  i64.store offset=24
                  local.get 8
                  i32.const 16
                  i32.add
                  local.set 5
                  local.get 2
                  i64.load offset=16
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 9
                  local.get 3
                  i64.const 12884901888
                  i32.const 2
                  local.get 5
                  call $fn_29
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 3
                  i64.const 0
                  i64.ne
                  local.tee 7
                  local.get 3
                  i32.wrap_i64
                  i32.const 31
                  i32.shr_s
                  i32.or
                  local.get 3
                  i64.const 4294967295
                  i64.le_u
                  br_if 2 (;@5;)
                  drop
                  local.get 8
                  i32.const 8
                  i32.add
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 9
                  local.get 5
                  local.get 3
                  call $fn_105
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 8
                  f64.load offset=8
                  local.tee 13
                  f64.const 0x0p+0 (;=0;)
                  f64.gt
                  local.tee 2
                  local.get 13
                  f64.const 0x0p+0 (;=0;)
                  f64.lt
                  i32.sub
                  br 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=8
                local.tee 5
                i32.eqz
                local.set 7
              end
              local.get 7
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i64.load
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 9
                  local.get 3
                  call $fn_41
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 0
                  local.get 3
                  i32.wrap_i64
                  local.tee 5
                  i32.store offset=8
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=8
                local.set 7
              end
              local.get 12
              local.get 7
              global.get 1
              select
              local.tee 12
              i32.eqz
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 9
                  local.get 3
                  call $fn_41
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                if (result i32)  ;; label = @7
                  local.get 5
                else
                  local.get 3
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 1
                  local.get 3
                  i32.wrap_i64
                  local.tee 7
                  i32.store offset=8
                  local.get 0
                  i32.load offset=8
                end
                local.set 5
              end
              global.get 1
              if (result i32)  ;; label = @6
                local.get 5
              else
                local.get 5
                local.get 7
                call $fn_517
              end
            end
            local.set 5
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.set 11
              local.get 5
              br_if 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i64.load offset=16
            local.tee 3
            local.get 1
            i64.load offset=16
            local.tee 4
            i64.gt_s
            local.get 3
            local.get 4
            i64.lt_s
            i32.sub
            local.set 11
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.store offset=4
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 32
        i32.add
        global.set 0
        local.get 11
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i32.store offset=4
    local.get 6
    local.get 2
    i32.store offset=8
    local.get 6
    local.get 5
    i32.store offset=12
    local.get 6
    local.get 3
    i64.store offset=16 align=4
    local.get 6
    local.get 7
    i32.store offset=24
    local.get 6
    local.get 8
    i32.store offset=28
    local.get 6
    local.get 9
    i32.store offset=32
    local.get 6
    local.get 12
    i32.store offset=36
    local.get 6
    local.get 11
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i32.const 0)
  ;; Function 1045
  ;; Initial table slot: 253
  (func $fn_1045 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const -64
      i32.add
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 8
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i64.load offset=32 align=4
      local.set 9
      local.get 4
      i64.load offset=40 align=4
      local.set 11
      local.get 4
      i64.load offset=48 align=4
      local.set 10
      local.get 4
      i64.load offset=56 align=4
      local.set 13
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 3
        global.set 0
        i64.const 12884901888
        local.set 11
        i64.const 25769803776
        local.set 13
        local.get 3
        i32.const 16
        i32.add
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 10
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 3
          i64.load offset=16
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_393
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 25769803776
            local.set 11
            br 2 (;@2;)
          end
          local.get 8
          i64.const 0
          i64.gt_s
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i32.wrap_i64
              i32.load offset=36
              local.set 2
              local.get 10
              local.get 3
              i32.const 28
              i32.add
              local.get 3
              i32.const 12
              i32.add
              call $fn_160
              i32.eqz
              local.set 5
              local.get 8
              i64.const 1
              i64.sub
              local.set 1
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  br_if 0 (;@7;)
                  local.get 3
                  i64.load32_u offset=12
                  local.get 8
                  i64.ne
                  local.tee 5
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=28
                  local.set 4
                  loop  ;; label = @8
                    local.get 1
                    i64.const 0
                    i64.lt_s
                    br_if 3 (;@5;)
                    local.get 4
                    local.get 1
                    i32.wrap_i64
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load
                    local.tee 12
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 12
                      i32.wrap_i64
                      local.tee 5
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 7
                      local.get 5
                      local.get 7
                      i32.store
                    end
                    local.get 2
                    local.get 12
                    i64.store
                    local.get 2
                    i32.const 8
                    i32.add
                    local.set 2
                    local.get 1
                    i64.const 1
                    i64.sub
                    local.set 1
                    br 0 (;@8;)
                  end
                  unreachable
                end
              end
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const 0
                  i64.lt_s
                  local.tee 5
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  local.get 1
                  local.get 2
                  call $via_QTS_Dump_93
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const -1
                  i32.ne
                  local.tee 5
                  if  ;; label = @8
                    local.get 2
                    i32.const 8
                    i32.add
                    local.set 2
                    local.get 1
                    i64.const 1
                    i64.sub
                    local.set 1
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  i64.const 0
                  i64.lt_s
                  br_if 4 (;@3;)
                  local.get 2
                  i64.const 12884901888
                  i64.store
                  local.get 2
                  i32.const 8
                  i32.add
                  local.set 2
                  local.get 1
                  i64.const 1
                  i64.sub
                  local.set 1
                  br 0 (;@7;)
                end
                unreachable
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i64.const 2147483648
              i64.ge_u
              local.tee 2
              if  ;; label = @6
                i64.const -42949672960
                local.get 8
                f64.convert_i64_u
                i64.reinterpret_f64
                local.tee 1
                i64.const 9221120279990763520
                i64.sub
                local.get 1
                i64.const 9218868437227405312
                i64.gt_u
                local.tee 2
                select
                local.set 8
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              i32.const 50
              local.get 8
              call $fn_60
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 2
            i32.const 0
            i32.lt_s
            i32.and
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            local.set 13
            br 2 (;@2;)
          end
        end
        local.get 11
        local.get 9
        global.get 1
        select
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 11
        call $fn_20
        i32.const 5
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 6
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 10
        call $fn_20
        i32.const 6
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 32
        i32.add
        global.set 0
        local.get 13
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 8
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 9
    i64.store offset=32 align=4
    local.get 4
    local.get 11
    i64.store offset=40 align=4
    local.get 4
    local.get 10
    i64.store offset=48 align=4
    local.get 4
    local.get 13
    i64.store offset=56 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i64.const 0)
  ;; Function 1046
  ;; Initial table slot: 252
  (func $fn_1046 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 8
      local.get 4
      i64.load offset=32 align=4
      local.set 9
      local.get 4
      i64.load offset=40 align=4
      local.set 10
      local.get 4
      i32.load offset=48
      local.set 7
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 16
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      block  ;; label = @2
        block (result i64)  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              br_if 1 (;@4;)
              local.get 1
              local.get 2
              i32.const 28
              i32.add
              local.get 2
              i32.const 12
              i32.add
              local.tee 5
              call $fn_160
              local.set 3
              local.get 2
              i64.load offset=16
              local.set 9
              block  ;; label = @6
                local.get 3
                i32.eqz
                local.tee 3
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=12
                local.tee 3
                i64.extend_i32_u
                local.tee 10
                local.get 9
                i64.ne
                local.tee 5
                br_if 0 (;@6;)
                local.get 3
                i32.const 2
                i32.lt_u
                br_if 4 (;@2;)
                i32.const 0
                local.set 0
                local.get 2
                i32.load offset=28
                local.set 7
                loop  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.tee 3
                  local.get 0
                  i32.le_u
                  br_if 5 (;@2;)
                  local.get 7
                  local.get 0
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 5
                  i64.load
                  local.set 8
                  local.get 5
                  local.get 7
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 5
                  i64.load
                  i64.store
                  local.get 5
                  local.get 8
                  i64.store
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  br 0 (;@7;)
                end
                unreachable
              end
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i64.const 1
                i64.sub
                local.tee 9
                local.get 8
                i64.le_s
                br_if 4 (;@2;)
                local.get 2
                i32.const 40
                i32.add
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 8
                local.get 3
                call $via_QTS_Dump_93
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              local.get 5
              local.get 3
              i32.const 0
              i32.lt_s
              global.get 1
              select
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    br_if 1 (;@7;)
                    local.get 2
                    i32.const 32
                    i32.add
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 9
                    local.get 5
                    call $via_QTS_Dump_93
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 0
                    i32.lt_s
                    local.tee 5
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i64.load offset=32
                          local.set 10
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 4
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          local.get 8
                          local.get 10
                          call $via_QTS_Dump_155
                          i32.const 4
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 5
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i32.const 0
                          i32.lt_s
                          local.tee 5
                          br_if 4 (;@7;)
                          local.get 3
                          i32.eqz
                          local.tee 3
                          br_if 3 (;@8;)
                          br 2 (;@9;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.eqz
                        local.tee 3
                        br_if 4 (;@6;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 5
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 8
                        call $via_QTS_Dump_271
                        i32.const 5
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.lt_s
                        local.tee 3
                        br_if 3 (;@7;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i64.load offset=40
                      local.set 10
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      local.get 9
                      local.get 10
                      call $via_QTS_Dump_155
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 0
                      i32.lt_s
                      local.tee 3
                      br_if 5 (;@4;)
                      local.get 2
                      i64.const 12884901888
                      i64.store offset=40
                      br 3 (;@6;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 9
                    call $via_QTS_Dump_271
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 0
                    i32.ge_s
                    local.tee 3
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i64.load offset=40
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                i64.const 1
                i64.add
                local.set 8
                br 1 (;@5;)
              end
            end
          end
          local.get 8
          i64.const 12884901888
          global.get 1
          select
        end
        local.set 8
        global.get 1
        i32.eqz
        local.get 6
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_20
          i32.const 8
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 9
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 48
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 8
    i64.store offset=24 align=4
    local.get 4
    local.get 9
    i64.store offset=32 align=4
    local.get 4
    local.get 10
    i64.store offset=40 align=4
    local.get 4
    local.get 7
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1047
  ;; Initial table slot: 249
  (func $fn_1047 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i64.load offset=16 align=4
      local.set 4
      local.get 3
      i64.load offset=24 align=4
      local.set 5
      local.get 3
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      local.get 4
      i64.const 25769803776
      global.get 1
      select
      local.set 4
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 5
        i64.const 25769803776
        i64.ne
        local.set 2
      end
      local.get 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 95
          local.get 1
          i32.const 0
          call $fn_25
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          local.set 5
          local.get 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            local.get 0
            local.get 4
            call $fn_49
            i32.eqz
            local.set 2
          end
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_20
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 0
              local.get 0
              call $fn_666
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 1
            i32.const 0
            i32.const 0
            call $fn_62
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
        end
        local.get 4
        local.get 5
        global.get 1
        select
        local.set 4
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i64.store offset=16 align=4
    local.get 3
    local.get 5
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1048
  ;; Initial table slot: 248
  (func $fn_1048 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 80
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 7
      local.get 5
      i64.load offset=28 align=4
      local.set 11
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
      i64.load offset=40 align=4
      local.set 12
      local.get 5
      i64.load offset=48 align=4
      local.set 14
      local.get 5
      i32.load offset=56
      local.set 9
      local.get 5
      i64.load offset=60 align=4
      local.set 15
      local.get 5
      i64.load offset=68 align=4
      local.set 16
      local.get 5
      i32.load offset=76
      local.set 10
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 14
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        local.get 14
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            i32.const 44
            local.set 8
            local.get 4
            local.get 2
            i32.const 0
            i32.le_s
            i32.or
            i32.eqz
            local.set 2
          end
          block  ;; label = @4
            local.get 2
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 12
                i32.const 0
                local.set 2
                local.get 3
                i64.load
                local.tee 1
                i64.const -4294967296
                i64.and
                local.tee 11
                i64.const 12884901888
                i64.eq
                local.tee 3
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_41
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 12
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                i64.const -4294967296
                i64.and
                local.tee 1
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                i32.const -1
                local.set 8
                local.get 12
                i32.wrap_i64
                local.tee 2
                i32.load offset=4
                i32.const 1
                i32.ne
                local.tee 3
                br_if 2 (;@4;)
                local.get 2
                i32.load8_u offset=16
                local.set 8
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 12
              i32.const 0
              local.set 2
            end
          end
          local.get 3
          local.get 7
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 0
            call $fn_68
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i64.load
            local.tee 11
            i64.const 0
            i64.gt_s
            local.set 3
            local.get 11
            i64.const 0
            local.get 3
            select
            local.set 16
            i64.const 0
            local.set 1
          end
          block  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.get 1
              local.get 16
              i64.ne
              global.get 1
              select
              local.tee 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 1
                i64.eqz
                global.get 1
                select
                local.set 3
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    br_if 1 (;@7;)
                    local.get 8
                    i32.const 0
                    i32.ge_s
                    local.set 3
                  end
                  local.get 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    local.get 7
                    i32.const 8
                    i32.add
                    global.get 1
                    select
                    local.set 3
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 4
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      local.get 8
                      call $fn_54
                      i32.const 4
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=4
                    i32.const 2147483647
                    i32.and
                    local.set 9
                    local.get 7
                    i32.const 8
                    i32.add
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    local.get 2
                    i32.const 0
                    local.get 9
                    call $fn_77
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                end
                local.get 3
                local.get 1
                i32.wrap_i64
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 6
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 14
                  local.get 3
                  call $fn_164
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 11
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i64.const -4294967296
                  i64.and
                  local.tee 15
                  i64.const 8589934592
                  i64.eq
                  local.get 15
                  i64.const 12884901888
                  i64.eq
                  local.tee 9
                  i32.or
                  i32.eqz
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 15
                    i64.const 25769803776
                    i64.eq
                    local.tee 3
                    br_if 4 (;@4;)
                    local.get 7
                    i32.const 8
                    i32.add
                    local.set 3
                  end
                  local.get 10
                  local.get 4
                  global.get 1
                  select
                  local.tee 10
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 11
                      call $fn_667
                      i32.const 7
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 11
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    local.get 11
                    call $via_QTS_Dump_174
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.const 1
                  local.get 3
                  select
                  i32.eqz
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const 1
                  i64.add
                  local.set 1
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              call $fn_20
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 14
              call $fn_20
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 0
            local.get 7
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 0
            global.get 1
            i32.eqz
            local.get 6
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_61
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.load offset=8
            i32.load offset=16
            local.tee 2
            i32.const 16
            i32.add
            local.set 3
            local.get 7
            i32.load offset=12
            local.set 4
            local.get 2
            i32.load offset=4
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 4
            local.get 2
            call_indirect (type 0)
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 12
            call $fn_20
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 32
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 7
    i32.store offset=24
    local.get 5
    local.get 11
    i64.store offset=28 align=4
    local.get 5
    local.get 8
    i32.store offset=36
    local.get 5
    local.get 12
    i64.store offset=40 align=4
    local.get 5
    local.get 14
    i64.store offset=48 align=4
    local.get 5
    local.get 9
    i32.store offset=56
    local.get 5
    local.get 15
    i64.store offset=60 align=4
    local.get 5
    local.get 16
    i64.store offset=68 align=4
    local.get 5
    local.get 10
    i32.store offset=76
    global.get 2
    global.get 2
    i32.load
    i32.const 80
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1049
  ;; Initial table slot: 246
  (func $fn_1049 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 6
      local.get 4
      i64.load offset=36 align=4
      local.set 9
      local.get 4
      i64.load offset=44 align=4
      local.set 10
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
        local.get 5
        i32.const 16
        i32.add
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 9
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 9
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      block (result i64)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                br_if 1 (;@5;)
                local.get 5
                i64.load offset=16
                local.tee 8
                i64.const 0
                i64.le_s
                br_if 2 (;@4;)
                local.get 5
                local.get 8
                i64.const 1
                i64.sub
                local.tee 1
                i64.store offset=8
                local.get 2
                i32.const 2
                i32.ge_s
                local.set 2
              end
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i64.load offset=8
                  local.set 10
                  local.get 5
                  i32.const 8
                  i32.add
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 10
                  i64.const -1
                  local.get 1
                  local.get 8
                  call $fn_102
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                if (result i64)  ;; label = @7
                  local.get 1
                else
                  local.get 2
                  br_if 2 (;@5;)
                  local.get 5
                  i64.load offset=8
                end
                local.set 1
              end
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const 0
                  i64.lt_s
                  br_if 3 (;@4;)
                  local.get 5
                  i32.const 24
                  i32.add
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 9
                  local.get 1
                  local.get 2
                  call $via_QTS_Dump_93
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 0
                i32.lt_s
                i32.and
                br_if 1 (;@5;)
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i64.load
                    local.tee 8
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 2
                    if  ;; label = @9
                      local.get 8
                      i32.wrap_i64
                      local.tee 2
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 6
                      local.get 2
                      local.get 6
                      i32.store
                    end
                    local.get 5
                    i64.load offset=24
                    local.set 10
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 8
                    local.get 10
                    i32.const 0
                    call $fn_163
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const 1
                  i64.sub
                  local.set 1
                  br 1 (;@6;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_20
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            i64.const 25769803776
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
            drop
          end
          local.get 1
          i64.const -1
          global.get 1
          select
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_20
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        if (result i64)  ;; label = @3
          local.get 8
        else
          local.get 1
          i64.const 4294967295
          i64.and
          local.get 1
          i64.const 2147483647
          i64.le_s
          br_if 1 (;@2;)
          drop
          i64.const -42949672960
          local.get 1
          f64.convert_i64_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9221120279990763520
          i64.sub
          local.get 1
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
      end
      local.set 8
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 32
        i32.add
        global.set 0
        local.get 8
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 8
    i64.store offset=24 align=4
    local.get 4
    local.get 6
    i32.store offset=32
    local.get 4
    local.get 9
    i64.store offset=36 align=4
    local.get 4
    local.get 10
    i64.store offset=44 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1050
  ;; Initial table slot: 245
  (func $fn_1050 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 76
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 8
      local.get 4
      i64.load offset=36 align=4
      local.set 9
      local.get 4
      i64.load offset=44 align=4
      local.set 11
      local.get 4
      i64.load offset=52 align=4
      local.set 10
      local.get 4
      i64.load offset=60 align=4
      local.set 12
      local.get 4
      i64.load offset=68 align=4
      local.set 13
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 16
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 10
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      block (result i64)  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            i64.const -1
            local.set 11
            local.get 6
            i64.load offset=16
            local.tee 8
            i64.const 0
            i64.le_s
            local.set 5
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              br_if 1 (;@4;)
              local.get 6
              i64.const 0
              i64.store offset=8
              local.get 2
              i32.const 2
              i32.ge_s
              local.set 2
              i64.const 0
              local.set 1
            end
            local.get 2
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.const 8
                i32.add
                local.set 2
                local.get 3
                i64.load offset=8
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 1
                i64.const 0
                local.get 8
                local.get 8
                call $fn_102
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              if (result i64)  ;; label = @6
                local.get 1
              else
                local.get 2
                br_if 3 (;@3;)
                local.get 6
                i64.load offset=8
              end
              local.set 1
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 10
              local.get 6
              i32.const 4
              i32.add
              local.get 6
              call $fn_160
              i32.eqz
              local.set 2
            end
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  br_if 1 (;@6;)
                  local.get 6
                  i64.load32_u
                  local.tee 9
                  local.get 1
                  i64.lt_s
                  local.set 2
                  local.get 1
                  local.get 9
                  local.get 2
                  select
                  local.set 9
                  local.get 6
                  i32.load offset=4
                  local.set 2
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    local.get 9
                    i64.eq
                    if  ;; label = @9
                      local.get 9
                      local.set 1
                      br 3 (;@6;)
                    end
                    local.get 3
                    i64.load
                    local.tee 12
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 12
                      i32.wrap_i64
                      local.tee 5
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 4
                      local.get 5
                      local.get 4
                      i32.store
                    end
                    local.get 1
                    i32.wrap_i64
                    i32.const 3
                    i32.shl
                    local.get 2
                    i32.add
                    i64.load
                    local.tee 13
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 5
                    if  ;; label = @9
                      local.get 13
                      i32.wrap_i64
                      local.tee 5
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 4
                      local.get 5
                      local.get 4
                      i32.store
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 12
                    local.get 13
                    i32.const 0
                    call $fn_163
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    br_if 3 (;@5;)
                    local.get 1
                    i64.const 1
                    i64.add
                    local.set 1
                    br 1 (;@7;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 8
                local.get 1
                local.get 8
                i64.gt_s
                local.tee 2
                select
                local.set 8
              end
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 8
                  i64.eq
                  br_if 3 (;@4;)
                  local.get 6
                  i32.const 24
                  i32.add
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  local.get 1
                  local.get 2
                  call $via_QTS_Dump_93
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 2
                i32.const 0
                i32.lt_s
                i32.and
                br_if 3 (;@3;)
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i64.load
                    local.tee 9
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 2
                    if  ;; label = @9
                      local.get 9
                      i32.wrap_i64
                      local.tee 2
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 5
                      local.get 2
                      local.get 5
                      i32.store
                    end
                    local.get 6
                    i64.load offset=24
                    local.set 12
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 9
                    local.get 12
                    i32.const 0
                    call $fn_163
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const 1
                  i64.add
                  local.set 1
                  br 1 (;@6;)
                end
              end
            end
            local.get 11
            local.get 1
            global.get 1
            select
            local.set 11
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 11
            i64.const 4294967295
            i64.and
            local.get 11
            i64.const 2147483648
            i64.add
            i64.const 4294967295
            i64.le_u
            br_if 2 (;@2;)
            drop
            i64.const -42949672960
            local.get 11
            f64.convert_i64_s
            i64.reinterpret_f64
            local.tee 1
            i64.const 9221120279990763520
            i64.sub
            local.get 1
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            select
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $fn_20
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
      end
      local.set 1
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 32
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 8
    i64.store offset=28 align=4
    local.get 4
    local.get 9
    i64.store offset=36 align=4
    local.get 4
    local.get 11
    i64.store offset=44 align=4
    local.get 4
    local.get 10
    i64.store offset=52 align=4
    local.get 4
    local.get 12
    i64.store offset=60 align=4
    local.get 4
    local.get 13
    i64.store offset=68 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1051
  ;; Initial table slot: 244
  (func $fn_1051 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 108
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i64.load offset=24 align=4
      local.set 10
      local.get 5
      i64.load offset=32 align=4
      local.set 11
      local.get 5
      i32.load offset=40
      local.set 7
      local.get 5
      i64.load offset=44 align=4
      local.set 12
      local.get 5
      i64.load offset=52 align=4
      local.set 13
      local.get 5
      i32.load offset=60
      local.set 8
      local.get 5
      i64.load offset=64 align=4
      local.set 14
      local.get 5
      i64.load offset=72 align=4
      local.set 15
      local.get 5
      i64.load offset=80 align=4
      local.set 17
      local.get 5
      i64.load offset=88 align=4
      local.set 18
      local.get 5
      i32.load offset=96
      local.set 9
      local.get 5
      i64.load offset=100 align=4
      local.set 19
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i32.const 8
        i32.add
        local.set 8
        i64.const 12884901888
        local.set 11
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        local.get 12
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            if  ;; label = @5
              i64.const 12884901888
              local.set 10
              br 2 (;@3;)
            end
            local.get 3
            i64.load
            local.set 17
            i64.const 12884901888
            local.set 10
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 17
            call $fn_80
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            i64.const 12884901888
            local.set 15
            local.get 2
            i32.const 2
            i32.ge_s
            if  ;; label = @5
              local.get 3
              i64.load offset=8
              local.set 15
            end
            local.get 7
            i64.load offset=8
            local.tee 10
            i64.const 1
            i64.sub
            i64.const 0
            local.get 4
            i32.const -2
            i32.and
            i32.const 2
            i32.eq
            local.tee 2
            select
            local.set 13
            i64.const -1
            i64.const 1
            local.get 2
            select
            local.set 19
            i64.const -1
            local.get 10
            local.get 2
            select
            local.set 18
          end
          loop  ;; label = @4
            local.get 2
            local.get 13
            local.get 18
            i64.ne
            global.get 1
            select
            local.tee 2
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 13
                i64.const 2147483648
                i64.add
                i64.const 4294967295
                i64.le_u
                if (result i64)  ;; label = @7
                  local.get 13
                  i64.const 4294967295
                  i64.and
                else
                  i64.const -42949672960
                  local.get 13
                  f64.convert_i64_s
                  i64.reinterpret_f64
                  local.tee 10
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 10
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  select
                end
                local.tee 10
                i64.const -4294967296
                i64.and
                local.tee 14
                i64.const 25769803776
                i64.eq
                local.tee 2
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                local.get 10
                call $fn_81
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 11
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 11
                i64.const -4294967296
                i64.and
                local.tee 14
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 7
                local.get 1
                i64.store offset=32
                local.get 7
                local.get 10
                i64.store offset=24
                local.get 7
                local.get 11
                i64.store offset=16
                local.get 7
                i32.const 16
                i32.add
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 17
                local.get 15
                i32.const 3
                local.get 2
                call $fn_29
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 14
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 14
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                local.tee 2
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 14
                call $fn_46
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              local.get 9
              local.get 2
              global.get 1
              select
              local.tee 9
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get 4
                i32.const 1
                i32.sub
                global.get 1
                select
                local.set 2
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      br_table 0 (;@9;) 2 (;@7;) 0 (;@9;) 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 11
                    call $fn_20
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 12
                    call $fn_20
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_20
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 12
                  call $fn_20
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.set 10
                  br 5 (;@2;)
                end
              end
              local.get 9
              i32.eqz
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 6
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  call $fn_20
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_20
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 13
                  local.get 19
                  i64.add
                  local.set 13
                  br 3 (;@4;)
                end
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 12
            call $fn_20
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 12884901888
            i64.const 4294967295
            local.get 4
            i32.const 1
            i32.sub
            i32.const -3
            i32.and
            select
            local.set 10
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $fn_20
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 15
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 10
        i64.const 25769803776
        global.get 1
        select
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 48
        i32.add
        global.set 0
        local.get 10
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 10
    i64.store offset=24 align=4
    local.get 5
    local.get 11
    i64.store offset=32 align=4
    local.get 5
    local.get 7
    i32.store offset=40
    local.get 5
    local.get 12
    i64.store offset=44 align=4
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    local.get 5
    local.get 8
    i32.store offset=60
    local.get 5
    local.get 14
    i64.store offset=64 align=4
    local.get 5
    local.get 15
    i64.store offset=72 align=4
    local.get 5
    local.get 17
    i64.store offset=80 align=4
    local.get 5
    local.get 18
    i64.store offset=88 align=4
    local.get 5
    local.get 9
    i32.store offset=96
    local.get 5
    local.get 19
    i64.store offset=100 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 108
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1052
  ;; Initial table slot: 243
  (func $fn_1052 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 6
      local.get 4
      i64.load offset=36 align=4
      local.set 9
      local.get 4
      i64.load offset=44 align=4
      local.set 10
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 24
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 9
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 9
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 6
            i64.const 0
            i64.store offset=16
            local.get 2
            i32.const 1
            i32.le_s
            local.set 5
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              if  ;; label = @6
                local.get 6
                i64.load offset=24
                local.set 8
                br 2 (;@4;)
              end
              local.get 6
              i64.load offset=24
              local.set 8
              local.get 3
              i64.load offset=8
              local.tee 1
              i64.const -4294967296
              i64.and
              local.tee 10
              i64.const 12884901888
              i64.ne
              local.set 5
            end
            local.get 5
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 5
              local.get 6
              i32.const 16
              i32.add
              global.get 1
              select
              local.set 5
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 5
                local.get 1
                i64.const 0
                local.get 8
                local.get 8
                call $fn_102
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.const 1
              local.get 5
              select
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 8
              i64.store offset=8
              local.get 2
              i32.const 2
              i32.eq
              local.tee 2
              br_if 1 (;@4;)
              local.get 3
              i64.load offset=16
              local.tee 1
              i64.const -4294967296
              i64.and
              local.tee 10
              i64.const 12884901888
              i64.eq
              local.tee 2
              br_if 1 (;@4;)
              local.get 6
              i32.const 8
              i32.add
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 1
              i64.const 0
              local.get 8
              local.get 8
              call $fn_102
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 2 (;@3;)
              local.get 6
              i64.load offset=8
              local.set 8
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.get 6
            i64.load offset=16
            local.tee 1
            i64.lt_s
            local.set 2
            local.get 1
            local.get 8
            local.get 2
            select
            local.set 10
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 10
              i64.eq
              br_if 3 (;@2;)
              local.get 3
              i64.load
              local.tee 8
              i64.const -38654705664
              i64.ge_u
              local.tee 2
              if  ;; label = @6
                local.get 8
                i32.wrap_i64
                local.tee 2
                i32.load
                i32.const 1
                i32.add
                local.set 5
                local.get 2
                local.get 5
                i32.store
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              local.get 1
              local.get 8
              call $via_QTS_Dump_155
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.const 1
              i64.add
              local.set 1
              local.get 2
              i32.const 0
              i32.ge_s
              local.tee 2
              br_if 1 (;@4;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          call $fn_20
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 9
        i64.const 25769803776
        global.get 1
        select
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 32
        i32.add
        global.set 0
        local.get 9
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 8
    i64.store offset=24 align=4
    local.get 4
    local.get 6
    i32.store offset=32
    local.get 4
    local.get 9
    i64.store offset=36 align=4
    local.get 4
    local.get 10
    i64.store offset=44 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1053
  ;; Initial table slot: 242
  (func $fn_1053 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 108
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i64.load offset=28 align=4
      local.set 10
      local.get 5
      i64.load offset=36 align=4
      local.set 11
      local.get 5
      i32.load offset=44
      local.set 7
      local.get 5
      i64.load offset=48 align=4
      local.set 12
      local.get 5
      i64.load offset=56 align=4
      local.set 13
      local.get 5
      i64.load offset=64 align=4
      local.set 14
      local.get 5
      i64.load offset=72 align=4
      local.set 16
      local.get 5
      i32.load offset=80
      local.set 9
      local.get 5
      i64.load offset=84 align=4
      local.set 17
      local.get 5
      i64.load offset=92 align=4
      local.set 19
      local.get 5
      i64.load offset=100 align=4
      local.set 18
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 6
        global.set 0
        local.get 6
        i64.const 12884901888
        i64.store offset=48
        local.get 4
        i32.const 8
        i32.and
        local.set 9
        i64.const 12884901888
        local.set 13
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.const -38654705664
                i64.ge_u
                local.tee 7
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  local.tee 7
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 5
                  local.get 7
                  local.get 5
                  i32.store
                end
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_273
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 7
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                local.get 7
                i64.extend_i32_s
                local.tee 10
                i64.store offset=8
                local.get 7
                i32.const 0
                i32.ge_s
                local.tee 7
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
            end
            local.get 7
            local.get 6
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 7
            global.get 1
            i32.eqz
            local.get 8
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_39
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 7
              local.get 1
              call $fn_57
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 7
            end
            global.get 1
            i32.const 1
            local.get 7
            select
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.load
            local.set 17
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 17
            call $fn_80
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.le_s
            local.set 2
          end
          block  ;; label = @4
            local.get 2
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i64.load offset=8
                local.tee 14
                i64.const 0
                i64.gt_s
                local.set 2
                local.get 14
                i64.const 0
                local.get 2
                select
                local.set 11
                local.get 4
                i32.const 1
                i32.and
                local.set 4
              end
              loop  ;; label = @6
                local.get 2
                local.get 11
                local.get 12
                i64.eq
                global.get 1
                select
                local.tee 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 3930
                    i32.const 0
                    call $fn_23
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 14
                  local.get 12
                  i64.const -1
                  i64.xor
                  i64.add
                  local.get 12
                  local.get 4
                  select
                  local.set 10
                  local.get 12
                  i64.const 1
                  i64.add
                  local.set 12
                end
                local.get 9
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 10
                    call $via_QTS_Dump_115
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 10
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    local.get 10
                    i64.store offset=48
                    local.get 10
                    i64.const -4294967296
                    i64.and
                    local.tee 11
                    i64.const 25769803776
                    i64.eq
                    local.tee 2
                    br_if 5 (;@3;)
                    br 4 (;@4;)
                  end
                end
                local.get 2
                local.get 6
                i32.const 48
                i32.add
                global.get 1
                select
                local.set 2
                global.get 1
                i32.eqz
                local.get 8
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 10
                  local.get 2
                  call $via_QTS_Dump_93
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  local.tee 3
                  br_if 4 (;@3;)
                  local.get 2
                  i32.eqz
                  local.tee 2
                  br_if 1 (;@6;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i64.load offset=48
                local.set 10
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.load offset=8
              local.tee 10
              i64.const -38654705664
              i64.ge_u
              local.tee 2
              if  ;; label = @6
                local.get 10
                i32.wrap_i64
                local.tee 2
                i32.load
                i32.const 1
                i32.add
                local.set 3
                local.get 2
                local.get 3
                i32.store
              end
              local.get 6
              i64.load offset=8
              local.set 14
              local.get 4
              i32.const 1
              i32.and
              local.set 4
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 12
            local.get 14
            local.get 12
            local.get 14
            i64.gt_s
            local.tee 2
            select
            local.set 19
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 12
              local.get 19
              i64.eq
              local.tee 2
              br_if 3 (;@2;)
              local.get 14
              local.get 12
              i64.const -1
              i64.xor
              i64.add
              local.get 12
              local.get 4
              select
              local.set 11
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      local.get 11
                      call $via_QTS_Dump_115
                      i32.const 7
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 13
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      local.get 13
                      i64.store offset=56
                      local.get 13
                      i64.const -4294967296
                      i64.and
                      local.tee 16
                      i64.const 25769803776
                      i64.ne
                      local.tee 2
                      br_if 2 (;@7;)
                      br 4 (;@5;)
                    end
                  end
                  local.get 2
                  local.get 6
                  i32.const 56
                  i32.add
                  global.get 1
                  select
                  local.set 2
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 11
                    local.get 2
                    call $via_QTS_Dump_93
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 6
                      i64.load offset=56
                      local.set 13
                      br 4 (;@5;)
                    end
                    local.get 2
                    i32.eqz
                    local.tee 2
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i64.const 2147483648
                  i64.add
                  i64.const 4294967295
                  i64.le_u
                  if (result i64)  ;; label = @8
                    local.get 11
                    i64.const 4294967295
                    i64.and
                  else
                    i64.const -42949672960
                    local.get 11
                    f64.convert_i64_s
                    i64.reinterpret_f64
                    local.tee 13
                    i64.const 9221120279990763520
                    i64.sub
                    local.get 13
                    i64.const 9223372036854775807
                    i64.and
                    i64.const 9218868437227405312
                    i64.gt_u
                    select
                  end
                  local.set 16
                  local.get 6
                  i64.load offset=56
                  local.set 11
                  local.get 16
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  if  ;; label = @8
                    local.get 11
                    local.set 13
                    br 3 (;@5;)
                  end
                  local.get 6
                  local.get 1
                  i64.store offset=40
                  local.get 6
                  local.get 16
                  i64.store offset=32
                  local.get 6
                  local.get 11
                  i64.store offset=24
                  local.get 6
                  local.get 10
                  i64.store offset=16
                  i64.const 12884901888
                  local.set 13
                  local.get 6
                  i32.const 16
                  i32.add
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 17
                  i64.const 12884901888
                  i32.const 4
                  local.get 2
                  call $fn_29
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 18
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 16
                  call $fn_20
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  call $fn_20
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.const 12884901888
                  i64.store offset=56
                  local.get 18
                  i64.const -4294967296
                  i64.and
                  local.tee 11
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  call $fn_20
                  i32.const 12
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                local.get 10
                local.get 18
                global.get 1
                select
                local.set 10
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 12
                i64.const 1
                i64.add
                local.set 12
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 10
            i64.store offset=48
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i64.load offset=48
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $fn_20
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 10
        i64.const 25769803776
        global.get 1
        select
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.const 15
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 15
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const -64
        i32.sub
        global.set 0
        local.get 10
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 10
    i64.store offset=28 align=4
    local.get 5
    local.get 11
    i64.store offset=36 align=4
    local.get 5
    local.get 7
    i32.store offset=44
    local.get 5
    local.get 12
    i64.store offset=48 align=4
    local.get 5
    local.get 13
    i64.store offset=56 align=4
    local.get 5
    local.get 14
    i64.store offset=64 align=4
    local.get 5
    local.get 16
    i64.store offset=72 align=4
    local.get 5
    local.get 9
    i32.store offset=80
    local.get 5
    local.get 17
    i64.store offset=84 align=4
    local.get 5
    local.get 19
    i64.store offset=92 align=4
    local.get 5
    local.get 18
    i64.store offset=100 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 108
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1054
  ;; Initial table slot: 241
  (func $fn_1054 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 116
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i64.load offset=24 align=4
      local.set 10
      local.get 5
      i32.load offset=32
      local.set 7
      local.get 5
      i64.load offset=36 align=4
      local.set 11
      local.get 5
      i64.load offset=44 align=4
      local.set 12
      local.get 5
      i64.load offset=52 align=4
      local.set 13
      local.get 5
      i32.load offset=60
      local.set 8
      local.get 5
      i64.load offset=64 align=4
      local.set 15
      local.get 5
      i64.load offset=72 align=4
      local.set 16
      local.get 5
      i64.load offset=80 align=4
      local.set 17
      local.get 5
      i64.load offset=88 align=4
      local.set 18
      local.get 5
      i32.load offset=96
      local.set 9
      local.get 5
      i64.load offset=100 align=4
      local.set 19
      local.get 5
      i64.load offset=108 align=4
      local.set 20
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i64.const 12884901888
        i64.store offset=40
        local.get 4
        i32.const 8
        i32.and
        local.set 9
        i64.const 12884901888
        local.set 12
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const -38654705664
                  i64.ge_u
                  local.tee 8
                  if  ;; label = @8
                    local.get 1
                    i32.wrap_i64
                    local.tee 8
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 5
                    local.get 8
                    local.get 5
                    i32.store
                  end
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_273
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 8
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.get 8
                  i64.extend_i32_s
                  local.tee 10
                  i64.store offset=8
                  local.get 8
                  i32.const 0
                  i32.ge_s
                  br_if 2 (;@5;)
                  i64.const 25769803776
                  local.set 11
                  br 4 (;@3;)
                end
              end
              local.get 8
              local.get 7
              i32.const 8
              i32.add
              global.get 1
              select
              local.set 8
              global.get 1
              i32.eqz
              local.get 6
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_39
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
                local.get 1
                call $fn_57
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 8
              end
              global.get 1
              i32.const 1
              local.get 8
              select
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.load
              local.set 19
              i64.const 12884901888
              local.set 17
              local.get 2
              i32.const 2
              i32.ge_s
              local.tee 2
              if  ;; label = @6
                local.get 3
                i64.load offset=8
                local.set 17
              end
              i64.const 25769803776
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 19
              call $fn_80
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.const 1
            local.get 2
            select
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            br_table 6 (;@6;) 0 (;@12;) 7 (;@5;) 1 (;@11;) 3 (;@9;) 7 (;@5;) 7 (;@5;) 7 (;@5;) 6 (;@6;) 0 (;@12;) 7 (;@5;) 4 (;@8;) 5 (;@7;) 7 (;@5;)
                          end
                          i64.const 4294967296
                          local.set 12
                          br 6 (;@5;)
                        end
                        block (result i64)  ;; label = @11
                          local.get 7
                          i64.load offset=8
                          local.tee 11
                          i64.const 2147483648
                          i64.add
                          i64.const 4294967295
                          i64.le_u
                          local.tee 2
                          if  ;; label = @12
                            local.get 11
                            i64.const 4294967295
                            i64.and
                            br 1 (;@11;)
                          end
                          i64.const -42949672960
                          local.get 11
                          f64.convert_i64_s
                          i64.reinterpret_f64
                          local.tee 11
                          i64.const 9221120279990763520
                          i64.sub
                          local.get 11
                          i64.const 9223372036854775807
                          i64.and
                          i64.const 9218868437227405312
                          i64.gt_u
                          local.tee 2
                          select
                        end
                        local.set 10
                        i64.const 25769803776
                        local.set 11
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 4
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 10
                        call $fn_320
                        i32.const 4
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 12
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 12
                        i64.const -4294967296
                        i64.and
                        local.tee 10
                        i64.const 25769803776
                        i64.ne
                        local.tee 2
                        br_if 5 (;@5;)
                        br 7 (;@3;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i64.const 0
                      call $fn_320
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 12
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 12
                      i64.const -4294967296
                      i64.and
                      local.tee 10
                      i64.const 25769803776
                      i64.ne
                      local.tee 2
                      br_if 4 (;@5;)
                      br 6 (;@3;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    local.get 1
                    i64.store offset=16
                    local.get 7
                    local.get 7
                    i64.load32_u offset=8
                    local.tee 10
                    i64.store offset=24
                    local.get 7
                    i32.const 16
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 2
                    local.get 2
                    call $fn_392
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 12
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    i64.const -4294967296
                    i64.and
                    local.tee 10
                    i64.const 25769803776
                    i64.ne
                    local.tee 2
                    br_if 3 (;@5;)
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_67
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 12
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i64.const 25769803776
                  i64.ne
                  local.tee 2
                  br_if 2 (;@5;)
                  i64.const 25769803776
                  local.set 12
                  br 4 (;@3;)
                end
              end
              local.get 12
              i64.const 4294967297
              global.get 1
              select
              local.set 12
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i64.load offset=8
              local.tee 11
              i64.const 0
              i64.gt_s
              local.set 2
              local.get 11
              i64.const 0
              local.get 2
              select
              local.set 20
              i64.const 0
              local.set 10
            end
            loop  ;; label = @5
              local.get 2
              local.get 10
              local.get 20
              i64.ne
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 8
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 10
                        call $via_QTS_Dump_115
                        i32.const 8
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 13
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        local.get 13
                        i64.store offset=40
                        i64.const 25769803776
                        local.set 11
                        local.get 13
                        i64.const -4294967296
                        i64.and
                        local.tee 13
                        i64.const 25769803776
                        i64.ne
                        local.tee 2
                        br_if 2 (;@8;)
                        br 7 (;@3;)
                      end
                    end
                    local.get 2
                    local.get 7
                    i32.const 40
                    i32.add
                    global.get 1
                    select
                    local.set 2
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 9
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      local.get 10
                      local.get 2
                      call $via_QTS_Dump_93
                      i32.const 9
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 0
                      i32.lt_s
                      br_if 5 (;@4;)
                      local.get 2
                      i32.eqz
                      local.tee 2
                      br_if 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    local.set 13
                    local.get 10
                    i64.const 2147483648
                    i64.ge_u
                    if  ;; label = @9
                      i64.const -42949672960
                      local.get 10
                      f64.convert_i64_u
                      i64.reinterpret_f64
                      local.tee 11
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 11
                      i64.const 9218868437227405312
                      i64.gt_u
                      select
                      local.set 13
                    end
                    i64.const 25769803776
                    local.set 11
                    local.get 13
                    i64.const -4294967296
                    i64.and
                    local.tee 15
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    local.get 7
                    local.get 1
                    i64.store offset=32
                    local.get 7
                    local.get 13
                    i64.store offset=24
                    local.get 7
                    local.get 7
                    i64.load offset=40
                    local.tee 16
                    i64.store offset=16
                    local.get 7
                    i32.const 16
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 10
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 19
                    local.get 17
                    i32.const 3
                    local.get 2
                    call $fn_29
                    i32.const 10
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 15
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 11
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 13
                    call $fn_20
                    i32.const 11
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 15
                    i64.const -4294967296
                    i64.and
                    local.tee 13
                    i64.const 25769803776
                    i64.eq
                    local.tee 2
                    br_if 5 (;@3;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 4
                                  br_table 0 (;@15;) 2 (;@13;) 6 (;@9;) 3 (;@12;) 5 (;@10;) 6 (;@9;) 6 (;@9;) 6 (;@9;) 0 (;@15;) 2 (;@13;) 6 (;@9;) 4 (;@11;) 5 (;@10;) 6 (;@9;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 12
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 15
                                call $fn_46
                                i32.const 12
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 2
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                br_if 6 (;@8;)
                                i64.const 4294967296
                                local.set 11
                                br 12 (;@2;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 13
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 15
                              call $fn_46
                              i32.const 13
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 2
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.eqz
                              local.tee 2
                              br_if 5 (;@8;)
                              i64.const 4294967297
                              local.set 11
                              br 11 (;@2;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 14
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 12
                            local.get 10
                            local.get 15
                            call $fn_101
                            i32.const 14
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            i32.const 0
                            i32.ge_s
                            local.tee 2
                            br_if 4 (;@8;)
                            br 9 (;@3;)
                          end
                        end
                        local.get 13
                        local.get 10
                        i64.const 4294967295
                        i64.and
                        global.get 1
                        select
                        local.set 13
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 15
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 12
                          local.get 13
                          local.get 15
                          i32.const 16384
                          call $fn_249
                          i32.const 15
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.const 0
                          i32.ge_s
                          local.tee 2
                          br_if 3 (;@8;)
                          br 8 (;@3;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 16
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 15
                        call $fn_46
                        i32.const 16
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.eqz
                        local.tee 2
                        br_if 2 (;@8;)
                        local.get 16
                        i64.const -38654705664
                        i64.ge_u
                        local.tee 2
                        if  ;; label = @11
                          local.get 16
                          i32.wrap_i64
                          local.tee 2
                          i32.load
                          i32.const 1
                          i32.add
                          local.set 3
                          local.get 2
                          local.get 3
                          i32.store
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 17
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 12
                        local.get 18
                        local.get 16
                        call $fn_101
                        i32.const 17
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        local.tee 2
                        br_if 7 (;@3;)
                        local.get 18
                        i64.const 1
                        i64.add
                        local.set 18
                        br 2 (;@8;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 18
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 15
                      call $fn_20
                      i32.const 18
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 19
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 16
                    call $fn_20
                    i32.const 19
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i64.const 12884901888
                    i64.store offset=40
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i64.const 1
                  i64.add
                  local.set 10
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 12
              i32.ne
              if  ;; label = @6
                local.get 12
                local.set 11
                br 4 (;@2;)
              end
              local.get 7
              local.get 1
              i64.store offset=16
              local.get 7
              local.get 18
              i64.const 4294967295
              i64.and
              local.tee 10
              i64.store offset=24
              i64.const 25769803776
              local.set 11
              local.get 7
              i32.const 16
              i32.add
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 20
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 2
              local.get 2
              call $fn_392
              i32.const 20
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 10
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 10
              i64.const -4294967296
              i64.and
              local.tee 13
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 7
              local.get 12
              i64.store offset=16
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 21
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              i32.const 70
              i32.const 1
              local.get 2
              call $via_QTS_Eval_289
              i32.const 21
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 13
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 22
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 13
              call $via_QTS_Dump_272
              i32.const 22
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            local.get 2
            i32.or
            i32.eqz
            if  ;; label = @5
              local.get 10
              local.set 11
              br 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 23
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              call $fn_20
              i32.const 23
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 11
          i64.const 25769803776
          global.get 1
          select
          local.set 11
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 24
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 24
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i64.load offset=40
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 25
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 10
        call $fn_20
        i32.const 25
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 26
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 26
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 48
        i32.add
        global.set 0
        local.get 11
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 10
    i64.store offset=24 align=4
    local.get 5
    local.get 7
    i32.store offset=32
    local.get 5
    local.get 11
    i64.store offset=36 align=4
    local.get 5
    local.get 12
    i64.store offset=44 align=4
    local.get 5
    local.get 13
    i64.store offset=52 align=4
    local.get 5
    local.get 8
    i32.store offset=60
    local.get 5
    local.get 15
    i64.store offset=64 align=4
    local.get 5
    local.get 16
    i64.store offset=72 align=4
    local.get 5
    local.get 17
    i64.store offset=80 align=4
    local.get 5
    local.get 18
    i64.store offset=88 align=4
    local.get 5
    local.get 9
    i32.store offset=96
    local.get 5
    local.get 19
    i64.store offset=100 align=4
    local.get 5
    local.get 20
    i64.store offset=108 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 116
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1055
  ;; Initial table slot: 240
  (func $fn_1055 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 80
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 9
      local.get 4
      i64.load offset=28 align=4
      local.set 10
      local.get 4
      i64.load offset=36 align=4
      local.set 11
      local.get 4
      i32.load offset=44
      local.set 6
      local.get 4
      i64.load offset=48 align=4
      local.set 12
      local.get 4
      i32.load offset=56
      local.set 7
      local.get 4
      i64.load offset=60 align=4
      local.set 13
      local.get 4
      i32.load offset=68
      local.set 8
      local.get 4
      i64.load offset=72 align=4
      local.set 15
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        i64.const 12884901888
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 13
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 25769803776
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 6
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 13
            i64.const 0
            call $fn_320
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 10
            i64.const -4294967296
            i64.and
            local.tee 1
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            i32.const -1
            local.get 2
            local.get 2
            i32.const 0
            i32.lt_s
            select
            local.set 8
            i32.const -1
            local.set 6
          end
          block  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.get 6
              local.get 8
              i32.ne
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 13
                  local.set 11
                  local.get 6
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 3
                    local.get 6
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load
                    local.set 11
                  end
                  local.get 11
                  i64.const -4294967296
                  i64.lt_u
                  local.set 2
                end
                block  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.const 1
                    local.get 2
                    select
                    i32.eqz
                    br_if 0 (;@8;)
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 11
                      i32.const 233
                      local.get 11
                      i32.const 0
                      call $fn_25
                      i32.const 2
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i64.const -4294967296
                      i64.and
                      local.tee 12
                      i64.const 12884901888
                      i64.ne
                      local.set 2
                    end
                    block  ;; label = @9
                      local.get 2
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 12
                          i64.const 25769803776
                          i64.eq
                          local.tee 2
                          br_if 8 (;@3;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 3
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          call $fn_46
                          i32.const 3
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 4
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 11
                        call $via_QTS_Dump_214
                        i32.const 4
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 0
                      i32.lt_s
                      br_if 6 (;@3;)
                      local.get 2
                      i32.eqz
                      local.tee 2
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 7
                      local.get 11
                      call $fn_57
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      br_if 6 (;@3;)
                      local.get 7
                      i64.load
                      local.tee 12
                      local.get 9
                      i64.add
                      i64.const 9007199254740991
                      i64.gt_s
                      br_if 5 (;@4;)
                      local.get 12
                      i64.const 0
                      local.get 12
                      i64.const 0
                      i64.gt_s
                      local.tee 2
                      select
                      local.set 12
                      i64.const 0
                      local.set 1
                    end
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        local.get 12
                        i64.eq
                        local.tee 2
                        br_if 3 (;@7;)
                        local.get 7
                        i32.const 8
                        i32.add
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 6
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 11
                        local.get 1
                        local.get 2
                        call $via_QTS_Dump_93
                        i32.const 6
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      local.get 2
                      i32.const 0
                      i32.lt_s
                      i32.and
                      br_if 6 (;@3;)
                      local.get 2
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          i64.load offset=8
                          local.set 15
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 7
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 10
                          local.get 9
                          local.get 15
                          call $fn_101
                          i32.const 7
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.const 0
                          i32.lt_s
                          local.tee 2
                          br_if 8 (;@3;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 9
                        i64.const 1
                        i64.add
                        local.set 9
                        local.get 1
                        i64.const 1
                        i64.add
                        local.set 1
                        br 1 (;@9;)
                      end
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i64.const 9007199254740990
                    i64.gt_s
                    br_if 4 (;@4;)
                    local.get 11
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 2
                    if  ;; label = @9
                      local.get 11
                      i32.wrap_i64
                      local.tee 2
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 4
                      local.get 2
                      local.get 4
                      i32.store
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 10
                    local.get 9
                    local.get 11
                    call $fn_101
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.lt_s
                    local.tee 2
                    br_if 5 (;@3;)
                    local.get 9
                    i64.const 1
                    i64.add
                    local.set 9
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 6
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.const 2147483648
              i64.add
              i64.const 4294967295
              i64.le_u
              local.tee 2
              if (result i64)  ;; label = @6
                local.get 9
                i64.const 4294967295
                i64.and
              else
                i64.const -42949672960
                local.get 9
                f64.convert_i64_s
                i64.reinterpret_f64
                local.tee 1
                i64.const 9221120279990763520
                i64.sub
                local.get 1
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                local.tee 2
                select
              end
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              i32.const 50
              local.get 1
              call $fn_60
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 13217
            i32.const 0
            call $fn_23
            i32.const 10
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 11
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $fn_20
          i32.const 11
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 10
        i64.const 25769803776
        global.get 1
        select
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 12
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 13
        call $fn_20
        i32.const 12
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 10
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 10
    i64.store offset=28 align=4
    local.get 4
    local.get 11
    i64.store offset=36 align=4
    local.get 4
    local.get 6
    i32.store offset=44
    local.get 4
    local.get 12
    i64.store offset=48 align=4
    local.get 4
    local.get 7
    i32.store offset=56
    local.get 4
    local.get 13
    i64.store offset=60 align=4
    local.get 4
    local.get 8
    i32.store offset=68
    local.get 4
    local.get 15
    i64.store offset=72 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 80
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1056
  ;; Initial table slot: 239
  (func $fn_1056 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 68
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 9
      local.get 4
      i64.load offset=28 align=4
      local.set 10
      local.get 4
      i32.load offset=36
      local.set 5
      local.get 4
      i32.load offset=40
      local.set 6
      local.get 4
      i64.load offset=44 align=4
      local.set 11
      local.get 4
      i64.load offset=52 align=4
      local.set 12
      local.get 4
      i64.load offset=60 align=4
      local.set 13
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 5
        global.set 0
        i64.const 12884901888
        local.set 9
        i64.const 25769803776
        local.set 11
        local.get 5
        i32.const 32
        i32.add
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 13
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 13
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 5
          i32.const 24
          i32.add
          local.set 2
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          call $via_QTS_bjson_decode_241
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 5
          i64.load offset=32
          local.set 10
          local.get 5
          i64.load offset=24
          local.tee 1
          i64.const 0
          i64.lt_s
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 1
                local.get 10
                i64.add
                local.tee 1
                i64.const 0
                i64.lt_s
                local.tee 2
                br_if 1 (;@5;)
              end
              local.get 1
              local.get 10
              i64.lt_s
              local.tee 2
              br_if 2 (;@3;)
            end
            local.get 5
            local.get 1
            i64.store
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 17232
            local.get 5
            call $fn_51
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $fn_393
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 12
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 25769803776
            local.set 9
            br 2 (;@2;)
          end
          local.get 12
          i32.wrap_i64
          i32.load offset=36
          local.set 2
          local.get 13
          local.get 5
          i32.const 44
          i32.add
          local.get 5
          i32.const 20
          i32.add
          call $fn_160
          i32.eqz
          local.set 6
          i64.const 0
          local.set 9
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 6
              br_if 0 (;@5;)
              local.get 5
              i64.load32_u offset=20
              local.get 10
              i64.ne
              local.tee 6
              br_if 0 (;@5;)
              i64.const 0
              local.set 11
              local.get 5
              i32.load offset=44
              local.set 6
              loop  ;; label = @6
                local.get 1
                local.get 11
                i64.ne
                if  ;; label = @7
                  local.get 6
                  local.get 11
                  i32.wrap_i64
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  local.tee 9
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 9
                    i32.wrap_i64
                    local.tee 4
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 8
                    local.get 4
                    local.get 8
                    i32.store
                  end
                  local.get 2
                  local.get 9
                  i64.store
                  local.get 2
                  i32.const 8
                  i32.add
                  local.set 2
                  local.get 11
                  i64.const 1
                  i64.add
                  local.set 11
                  br 1 (;@6;)
                end
              end
              local.get 3
              i64.load offset=8
              local.tee 9
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 9
                i32.wrap_i64
                local.tee 3
                i32.load
                i32.const 1
                i32.add
                local.set 4
                local.get 3
                local.get 4
                i32.store
              end
              local.get 2
              local.get 9
              i64.store
              loop  ;; label = @6
                local.get 10
                local.get 1
                i64.const 1
                i64.add
                local.tee 1
                i64.le_s
                br_if 3 (;@3;)
                local.get 6
                local.get 1
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 9
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 9
                  i32.wrap_i64
                  local.tee 3
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 3
                  local.get 4
                  i32.store
                end
                local.get 2
                i32.const 8
                i32.add
                local.tee 2
                local.get 9
                i64.store
                br 0 (;@6;)
              end
              unreachable
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 9
                  i64.eq
                  local.tee 6
                  br_if 2 (;@5;)
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  local.get 9
                  local.get 2
                  call $via_QTS_Dump_93
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const -1
                  i32.ne
                  local.tee 6
                  if  ;; label = @8
                    local.get 2
                    i32.const 8
                    i32.add
                    local.set 2
                    local.get 9
                    i64.const 1
                    i64.add
                    local.set 9
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                local.set 1
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.load offset=8
              local.tee 9
              i64.const -38654705664
              i64.ge_u
              local.tee 3
              if  ;; label = @6
                local.get 9
                i32.wrap_i64
                local.tee 3
                i32.load
                i32.const 1
                i32.add
                local.set 6
                local.get 3
                local.get 6
                i32.store
              end
              local.get 2
              local.get 9
              i64.store
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 1
                i64.const 1
                i64.add
                local.tee 1
                i64.le_s
                local.tee 3
                br_if 3 (;@3;)
                local.get 2
                i32.const 8
                i32.add
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 13
                local.get 1
                local.get 2
                call $via_QTS_Dump_93
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const -1
                i32.ne
                local.tee 3
                br_if 1 (;@5;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 10
              i64.ge_s
              if  ;; label = @6
                local.get 12
                local.set 9
                br 4 (;@2;)
              else
                local.get 2
                i64.const 12884901888
                i64.store
                local.get 2
                i32.const 8
                i32.add
                local.set 2
                local.get 1
                i64.const 1
                i64.add
                local.set 1
                local.get 5
                i64.load offset=32
                local.set 10
                br 1 (;@5;)
              end
              unreachable
            end
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          i64.const 2147483648
          i64.ge_s
          local.tee 2
          if  ;; label = @4
            i64.const -42949672960
            local.get 10
            f64.convert_i64_u
            i64.reinterpret_f64
            local.tee 1
            i64.const 9221120279990763520
            i64.sub
            local.tee 9
            local.get 1
            i64.const 9218868437227405312
            i64.gt_u
            local.tee 2
            select
            local.set 10
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          i32.const 50
          local.get 10
          call $fn_60
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 12
          i64.const 12884901888
          local.get 2
          i32.const 0
          i32.lt_s
          local.tee 2
          select
          local.set 9
          i64.const 25769803776
          local.get 12
          local.get 2
          select
          local.set 11
        end
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 8
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 9
        call $fn_20
        i32.const 8
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 9
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 13
        call $fn_20
        i32.const 9
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 48
        i32.add
        global.set 0
        local.get 11
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 10
    i64.store offset=28 align=4
    local.get 4
    local.get 5
    i32.store offset=36
    local.get 4
    local.get 6
    i32.store offset=40
    local.get 4
    local.get 11
    i64.store offset=44 align=4
    local.get 4
    local.get 12
    i64.store offset=52 align=4
    local.get 4
    local.get 13
    i64.store offset=60 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1057
  ;; Initial table slot: 238
  (func $fn_1057 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 7
      local.get 4
      i64.load offset=32 align=4
      local.set 8
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 7
        local.get 2
        i32.const 16
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 8
        call $fn_57
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 2
          i32.const 8
          i32.add
          local.set 5
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 1
          call $via_QTS_bjson_decode_241
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          i64.const 12884901888
          local.set 7
          local.get 2
          i64.load offset=16
          local.tee 9
          local.get 2
          i64.load offset=8
          local.tee 1
          i64.const 63
          i64.shr_s
          i64.and
          local.set 10
          local.get 1
          local.get 10
          i64.add
          local.tee 1
          i64.const 0
          i64.lt_s
          local.get 1
          local.get 9
          i64.ge_s
          i32.or
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 8
            local.get 2
            i32.const 4
            i32.add
            local.get 2
            call $fn_160
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i64.load32_u
            local.get 1
            i64.le_u
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.get 1
            i32.wrap_i64
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 7
            i64.const -38654705664
            i64.lt_u
            br_if 2 (;@2;)
            local.get 7
            i32.wrap_i64
            local.tee 3
            i32.load
            i32.const 1
            i32.add
            local.set 5
            local.get 3
            local.get 5
            i32.store
            br 2 (;@2;)
          end
          i64.const 25769803776
          local.set 7
          local.get 2
          i32.const 24
          i32.add
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          local.get 1
          local.get 3
          call $via_QTS_Dump_93
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get 2
          i64.load offset=24
          i64.const 12884901888
          local.get 3
          select
          local.set 7
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        call $fn_20
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 7
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 7
    i64.store offset=24 align=4
    local.get 4
    local.get 8
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1058
  ;; Initial table slot: 14
  (func $fn_1058 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 92
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i64.load offset=24 align=4
      local.set 11
      local.get 5
      i32.load offset=32
      local.set 7
      local.get 5
      i64.load offset=36 align=4
      local.set 13
      local.get 5
      i64.load offset=44 align=4
      local.set 14
      local.get 5
      i32.load offset=52
      local.set 8
      local.get 5
      i64.load offset=56 align=4
      local.set 15
      local.get 5
      i64.load offset=64 align=4
      local.set 16
      local.get 5
      i32.load offset=72
      local.set 9
      local.get 5
      i64.load offset=76 align=4
      local.set 17
      local.get 5
      i64.load offset=84 align=4
      local.set 18
      local.get 5
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 9
        global.set 0
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 11
        i64.const 12884901888
        i64.eq
        local.tee 7
        if (result i64)  ;; label = @3
          local.get 0
          i32.load offset=16
          i32.load offset=148
          local.tee 7
          i64.load offset=8
        else
          local.get 1
        end
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 63
        local.get 1
        i32.const 0
        call $fn_25
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 13
        i64.const -4294967296
        i64.and
        local.tee 11
        i64.const 25769803776
        i64.eq
        local.set 7
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          br_if 1 (;@2;)
          local.get 13
          i64.const -4294967297
          i64.gt_u
          local.set 7
        end
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 7
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 13
            call $fn_20
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_399
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              local.set 13
              br 3 (;@2;)
            end
            block (result i32)  ;; label = @5
              local.get 4
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=56
                i32.const 24
                i32.add
                br 1 (;@5;)
              end
              local.get 8
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              i32.const 104
              i32.add
            end
            i64.load
            local.tee 13
            i64.const -38654705664
            i64.lt_u
            local.tee 7
            br_if 1 (;@3;)
            local.get 13
            i32.wrap_i64
            local.tee 8
            i32.load
            i32.const 1
            i32.add
            local.set 7
            local.get 8
            local.get 7
            i32.store
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          i32.const 3
          call $fn_106
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          local.set 13
          local.get 1
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 4
          i32.const 7
          i32.eq
          local.tee 8
          i32.const 3
          i32.shl
          local.get 3
          i32.add
          i64.load
          local.tee 11
          i64.const -4294967296
          i64.and
          local.tee 15
          i64.const 12884901888
          i64.ne
          local.set 7
        end
        block  ;; label = @3
          local.get 7
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 6
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_41
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.const -4294967296
              i64.and
              local.tee 15
              i64.const 25769803776
              i64.eq
              local.tee 7
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 6
            i32.eq
            i32.or
            if (result i32)  ;; label = @5
              local.get 0
              local.get 1
              i32.const 54
              local.get 11
              i32.const 3
              call $fn_31
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            else
              local.get 7
            end
            local.set 7
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 2
            i32.const 1
            local.get 8
            select
            local.tee 2
            i32.le_s
            local.set 7
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              br_if 1 (;@4;)
              local.get 3
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              i64.load
              local.tee 11
              i64.const -4294967296
              i64.lt_u
              local.tee 2
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              i32.const 55
              call $fn_76
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 2
              i32.eqz
              local.tee 2
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              i32.const 55
              local.get 11
              i32.const 0
              call $fn_25
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 11
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 11
              i64.const -4294967296
              i64.and
              local.tee 15
              i64.const 25769803776
              i64.eq
              local.tee 2
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 55
              local.get 11
              i32.const 3
              call $fn_31
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
          end
          local.get 2
          local.get 4
          i32.const 7
          i32.eq
          global.get 1
          select
          local.tee 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              local.set 15
              local.get 3
              i64.load
              local.set 14
              i64.const 12884901888
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 14
              i32.const 0
              call $fn_198
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 14
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 14
              i64.const -4294967296
              i64.and
              local.tee 16
              i64.const 25769803776
              i64.eq
              local.set 2
            end
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.const 1
                local.get 2
                select
                i32.eqz
                if  ;; label = @7
                  i64.const 12884901888
                  local.set 16
                  br 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 14
                  i32.const 110
                  local.get 14
                  i32.const 0
                  call $fn_25
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 16
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 16
                  i64.const -4294967296
                  i64.and
                  local.tee 17
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_67
                  i32.const 12
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 11
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  if  ;; label = @8
                    i64.const 25769803776
                    local.set 11
                    br 2 (;@6;)
                  end
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 9
                  i32.const 12
                  i32.add
                  global.get 1
                  select
                  local.tee 2
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 13
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 14
                    local.get 16
                    local.get 2
                    call $fn_58
                    i32.const 13
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 17
                  end
                  local.get 17
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.ne
                  global.get 1
                  select
                  local.tee 2
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=12
                      local.tee 2
                      if  ;; label = @10
                        local.get 11
                        local.set 15
                        br 5 (;@5;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 14
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 11
                      local.get 18
                      local.get 17
                      call $fn_101
                      i32.const 14
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 18
                      i64.const 1
                      i64.add
                      local.set 18
                      local.get 2
                      i32.const 0
                      i32.ge_s
                      local.tee 2
                      br_if 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 15
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 14
                  i32.const 1
                  call $fn_69
                  drop
                  i32.const 15
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 16
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
                call $fn_20
                i32.const 16
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 17
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 16
              call $fn_20
              i32.const 17
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 18
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 14
              call $fn_20
              i32.const 18
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 15
            i64.const 25769803776
            i64.eq
            i32.and
            br_if 1 (;@3;)
            global.get 1
            i32.eqz
            local.get 6
            i32.const 19
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 56
              local.get 15
              i32.const 3
              call $fn_31
              drop
              i32.const 19
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 20
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 0
            i32.const 0
            i32.const 0
            i32.const 1
            call $fn_349
            i32.const 20
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.set 13
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 21
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 21
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 16
        i32.add
        global.set 0
        local.get 13
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 11
    i64.store offset=24 align=4
    local.get 5
    local.get 7
    i32.store offset=32
    local.get 5
    local.get 13
    i64.store offset=36 align=4
    local.get 5
    local.get 14
    i64.store offset=44 align=4
    local.get 5
    local.get 8
    i32.store offset=52
    local.get 5
    local.get 15
    i64.store offset=56 align=4
    local.get 5
    local.get 16
    i64.store offset=64 align=4
    local.get 5
    local.get 9
    i32.store offset=72
    local.get 5
    local.get 17
    i64.store offset=76 align=4
    local.get 5
    local.get 18
    i64.store offset=84 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 92
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1059
  ;; Initial table slot: 13
  (func $fn_1059 (type 2) (param i32 i64 i32 i32) (result i64)
    i64.const 12884901888)
  ;; Function 1060
  ;; Initial table slot: 144
  (func $fn_1060 (type 1) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        call $via_QTS_NewRuntime_499
        return
      end
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.sub
        i32.store
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 8
        i32.sub
        i32.store offset=4
        local.get 1
        call $free
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load offset=4
      local.get 2
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      call $fn_775
      return
    end
    i32.const 0)
  ;; Function 1061
  ;; Initial table slot: 143
  (func $fn_1061 (type 0) (param i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      i32.store
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 8
      i32.sub
      i32.store offset=4
      local.get 1
      call $free
    end)
  ;; Function 1062
  ;; Initial table slot: 135
  (func $fn_1062 (type 10) (param i32 i64)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        i64.load offset=32
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_35
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 1063
  ;; Initial table slot: 134
  (func $fn_1063 (type 18) (param i32 i64 i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 2
      local.get 3
      i32.load offset=8
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          i32.load offset=32
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=4
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 2
          call_indirect (type 0)
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 2
    i32.store offset=4
    local.get 4
    local.get 3
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 1064
  ;; Initial table slot: 133
  (func $fn_1064 (type 10) (param i32 i64)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 4
      local.get 2
      i32.load offset=8
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 4
          i32.load16_u offset=6
          i32.const 48
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=32
          local.tee 4
          i32.eqz
          local.tee 2
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          call $fn_395
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          local.set 2
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 4
          local.get 0
          call_indirect (type 0)
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 4
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 1065
  ;; Initial table slot: 129
  (func $fn_1065 (type 10) (param i32 i64)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=16
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        i32.load offset=32
        local.set 4
      end
      local.get 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_35
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          local.set 3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 0
          call_indirect (type 0)
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    local.get 2
    local.get 4
    i32.store offset=12
    local.get 2
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 1066
  ;; Initial table slot: 127
  (func $fn_1066 (type 10) (param i32 i64)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i32.load offset=16
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        i32.load offset=32
        local.set 2
      end
      local.get 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load
          local.tee 1
          i64.const -4294967296
          i64.lt_u
          local.set 4
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            br_if 1 (;@3;)
            local.get 1
            i32.wrap_i64
            i32.load8_u offset=5
            i32.const 2
            i32.and
            local.tee 4
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_501
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i64.load
            local.set 1
          end
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_35
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          local.set 4
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 0
          call_indirect (type 0)
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 2
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)

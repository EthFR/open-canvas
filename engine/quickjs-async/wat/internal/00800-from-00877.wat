  ;; Function 877
  ;; Initial table slot: 184
  (func $fn_877 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 88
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
      local.set 11
      local.get 4
      i32.load offset=36
      local.set 6
      local.get 4
      i64.load offset=40 align=4
      local.set 12
      local.get 4
      i64.load offset=48 align=4
      local.set 13
      local.get 4
      i64.load offset=56 align=4
      local.set 14
      local.get 4
      i64.load offset=64 align=4
      local.set 15
      local.get 4
      i32.load offset=72
      local.set 8
      local.get 4
      i32.load offset=76
      local.set 7
      local.get 4
      i64.load offset=80 align=4
      local.set 16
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
        local.tee 2
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 6
      end
      block  ;; label = @2
        local.get 6
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 5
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
            local.set 13
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 14
          local.get 3
          i64.load
          local.set 11
          i64.const 25769803776
          local.set 13
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_41
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 15
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 15
          i64.const -4294967296
          i64.and
          local.tee 11
          i64.const 25769803776
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 12
                br 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 113
                local.get 1
                i32.const 0
                call $fn_25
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
                local.tee 11
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                call $fn_65
                i32.const 3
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
                local.tee 11
                i64.const 25769803776
                i64.eq
                br_if 1 (;@5;)
                local.get 12
                i32.wrap_i64
                local.tee 3
                i32.const 103
                i32.const 0
                call $fn_110
                i32.const -1
                i32.eq
                local.set 6
              end
              local.get 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 5
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 15
                  call $fn_212
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 13
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 1
                local.set 6
                local.get 3
                i32.const 117
                i32.const 0
                call $fn_110
                i32.const 0
                i32.lt_s
                local.tee 8
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.const 118
                  i32.const 0
                  call $fn_110
                  i32.const -1
                  i32.xor
                  local.tee 3
                  i32.const 31
                  i32.shr_u
                else
                  local.get 6
                end
                local.set 6
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.const 89
                i64.const 0
                call $fn_60
                i32.const 5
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
                i32.const 0
                i32.lt_s
                local.tee 3
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_67
                i32.const 6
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
                i64.const 25769803776
                i64.eq
                local.tee 3
                if  ;; label = @7
                  i64.const 25769803776
                  local.set 11
                  br 3 (;@4;)
                end
                local.get 15
                i32.wrap_i64
                local.set 8
              end
              loop  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 14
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
                  local.get 5
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 15
                    call $fn_212
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 14
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 14
                    i64.const -4294967296
                    i64.and
                    local.tee 9
                    i64.const 8589934592
                    i64.eq
                    br_if 1 (;@7;)
                    local.get 9
                    i64.const 25769803776
                    i64.eq
                    local.tee 3
                    br_if 4 (;@4;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 14
                    i64.const 0
                    call $fn_81
                    i32.const 9
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 9
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 10
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 9
                    call $fn_65
                    i32.const 10
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 9
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      i64.const -4294967296
                      i64.and
                      local.tee 10
                      i64.const -30064771072
                      i64.ne
                      if  ;; label = @10
                        i32.const 1
                        local.set 3
                        local.get 10
                        i64.const 25769803776
                        i64.eq
                        local.tee 7
                        br_if 6 (;@4;)
                        br 1 (;@9;)
                      end
                      local.get 9
                      i32.wrap_i64
                      i32.load offset=4
                      i32.const 2147483647
                      i32.and
                      i32.const 0
                      i32.ne
                      local.set 3
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 11
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 11
                    local.get 16
                    local.get 9
                    call $fn_101
                    i32.const 11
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
                    local.tee 7
                    br_if 4 (;@4;)
                    local.get 16
                    i64.const 1
                    i64.add
                    local.set 16
                    local.get 3
                    br_if 2 (;@6;)
                    local.get 2
                    i32.const 8
                    i32.add
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 12
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 89
                    local.get 1
                    i32.const 0
                    call $fn_25
                    i32.const 12
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 9
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 13
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 9
                    call $fn_175
                    i32.const 13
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
                    i32.lt_s
                    br_if 4 (;@4;)
                    block (result i64)  ;; label = @9
                      local.get 8
                      local.get 2
                      i64.load offset=8
                      local.get 6
                      call $fn_310
                      local.tee 9
                      i64.const 2147483648
                      i64.add
                      i64.const 4294967295
                      i64.le_u
                      local.tee 3
                      if  ;; label = @10
                        local.get 9
                        i64.const 4294967295
                        i64.and
                        br 1 (;@9;)
                      end
                      i64.const -42949672960
                      local.get 9
                      f64.convert_i64_s
                      i64.reinterpret_f64
                      local.tee 9
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 9
                      i64.const 9223372036854775807
                      i64.and
                      i64.const 9218868437227405312
                      i64.gt_u
                      local.tee 3
                      select
                    end
                    local.set 9
                  end
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 14
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 89
                    local.get 9
                    call $fn_60
                    i32.const 14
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
                    br 4 (;@4;)
                  end
                end
              end
              global.get 1
              i32.eqz
              local.get 16
              i64.const 0
              i64.ne
              i32.and
              if  ;; label = @6
                local.get 11
                local.set 13
                br 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 15
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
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
              if  ;; label = @6
                i64.const 8589934592
                local.set 13
                br 3 (;@3;)
              end
            end
            local.get 11
            i64.const 12884901888
            global.get 1
            select
            local.set 11
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 16
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 16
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
        i32.const 17
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 17
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 18
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 18
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 19
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          call $fn_20
          i32.const 19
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
        i32.const 16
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
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 11
    i64.store offset=28 align=4
    local.get 4
    local.get 6
    i32.store offset=36
    local.get 4
    local.get 12
    i64.store offset=40 align=4
    local.get 4
    local.get 13
    i64.store offset=48 align=4
    local.get 4
    local.get 14
    i64.store offset=56 align=4
    local.get 4
    local.get 15
    i64.store offset=64 align=4
    local.get 4
    local.get 8
    i32.store offset=72
    local.get 4
    local.get 7
    i32.store offset=76
    local.get 4
    local.get 16
    i64.store offset=80 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 88
    i32.add
    i32.store
    i64.const 0)
  ;; Function 878
  ;; Initial table slot: 183
  (func $fn_878 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 204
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
      i32.load offset=28
      local.set 7
      local.get 4
      i64.load offset=32 align=4
      local.set 24
      local.get 4
      i32.load offset=40
      local.set 9
      local.get 4
      i64.load offset=44 align=4
      local.set 26
      local.get 4
      i64.load offset=52 align=4
      local.set 27
      local.get 4
      i64.load offset=60 align=4
      local.set 28
      local.get 4
      i32.load offset=68
      local.set 10
      local.get 4
      i64.load offset=72 align=4
      local.set 29
      local.get 4
      i64.load offset=80 align=4
      local.set 30
      local.get 4
      i64.load offset=88 align=4
      local.set 31
      local.get 4
      i64.load offset=96 align=4
      local.set 32
      local.get 4
      i32.load offset=104
      local.set 11
      local.get 4
      i32.load offset=108
      local.set 12
      local.get 4
      i64.load offset=112 align=4
      local.set 33
      local.get 4
      i64.load offset=120 align=4
      local.set 34
      local.get 4
      i32.load offset=128
      local.set 13
      local.get 4
      i64.load offset=132 align=4
      local.set 35
      local.get 4
      i64.load offset=140 align=4
      local.set 36
      local.get 4
      i32.load offset=148
      local.set 14
      local.get 4
      i32.load offset=152
      local.set 15
      local.get 4
      i64.load offset=156 align=4
      local.set 37
      local.get 4
      i32.load offset=164
      local.set 16
      local.get 4
      i32.load offset=168
      local.set 17
      local.get 4
      i32.load offset=172
      local.set 18
      local.get 4
      i32.load offset=176
      local.set 19
      local.get 4
      i64.load offset=180 align=4
      local.set 38
      local.get 4
      i32.load offset=188
      local.set 20
      local.get 4
      i32.load offset=192
      local.set 21
      local.get 4
      i32.load offset=196
      local.set 22
      local.get 4
      i32.load offset=200
      local.set 23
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
        i32.const 176
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 5
      end
      block  ;; label = @2
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 8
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
            local.set 27
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.load offset=8
          local.set 37
          local.get 2
          i32.const 104
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.const 0
          call $fn_68
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=96
          local.get 2
          i64.const 17179869184
          i64.store offset=88
          local.get 2
          local.get 0
          i32.store offset=48
          local.get 2
          local.get 2
          i32.const 56
          i32.add
          local.tee 14
          i32.store offset=52
          local.get 3
          i64.load
          local.set 24
          i64.const 25769803776
          local.set 27
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 24
          call $fn_41
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 35
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 35
          i64.const -4294967296
          i64.and
          local.tee 24
          i64.const 25769803776
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            block (result i64)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                if  ;; label = @7
                  i64.const 12884901888
                  local.set 31
                  i64.const 12884901888
                  local.set 29
                  i64.const 12884901888
                  local.set 28
                  i64.const 12884901888
                  local.set 34
                  i64.const 12884901888
                  br 2 (;@5;)
                end
                local.get 0
                local.get 37
                call $fn_49
                local.set 18
                i64.const 12884901888
                local.set 34
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 18
                      br_if 1 (;@8;)
                      i64.const 12884901888
                      local.set 31
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 3
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 37
                      call $fn_41
                      i32.const 3
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 34
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 34
                      i64.const -4294967296
                      i64.and
                      local.tee 24
                      i64.const 25769803776
                      i64.eq
                      local.tee 3
                      br_if 3 (;@6;)
                      local.get 1
                      i32.wrap_i64
                      local.tee 3
                      i32.load16_u offset=6
                      i32.const 18
                      i32.ne
                      local.tee 5
                      br_if 1 (;@8;)
                      local.get 3
                      i32.load offset=20
                      local.tee 5
                      i32.const 48
                      i32.add
                      local.set 9
                      local.get 5
                      i32.load offset=24
                      i32.const -1
                      i32.xor
                      i32.const 2
                      i32.shl
                      i32.const -360
                      i32.or
                      local.get 5
                      i32.add
                      i32.load
                      local.set 5
                      loop  ;; label = @10
                        local.get 5
                        i32.eqz
                        local.tee 7
                        br_if 2 (;@8;)
                        local.get 9
                        local.get 5
                        i32.const 1
                        i32.sub
                        local.tee 5
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 7
                        i32.load offset=4
                        i32.const 89
                        i32.ne
                        local.tee 6
                        if  ;; label = @11
                          local.get 7
                          i32.load
                          i32.const 67108863
                          i32.and
                          local.set 5
                          br 1 (;@10;)
                        end
                      end
                      local.get 2
                      local.get 3
                      i32.load offset=24
                      local.get 5
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 5
                      i32.store offset=128
                      local.get 5
                      i64.load
                      i64.const 32
                      i64.shr_u
                      local.tee 24
                      i64.const 0
                      i64.ne
                      local.get 24
                      i32.wrap_i64
                      i32.const 9
                      i32.add
                      i32.const 17
                      i32.lt_u
                      local.tee 7
                      i32.and
                      local.tee 5
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 128
                      i32.add
                      local.tee 6
                      local.get 3
                      i32.const 138
                      call $fn_617
                      local.tee 5
                      i32.eqz
                      local.tee 7
                      br_if 1 (;@8;)
                      local.get 5
                      i32.load
                      i32.const 1073741823
                      i32.gt_u
                      local.tee 5
                      br_if 1 (;@8;)
                      local.get 2
                      i32.load offset=128
                      i64.load
                      local.tee 24
                      i32.const 80
                      i32.const 0
                      call $fn_422
                      i32.eqz
                      local.tee 5
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 113
                      i32.const 81
                      i32.const 0
                      call $fn_469
                      i32.eqz
                      local.tee 5
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 114
                      i32.const 82
                      i32.const 1
                      call $fn_469
                      i32.eqz
                      local.tee 5
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 115
                      i32.const 82
                      i32.const 16
                      call $fn_469
                      i32.eqz
                      local.tee 5
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 4
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      call $fn_380
                      i32.const 4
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
                      i32.eqz
                      local.tee 7
                      br_if 3 (;@6;)
                      local.get 5
                      i32.load offset=4
                      local.tee 7
                      i32.load8_u offset=16
                      i32.const 128
                      i32.and
                      local.tee 5
                      br_if 1 (;@8;)
                      i32.const 0
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      i32.const 0
                      call $fn_68
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 6
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 35
                      call $fn_41
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 30
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 30
                      i64.const -4294967296
                      i64.and
                      local.tee 24
                      i64.const 25769803776
                      i64.eq
                      local.tee 6
                      br_if 2 (;@7;)
                      local.get 7
                      i32.const 16
                      i32.add
                      local.tee 20
                      i32.load16_u align=1
                      local.tee 10
                      i32.const 1
                      i32.and
                      local.tee 21
                      i32.eqz
                      local.set 5
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        br_if 1 (;@9;)
                        local.get 3
                        i32.load offset=24
                        local.tee 5
                        i64.load
                        local.tee 24
                        i64.const 4294967295
                        i64.gt_u
                        local.set 6
                      end
                      block  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          br_if 1 (;@10;)
                          local.get 3
                          i32.load offset=20
                          i32.load8_u offset=51
                          i32.const 8
                          i32.and
                          i32.eqz
                          local.tee 6
                          br_if 1 (;@10;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 8
                        i32.const 7
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 5
                          i64.const 0
                          call $fn_34
                          i32.const 7
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 5
                      i32.const 0
                      global.get 1
                      select
                      local.set 5
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 8
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        i32.const 89
                        i64.const 0
                        call $fn_60
                        i32.const 8
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.const 0
                        i32.lt_s
                        local.tee 6
                        br_if 3 (;@7;)
                      end
                    end
                    local.get 16
                    local.get 10
                    i32.const 33
                    i32.and
                    global.get 1
                    select
                    local.set 16
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          local.get 16
                          if (result i64)  ;; label = @12
                            local.get 3
                            i32.load offset=24
                            i64.load
                            local.tee 24
                            i64.const 4294967295
                            i64.gt_u
                            br_if 1 (;@11;)
                            local.get 24
                            i32.wrap_i64
                            local.tee 5
                            i32.const 0
                            i32.gt_s
                            local.set 6
                            local.get 5
                            i32.const 0
                            local.get 6
                            select
                            local.tee 5
                            i64.extend_i32_u
                          else
                            i64.const 0
                          end
                          local.tee 24
                          i64.store offset=8
                          br 2 (;@9;)
                        end
                        local.get 24
                        i64.const -38654705664
                        i64.ge_u
                        if  ;; label = @11
                          local.get 24
                          i32.wrap_i64
                          local.tee 5
                          i32.load
                          i32.const 1
                          i32.add
                          local.set 6
                          local.get 5
                          local.get 6
                          i32.store
                        end
                        i32.const 0
                        local.set 5
                        local.get 2
                        i32.const 8
                        i32.add
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 9
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        local.get 24
                        call $fn_175
                        i32.const 9
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 6
                      end
                      global.get 1
                      i32.const 1
                      local.get 6
                      select
                      i32.eqz
                      br_if 2 (;@7;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 9
                      i32.const 0
                      local.set 5
                      local.get 7
                      i32.load8_u offset=18
                      local.tee 11
                      i32.const 1
                      i32.shl
                      local.tee 12
                      local.get 7
                      i32.load8_u offset=19
                      i32.add
                      local.set 6
                    end
                    local.get 6
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      local.get 6
                      i32.const 2
                      i32.shl
                      global.get 1
                      select
                      local.set 5
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 10
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 5
                        call $fn_40
                        i32.const 10
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 5
                      end
                      global.get 1
                      if (result i32)  ;; label = @10
                        local.get 11
                      else
                        local.get 5
                        i32.eqz
                        local.tee 6
                        if  ;; label = @11
                          i32.const 0
                          local.set 5
                          br 4 (;@7;)
                        end
                        local.get 7
                        i32.load8_u offset=18
                      end
                      local.set 11
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 34
                      i32.wrap_i64
                      local.set 22
                      local.get 30
                      i32.wrap_i64
                      local.tee 7
                      i32.const 16
                      i32.add
                      local.set 12
                      local.get 7
                      i32.load offset=4
                      local.tee 6
                      i32.const 31
                      i32.shr_u
                      local.set 17
                      local.get 10
                      i32.const 272
                      i32.and
                      i32.const 0
                      i32.ne
                      local.set 23
                      local.get 2
                      i64.load offset=8
                      local.set 26
                    end
                    loop  ;; label = @9
                      block  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 26
                          local.get 6
                          i32.const 2147483647
                          i32.and
                          local.tee 6
                          i64.extend_i32_u
                          local.tee 24
                          i64.le_s
                          local.set 13
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 13
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 13
                              local.get 26
                              i32.wrap_i64
                              global.get 1
                              select
                              local.set 13
                              global.get 1
                              i32.eqz
                              local.get 8
                              i32.const 11
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 5
                                local.get 20
                                local.get 12
                                local.get 13
                                local.get 6
                                local.get 17
                                local.get 0
                                call $fn_618
                                i32.const 11
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 6
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                i32.const 1
                                i32.eq
                                local.tee 13
                                br_if 3 (;@11;)
                                local.get 6
                                i32.const 0
                                i32.lt_s
                                local.tee 10
                                br_if 2 (;@12;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 16
                              i32.eqz
                              local.tee 6
                              br_if 3 (;@10;)
                              local.get 3
                              i32.load offset=24
                              local.tee 6
                              i64.load
                              local.tee 24
                              i64.const 4294967295
                              i64.gt_u
                              local.set 10
                            end
                            block  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 10
                                br_if 1 (;@13;)
                                local.get 3
                                i32.load offset=20
                                i32.load8_u offset=51
                                i32.const 8
                                i32.and
                                i32.eqz
                                local.tee 3
                                br_if 1 (;@13;)
                              end
                              global.get 1
                              i32.eqz
                              local.get 8
                              i32.const 12
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 6
                                i64.const 0
                                call $fn_34
                                i32.const 12
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              br_if 3 (;@10;)
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 13
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.const 89
                              i64.const 0
                              call $fn_60
                              i32.const 13
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 0
                              i32.lt_s
                              local.tee 3
                              br_if 6 (;@7;)
                              br 3 (;@10;)
                            end
                          end
                          local.get 3
                          local.get 6
                          i32.const -2
                          i32.eq
                          global.get 1
                          select
                          local.tee 3
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 14
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              call $fn_502
                              i32.const 14
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            br_if 5 (;@7;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 15
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            i32.const 10711
                            i32.const 0
                            call $fn_55
                            i32.const 15
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          br_if 4 (;@7;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i32.load offset=4
                          local.set 13
                          local.get 9
                          local.get 5
                          i32.load
                          local.get 12
                          i32.sub
                          local.get 17
                          i32.shr_s
                          local.tee 6
                          i32.lt_s
                          local.set 15
                        end
                        local.get 15
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 15
                          local.get 2
                          i32.const 128
                          i32.add
                          global.get 1
                          select
                          local.set 15
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 16
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 15
                            local.get 7
                            local.get 9
                            local.get 6
                            call $fn_77
                            i32.const 16
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 9
                          end
                          global.get 1
                          i32.const 1
                          local.get 9
                          select
                          i32.eqz
                          br_if 4 (;@7;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 22
                          i32.load offset=4
                          i32.const 2147483647
                          i32.and
                          local.set 9
                        end
                        local.get 9
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 9
                          local.get 2
                          i32.const 128
                          i32.add
                          global.get 1
                          select
                          local.set 9
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 17
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 9
                            i64.const 12884901888
                            local.get 7
                            local.get 6
                            i64.const 12884901888
                            i64.const 12884901888
                            local.get 34
                            local.get 5
                            local.get 11
                            call $fn_468
                            i32.const 17
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 9
                          end
                          global.get 1
                          i32.const 1
                          local.get 9
                          select
                          i32.eqz
                          br_if 4 (;@7;)
                        end
                        local.get 9
                        local.get 13
                        local.get 12
                        i32.sub
                        local.get 17
                        i32.shr_s
                        global.get 1
                        select
                        local.set 9
                        i32.const 0
                        local.get 19
                        local.get 21
                        global.get 1
                        select
                        local.tee 19
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        global.get 1
                        select
                        if  ;; label = @11
                          local.get 9
                          i64.extend_i32_s
                          local.set 26
                          local.get 6
                          local.get 9
                          i32.eq
                          if  ;; label = @12
                            local.get 7
                            local.get 26
                            local.get 23
                            call $fn_310
                            local.tee 24
                            i64.extend32_s
                            local.set 26
                          end
                          local.get 7
                          i32.load offset=4
                          local.set 6
                          br 2 (;@9;)
                        end
                        local.get 19
                        i32.eqz
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 10
                            i32.const 32
                            i32.and
                            i32.eqz
                            local.tee 6
                            br_if 2 (;@10;)
                            local.get 3
                            i32.load offset=24
                            local.tee 6
                            i64.load
                            local.tee 24
                            i64.const 4294967295
                            i64.gt_u
                            local.set 10
                          end
                          block  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 10
                              br_if 1 (;@12;)
                              local.get 3
                              i32.load offset=20
                              i32.load8_u offset=51
                              i32.const 8
                              i32.and
                              i32.eqz
                              local.tee 3
                              br_if 1 (;@12;)
                              local.get 9
                              i64.extend_i32_u
                              local.set 24
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 18
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 6
                              local.get 24
                              call $fn_34
                              i32.const 18
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            br_if 2 (;@10;)
                          end
                          local.get 24
                          local.get 9
                          i64.extend_i32_u
                          global.get 1
                          select
                          local.set 24
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 19
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            i32.const 89
                            local.get 24
                            call $fn_60
                            i32.const 19
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            i32.const 0
                            i32.lt_s
                            local.tee 3
                            br_if 5 (;@7;)
                          end
                        end
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 128
                      i32.add
                      local.set 6
                      local.get 7
                      i32.load offset=4
                      i32.const 2147483647
                      i32.and
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 20
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      local.get 7
                      local.get 9
                      local.get 3
                      call $fn_77
                      i32.const 20
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.const 1
                    local.get 3
                    select
                    i32.eqz
                    br_if 1 (;@7;)
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 21
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 30
                      call $fn_20
                      i32.const 21
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.tee 3
                      i32.const 16
                      i32.add
                      local.set 7
                      local.get 3
                      i32.load offset=4
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 22
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 7
                      local.get 5
                      local.get 3
                      call_indirect (type 0)
                      i32.const 22
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i64.const 12884901888
                      local.set 29
                      i64.const 12884901888
                      local.set 28
                      i64.const 12884901888
                      local.set 26
                      i64.const 12884901888
                      local.set 33
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 23
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      call $fn_61
                      i32.const 23
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 27
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 27
                      i64.const -4294967296
                      i64.and
                      local.tee 24
                      i64.const 12884901888
                      i64.ne
                      local.tee 3
                      br_if 5 (;@4;)
                    end
                  end
                  local.get 27
                  i64.const 25769803776
                  global.get 1
                  select
                  local.set 27
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 24
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 113
                    local.get 1
                    i32.const 0
                    call $fn_25
                    i32.const 24
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 33
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 33
                    i64.const -4294967296
                    i64.and
                    local.tee 24
                    i64.const 25769803776
                    i64.eq
                    local.set 3
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.const 1
                    local.get 3
                    select
                    i32.eqz
                    br_if 0 (;@8;)
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 25
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 33
                      call $fn_65
                      i32.const 25
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 33
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 33
                      i64.const -4294967296
                      i64.and
                      local.tee 24
                      i64.const 25769803776
                      i64.eq
                      local.tee 3
                      br_if 1 (;@8;)
                      local.get 33
                      i32.wrap_i64
                      local.tee 3
                      i32.const 103
                      i32.const 0
                      call $fn_110
                      i32.const -1
                      i32.eq
                      local.tee 7
                      i32.eqz
                      local.set 5
                      i32.const 0
                      local.set 6
                    end
                    local.get 5
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1
                        local.set 6
                        local.get 3
                        i32.const 117
                        i32.const 0
                        call $fn_110
                        i32.const 0
                        i32.lt_s
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 3
                          i32.const 118
                          i32.const 0
                          call $fn_110
                          i32.const -1
                          i32.xor
                          local.tee 3
                          i32.const 31
                          i32.shr_u
                        else
                          local.get 6
                        end
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.const 26
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        i32.const 89
                        i64.const 0
                        call $fn_60
                        i32.const 26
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
                        br_if 2 (;@8;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i64.const 12884901888
                      local.set 31
                      local.get 35
                      i32.wrap_i64
                      local.set 9
                      i64.const 12884901888
                      local.set 26
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        loop  ;; label = @11
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 27
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            local.get 35
                            call $fn_212
                            i32.const 27
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 24
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 24
                            i64.const -4294967296
                            i64.and
                            local.tee 27
                            i64.const 8589934592
                            i64.ne
                            local.set 3
                          end
                          block  ;; label = @12
                            local.get 3
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 27
                                i64.const 25769803776
                                i64.eq
                                local.tee 3
                                br_if 5 (;@9;)
                                i64.const 25769803776
                                local.set 27
                                local.get 2
                                i32.load offset=96
                                local.tee 3
                                br_if 5 (;@9;)
                                local.get 2
                                i32.load offset=88
                                local.tee 3
                                local.get 2
                                i32.load offset=92
                                i32.lt_s
                                local.set 5
                              end
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 5
                                  if  ;; label = @16
                                    local.get 2
                                    i32.load offset=52
                                    local.set 5
                                    br 2 (;@14;)
                                  end
                                  local.get 2
                                  i32.load offset=48
                                  local.set 5
                                  local.get 14
                                  local.get 2
                                  i32.load offset=52
                                  local.tee 12
                                  i32.eq
                                  local.set 11
                                  local.get 3
                                  i32.const 1
                                  i32.shr_s
                                  local.get 3
                                  i32.add
                                  i32.const 31
                                  i32.add
                                  i32.const -17
                                  i32.and
                                  local.tee 10
                                  i32.const 3
                                  i32.shl
                                  local.set 3
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 11
                                    global.get 1
                                    i32.const 2
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 12
                                      local.get 2
                                      i32.const 128
                                      i32.add
                                      global.get 1
                                      select
                                      local.set 12
                                      global.get 1
                                      i32.eqz
                                      local.get 8
                                      i32.const 28
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 5
                                        i32.const 0
                                        local.get 3
                                        local.get 12
                                        call $fn_196
                                        i32.const 28
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 5
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 5
                                        i32.eqz
                                        local.tee 3
                                        br_if 2 (;@16;)
                                        local.get 5
                                        local.get 14
                                        i64.load offset=24
                                        i64.store offset=24
                                        local.get 5
                                        local.get 14
                                        i64.load offset=16
                                        i64.store offset=16
                                        local.get 5
                                        local.get 14
                                        i64.load offset=8
                                        i64.store offset=8
                                        local.get 5
                                        local.get 14
                                        i64.load
                                        local.tee 30
                                        i64.store
                                        br 3 (;@15;)
                                      end
                                    end
                                    local.get 11
                                    local.get 2
                                    i32.const 128
                                    i32.add
                                    global.get 1
                                    select
                                    local.set 11
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 29
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 12
                                      local.get 3
                                      local.get 11
                                      call $fn_196
                                      i32.const 29
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 5
                                    end
                                    global.get 1
                                    i32.const 1
                                    local.get 5
                                    select
                                    i32.eqz
                                    br_if 1 (;@15;)
                                  end
                                  local.get 3
                                  local.get 2
                                  i32.const 48
                                  i32.add
                                  global.get 1
                                  select
                                  local.set 3
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 30
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 3
                                    call $fn_616
                                    i32.const 30
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 2
                                    i32.load offset=48
                                    local.set 3
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 31
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 3
                                    local.get 24
                                    call $fn_20
                                    i32.const 31
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const -1
                                    i32.store offset=96
                                    br 7 (;@9;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  local.get 5
                                  i32.store offset=52
                                  local.get 2
                                  local.get 10
                                  local.get 2
                                  i32.load offset=128
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.store offset=92
                                  local.get 2
                                  i32.load offset=88
                                  local.set 3
                                end
                              end
                              global.get 1
                              if (result i64)  ;; label = @14
                                local.get 26
                              else
                                local.get 2
                                local.get 3
                                i32.const 1
                                i32.add
                                local.tee 10
                                i32.store offset=88
                                local.get 5
                                local.get 3
                                i32.const 3
                                i32.shl
                                i32.add
                                local.get 24
                                i64.store
                                local.get 7
                                i32.eqz
                                local.tee 3
                                br_if 2 (;@12;)
                                i64.const 12884901888
                              end
                              local.set 26
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 5
                              i64.const 12884901888
                              local.set 29
                              i64.const 12884901888
                              local.set 28
                              i32.const 0
                              local.set 3
                            end
                            loop  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i32.load offset=88
                                local.get 3
                                i32.gt_s
                                local.set 7
                              end
                              local.get 7
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  local.tee 10
                                  local.get 2
                                  i32.load offset=52
                                  i32.add
                                  local.tee 6
                                  i64.load
                                  local.set 36
                                  local.get 2
                                  i32.const 44
                                  i32.add
                                  local.set 7
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 32
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 7
                                  local.get 36
                                  call $fn_220
                                  i32.const 32
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 7
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  i32.const 0
                                  i32.lt_s
                                  local.tee 7
                                  br_if 5 (;@10;)
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 33
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 26
                                  call $fn_20
                                  i32.const 33
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                local.get 27
                                i64.const 25769803776
                                global.get 1
                                select
                                local.set 27
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 34
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 36
                                  i64.const 0
                                  call $fn_81
                                  i32.const 34
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 35
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_65
                                  i32.const 35
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 26
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 26
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 1
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 7
                                  br_if 11 (;@4;)
                                  local.get 2
                                  i32.const 32
                                  i32.add
                                  local.set 7
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 36
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 36
                                  i32.const 91
                                  local.get 36
                                  i32.const 0
                                  call $fn_25
                                  i32.const 36
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 37
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 7
                                  local.get 1
                                  call $fn_175
                                  i32.const 37
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 7
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  br_if 11 (;@4;)
                                  block  ;; label = @16
                                    local.get 2
                                    i64.load offset=32
                                    local.tee 24
                                    local.get 9
                                    i64.load32_u offset=4
                                    local.tee 1
                                    i64.const 2147483647
                                    i64.and
                                    local.tee 27
                                    i64.le_s
                                    local.tee 7
                                    if  ;; label = @17
                                      local.get 24
                                      i64.const 0
                                      i64.ge_s
                                      local.tee 7
                                      br_if 1 (;@16;)
                                      i64.const 0
                                      local.set 27
                                    end
                                    local.get 2
                                    local.get 27
                                    i64.store offset=32
                                    local.get 27
                                    local.set 24
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 38
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 28
                                  call $fn_20
                                  i32.const 38
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                local.get 27
                                i64.const 25769803776
                                global.get 1
                                select
                                local.set 27
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 39
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  call $fn_67
                                  i32.const 39
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 28
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 28
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 7
                                  if  ;; label = @16
                                    i64.const 25769803776
                                    local.set 28
                                    br 12 (;@4;)
                                  end
                                  local.get 26
                                  i64.const -38654705664
                                  i64.ge_u
                                  local.tee 7
                                  if  ;; label = @16
                                    local.get 26
                                    i32.wrap_i64
                                    local.tee 7
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    local.set 6
                                    local.get 7
                                    local.get 6
                                    i32.store
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 40
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 28
                                  i64.const 0
                                  local.get 26
                                  i32.const 16391
                                  call $fn_161
                                  i32.const 40
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 7
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  i32.const 0
                                  i32.lt_s
                                  local.tee 7
                                  br_if 11 (;@4;)
                                  local.get 2
                                  i32.load offset=44
                                  local.tee 7
                                  i32.const 1
                                  i32.le_u
                                  local.set 6
                                  i32.const 1
                                  local.get 7
                                  local.get 6
                                  select
                                  local.tee 7
                                  i64.extend_i32_u
                                  local.set 38
                                  i64.const 1
                                  local.set 1
                                end
                                loop  ;; label = @15
                                  local.get 6
                                  local.get 1
                                  local.get 38
                                  i64.ne
                                  global.get 1
                                  select
                                  local.tee 6
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 41
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 36
                                      local.get 1
                                      call $via_QTS_Dump_115
                                      i32.const 41
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 32
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 32
                                      i64.const -4294967296
                                      i64.and
                                      local.tee 30
                                      i64.const 12884901888
                                      i64.ne
                                      local.set 6
                                    end
                                    local.get 6
                                    global.get 1
                                    i32.const 2
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 30
                                        i64.const 25769803776
                                        i64.eq
                                        local.tee 6
                                        if  ;; label = @19
                                          local.get 30
                                          local.set 27
                                          br 15 (;@4;)
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 8
                                      i32.const 42
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 32
                                        call $fn_65
                                        i32.const 42
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 32
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 32
                                        i64.const -4294967296
                                        i64.and
                                        local.tee 30
                                        i64.const 25769803776
                                        i64.eq
                                        local.tee 6
                                        br_if 8 (;@10;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 43
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 28
                                      local.get 1
                                      local.get 32
                                      call $fn_101
                                      i32.const 43
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 6
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 1
                                      i64.const 1
                                      i64.add
                                      local.set 1
                                      local.get 6
                                      i32.const 0
                                      i32.ge_s
                                      local.tee 6
                                      br_if 2 (;@15;)
                                      br 13 (;@4;)
                                    end
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 44
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 31
                                  call $fn_20
                                  i32.const 44
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                local.get 8
                                i32.const 45
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 36
                                  i32.const 139
                                  local.get 36
                                  i32.const 0
                                  call $fn_25
                                  i32.const 45
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 31
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 31
                                  i64.const -4294967296
                                  i64.and
                                  local.tee 1
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 6
                                  br_if 11 (;@4;)
                                end
                                block  ;; label = @15
                                  local.get 18
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 46
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 28
                                      local.get 38
                                      local.get 24
                                      call $fn_101
                                      i32.const 46
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 6
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 0
                                      i32.lt_s
                                      br_if 13 (;@4;)
                                      local.get 35
                                      i64.const -38654705664
                                      i64.ge_u
                                      if  ;; label = @18
                                        local.get 9
                                        local.get 9
                                        i32.load
                                        i32.const 1
                                        i32.add
                                        i32.store
                                      end
                                      local.get 7
                                      i32.const 1
                                      i32.add
                                      local.tee 6
                                      i64.extend_i32_u
                                      local.set 30
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 47
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 28
                                      local.get 30
                                      local.get 35
                                      call $fn_101
                                      i32.const 47
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 6
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 0
                                      i32.lt_s
                                      br_if 13 (;@4;)
                                      local.get 1
                                      i64.const 12884901888
                                      i64.ne
                                      local.set 6
                                    end
                                    local.get 6
                                    global.get 1
                                    i32.const 2
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 31
                                        i64.const -38654705664
                                        i64.ge_u
                                        local.tee 6
                                        if  ;; label = @19
                                          local.get 31
                                          i32.wrap_i64
                                          local.tee 6
                                          i32.load
                                          i32.const 1
                                          i32.add
                                          local.set 10
                                          local.get 6
                                          local.get 10
                                          i32.store
                                        end
                                        local.get 7
                                        i32.const 2
                                        i32.add
                                        local.tee 7
                                        i64.extend_i32_u
                                        local.set 1
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 8
                                      i32.const 48
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 28
                                        local.get 1
                                        local.get 31
                                        call $fn_101
                                        i32.const 48
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 7
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 7
                                        i32.const 0
                                        i32.lt_s
                                        local.tee 7
                                        br_if 14 (;@4;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 28
                                      i64.store offset=136
                                      local.get 2
                                      i64.const 12884901888
                                      i64.store offset=128
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 49
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 29
                                      call $fn_20
                                      i32.const 49
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    local.get 7
                                    local.get 2
                                    i32.const 128
                                    i32.add
                                    global.get 1
                                    select
                                    local.set 7
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 50
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 37
                                      local.get 0
                                      local.get 7
                                      i32.const 0
                                      call $fn_425
                                      i32.const 50
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 1
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 51
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 1
                                      call $fn_65
                                      i32.const 51
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 29
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 1 (;@15;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    i64.const 12884901888
                                    local.set 32
                                    local.get 1
                                    i64.const 12884901888
                                    i64.ne
                                    local.set 7
                                  end
                                  local.get 7
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    local.get 8
                                    i32.const 52
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 31
                                      call $fn_39
                                      i32.const 52
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                      local.set 32
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 32
                                      i64.const -4294967296
                                      i64.and
                                      local.tee 1
                                      i64.const 25769803776
                                      i64.eq
                                      local.tee 7
                                      br_if 13 (;@4;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 53
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 29
                                    call $fn_20
                                    i32.const 53
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  local.get 6
                                  local.get 2
                                  i32.const 8
                                  i32.add
                                  global.get 1
                                  select
                                  local.set 6
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 54
                                  i32.eq
                                  i32.or
                                  if (result i32)  ;; label = @16
                                    local.get 0
                                    local.get 6
                                    i32.const 0
                                    call $fn_68
                                    i32.const 54
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  else
                                    local.get 7
                                  end
                                  local.get 24
                                  i32.wrap_i64
                                  global.get 1
                                  select
                                  local.set 7
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 55
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 6
                                    local.get 26
                                    local.get 9
                                    local.get 7
                                    local.get 28
                                    local.get 32
                                    local.get 34
                                    i32.const 0
                                    i32.const 0
                                    call $fn_468
                                    i32.const 55
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 7
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 56
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 6
                                    call $fn_61
                                    i32.const 56
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 29
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 57
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 32
                                    call $fn_20
                                    i32.const 57
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.const 1
                                  local.get 7
                                  select
                                  i32.eqz
                                  br_if 11 (;@4;)
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 29
                                  i64.const -4294967296
                                  i64.and
                                  i64.const 25769803776
                                  i64.eq
                                  local.tee 7
                                  br_if 11 (;@4;)
                                  local.get 24
                                  local.get 5
                                  i64.extend_i32_s
                                  local.tee 1
                                  i64.ge_s
                                  local.set 7
                                end
                                local.get 7
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 5
                                    local.set 7
                                    local.get 24
                                    i32.wrap_i64
                                    local.set 5
                                    local.get 2
                                    i32.const 104
                                    i32.add
                                    local.set 6
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 58
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 9
                                    local.get 7
                                    local.get 5
                                    call $fn_77
                                    i32.const 58
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 7
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 8
                                  i32.const 59
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 29
                                    call $fn_141
                                    i32.const 59
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 7
                                  end
                                  global.get 1
                                  if (result i32)  ;; label = @16
                                    local.get 5
                                  else
                                    local.get 26
                                    i32.wrap_i64
                                    i32.load offset=4
                                    i32.const 2147483647
                                    i32.and
                                    local.tee 7
                                    local.get 5
                                    i32.add
                                  end
                                  local.set 5
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  br 2 (;@13;)
                                end
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 9
                              i32.load offset=4
                              i32.const 2147483647
                              i32.and
                              local.set 7
                              local.get 2
                              i32.const 104
                              i32.add
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 60
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 3
                              local.get 9
                              local.get 5
                              local.get 7
                              call $fn_77
                              i32.const 60
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 5
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 61
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 3
                              call $fn_61
                              i32.const 61
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 27
                            end
                            global.get 1
                            i32.eqz
                            br_if 9 (;@3;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 62
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 26
                            call $fn_20
                            i32.const 62
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          local.get 29
                          i64.const 12884901888
                          global.get 1
                          select
                          local.set 29
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 63
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 24
                            i64.const 0
                            call $fn_81
                            i32.const 63
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 24
                          end
                          global.get 1
                          i32.eqz
                          local.get 8
                          i32.const 64
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 24
                            call $fn_65
                            i32.const 64
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 26
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 26
                            i64.const -4294967296
                            i64.and
                            local.tee 24
                            i64.const -30064771072
                            i64.ne
                            local.set 3
                          end
                          block  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              if  ;; label = @14
                                local.get 24
                                i64.const 25769803776
                                i64.ne
                                local.tee 3
                                br_if 3 (;@11;)
                                local.get 24
                                local.set 27
                                br 2 (;@12;)
                              end
                              local.get 26
                              i32.wrap_i64
                              i32.load offset=4
                              i32.const 2147483647
                              i32.and
                              local.tee 3
                              br_if 2 (;@11;)
                              local.get 2
                              i32.const 128
                              i32.add
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 65
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.const 89
                              local.get 1
                              i32.const 0
                              call $fn_25
                              i32.const 65
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 24
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 66
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 3
                              local.get 24
                              call $fn_175
                              i32.const 66
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 0
                              i32.lt_s
                              local.tee 3
                              br_if 1 (;@12;)
                              block (result i64)  ;; label = @14
                                local.get 9
                                local.get 2
                                i64.load offset=128
                                local.get 6
                                call $fn_310
                                local.tee 24
                                i64.const 2147483648
                                i64.add
                                local.tee 30
                                i64.const 4294967295
                                i64.le_u
                                local.tee 3
                                if  ;; label = @15
                                  local.get 24
                                  i64.const 4294967295
                                  i64.and
                                  br 1 (;@14;)
                                end
                                i64.const -42949672960
                                local.get 24
                                f64.convert_i64_s
                                i64.reinterpret_f64
                                local.tee 24
                                i64.const 9221120279990763520
                                i64.sub
                                local.tee 30
                                local.get 24
                                i64.const 9223372036854775807
                                i64.and
                                i64.const 9218868437227405312
                                i64.gt_u
                                local.tee 3
                                select
                              end
                              local.set 24
                            end
                            global.get 1
                            i32.eqz
                            local.get 8
                            i32.const 67
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.const 89
                              local.get 24
                              call $fn_60
                              i32.const 67
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 0
                              i32.ge_s
                              local.tee 3
                              br_if 2 (;@11;)
                            end
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i64.const 12884901888
                          local.set 28
                          br 7 (;@4;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i64.const 25769803776
                        local.set 27
                        br 6 (;@4;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i64.const 12884901888
                      local.set 29
                      i64.const 12884901888
                      local.set 28
                      br 5 (;@4;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i64.const 12884901888
                    local.set 31
                    i64.const 12884901888
                    local.set 29
                    i64.const 12884901888
                    local.set 28
                    i64.const 12884901888
                    local.set 26
                    br 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 68
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 30
                  call $fn_20
                  i32.const 68
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=16
                  local.tee 3
                  i32.const 16
                  i32.add
                  local.set 7
                  local.get 3
                  i32.load offset=4
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 69
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 7
                  local.get 5
                  local.get 3
                  call_indirect (type 0)
                  i32.const 69
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.load offset=128
                  i32.load offset=16
                  local.tee 3
                  i32.const 16
                  i32.add
                  local.set 5
                  local.get 2
                  i32.load offset=132
                  local.set 7
                  local.get 3
                  i32.load offset=4
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 70
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 5
                  local.get 7
                  local.get 3
                  call_indirect (type 0)
                  i32.const 70
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              if (result i64)  ;; label = @6
                local.get 26
              else
                i64.const 12884901888
                local.set 29
                i64.const 12884901888
                local.set 28
                i64.const 12884901888
              end
            end
            local.set 26
            local.get 33
            i64.const 12884901888
            global.get 1
            select
            local.set 33
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=104
            i32.load offset=16
            local.tee 3
            i32.const 16
            i32.add
            local.set 5
            local.get 2
            i32.load offset=108
            local.set 7
            local.get 3
            i32.load offset=4
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 71
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 7
            local.get 3
            call_indirect (type 0)
            i32.const 71
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 3
        local.get 2
        i32.const 48
        i32.add
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 8
        i32.const 72
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          call $fn_616
          i32.const 72
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 73
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 34
          call $fn_20
          i32.const 73
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 74
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 26
          call $fn_20
          i32.const 74
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 75
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 33
          call $fn_20
          i32.const 75
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 76
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 28
          call $fn_20
          i32.const 76
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 77
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 29
          call $fn_20
          i32.const 77
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 78
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 31
          call $fn_20
          i32.const 78
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 79
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 35
          call $fn_20
          i32.const 79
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
        i32.const 176
        i32.add
        global.set 0
        local.get 27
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
    local.get 7
    i32.store offset=28
    local.get 4
    local.get 24
    i64.store offset=32 align=4
    local.get 4
    local.get 9
    i32.store offset=40
    local.get 4
    local.get 26
    i64.store offset=44 align=4
    local.get 4
    local.get 27
    i64.store offset=52 align=4
    local.get 4
    local.get 28
    i64.store offset=60 align=4
    local.get 4
    local.get 10
    i32.store offset=68
    local.get 4
    local.get 29
    i64.store offset=72 align=4
    local.get 4
    local.get 30
    i64.store offset=80 align=4
    local.get 4
    local.get 31
    i64.store offset=88 align=4
    local.get 4
    local.get 32
    i64.store offset=96 align=4
    local.get 4
    local.get 11
    i32.store offset=104
    local.get 4
    local.get 12
    i32.store offset=108
    local.get 4
    local.get 33
    i64.store offset=112 align=4
    local.get 4
    local.get 34
    i64.store offset=120 align=4
    local.get 4
    local.get 13
    i32.store offset=128
    local.get 4
    local.get 35
    i64.store offset=132 align=4
    local.get 4
    local.get 36
    i64.store offset=140 align=4
    local.get 4
    local.get 14
    i32.store offset=148
    local.get 4
    local.get 15
    i32.store offset=152
    local.get 4
    local.get 37
    i64.store offset=156 align=4
    local.get 4
    local.get 16
    i32.store offset=164
    local.get 4
    local.get 17
    i32.store offset=168
    local.get 4
    local.get 18
    i32.store offset=172
    local.get 4
    local.get 19
    i32.store offset=176
    local.get 4
    local.get 38
    i64.store offset=180 align=4
    local.get 4
    local.get 20
    i32.store offset=188
    local.get 4
    local.get 21
    i32.store offset=192
    local.get 4
    local.get 22
    i32.store offset=196
    local.get 4
    local.get 23
    i32.store offset=200
    global.get 2
    global.get 2
    i32.load
    i32.const 204
    i32.add
    i32.store
    i64.const 0)
  ;; Function 879
  ;; Initial table slot: 182
  (func $fn_879 (type 2) (param i32 i64 i32 i32) (result i64)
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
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
              call $fn_38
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
          local.get 3
          local.get 2
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 0
            call $fn_68
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            i32.const 47
            call $fn_54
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
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 112
            local.get 1
            i32.const 0
            call $fn_25
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 8
            call $via_QTS_Dump_174
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 5
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 6
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              i32.const 47
              call $fn_54
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 113
              local.get 1
              i32.const 0
              call $fn_25
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 1
              call $via_QTS_Dump_174
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.const 1
            local.get 0
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 6
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              call $fn_61
              i32.const 8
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
            local.get 2
            i32.load offset=8
            i32.load offset=16
            local.tee 0
            i32.const 16
            i32.add
            local.set 3
            local.get 2
            i32.load offset=12
            local.set 5
            local.get 0
            i32.load offset=4
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 5
            local.get 0
            call_indirect (type 0)
            i32.const 9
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
    local.get 8
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 880
  ;; Initial table slot: 181
  (func $fn_880 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 28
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
      i64.load offset=16 align=4
      local.set 6
      local.get 4
      i32.load offset=24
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
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 6
        call $fn_212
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
        local.tee 6
        i64.const 25769803776
        i64.ne
        local.set 2
      end
      i64.const 25769803776
      local.get 4
      local.get 2
      global.get 1
      select
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        if (result i64)  ;; label = @3
          local.get 1
        else
          local.get 6
          i64.const 8589934592
          i64.ne
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
        end
      else
        local.get 1
      end
      global.get 1
      i32.eqz
      local.get 4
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
    local.get 6
    i64.store offset=16 align=4
    local.get 3
    local.get 4
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 881
  ;; Initial table slot: 180
  (func $fn_881 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 56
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
      local.set 7
      local.get 4
      i32.load offset=28
      local.set 6
      local.get 4
      i64.load offset=32 align=4
      local.set 8
      local.get 4
      i64.load offset=40 align=4
      local.set 9
      local.get 4
      i64.load offset=48 align=4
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
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_380
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      local.get 6
      local.get 2
      i32.eqz
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 3
            i64.load offset=8
            local.set 9
            local.get 3
            i64.load
            local.tee 7
            i64.const -4294967296
            i64.lt_u
            local.set 3
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                if (result i32)  ;; label = @7
                  local.get 6
                else
                  local.get 3
                  br_if 1 (;@6;)
                  local.get 7
                  i32.wrap_i64
                  local.tee 3
                  i32.load16_u offset=6
                  i32.const 18
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 9
                  i64.const -4294967296
                  i64.and
                  local.tee 7
                  i64.const 12884901888
                  i64.ne
                end
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 18115
                    i32.const 0
                    call $fn_23
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i64.const 25769803776
                    return
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.load offset=32
                  local.tee 4
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 6
                  local.get 4
                  local.get 6
                  i32.store
                  local.get 3
                  i32.load offset=36
                  local.tee 3
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 6
                  local.get 3
                  local.get 6
                  i32.store
                  local.get 4
                  i64.extend_i32_u
                  local.set 7
                  local.get 3
                  i64.extend_i32_u
                  local.set 9
                  br 2 (;@5;)
                end
              end
              block  ;; label = @6
                global.get 1
                if (result i32)  ;; label = @7
                  local.get 3
                else
                  i64.const 12884901888
                  local.set 10
                  local.get 7
                  i64.const -4294967296
                  i64.and
                  local.tee 8
                  i64.const 12884901888
                  i64.eq
                end
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 5
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 47
                    call $fn_52
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 5
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  call $fn_41
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 7
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 7
                i64.const -4294967296
                i64.and
                local.tee 8
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                i64.const 25769803776
                local.set 10
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 9
                call $fn_475
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 9
              end
              global.get 1
              i32.eqz
              local.get 9
              i64.const 25769803776
              i64.eq
              i32.and
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i64.load32_u
              i64.const -30064771072
              i64.or
              local.set 8
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              call $fn_20
              i32.const 5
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
              i64.load32_u offset=4
              i64.const -30064771072
              i64.or
              local.set 8
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              call $fn_20
              i32.const 6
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
              local.get 9
              i64.store32 offset=4
              local.get 2
              local.get 7
              i64.store32
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 89
              i64.const 0
              call $fn_60
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 1
              i64.const -38654705664
              i64.lt_u
              br_if 3 (;@2;)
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
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
            i32.const 8
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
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
    local.get 7
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 8
    i64.store offset=32 align=4
    local.get 4
    local.get 9
    i64.store offset=40 align=4
    local.get 4
    local.get 10
    i64.store offset=48 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i64.const 0)

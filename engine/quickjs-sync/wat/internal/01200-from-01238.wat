  ;; Function 1238
  ;; Initial table slot: 295
  (func $fn_1238 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    local.get 2
    i32.const 4
    i32.shl
    i32.const 32
    i32.add
    call $fn_39
    local.tee 4
    if  ;; label = @1
      local.get 4
      i64.const 12884901888
      i64.store offset=24
      local.get 4
      i64.const 12884901888
      i64.store offset=16
      local.get 4
      i64.const 0
      i64.store
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.set 7
      local.get 4
      i32.const 32
      i32.add
      local.set 6
      i32.const 0
      local.set 2
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 7
          i32.ne
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 1
            i64.const -4294967297
            i64.le_u
            if  ;; label = @5
              local.get 0
              call $fn_37
              br 3 (;@2;)
            end
            local.get 0
            local.get 1
            i32.const 226
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 9
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 9
            call $fn_48
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.tee 5
              local.get 5
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 6
              local.get 4
              i32.load offset=4
              local.tee 5
              i32.const 3
              i32.shl
              i32.add
              local.tee 8
              local.get 1
              i64.store
              local.get 4
              local.get 5
              i32.const 2
              i32.add
              i32.store offset=4
              local.get 8
              local.get 9
              i64.store offset=8
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              br 2 (;@3;)
            else
              local.get 0
              i32.const 10953
              i32.const 0
              call $fn_22
              local.get 0
              local.get 9
              call $fn_19
              br 3 (;@2;)
            end
            unreachable
          end
        end
        local.get 0
        i32.const 40
        call $fn_136
        local.tee 1
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 1
        i64.const -4294967296
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.get 4
          i32.store offset=32
        end
        local.get 1
        return
      end
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.load offset=4
        i32.ge_s
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          call $fn_19
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 4
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end
    i64.const 25769803776)
  ;; Function 1239
  ;; Initial table slot: 302
  (func $fn_1239 (type 21) (param i32 i64 i64) (result i64)
    (local i32 i64)
    local.get 1
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=56
    i64.load offset=312
    call $fn_69
    if  ;; label = @1
      local.get 0
      i32.const 3394
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 232
      call $fn_826
      local.tee 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 2
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 2
            i32.wrap_i64
            local.tee 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 0
          local.get 1
          i32.const 232
          local.get 2
          call $fn_59
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 2
          i32.wrap_i64
          local.tee 3
          local.get 3
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 0
        local.get 1
        i32.const 232
        local.get 2
        i32.const 7
        call $fn_30
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
      end
      i64.const 12884901888
      local.set 4
    end
    local.get 4)
  ;; Function 1240
  ;; Initial table slot: 301
  (func $fn_1240 (type 7) (param i32 i64) (result i64)
    local.get 0
    i32.const 197
    call $fn_51)
  ;; Function 1241
  ;; Initial table slot: 300
  (func $fn_1241 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        local.set 5
        br 1 (;@1;)
      end
      i64.const 25769803776
      local.set 5
      local.get 0
      local.get 1
      i32.const 110
      local.get 1
      i32.const 0
      call $fn_24
      local.tee 7
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        call $fn_66
        local.tee 6
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          local.get 1
          local.get 7
          local.get 2
          i32.const 12
          i32.add
          call $fn_57
          local.tee 8
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=12
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 4
            local.get 8
            call $fn_100
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 4
            i64.const 1
            i64.add
            local.set 4
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 6
        i32.const 50
        local.get 4
        i32.wrap_i64
        local.tee 3
        i32.const 0
        i32.ge_s
        if (result i64)  ;; label = @3
          local.get 4
          i64.const 2147483647
          i64.and
        else
          i64.const -42949672960
          local.get 3
          f64.convert_i32_u
          i64.reinterpret_f64
          local.tee 1
          i64.const 9221120279990763520
          i64.sub
          local.get 1
          i64.const 9218868437227405312
          i64.gt_u
          select
        end
        call $fn_59
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 7
        call $fn_19
        local.get 6
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      local.get 6
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1242
  ;; Initial table slot: 299
  (func $fn_1242 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967297
        i64.le_u
        if  ;; label = @3
          local.get 0
          call $fn_37
          br 1 (;@2;)
        end
        i64.const 12884901888
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 3
            i64.load
            call $fn_79
            if  ;; label = @5
              i64.const 12884901888
              local.set 8
              i64.const 12884901888
              local.set 9
              br 1 (;@4;)
            end
            local.get 3
            i64.load
            local.tee 9
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 9
              i32.wrap_i64
              local.tee 5
              local.get 5
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            local.get 1
            i32.const 110
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 8
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 2
                i32.ge_s
                if  ;; label = @7
                  local.get 3
                  i64.load offset=8
                  local.tee 6
                  i64.const -38654705664
                  i64.lt_u
                  br_if 1 (;@6;)
                  local.get 6
                  i32.wrap_i64
                  local.tee 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  br 1 (;@6;)
                end
                local.get 0
                local.get 1
                local.get 8
                local.get 4
                i32.const 12
                i32.add
                call $fn_57
                local.tee 6
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 4
                i32.load offset=12
                br_if 1 (;@5;)
                i64.const 1
                local.set 7
              end
              loop  ;; label = @6
                local.get 0
                local.get 1
                local.get 8
                local.get 4
                i32.const 12
                i32.add
                call $fn_57
                local.tee 12
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 3 (;@3;)
                local.get 4
                i32.load offset=12
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.set 11
                  local.get 7
                  i64.const 2147483648
                  i64.ge_u
                  if  ;; label = @8
                    i64.const -42949672960
                    local.get 7
                    f64.convert_i64_u
                    i64.reinterpret_f64
                    local.tee 10
                    i64.const 9221120279990763520
                    i64.sub
                    local.get 10
                    i64.const 9218868437227405312
                    i64.gt_u
                    select
                    local.set 11
                  end
                  local.get 4
                  local.get 11
                  i64.store offset=32
                  local.get 4
                  local.get 12
                  i64.store offset=24
                  local.get 4
                  local.get 6
                  i64.store offset=16
                  local.get 0
                  local.get 9
                  i64.const 12884901888
                  i32.const 3
                  local.get 4
                  i32.const 16
                  i32.add
                  call $fn_28
                  local.set 10
                  local.get 0
                  local.get 12
                  call $fn_19
                  local.get 0
                  local.get 11
                  call $fn_19
                  local.get 10
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  br_if 3 (;@4;)
                  local.get 0
                  local.get 6
                  call $fn_19
                  local.get 7
                  i64.const 1
                  i64.add
                  local.set 7
                  local.get 10
                  local.set 6
                  br 1 (;@6;)
                end
              end
              local.get 0
              local.get 9
              call $fn_19
              local.get 0
              local.get 8
              call $fn_19
              br 4 (;@1;)
            end
            local.get 0
            i32.const 8759
            i32.const 0
            call $fn_22
          end
          local.get 0
          local.get 1
          i32.const 1
          call $fn_68
          drop
        end
        local.get 0
        local.get 6
        call $fn_19
        local.get 0
        local.get 9
        call $fn_19
        local.get 0
        local.get 8
        call $fn_19
      end
      i64.const 25769803776
      local.set 6
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1243
  ;; Initial table slot: 298
  (func $fn_1243 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i64.const -4294967297
            i64.le_u
            if  ;; label = @5
              local.get 0
              call $fn_37
              br 1 (;@4;)
            end
            i64.const 12884901888
            local.set 10
            i64.const 12884901888
            local.set 9
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 3
                i64.load
                call $fn_79
                br_if 0 (;@6;)
                local.get 3
                i64.load
                local.tee 9
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 9
                  i32.wrap_i64
                  local.tee 3
                  local.get 3
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 1
                i32.const 110
                local.get 1
                i32.const 0
                call $fn_24
                local.tee 10
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.sub
                          br_table 0 (;@11;) 4 (;@7;) 1 (;@10;) 4 (;@7;) 2 (;@9;) 4 (;@7;) 3 (;@8;) 4 (;@7;)
                        end
                        loop  ;; label = @11
                          local.get 0
                          local.get 1
                          local.get 10
                          local.get 2
                          i32.const 12
                          i32.add
                          call $fn_57
                          local.tee 7
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.eq
                          br_if 6 (;@5;)
                          local.get 2
                          i32.load offset=12
                          if  ;; label = @12
                            i64.const 4294967297
                            local.set 5
                            br 10 (;@2;)
                          end
                          local.get 5
                          local.set 6
                          local.get 5
                          i64.const 2147483648
                          i64.ge_u
                          if  ;; label = @12
                            i64.const -42949672960
                            local.get 5
                            f64.convert_i64_u
                            i64.reinterpret_f64
                            local.tee 6
                            i64.const 9221120279990763520
                            i64.sub
                            local.get 6
                            i64.const 9218868437227405312
                            i64.gt_u
                            select
                            local.set 6
                          end
                          local.get 2
                          local.get 6
                          i64.store offset=24
                          local.get 2
                          local.get 7
                          i64.store offset=16
                          local.get 0
                          local.get 9
                          i64.const 12884901888
                          i32.const 2
                          local.get 2
                          i32.const 16
                          i32.add
                          call $fn_28
                          local.set 8
                          local.get 0
                          local.get 7
                          call $fn_19
                          local.get 0
                          local.get 6
                          call $fn_19
                          local.get 8
                          i64.const -4294967296
                          i64.and
                          i64.const 25769803776
                          i64.eq
                          br_if 5 (;@6;)
                          local.get 5
                          i64.const 1
                          i64.add
                          local.set 5
                          local.get 0
                          local.get 8
                          call $fn_45
                          br_if 0 (;@11;)
                        end
                        i64.const 25769803776
                        i64.const 4294967296
                        local.get 0
                        local.get 1
                        i32.const 0
                        call $fn_68
                        i32.const 0
                        i32.lt_s
                        select
                        local.set 5
                        br 8 (;@2;)
                      end
                      loop  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 10
                        local.get 2
                        i32.const 12
                        i32.add
                        call $fn_57
                        local.tee 5
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        br_if 5 (;@5;)
                        local.get 2
                        i32.load offset=12
                        br_if 7 (;@3;)
                        local.get 6
                        local.set 7
                        local.get 6
                        i64.const 2147483648
                        i64.ge_u
                        if  ;; label = @11
                          i64.const -42949672960
                          local.get 6
                          f64.convert_i64_u
                          i64.reinterpret_f64
                          local.tee 7
                          i64.const 9221120279990763520
                          i64.sub
                          local.get 7
                          i64.const 9218868437227405312
                          i64.gt_u
                          select
                          local.set 7
                        end
                        local.get 2
                        local.get 7
                        i64.store offset=24
                        local.get 2
                        local.get 5
                        i64.store offset=16
                        local.get 0
                        local.get 9
                        i64.const 12884901888
                        i32.const 2
                        local.get 2
                        i32.const 16
                        i32.add
                        call $fn_28
                        local.set 8
                        local.get 0
                        local.get 7
                        call $fn_19
                        local.get 8
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        if  ;; label = @11
                          local.get 0
                          local.get 5
                          call $fn_19
                          br 5 (;@6;)
                        end
                        local.get 0
                        local.get 8
                        call $fn_45
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          i32.const 0
                          call $fn_68
                          i32.const 0
                          i32.ge_s
                          br_if 9 (;@2;)
                          local.get 0
                          local.get 5
                          call $fn_19
                          i64.const 25769803776
                          local.set 5
                          br 9 (;@2;)
                        else
                          local.get 0
                          local.get 5
                          call $fn_19
                          local.get 6
                          i64.const 1
                          i64.add
                          local.set 6
                          br 1 (;@10;)
                        end
                        unreachable
                      end
                      unreachable
                    end
                    loop  ;; label = @9
                      local.get 0
                      local.get 1
                      local.get 10
                      local.get 2
                      i32.const 12
                      i32.add
                      call $fn_57
                      local.tee 7
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 4 (;@5;)
                      local.get 2
                      i32.load offset=12
                      br_if 6 (;@3;)
                      local.get 5
                      local.set 6
                      local.get 5
                      i64.const 2147483648
                      i64.ge_u
                      if  ;; label = @10
                        i64.const -42949672960
                        local.get 5
                        f64.convert_i64_u
                        i64.reinterpret_f64
                        local.tee 6
                        i64.const 9221120279990763520
                        i64.sub
                        local.get 6
                        i64.const 9218868437227405312
                        i64.gt_u
                        select
                        local.set 6
                      end
                      local.get 2
                      local.get 6
                      i64.store offset=24
                      local.get 2
                      local.get 7
                      i64.store offset=16
                      local.get 0
                      local.get 9
                      i64.const 12884901888
                      i32.const 2
                      local.get 2
                      i32.const 16
                      i32.add
                      call $fn_28
                      local.set 8
                      local.get 0
                      local.get 7
                      call $fn_19
                      local.get 0
                      local.get 6
                      call $fn_19
                      local.get 8
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 3 (;@6;)
                      local.get 0
                      local.get 8
                      call $fn_19
                      local.get 5
                      i64.const 1
                      i64.add
                      local.set 5
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  loop  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 10
                    local.get 2
                    i32.const 12
                    i32.add
                    call $fn_57
                    local.tee 7
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 3 (;@5;)
                    local.get 2
                    i32.load offset=12
                    if  ;; label = @9
                      i64.const 4294967296
                      local.set 5
                      br 7 (;@2;)
                    end
                    local.get 5
                    local.set 6
                    local.get 5
                    i64.const 2147483648
                    i64.ge_u
                    if  ;; label = @9
                      i64.const -42949672960
                      local.get 5
                      f64.convert_i64_u
                      i64.reinterpret_f64
                      local.tee 6
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 6
                      i64.const 9218868437227405312
                      i64.gt_u
                      select
                      local.set 6
                    end
                    local.get 2
                    local.get 6
                    i64.store offset=24
                    local.get 2
                    local.get 7
                    i64.store offset=16
                    local.get 0
                    local.get 9
                    i64.const 12884901888
                    i32.const 2
                    local.get 2
                    i32.const 16
                    i32.add
                    call $fn_28
                    local.set 8
                    local.get 0
                    local.get 7
                    call $fn_19
                    local.get 0
                    local.get 6
                    call $fn_19
                    local.get 8
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 2 (;@6;)
                    local.get 5
                    i64.const 1
                    i64.add
                    local.set 5
                    local.get 0
                    local.get 8
                    call $fn_45
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                  i64.const 25769803776
                  i64.const 4294967297
                  local.get 0
                  local.get 1
                  i32.const 0
                  call $fn_68
                  i32.const 0
                  i32.lt_s
                  select
                  local.set 5
                  br 5 (;@2;)
                end
                call $fn_46
                unreachable
              end
              local.get 0
              local.get 1
              i32.const 1
              call $fn_68
              drop
            end
            local.get 0
            local.get 9
            call $fn_19
            local.get 0
            local.get 10
            call $fn_19
          end
          i64.const 25769803776
          local.set 5
          br 2 (;@1;)
        end
        i64.const 12884901888
        local.set 5
      end
      local.get 0
      local.get 9
      call $fn_19
      local.get 0
      local.get 10
      call $fn_19
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1244
  ;; Initial table slot: 297
  (func $fn_1244 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i64 i64 i64 i64 i32 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967297
        i64.le_u
        if  ;; label = @3
          local.get 0
          call $fn_37
          br 1 (;@2;)
        end
        local.get 9
        i64.const 0
        i64.store offset=8
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.const 8
                          i32.gt_u
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            i32.const 1
                            local.get 4
                            i32.shl
                            local.tee 2
                            i32.const 84
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.const 257
                              i32.and
                              i32.eqz
                              br_if 2 (;@11;)
                              local.get 0
                              local.get 3
                              i64.load
                              call $fn_691
                              local.tee 5
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 10 (;@3;)
                              local.get 0
                              local.get 9
                              local.get 5
                              call $fn_72
                              if  ;; label = @14
                                local.get 0
                                local.get 5
                                call $fn_19
                                br 11 (;@3;)
                              end
                              local.get 9
                              f64.load
                              local.tee 10
                              i64.reinterpret_f64
                              i64.const 9223372036854775807
                              i64.and
                              local.tee 6
                              i64.const 9218868437227405313
                              i64.ge_u
                              if  ;; label = @14
                                local.get 0
                                local.get 5
                                call $fn_19
                                br 9 (;@5;)
                              end
                              local.get 6
                              i64.const 9218868437227405312
                              i64.ge_u
                              br_if 1 (;@12;)
                              loop  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      i32.const 8
                                      local.get 5
                                      i64.const 32
                                      i64.shr_u
                                      i32.wrap_i64
                                      local.tee 2
                                      local.get 2
                                      i32.const 8
                                      i32.sub
                                      i32.const -17
                                      i32.lt_u
                                      select
                                      br_table 0 (;@17;) 0 (;@17;) 0 (;@17;) 0 (;@17;) 2 (;@15;) 2 (;@15;) 2 (;@15;) 2 (;@15;) 1 (;@16;) 2 (;@15;)
                                    end
                                    local.get 5
                                    i64.const 4294967295
                                    i64.and
                                    local.set 5
                                    br 7 (;@9;)
                                  end
                                  local.get 5
                                  i64.const 9221120279990763520
                                  i64.add
                                  local.set 6
                                  i64.const 0
                                  local.set 5
                                  local.get 6
                                  i64.const 9223372036854775807
                                  i64.and
                                  i64.const 9218868437227405312
                                  i64.gt_u
                                  br_if 7 (;@8;)
                                  local.get 6
                                  f64.reinterpret_i64
                                  f64.trunc
                                  local.tee 11
                                  f64.const 0x0p+0 (;=0;)
                                  f64.add
                                  local.set 10
                                  local.get 11
                                  f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                                  f64.le
                                  local.get 11
                                  f64.const -0x1p+31 (;=-2.14748e+09;)
                                  f64.ge
                                  i32.and
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 10
                                    i64.reinterpret_f64
                                    local.set 5
                                    br 6 (;@10;)
                                  end
                                  local.get 10
                                  i64.reinterpret_f64
                                  local.tee 5
                                  local.get 10
                                  i32.trunc_sat_f64_s
                                  local.tee 2
                                  f64.convert_i32_s
                                  i64.reinterpret_f64
                                  i64.ne
                                  br_if 5 (;@10;)
                                  local.get 2
                                  i64.extend_i32_u
                                  local.set 5
                                  br 6 (;@9;)
                                end
                                local.get 0
                                local.get 5
                                call $fn_134
                                local.tee 5
                                i64.const -4294967296
                                i64.and
                                i64.const 25769803776
                                i64.ne
                                br_if 0 (;@14;)
                              end
                              br 4 (;@9;)
                            end
                            local.get 0
                            local.get 3
                            i64.load
                            local.tee 6
                            call $fn_79
                            br_if 9 (;@3;)
                            br 6 (;@6;)
                          end
                          local.get 0
                          local.get 5
                          call $fn_19
                          i64.const 9007199254740991
                          local.set 7
                          local.get 10
                          f64.const 0x0p+0 (;=0;)
                          f64.lt
                          i32.eqz
                          br_if 4 (;@7;)
                          br 6 (;@5;)
                        end
                        call $fn_46
                        unreachable
                      end
                      i64.const -42949672960
                      local.get 5
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 10
                      i64.reinterpret_f64
                      i64.const 9223372036854775807
                      i64.and
                      i64.const 9218868437227405312
                      i64.gt_u
                      select
                      local.set 5
                    end
                    local.get 5
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                  end
                  local.get 0
                  local.get 9
                  i32.const 8
                  i32.add
                  local.get 5
                  call $fn_480
                  br_if 4 (;@3;)
                  local.get 9
                  i64.load offset=8
                  local.tee 7
                  i64.const 0
                  i64.lt_s
                  br_if 2 (;@5;)
                end
                i64.const 12884901888
                local.set 6
              end
              local.get 0
              local.get 1
              i32.const 110
              local.get 1
              i32.const 0
              call $fn_24
              local.tee 8
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 0
              i32.const 41
              call $fn_136
              local.tee 5
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              local.get 0
              i32.const 48
              call $fn_39
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 5
                call $fn_19
                br 2 (;@4;)
              end
              local.get 2
              local.get 4
              i32.store8 offset=40
              local.get 1
              i32.wrap_i64
              local.tee 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 2
              local.get 1
              i64.store
              local.get 6
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 6
                i32.wrap_i64
                local.tee 0
                local.get 0
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 2
              local.get 7
              i64.store offset=32
              local.get 2
              i64.const 12884901888
              i64.store offset=24
              local.get 2
              local.get 8
              i64.store offset=8
              local.get 2
              local.get 6
              i64.store offset=16
              local.get 2
              local.get 2
              i32.load16_u offset=40
              i32.const 64767
              i32.and
              i32.store16 offset=40
              local.get 5
              i64.const -4294967296
              i64.lt_u
              br_if 4 (;@1;)
              local.get 5
              i32.wrap_i64
              local.get 2
              i32.store offset=32
              br 4 (;@1;)
            end
            local.get 0
            i32.const 14154
            i32.const 0
            call $fn_50
            br 1 (;@3;)
          end
          local.get 0
          local.get 8
          call $fn_19
        end
        local.get 0
        local.get 1
        i32.const 1
        call $fn_68
        drop
      end
      i64.const 25769803776
      local.set 5
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 1245
  ;; Initial table slot: 304
  (func $fn_1245 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
    i64.const 25769803776
    local.set 4
    local.get 0
    local.get 1
    i32.const 40
    call $via_QTS_Eval_44
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=8
      if  ;; label = @2
        local.get 0
        i32.const 13467
        i32.const 0
        call $fn_22
        i64.const 25769803776
        return
      end
      i64.const 12884901888
      local.set 4
      local.get 2
      i64.load offset=16
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 12884901888
      i64.ne
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store offset=8
        local.get 0
        local.get 1
        i32.const 6
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=8
          i64.const 25769803776
          return
        end
        local.get 0
        local.get 1
        local.get 2
        i64.load offset=16
        i32.const 0
        i32.const 0
        call $fn_61
        local.set 4
        local.get 2
        i32.const 0
        i32.store offset=8
      end
      local.get 2
      i32.const 32
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 2
        i32.load
        local.tee 3
        local.get 2
        i32.load offset=4
        i32.ge_s
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.const 1
          i32.add
          i32.store
          local.get 0
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i64.load
          call $fn_19
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 2
      i64.load offset=16
      call $fn_19
      local.get 0
      local.get 2
      i64.load offset=24
      call $fn_19
      local.get 2
      i64.const 12884901888
      i64.store offset=24
      local.get 2
      i64.const 12884901888
      i64.store offset=16
    end
    local.get 4)
  ;; Function 1246
  ;; Initial table slot: 303
  (func $fn_1246 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 4
    i32.const 0
    i32.store
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 40
      call $via_QTS_Eval_44
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=8
      if  ;; label = @2
        local.get 0
        i32.const 13467
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.store offset=8
      local.get 2
      i32.const 32
      i32.add
      local.set 9
      local.get 2
      i32.load
      local.set 5
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.load offset=4
          local.get 5
          i32.le_s
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.store
            i64.const 12884901888
            local.set 6
            br 2 (;@2;)
          end
          local.get 9
          local.get 5
          i32.const 3
          i32.shl
          i32.add
          local.set 5
          local.get 2
          i64.load offset=16
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          if  ;; label = @4
            i64.const 25769803776
            local.set 6
            local.get 0
            local.get 5
            i64.load
            local.get 5
            i64.load offset=8
            call $fn_244
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 2
            local.get 1
            i64.store offset=16
          end
          local.get 2
          i64.load offset=24
          local.tee 7
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          if  ;; label = @4
            i64.const 25769803776
            local.set 6
            local.get 0
            local.get 1
            i32.const 110
            local.get 1
            i32.const 0
            call $fn_24
            local.tee 7
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 2
            local.get 7
            i64.store offset=24
          end
          block  ;; label = @4
            local.get 0
            local.get 1
            local.get 7
            i32.const 0
            i32.const 0
            local.get 3
            i32.const 12
            i32.add
            call $fn_416
            local.tee 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load offset=12
                br_table 4 (;@2;) 1 (;@5;) 0 (;@6;) 1 (;@5;)
              end
              local.get 0
              local.get 6
              i32.const 109
              local.get 6
              i32.const 0
              call $fn_24
              local.tee 8
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                local.get 0
                local.get 6
                call $fn_19
                br 2 (;@4;)
              end
              local.get 3
              local.get 0
              local.get 8
              call $fn_45
              local.tee 10
              i32.store offset=12
              local.get 10
              br_if 0 (;@5;)
              local.get 0
              local.get 6
              i32.const 68
              local.get 6
              i32.const 0
              call $fn_24
              local.get 0
              local.get 6
              call $fn_19
              local.set 6
              br 3 (;@2;)
            end
            local.get 0
            local.get 6
            call $fn_19
            local.get 0
            local.get 1
            call $fn_19
            local.get 0
            local.get 7
            call $fn_19
            local.get 2
            i64.const 12884901888
            i64.store offset=24
            local.get 2
            i64.const 12884901888
            i64.store offset=16
            local.get 0
            local.get 5
            i64.load offset=8
            call $fn_19
            local.get 0
            local.get 5
            i64.load
            call $fn_19
            local.get 2
            local.get 2
            i32.load
            i32.const 2
            i32.add
            local.tee 5
            i32.store
            br 1 (;@3;)
          end
        end
        i64.const 25769803776
        local.set 6
      end
      local.get 2
      i32.const 0
      i32.store offset=8
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1247
  ;; Initial table slot: 305
  (func $fn_1247 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64 i64 i64 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 4
    i32.const 0
    i32.store
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 41
      call $via_QTS_Eval_44
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load16_u offset=40
      local.tee 9
      i32.const 256
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 8774
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      local.get 9
      i32.const 512
      i32.and
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.store
        i64.const 12884901888
        local.set 6
        br 1 (;@1;)
      end
      local.get 2
      local.get 9
      i32.const 256
      i32.or
      i32.store16 offset=40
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
                              local.get 9
                              i32.const 255
                              i32.and
                              br_table 0 (;@13;) 5 (;@8;) 1 (;@12;) 5 (;@8;) 2 (;@11;) 5 (;@8;) 3 (;@10;) 5 (;@8;) 4 (;@9;) 5 (;@8;)
                            end
                            block  ;; label = @13
                              local.get 5
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i64.load offset=8
                                local.tee 1
                                i64.const -38654705664
                                i64.lt_u
                                br_if 1 (;@13;)
                                local.get 1
                                i32.wrap_i64
                                local.tee 9
                                local.get 9
                                i32.load
                                i32.const 1
                                i32.add
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 2
                              i64.load
                              local.tee 1
                              i32.const 6
                              local.get 1
                              i32.const 0
                              call $fn_24
                              local.tee 1
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 9 (;@4;)
                            end
                            local.get 5
                            i32.const 1
                            i32.ne
                            local.set 9
                            block  ;; label = @13
                              loop  ;; label = @14
                                local.get 2
                                i64.load offset=32
                                local.tee 6
                                i64.const 0
                                i64.le_s
                                br_if 1 (;@13;)
                                local.get 2
                                local.get 6
                                i64.const 1
                                i64.sub
                                i64.store offset=32
                                local.get 0
                                local.get 2
                                i64.load
                                local.get 1
                                local.get 4
                                call $fn_57
                                local.tee 6
                                i64.const -4294967296
                                i64.and
                                i64.const 25769803776
                                i64.eq
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_19
                                  br 12 (;@3;)
                                end
                                local.get 0
                                local.get 6
                                call $fn_19
                                block  ;; label = @15
                                  local.get 9
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 4
                                    i32.const 1
                                    i32.store
                                    br 1 (;@15;)
                                  end
                                  local.get 4
                                  i32.load
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                              end
                              local.get 0
                              local.get 1
                              call $fn_19
                              i64.const 12884901888
                              local.set 6
                              br 11 (;@2;)
                            end
                            local.get 0
                            local.get 2
                            i64.load
                            local.get 1
                            local.get 4
                            call $fn_57
                            local.set 6
                            local.get 0
                            local.get 1
                            call $fn_19
                            local.get 6
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.ne
                            br_if 10 (;@2;)
                            br 9 (;@3;)
                          end
                          block  ;; label = @12
                            local.get 5
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i64.load offset=8
                              local.tee 7
                              i64.const -38654705664
                              i64.lt_u
                              br_if 1 (;@12;)
                              local.get 7
                              i32.wrap_i64
                              local.tee 9
                              local.get 9
                              i32.load
                              i32.const 1
                              i32.add
                              i32.store
                              br 1 (;@12;)
                            end
                            local.get 0
                            local.get 2
                            i64.load
                            local.tee 1
                            i32.const 6
                            local.get 1
                            i32.const 0
                            call $fn_24
                            local.tee 7
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 8 (;@4;)
                          end
                          local.get 5
                          i32.const 1
                          i32.eq
                          local.set 9
                          loop  ;; label = @12
                            local.get 0
                            local.get 2
                            i64.load
                            local.get 7
                            local.get 4
                            call $fn_57
                            local.tee 6
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.ne
                            if  ;; label = @13
                              local.get 9
                              br_if 6 (;@7;)
                              local.get 4
                              i32.load
                              br_if 6 (;@7;)
                              local.get 2
                              local.get 2
                              i64.load offset=32
                              local.tee 1
                              i64.const 1
                              i64.add
                              i64.store offset=32
                              local.get 3
                              local.get 1
                              i64.const 2147483648
                              i64.add
                              i64.const 4294967295
                              i64.le_u
                              if (result i64)  ;; label = @14
                                local.get 1
                                i64.const 4294967295
                                i64.and
                              else
                                i64.const -42949672960
                                local.get 1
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
                              end
                              local.tee 1
                              i64.store offset=8
                              local.get 3
                              local.get 6
                              i64.store
                              local.get 0
                              local.get 2
                              i64.load offset=16
                              i64.const 12884901888
                              i32.const 2
                              local.get 3
                              call $fn_28
                              local.set 8
                              local.get 0
                              local.get 1
                              call $fn_19
                              local.get 8
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              if  ;; label = @14
                                local.get 0
                                local.get 6
                                call $fn_19
                                local.get 0
                                local.get 7
                                call $fn_19
                                br 10 (;@4;)
                              end
                              local.get 0
                              local.get 8
                              call $fn_45
                              br_if 6 (;@7;)
                              local.get 0
                              local.get 6
                              call $fn_19
                              br 1 (;@12;)
                            end
                          end
                          local.get 0
                          local.get 7
                          call $fn_19
                          br 8 (;@3;)
                        end
                        i32.const 6
                        i32.const 110
                        local.get 5
                        select
                        local.set 9
                        local.get 2
                        i64.load offset=24
                        local.set 1
                        loop  ;; label = @11
                          local.get 1
                          i64.const -4294967296
                          i64.and
                          i64.const 12884901888
                          i64.eq
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i64.load offset=8
                                local.tee 1
                                i64.const -38654705664
                                i64.lt_u
                                br_if 1 (;@13;)
                                local.get 1
                                i32.wrap_i64
                                local.tee 10
                                local.get 10
                                i32.load
                                i32.const 1
                                i32.add
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 2
                              i64.load
                              local.tee 1
                              i32.const 6
                              local.get 1
                              i32.const 0
                              call $fn_24
                              local.tee 1
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 9 (;@4;)
                            end
                            local.get 0
                            local.get 2
                            i64.load
                            local.get 1
                            local.get 4
                            call $fn_57
                            local.set 6
                            local.get 0
                            local.get 1
                            call $fn_19
                            local.get 6
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 9 (;@3;)
                            local.get 5
                            i32.const 1
                            i32.eq
                            br_if 10 (;@2;)
                            local.get 4
                            i32.load
                            br_if 10 (;@2;)
                            local.get 2
                            local.get 2
                            i64.load offset=32
                            local.tee 1
                            i64.const 1
                            i64.add
                            i64.store offset=32
                            local.get 3
                            local.get 1
                            i64.const 2147483648
                            i64.add
                            i64.const 4294967295
                            i64.le_u
                            if (result i64)  ;; label = @13
                              local.get 1
                              i64.const 4294967295
                              i64.and
                            else
                              i64.const -42949672960
                              local.get 1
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
                            end
                            local.tee 7
                            i64.store offset=8
                            local.get 3
                            local.get 6
                            i64.store
                            local.get 0
                            local.get 2
                            i64.load offset=16
                            i64.const 12884901888
                            i32.const 2
                            local.get 3
                            call $fn_28
                            local.set 1
                            local.get 0
                            local.get 6
                            call $fn_19
                            local.get 0
                            local.get 7
                            call $fn_19
                            local.get 1
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 8 (;@4;)
                            local.get 1
                            i64.const -4294967297
                            i64.le_u
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              call $fn_19
                              local.get 0
                              i32.const 6686
                              i32.const 0
                              call $fn_22
                              br 9 (;@4;)
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 0
                                local.get 1
                                i32.const 226
                                local.get 1
                                i32.const 0
                                call $fn_24
                                local.tee 7
                                i64.const -4294967296
                                i64.and
                                local.tee 6
                                i64.const 8589934592
                                i64.eq
                                local.get 6
                                i64.const 12884901888
                                i64.eq
                                i32.or
                                i32.eqz
                                if  ;; label = @15
                                  local.get 6
                                  i64.const 25769803776
                                  i64.ne
                                  br_if 1 (;@14;)
                                  local.get 0
                                  local.get 1
                                  call $fn_19
                                  br 11 (;@4;)
                                end
                                local.get 0
                                local.get 7
                                call $fn_19
                                br 1 (;@13;)
                              end
                              local.get 0
                              local.get 1
                              local.get 7
                              call $fn_244
                              local.get 0
                              local.get 7
                              call $fn_19
                              local.get 0
                              local.get 1
                              call $fn_19
                              local.tee 1
                              i64.const -4294967296
                              i64.and
                              i64.const 25769803776
                              i64.eq
                              br_if 9 (;@4;)
                            end
                            local.get 2
                            local.get 1
                            i64.store offset=24
                          end
                          local.get 0
                          local.get 1
                          local.get 9
                          local.get 1
                          i32.const 0
                          call $fn_24
                          local.tee 1
                          i64.const -4294967296
                          i64.and
                          local.tee 6
                          i64.const 25769803776
                          i64.eq
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 1
                          i32.eq
                          local.get 6
                          i64.const 4294967296
                          i64.or
                          i64.const 12884901888
                          i64.eq
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            local.get 2
                            i64.load offset=24
                            local.get 1
                            local.get 4
                            call $fn_57
                            local.set 6
                            local.get 0
                            local.get 1
                            call $fn_19
                            local.get 6
                            i64.const -4294967296
                            i64.and
                            i64.const 25769803776
                            i64.eq
                            br_if 7 (;@5;)
                            local.get 4
                            i32.load
                            i32.eqz
                            br_if 10 (;@2;)
                          end
                          local.get 4
                          i32.const 0
                          i32.store
                          local.get 0
                          local.get 2
                          i64.load offset=24
                          i32.const 0
                          call $fn_68
                          drop
                          local.get 0
                          local.get 2
                          i64.load offset=24
                          call $fn_19
                          i64.const 12884901888
                          local.set 1
                          local.get 2
                          i64.const 12884901888
                          i64.store offset=24
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      block  ;; label = @10
                        local.get 5
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i64.load offset=8
                          local.tee 6
                          i64.const -38654705664
                          i64.lt_u
                          br_if 1 (;@10;)
                          local.get 6
                          i32.wrap_i64
                          local.tee 9
                          local.get 9
                          i32.load
                          i32.const 1
                          i32.add
                          i32.store
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 2
                        i64.load
                        local.tee 1
                        i32.const 6
                        local.get 1
                        i32.const 0
                        call $fn_24
                        local.tee 6
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        br_if 6 (;@4;)
                      end
                      local.get 0
                      local.get 2
                      i64.load
                      local.get 6
                      local.get 4
                      call $fn_57
                      local.set 1
                      local.get 0
                      local.get 6
                      call $fn_19
                      i64.const 25769803776
                      local.set 6
                      local.get 1
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 7 (;@2;)
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 4
                      i32.load
                      br_if 3 (;@6;)
                      local.get 2
                      local.get 2
                      i64.load offset=32
                      local.tee 6
                      i64.const 1
                      i64.add
                      i64.store offset=32
                      local.get 3
                      local.get 6
                      i64.const 2147483648
                      i64.add
                      i64.const 4294967295
                      i64.le_u
                      if (result i64)  ;; label = @10
                        local.get 6
                        i64.const 4294967295
                        i64.and
                      else
                        i64.const -42949672960
                        local.get 6
                        f64.convert_i64_s
                        i64.reinterpret_f64
                        local.tee 6
                        i64.const 9221120279990763520
                        i64.sub
                        local.get 6
                        i64.const 9223372036854775807
                        i64.and
                        i64.const 9218868437227405312
                        i64.gt_u
                        select
                      end
                      local.tee 7
                      i64.store offset=8
                      local.get 3
                      local.get 1
                      i64.store
                      local.get 0
                      local.get 2
                      i64.load offset=16
                      i64.const 12884901888
                      i32.const 2
                      local.get 3
                      call $fn_28
                      local.set 6
                      local.get 0
                      local.get 7
                      call $fn_19
                      local.get 6
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      br_if 5 (;@4;)
                      br 7 (;@2;)
                    end
                    local.get 2
                    i64.load offset=32
                    local.tee 6
                    i64.const 0
                    i64.gt_s
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i64.load offset=8
                          local.tee 1
                          i64.const -38654705664
                          i64.lt_u
                          br_if 1 (;@10;)
                          local.get 1
                          i32.wrap_i64
                          local.tee 9
                          local.get 9
                          i32.load
                          i32.const 1
                          i32.add
                          i32.store
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 2
                        i64.load
                        local.tee 1
                        i32.const 6
                        local.get 1
                        i32.const 0
                        call $fn_24
                        local.tee 1
                        i64.const -4294967296
                        i64.and
                        i64.const 25769803776
                        i64.eq
                        br_if 6 (;@4;)
                        local.get 2
                        i64.load offset=32
                        local.set 6
                      end
                      local.get 2
                      local.get 6
                      i64.const 1
                      i64.sub
                      i64.store offset=32
                      local.get 0
                      local.get 2
                      i64.load
                      local.get 1
                      local.get 4
                      call $fn_57
                      local.set 6
                      local.get 0
                      local.get 1
                      call $fn_19
                      i64.const 25769803776
                      local.get 6
                      local.get 6
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.eq
                      select
                      local.set 6
                      br 7 (;@2;)
                    end
                    local.get 4
                    i32.const 1
                    i32.store
                    i64.const 25769803776
                    i64.const 12884901888
                    local.get 0
                    local.get 2
                    i64.load
                    i32.const 0
                    call $fn_68
                    select
                    local.set 6
                    br 6 (;@2;)
                  end
                  call $fn_46
                  unreachable
                end
                local.get 0
                local.get 7
                call $fn_19
                br 4 (;@2;)
              end
              local.get 1
              local.set 6
              br 3 (;@2;)
            end
            local.get 0
            local.get 2
            i64.load offset=24
            i32.const 0
            call $fn_68
            drop
            local.get 0
            local.get 2
            i64.load offset=24
            call $fn_19
            local.get 2
            i64.const 12884901888
            i64.store offset=24
          end
          local.get 0
          local.get 2
          i64.load
          i32.const 1
          call $fn_68
          drop
        end
        i64.const 25769803776
        local.set 6
      end
      i32.const 1
      local.set 0
      local.get 2
      local.get 2
      i32.load16_u offset=40
      i32.const 64767
      i32.and
      local.get 5
      if (result i32)  ;; label = @2
        i32.const 1
      else
        local.get 4
        i32.load
        i32.const 1
        i32.and
      end
      i32.const 9
      i32.shl
      i32.or
      i32.store16 offset=40
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 1248
  ;; Initial table slot: 306
  (func $fn_1248 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 0
    local.get 1
    i32.const 42
    call $via_QTS_Eval_44
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    local.get 2
    i64.load
    local.set 1
    local.get 5
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i64.load offset=8
      local.get 4
      call $fn_57
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        i32.const 6
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 6
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 8589934592
        i64.ne
        if  ;; label = @3
          local.get 1
          i64.const 25769803776
          i64.eq
          br_if 2 (;@1;)
          local.get 1
          i64.const 12884901888
          i64.ne
          br_if 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.store
        i64.const 12884901888
        return
      end
      local.get 0
      local.get 2
      i64.load
      local.get 6
      i32.const 0
      i32.const 0
      local.get 4
      call $fn_416
      local.set 1
      local.get 0
      local.get 6
      call $fn_19
    end
    local.get 1)
  ;; Function 1249
  ;; Initial table slot: 315
  (func $fn_1249 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 0
    i64.load offset=208
    local.get 3
    i64.load
    i32.const 3
    i32.const -1
    call $fn_424)
  ;; Function 1250
  ;; Initial table slot: 314
  (func $fn_1250 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 3
    i64.load
    call $fn_40
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 4
      i32.const 8
      i32.add
      i32.const 0
      call $fn_67
      drop
      local.get 1
      i32.wrap_i64
      local.tee 5
      i32.const 16
      i32.add
      local.set 6
      local.get 5
      i32.load offset=4
      i32.const 2147483647
      i32.and
      local.tee 8
      i32.const 3
      i32.sub
      local.set 9
      local.get 8
      i32.const 6
      i32.sub
      local.set 10
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 8
        i32.ge_s
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 5
              i32.load offset=4
              i32.const 0
              i32.ge_s
              local.tee 7
              i32.eqz
              if  ;; label = @6
                local.get 6
                local.get 3
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 3
              local.get 6
              i32.add
              i32.load8_u
            end
            local.tee 2
            i32.const 37
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 3
              local.get 10
              i32.gt_s
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.add
              local.set 2
              block (result i32)  ;; label = @6
                local.get 7
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 2
                local.get 6
                i32.add
                i32.load8_u
              end
              i32.const 117
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              local.get 3
              i32.const 2
              i32.add
              i32.const 4
              call $fn_580
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 0 (;@5;)
              local.get 3
              i32.const 5
              i32.add
              local.set 3
              br 1 (;@4;)
            end
            i32.const 37
            local.set 2
            local.get 3
            local.get 9
            i32.gt_s
            br_if 0 (;@4;)
            local.get 5
            local.get 3
            i32.const 1
            i32.add
            i32.const 2
            call $fn_580
            local.tee 2
            i32.const 37
            local.get 2
            i32.const 0
            i32.ge_s
            local.tee 7
            select
            local.set 2
            local.get 3
            i32.const 2
            i32.add
            local.get 3
            local.get 7
            select
            local.set 3
          end
          local.get 4
          i32.const 8
          i32.add
          local.get 2
          call $fn_132
          drop
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 4
      i32.const 8
      i32.add
      call $fn_60
      local.set 1
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1251
  ;; Initial table slot: 313
  (func $fn_1251 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 3
    i64.load
    call $fn_40
    local.tee 1
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      i32.wrap_i64
      local.tee 5
      i32.load offset=4
      i32.const 2147483647
      i32.and
      call $fn_67
      drop
      local.get 5
      i32.const 16
      i32.add
      local.set 6
      local.get 5
      i32.load offset=4
      i32.const 2147483647
      i32.and
      local.set 7
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 7
        i32.eq
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load offset=4
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 3
                  local.get 6
                  i32.add
                  i32.load8_u
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 6
                local.get 3
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 4
                i32.const 255
                i32.gt_u
                br_if 1 (;@5;)
              end
              i32.const 34720
              local.get 4
              i32.const 69
              call $fn_238
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const 8
              i32.add
              local.get 4
              call $fn_132
              drop
              br 1 (;@4;)
            end
            local.get 2
            i32.const 8
            i32.add
            local.get 4
            call $fn_296
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 2
      i32.const 8
      i32.add
      call $fn_60
      local.set 1
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1252
  ;; Initial table slot: 312
  (func $fn_1252 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load
      call $fn_40
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      local.get 1
      i32.wrap_i64
      local.tee 10
      i32.load offset=4
      i32.const 2147483647
      i32.and
      call $fn_67
      drop
      local.get 10
      i32.const 16
      i32.add
      local.set 7
      i32.const 0
      local.set 2
      block  ;; label = @2
        loop  ;; label = @3
          local.get 10
          i32.load offset=4
          local.tee 8
          i32.const 2147483647
          i32.and
          local.tee 11
          local.get 2
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.add
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  local.get 7
                  i32.add
                  i32.load8_u
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 7
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 3
                i32.const 255
                i32.gt_u
                br_if 1 (;@5;)
              end
              block  ;; label = @6
                local.get 3
                i32.const 223
                i32.and
                i32.const 65
                i32.sub
                i32.const 26
                i32.lt_u
                local.get 3
                i32.const 48
                i32.sub
                i32.const 10
                i32.lt_u
                i32.or
                br_if 0 (;@6;)
                i32.const 23239
                local.get 3
                i32.const 9
                call $fn_238
                br_if 0 (;@6;)
                local.get 4
                br_if 1 (;@5;)
                local.get 3
                call $fn_827
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 5
              i32.const 8
              i32.add
              local.get 3
              call $fn_132
              drop
              local.get 6
              local.set 2
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 3
              i32.const 64512
              i32.and
              local.tee 9
              i32.const 55296
              i32.ne
              if  ;; label = @6
                local.get 9
                i32.const 56320
                i32.ne
                br_if 1 (;@5;)
                i32.const 9401
                local.set 9
                br 4 (;@2;)
              end
              i32.const 9037
              local.set 9
              local.get 6
              local.get 11
              i32.ge_s
              br_if 3 (;@2;)
              block (result i32)  ;; label = @6
                local.get 8
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 7
                  local.get 6
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 6
                local.get 7
                i32.add
                i32.load8_u
              end
              local.tee 8
              i32.const 64512
              i32.and
              i32.const 56320
              i32.ne
              br_if 3 (;@2;)
              local.get 2
              i32.const 2
              i32.add
              local.set 6
              local.get 3
              i32.const 10
              i32.shl
              local.get 8
              i32.add
              i32.const 56613888
              i32.sub
              local.set 3
            end
            local.get 3
            i32.const 127
            i32.le_s
            if  ;; label = @5
              local.get 5
              i32.const 8
              i32.add
              local.get 3
              call $fn_296
              local.get 6
              local.set 2
              br 2 (;@3;)
            else
              local.get 5
              i32.const 8
              i32.add
              local.tee 2
              local.get 3
              i32.const 2047
              i32.le_u
              if (result i32)  ;; label = @6
                local.get 3
                i32.const 6
                i32.shr_u
                i32.const 192
                i32.or
              else
                local.get 5
                i32.const 8
                i32.add
                local.get 3
                i32.const 65535
                i32.le_u
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.const 12
                  i32.shr_u
                  i32.const 224
                  i32.or
                else
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 3
                  i32.const 18
                  i32.shr_u
                  i32.const 240
                  i32.or
                  call $fn_296
                  local.get 3
                  i32.const 12
                  i32.shr_u
                  i32.const 63
                  i32.and
                  i32.const 128
                  i32.or
                end
                call $fn_296
                local.get 3
                i32.const 6
                i32.shr_u
                i32.const 63
                i32.and
                i32.const 128
                i32.or
              end
              call $fn_296
              local.get 2
              local.get 3
              i32.const 63
              i32.and
              i32.const 128
              i32.or
              call $fn_296
              local.get 6
              local.set 2
              br 2 (;@3;)
            end
            unreachable
          end
        end
        local.get 0
        local.get 1
        call $fn_19
        local.get 5
        i32.const 8
        i32.add
        call $fn_60
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 9
      call $fn_581
      local.get 0
      local.get 1
      call $fn_19
      local.get 5
      i32.load offset=8
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 5
      i32.load offset=12
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      i64.const 25769803776
      local.set 1
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 1)

  ;; Function 883
  ;; Initial table slot: 82
  (func $fn_883 (type 17) (param i32 i64 i32) (result i64)
    (local i32 i32 i32 i32 i64)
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
      i32.load offset=16
      local.set 4
      local.get 3
      i64.load offset=20 align=4
      local.set 7
      local.get 3
      i32.load offset=28
      local.set 6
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
        local.set 5
      end
      local.get 4
      local.get 1
      i64.const -4294967297
      i64.le_u
      global.get 1
      select
      local.tee 4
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
      block (result i64)  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 6
        else
          local.get 1
          i32.wrap_i64
          local.tee 4
          i32.load16_u offset=6
          i32.const 18
          i32.ne
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=56
            local.tee 2
            i64.load offset=144
            local.set 7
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
            local.get 7
            call $fn_70
            i32.const 1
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
            i64.const 12884901888
            local.tee 1
            local.get 2
            br_if 2 (;@2;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 18
            call $fn_406
            i32.const 2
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
        if (result i64)  ;; label = @3
          local.get 1
        else
          local.get 2
          local.get 4
          i32.load offset=36
          i32.load16_u offset=16 align=1
          i32.and
          i32.const 0
          i32.ne
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
        end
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
    i32.store offset=16
    local.get 3
    local.get 7
    i64.store offset=20 align=4
    local.get 3
    local.get 6
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 884
  ;; Initial table slot: 179
  (func $fn_884 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=20
      local.set 5
      local.get 3
      i32.load offset=24
      local.set 6
      local.get 3
      i32.load offset=28
      local.set 8
      local.get 3
      i32.load offset=32
      local.set 9
      local.get 3
      i32.load offset=36
      local.set 10
      local.get 3
      i32.load offset=40
      local.set 11
      local.get 3
      i64.load offset=44 align=4
      local.set 13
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
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.eqz
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    call $fn_38
                    i32.const 0
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=56
                  local.tee 2
                  i64.load offset=144
                  local.set 13
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 13
                  call $fn_70
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.const 1
                local.get 2
                select
                i32.eqz
                br_if 2 (;@4;)
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_380
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.const 1
                local.get 2
                select
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 25769803776
                local.set 1
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load
              local.tee 10
              i32.load offset=4
              local.tee 2
              i32.const 2147483647
              i32.and
              local.tee 4
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 23168
            call $fn_201
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          i32.const 8
          i32.add
          local.set 6
          local.get 2
          i32.const 31
          i32.shr_u
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 4
          local.get 2
          call $fn_284
          i32.const 4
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
          local.get 10
          i32.const 16
          i32.add
          local.set 8
          local.get 10
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 11
          i32.const 0
          local.set 0
        end
        loop  ;; label = @3
          local.get 2
          local.get 0
          local.get 11
          i32.lt_s
          global.get 1
          select
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 2
                  i32.const -1
                  local.set 6
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block (result i32)  ;; label = @17
                                      local.get 10
                                      i32.load offset=4
                                      local.tee 3
                                      i32.const 0
                                      i32.ge_s
                                      local.tee 12
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 8
                                        local.get 0
                                        i32.const 1
                                        i32.shl
                                        i32.add
                                        i32.load16_u
                                        br 1 (;@17;)
                                      end
                                      local.get 0
                                      local.get 8
                                      i32.add
                                      i32.load8_u
                                    end
                                    local.tee 4
                                    i32.const 91
                                    i32.sub
                                    br_table 3 (;@13;) 1 (;@15;) 2 (;@14;) 0 (;@16;)
                                  end
                                  local.get 2
                                  local.set 0
                                  block  ;; label = @16
                                    local.get 4
                                    i32.const 10
                                    i32.sub
                                    br_table 4 (;@12;) 12 (;@4;) 12 (;@4;) 5 (;@11;) 0 (;@16;)
                                  end
                                  local.get 4
                                  i32.const 47
                                  i32.ne
                                  br_if 7 (;@8;)
                                  local.get 5
                                  i32.eqz
                                  br_if 5 (;@10;)
                                  i32.const 1
                                  local.set 5
                                  i32.const 47
                                  local.set 4
                                  br 7 (;@8;)
                                end
                                i32.const 92
                                local.set 4
                                local.get 2
                                local.get 11
                                i32.ge_s
                                br_if 6 (;@8;)
                                local.get 0
                                i32.const 2
                                i32.add
                                local.set 0
                                local.get 12
                                i32.eqz
                                if  ;; label = @15
                                  local.get 8
                                  local.get 2
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  local.tee 2
                                  i32.load16_u
                                  local.set 6
                                  br 11 (;@4;)
                                end
                                local.get 2
                                local.get 8
                                i32.add
                                local.tee 2
                                i32.load8_u
                                local.set 6
                                br 10 (;@4;)
                              end
                              i32.const 0
                              local.set 5
                              i32.const 93
                              local.set 4
                              br 5 (;@8;)
                            end
                            i32.const 91
                            local.set 4
                            local.get 2
                            local.get 11
                            i32.ge_s
                            local.get 5
                            i32.or
                            local.tee 5
                            br_if 7 (;@5;)
                            local.get 0
                            i32.const 2
                            i32.add
                            local.set 0
                            local.get 3
                            i32.const 0
                            i32.ge_s
                            if  ;; label = @13
                              i32.const 93
                              i32.const -1
                              local.get 2
                              local.get 8
                              i32.add
                              i32.load8_u
                              i32.const 93
                              i32.eq
                              local.tee 5
                              select
                              local.set 6
                              local.get 0
                              local.get 2
                              local.get 5
                              select
                              local.set 0
                              i32.const 1
                              local.set 5
                              br 9 (;@4;)
                            end
                            i32.const 1
                            local.set 5
                            i32.const 93
                            i32.const -1
                            local.get 8
                            local.get 2
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            i32.const 93
                            i32.eq
                            local.tee 3
                            select
                            local.set 6
                            local.get 0
                            local.get 2
                            local.get 3
                            select
                            local.set 0
                            br 8 (;@4;)
                          end
                          i32.const 110
                          br 2 (;@9;)
                        end
                        i32.const 114
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.set 5
                      i32.const 47
                    end
                    local.set 6
                    i32.const 92
                    local.set 4
                  end
                  local.get 2
                  local.set 0
                  br 3 (;@4;)
                end
                local.get 9
                i32.const 8
                i32.add
                local.set 0
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_61
                i32.const 5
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
              i32.const 1
              local.set 5
              local.get 2
              local.set 0
            end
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
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 4
            call $fn_133
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 0
            i32.lt_s
            local.tee 4
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 6
            call $fn_133
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 32
        i32.add
        global.set 0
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
    i32.store offset=16
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 6
    i32.store offset=24
    local.get 3
    local.get 8
    i32.store offset=28
    local.get 3
    local.get 9
    i32.store offset=32
    local.get 3
    local.get 10
    i32.store offset=36
    local.get 3
    local.get 11
    i32.store offset=40
    local.get 3
    local.get 13
    i64.store offset=44 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 885
  ;; Initial table slot: 81
  (func $fn_885 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 5
      local.get 2
      i32.load offset=24
      local.set 6
      local.get 2
      i64.load offset=28 align=4
      local.set 8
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.gt_u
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
            local.get 3
            local.get 6
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 3
            loop  ;; label = @5
              local.get 4
              local.get 5
              i32.const 8
              i32.ne
              global.get 1
              select
              local.tee 4
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.load offset=29824
                  local.set 4
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 4
                  local.get 1
                  i32.const 0
                  call $fn_25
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
                local.get 7
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 8
                  call $fn_46
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 4
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 4
                  if  ;; label = @8
                    local.get 3
                    local.get 5
                    i32.load8_u offset=29856
                    local.tee 4
                    i32.store8
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                  end
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 5
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.set 5
              local.get 3
              local.get 6
              i32.const 8
              i32.add
              local.tee 0
              i32.sub
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 5
              local.get 0
              local.get 3
              call $fn_362
              i32.const 2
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
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_38
            i32.const 3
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
        local.get 6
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
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 5
    i32.store offset=20
    local.get 2
    local.get 6
    i32.store offset=24
    local.get 2
    local.get 8
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 886
  ;; Initial table slot: 188
  (func $fn_886 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64 i64 i64)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i32.load offset=16
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 4
      local.get 6
      i32.load offset=24
      local.set 5
      local.get 6
      i64.load offset=28 align=4
      local.set 8
      local.get 6
      i64.load offset=36 align=4
      local.set 9
      local.get 6
      i64.load offset=44 align=4
      local.set 11
      local.get 6
      i64.load offset=52 align=4
      local.set 12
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 47
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      local.get 5
      local.get 2
      i32.eqz
      global.get 1
      select
      local.set 5
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  if  ;; label = @8
                    i64.const 12884901888
                    local.set 1
                    br 2 (;@6;)
                  end
                  local.get 2
                  i32.load offset=24
                  local.tee 5
                  if  ;; label = @8
                    i64.const 12884901888
                    local.set 1
                    i32.const 1
                    br 6 (;@2;)
                  end
                  local.get 2
                  i64.load
                  local.set 11
                  local.get 2
                  i64.load offset=8
                  local.set 8
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  local.get 8
                  call $fn_212
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const -4294967296
                  i64.and
                  local.tee 9
                  i64.const 25769803776
                  i64.ne
                  local.tee 5
                  br_if 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 9
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.const 8589934592
              i64.eq
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.store offset=24
                i64.const 12884901888
                local.set 1
                i32.const 1
                br 4 (;@2;)
              end
              local.get 2
              i32.load offset=16
              local.set 5
            end
            local.get 5
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                i64.const 0
                call $fn_81
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 9
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                call $fn_65
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 9
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i64.const -4294967296
                i64.and
                local.tee 12
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 12
                i64.const -30064771072
                i64.ne
                local.set 5
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  br_if 1 (;@6;)
                  local.get 9
                  i32.wrap_i64
                  i32.load offset=4
                  i32.const 2147483647
                  i32.and
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 8
                  i32.add
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  i32.const 89
                  local.get 11
                  i32.const 0
                  call $fn_25
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 12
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
                  local.get 12
                  call $fn_175
                  i32.const 5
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
                  br_if 3 (;@4;)
                  block (result i64)  ;; label = @8
                    local.get 8
                    i32.wrap_i64
                    local.get 3
                    i64.load offset=8
                    local.get 2
                    i32.load offset=20
                    call $fn_310
                    local.tee 8
                    i64.const 2147483648
                    i64.add
                    i64.const 4294967295
                    i64.le_u
                    local.tee 2
                    if  ;; label = @9
                      local.get 8
                      i64.const 4294967295
                      i64.and
                      br 1 (;@8;)
                    end
                    i64.const -42949672960
                    local.get 8
                    f64.convert_i64_s
                    i64.reinterpret_f64
                    local.tee 8
                    i64.const 9221120279990763520
                    i64.sub
                    local.get 8
                    i64.const 9223372036854775807
                    i64.and
                    i64.const 9218868437227405312
                    i64.gt_u
                    local.tee 2
                    select
                  end
                  local.set 8
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  i32.const 89
                  local.get 8
                  call $fn_60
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
                  local.tee 2
                  br_if 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                call $fn_20
                i32.const 7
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
              local.get 2
              i32.const 1
              i32.store offset=24
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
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
          local.get 7
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_20
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 1
          i64.const 25769803776
          global.get 1
          select
          local.set 1
        end
        local.get 0
        i32.const 0
        global.get 1
        select
      end
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.store
        local.get 3
        i32.const 16
        i32.add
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
    i32.store offset=12
    local.get 6
    local.get 3
    i32.store offset=16
    local.get 6
    local.get 4
    i32.store offset=20
    local.get 6
    local.get 5
    i32.store offset=24
    local.get 6
    local.get 8
    i64.store offset=28 align=4
    local.get 6
    local.get 9
    i64.store offset=36 align=4
    local.get 6
    local.get 11
    i64.store offset=44 align=4
    local.get 6
    local.get 12
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 887
  ;; Initial table slot: 98
  (func $fn_887 (type 10) (param i32 i64)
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
          i32.const 88932
          i32.load
          local.get 1
          i32.wrap_i64
          local.tee 4
          i32.load16_u offset=6
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=32
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 4
          i32.load
          call $host_t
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
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 4
          local.get 0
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
  ;; Function 888
  ;; Initial table slot: 42
  (func $fn_888 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.set 4
        local.get 0
        i32.load offset=8
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 2
        local.get 0
        call_indirect (type 1)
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
        local.get 0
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
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 889
  ;; Initial table slot: 41
  (func $fn_889 (type 1) (param i32 i32 i32) (result i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 5
      local.get 4
      i32.load offset=16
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
        local.set 3
      end
      i32.const 0
      local.get 4
      local.get 5
      local.get 2
      i32.const 1073741823
      i32.le_u
      global.get 1
      select
      local.tee 5
      global.get 1
      select
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i32)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 5
          local.get 0
          i32.load offset=8
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if (result i32)  ;; label = @3
          local.get 5
          local.get 1
          local.get 2
          local.get 0
          call_indirect (type 1)
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 0
        end
      else
        local.get 0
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
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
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
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 5
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 890
  ;; Initial table slot: 190
  (func $fn_890 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=12 align=4
      local.set 4
      local.get 2
      i64.load offset=20 align=4
      local.set 5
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.load offset=8
        local.set 4
        local.get 3
        i64.load offset=16
        local.set 5
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 4
        local.get 5
        call $via_QTS_Dump_559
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
    local.get 5
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 891
  ;; Initial table slot: 189
  (func $fn_891 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64)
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
      local.set 9
      local.get 4
      i32.load offset=28
      local.set 6
      local.get 4
      i32.load offset=32
      local.set 7
      local.get 4
      i64.load offset=36 align=4
      local.set 10
      local.get 4
      i32.load offset=44
      local.set 8
      local.get 4
      i64.load offset=48 align=4
      local.set 12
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
        local.tee 8
        global.set 0
        local.get 8
        i32.const 12
        i32.add
        local.set 6
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 1
        call $fn_226
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 7
      local.get 6
      i32.eqz
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          if  ;; label = @4
            i64.const 25769803776
            local.set 9
            br 2 (;@2;)
          end
          local.get 8
          i32.load offset=12
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 7
          i32.const 21339
          call $via_QTS_Dump_780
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
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_82
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 2
          i32.lt_s
          local.get 1
          i64.const 25769803776
          i64.eq
          i32.or
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            local.get 0
            local.get 3
            i64.load offset=8
            local.tee 12
            call $fn_49
            i32.eqz
            local.tee 2
            br_if 1 (;@3;)
            i64.const 25769803776
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_104
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 2
            local.get 10
            i64.const 25769803776
            i64.eq
            global.get 1
            select
            local.tee 2
            select
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.set 10
              br 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              i32.const 47
              local.get 1
              i32.const 7
              call $fn_31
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
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 5
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              i32.const 47
              local.get 12
              call $fn_624
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 9
            end
          end
          global.get 1
          i32.eqz
          local.get 5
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
          br_if 1 (;@2;)
        end
        local.get 9
        local.get 1
        global.get 1
        select
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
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
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 7
    i32.store offset=32
    local.get 4
    local.get 10
    i64.store offset=36 align=4
    local.get 4
    local.get 8
    i32.store offset=44
    local.get 4
    local.get 12
    i64.store offset=48 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i64.const 0)
  ;; Function 892
  ;; Initial table slot: 147
  (func $fn_892 (type 18) (param i32 i64 i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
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
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 3
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i32.const 50
        call $fn_781
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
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
    local.get 2
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 893
  ;; Initial table slot: 146
  (func $fn_893 (type 10) (param i32 i64)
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
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 3
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 50
        call $fn_782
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
  ;; Function 894
  ;; Initial table slot: 158
  (func $fn_894 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 6
      local.get 2
      i32.load offset=24
      local.set 7
      local.get 2
      i64.load offset=28 align=4
      local.set 8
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        i32.const -1
        local.set 4
        local.get 6
        i32.const 8
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        i32.const 102
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      local.get 7
      local.get 3
      i32.eqz
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 7
        else
          local.get 7
          br_if 1 (;@2;)
          local.get 6
          i64.load offset=8
          local.tee 1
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
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.load
            local.set 1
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
            call $fn_382
            i32.const 1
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
        if  ;; label = @3
          local.get 3
          i64.load offset=8
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 8
          i32.const 1
          local.get 3
          call $fn_62
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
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
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_46
          i32.const 3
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
          local.get 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_157
          i32.const 4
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
          if  ;; label = @4
            local.get 3
            local.set 4
            br 2 (;@2;)
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 7750
          i32.const 0
          call $fn_23
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 4
        i32.const -1
        global.get 1
        select
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 4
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
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    local.get 2
    local.get 7
    i32.store offset=24
    local.get 2
    local.get 8
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 895
  ;; Initial table slot: 157
  (func $fn_895 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 6
      local.get 2
      i32.load offset=24
      local.set 7
      local.get 2
      i64.load offset=28 align=4
      local.set 8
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        i32.const -1
        local.set 4
        local.get 6
        i32.const 8
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        i32.const 101
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      local.get 7
      local.get 3
      i32.eqz
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 7
        else
          local.get 7
          br_if 1 (;@2;)
          local.get 6
          i64.load offset=8
          local.tee 1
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
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.load
            local.set 1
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
            call $fn_157
            i32.const 1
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
        if  ;; label = @3
          local.get 3
          i64.load offset=8
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 8
          i32.const 1
          local.get 3
          call $fn_62
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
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
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_46
          i32.const 3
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
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_157
          i32.const 4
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
          if  ;; label = @4
            local.get 3
            local.set 4
            br 2 (;@2;)
          end
          local.get 3
          local.get 4
          i32.eq
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 15481
          i32.const 0
          call $fn_23
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 4
        i32.const -1
        global.get 1
        select
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 4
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
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    local.get 2
    local.get 7
    i32.store offset=24
    local.get 2
    local.get 8
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 896
  ;; Initial table slot: 156
  (func $fn_896 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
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
      i64.load offset=12 align=4
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 5
      local.get 3
      i32.load offset=24
      local.set 4
      local.get 3
      i32.load offset=28
      local.set 7
      local.get 3
      i32.load offset=32
      local.set 8
      local.get 3
      i64.load offset=36 align=4
      local.set 9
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
        local.get 7
        i32.const 24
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
        local.get 5
        local.get 1
        i32.const 100
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      local.get 4
      local.get 5
      i32.eqz
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            br_if 1 (;@3;)
            local.get 7
            i64.load offset=24
            local.tee 9
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            local.set 4
            local.get 5
            i64.load
            local.set 1
          end
          local.get 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 6
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              i32.const 0
              call $fn_281
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 8
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 2
            i64.store offset=8
            local.get 7
            local.get 1
            i64.store
            local.get 5
            i64.load offset=8
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            local.get 1
            i32.const 2
            local.get 7
            call $fn_62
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
          if  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 4
            br_if 1 (;@3;)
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
            call $fn_46
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.eqz
            local.tee 4
            br_if 2 (;@2;)
            local.get 5
            i64.load
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_157
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.lt_s
            local.tee 8
            br_if 1 (;@3;)
            i32.const 1
            local.set 8
            local.get 4
            br_if 2 (;@2;)
            local.get 5
            i64.load
            local.set 1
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
            call $fn_221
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
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            local.tee 5
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 1
            call $fn_70
            i32.const 6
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
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.const 1
          local.get 5
          select
          i32.eqz
          br_if 1 (;@2;)
          global.get 1
          i32.eqz
          local.get 6
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 14694
            i32.const 0
            call $fn_23
            i32.const 8
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 8
        i32.const -1
        global.get 1
        select
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 32
        i32.add
        global.set 0
        local.get 8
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
    i64.store offset=12 align=4
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 4
    i32.store offset=24
    local.get 3
    local.get 7
    i32.store offset=28
    local.get 3
    local.get 8
    i32.store offset=32
    local.get 3
    local.get 9
    i64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i32.const 0)
  ;; Function 897
  ;; Initial table slot: 155
  (func $fn_897 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i64.load offset=16 align=4
      local.set 8
      local.get 2
      i32.load offset=24
      local.set 4
      local.get 2
      i64.load offset=28 align=4
      local.set 9
      local.get 2
      i32.load offset=36
      local.set 6
      local.get 2
      i32.load offset=40
      local.set 7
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 8
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        i32.const 99
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      local.get 4
      local.get 3
      i32.eqz
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              br_if 1 (;@4;)
              local.get 6
              i64.load offset=8
              local.tee 1
              i64.const -4294967296
              i64.and
              local.tee 8
              i64.const 12884901888
              i64.eq
              local.set 4
            end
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
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_221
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
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.load offset=8
              local.set 8
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 8
              i32.const 1
              local.get 3
              call $fn_62
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 8
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i64.const -4294967296
              i64.and
              local.tee 1
              i64.const 25769803776
              i64.eq
              br_if 2 (;@3;)
              local.get 8
              i64.const 32
              i64.shr_u
              local.tee 1
              i32.wrap_i64
              i32.const 1
              i32.add
              local.set 4
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  br_table 0 (;@7;) 2 (;@5;) 2 (;@5;) 0 (;@7;) 2 (;@5;)
                end
                local.get 3
                i64.load
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_157
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 4
              end
              global.get 1
              i32.const 2
              i32.eq
              local.get 7
              local.get 4
              i32.const 0
              i32.lt_s
              global.get 1
              select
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
                  local.get 8
                  call $fn_20
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                br_if 3 (;@3;)
                local.get 3
                i64.load
                local.set 9
                i64.const 25769803776
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                call $fn_221
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 9
              end
              local.get 3
              local.get 9
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              global.get 1
              select
              local.tee 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 5
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 8
                  call $fn_20
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                local.get 8
                call $fn_70
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                call $fn_20
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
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
            local.get 5
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 14694
              i32.const 0
              call $fn_23
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 2 (;@2;)
          end
        end
        local.get 1
        local.get 8
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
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
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 8
    i64.store offset=16 align=4
    local.get 2
    local.get 4
    i32.store offset=24
    local.get 2
    local.get 9
    i64.store offset=28 align=4
    local.get 2
    local.get 6
    i32.store offset=36
    local.get 2
    local.get 7
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 898
  ;; Initial table slot: 154
  (func $fn_898 (type 42) (param i32 i64 i32 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i64.load offset=16 align=4
      local.set 3
      local.get 6
      i64.load offset=24 align=4
      local.set 4
      local.get 6
      i32.load offset=32
      local.set 5
      local.get 6
      i32.load offset=36
      local.set 7
      local.get 6
      i32.load offset=40
      local.set 10
      local.get 6
      i32.load offset=44
      local.set 8
      local.get 6
      i32.load offset=48
      local.set 11
      local.get 6
      i64.load offset=52 align=4
      local.set 12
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
        i32.const 80
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i32.const 72
        i32.add
        local.set 10
        i32.const -1
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 10
        local.get 1
        i32.const 70
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 10
      end
      local.get 11
      local.get 10
      i32.eqz
      global.get 1
      select
      local.set 11
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          br_if 1 (;@2;)
          local.get 7
          i64.load offset=72
          local.tee 1
          i64.const -4294967296
          i64.and
          local.tee 12
          i64.const 12884901888
          i64.eq
          local.set 11
        end
        local.get 11
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 10
            i64.load
            local.set 1
            local.get 3
            i64.const -38654705664
            i64.ge_u
            local.tee 8
            if  ;; label = @5
              local.get 3
              i32.wrap_i64
              local.tee 8
              i32.load
              i32.const 1
              i32.add
              local.set 10
              local.get 8
              local.get 10
              i32.store
            end
          end
          global.get 1
          i32.eqz
          local.get 9
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            local.get 3
            local.get 4
            local.get 5
            call $fn_162
            i32.const 1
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
        local.get 9
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_88
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
        local.get 11
        local.get 12
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.tee 11
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 9
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 10
          i64.load
          local.set 13
          local.get 7
          local.get 4
          i64.store offset=56
          local.get 7
          local.get 3
          i64.store offset=48
          local.get 7
          local.get 12
          i64.store offset=40
          local.get 7
          local.get 13
          i64.store offset=32
          local.get 7
          i32.const 32
          i32.add
          local.set 11
          local.get 10
          i64.load offset=8
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 4
          i32.const 4
          local.get 11
          call $fn_62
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
        local.get 9
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        i32.and
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 9
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_46
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 8
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 10
                i32.load
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 5
                local.get 2
                call $fn_75
                i32.const 7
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
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 2
                i32.eqz
                br_if 4 (;@2;)
                local.get 7
                i32.load
                local.tee 2
                i32.const 19
                i32.and
                i32.eqz
                local.set 5
              end
              block  ;; label = @6
                local.get 5
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i64.load offset=8
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 3
                    call $fn_70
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
                    i32.eqz
                    br_if 2 (;@6;)
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 17
                  i32.and
                  i32.const 16
                  i32.ne
                  br_if 4 (;@3;)
                  local.get 7
                  i64.load32_u offset=28
                  i64.const 32
                  i64.shl
                  i64.const 12884901888
                  i64.ne
                  br_if 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_79
                i32.const 9
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 9
              i32.const 10
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 6321
                i32.const 0
                call $fn_23
                i32.const 10
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            local.get 5
            i32.const 16384
            i32.and
            i32.or
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 8
              local.get 5
              i32.const 32768
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=16
              i32.load offset=148
              local.tee 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              i32.load8_u offset=36
              i32.const 1
              i32.and
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 3430
              i32.const 0
              call $fn_23
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const -1
            local.set 8
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          call $fn_79
          i32.const 12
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
        i32.const 80
        i32.add
        global.set 0
        local.get 8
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
    i32.store offset=12
    local.get 6
    local.get 3
    i64.store offset=16 align=4
    local.get 6
    local.get 4
    i64.store offset=24 align=4
    local.get 6
    local.get 5
    i32.store offset=32
    local.get 6
    local.get 7
    i32.store offset=36
    local.get 6
    local.get 10
    i32.store offset=40
    local.get 6
    local.get 8
    i32.store offset=44
    local.get 6
    local.get 11
    i32.store offset=48
    local.get 6
    local.get 12
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)
  ;; Function 899
  ;; Initial table slot: 153
  (func $fn_899 (type 37) (param i32 i64 i32 i64) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i64.load offset=16 align=4
      local.set 3
      local.get 4
      i32.load offset=24
      local.set 5
      local.get 4
      i32.load offset=28
      local.set 6
      local.get 4
      i32.load offset=32
      local.set 8
      local.get 4
      i64.load offset=36 align=4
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
        i32.const -64
        i32.add
        local.tee 6
        global.set 0
        local.get 6
        i32.const 56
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
        local.get 5
        local.get 1
        i32.const 69
        call $fn_131
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      local.get 8
      local.get 5
      i32.eqz
      global.get 1
      select
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            local.get 6
            i64.load offset=56
            local.tee 1
            i64.const -4294967296
            i64.and
            local.tee 10
            i64.const 12884901888
            i64.eq
            local.set 8
          end
          local.get 8
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i64.load
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              local.get 3
              i32.const 0
              call $fn_25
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
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_88
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          local.get 8
          local.get 10
          i64.const 25769803776
          i64.eq
          global.get 1
          select
          local.tee 8
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 3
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
            local.get 5
            i64.load
            local.set 9
            local.get 6
            local.get 3
            i64.store offset=48
            local.get 6
            local.get 10
            i64.store offset=40
            local.get 6
            local.get 9
            i64.store offset=32
            local.get 6
            i32.const 32
            i32.add
            local.set 8
            local.get 5
            i64.load offset=8
            local.set 3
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
            local.get 3
            i32.const 3
            local.get 8
            call $fn_62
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
          local.get 7
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 5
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
            local.tee 3
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 5
            i32.load
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 5
            local.get 2
            call $fn_75
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          local.get 5
          local.get 2
          i32.const 0
          i32.lt_s
          global.get 1
          select
          local.tee 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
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
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              if (result i32)  ;; label = @6
                local.get 5
              else
                local.get 2
                i32.eqz
                br_if 4 (;@2;)
                local.get 6
                i32.load
                local.tee 2
                i32.const 19
                i32.and
                i32.eqz
              end
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.load offset=8
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 1
                  call $fn_70
                  i32.const 8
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
                  br_if 2 (;@5;)
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 17
                i32.and
                i32.const 16
                i32.ne
                local.get 3
                i64.const 12884901888
                i64.eq
                i32.or
                br_if 2 (;@4;)
                local.get 6
                i64.load32_u offset=20
                i64.const 32
                i64.shl
                i64.const 12884901888
                i64.ne
                br_if 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              call $fn_79
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 6455
              i32.const 0
              call $fn_23
              i32.const 11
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
          local.get 7
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            call $fn_79
            i32.const 12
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
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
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
    i64.store offset=16 align=4
    local.get 4
    local.get 5
    i32.store offset=24
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 8
    i32.store offset=32
    local.get 4
    local.get 10
    i64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)

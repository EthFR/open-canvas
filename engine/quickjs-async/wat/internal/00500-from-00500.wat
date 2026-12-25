  ;; Function 500
  ;; Initial table slot: 128, 130, 162
  (func $fn_500 (type 18) (param i32 i64 i32)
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
          i64.load
          local.tee 1
          i64.const -12884901888
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.set 3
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
  ;; Function 501
  (func $fn_501 (type 0) (param i32 i32)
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
      local.set 1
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.const 1
        i32.sub
        local.tee 2
        i32.store
        local.get 2
        i32.eqz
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
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=4
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=8
            local.tee 2
            local.get 1
            i32.load offset=12
            local.tee 4
            i32.store offset=4
            local.get 4
            local.get 2
            i32.store
            local.get 1
            i64.const 0
            i64.store offset=8 align=4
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
          if  ;; label = @4
            local.get 2
            local.get 1
            local.get 0
            call_indirect (type 0)
            i32.const 0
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
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 3657
        i32.const 18527
        i32.const 51062
        i32.const 16806
        call $host_b
        unreachable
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
  ;; Function 502
  (func $fn_502 (type 9) (param i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 4
      i32.sub
      i32.store
      global.get 2
      i32.load
      i32.load
      local.set 0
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
        local.get 1
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 17633
        i32.const 0
        call $fn_55
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        i32.const 1
        i32.store8 offset=144
      end
      return
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.get 0
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store)
  ;; Function 503
  (func $fn_503 (type 6) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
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
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=4
      local.set 1
      local.get 7
      i32.load offset=8
      local.set 2
      local.get 7
      i32.load offset=12
      local.set 3
      local.get 7
      i64.load offset=16 align=4
      local.set 9
      local.get 7
      i32.load offset=24
      local.set 5
      local.get 7
      i32.load offset=28
      local.set 6
      local.get 7
      i32.load offset=32
      local.set 8
      local.get 7
      i32.load offset=36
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        i32.const 15
        i32.and
        local.set 5
      end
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
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              br_table 0 (;@13;) 2 (;@11;) 5 (;@8;) 3 (;@10;) 4 (;@9;) 6 (;@7;) 7 (;@6;) 9 (;@4;)
                            end
                            local.get 1
                            i32.load offset=20
                            local.set 8
                          end
                          global.get 1
                          i32.eqz
                          local.get 4
                          i32.eqz
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 8
                            local.get 2
                            call_indirect (type 0)
                            i32.const 0
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          local.get 5
                          local.get 8
                          i32.const 48
                          i32.add
                          global.get 1
                          select
                          local.set 5
                          loop  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              local.get 8
                              i32.load offset=32
                              i32.lt_s
                              local.set 6
                            end
                            local.get 6
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                i32.load offset=4
                                i32.eqz
                                local.set 6
                              end
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 6
                                  br_if 1 (;@14;)
                                  local.get 5
                                  i32.load
                                  i32.const 30
                                  i32.shr_u
                                  i32.const 1
                                  i32.sub
                                  local.set 7
                                  local.get 1
                                  i32.load offset=24
                                  local.get 3
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 6
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          block  ;; label = @20
                                            local.get 7
                                            br_table 0 (;@20;) 2 (;@18;) 3 (;@17;) 4 (;@16;)
                                          end
                                          local.get 6
                                          i32.load
                                          local.set 7
                                        end
                                        local.get 7
                                        global.get 1
                                        i32.const 2
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          local.get 4
                                          i32.const 1
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            local.get 7
                                            local.get 2
                                            call_indirect (type 0)
                                            i32.const 1
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 6
                                          i32.load offset=4
                                          local.tee 6
                                          br_if 4 (;@15;)
                                          br 5 (;@14;)
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 6
                                        i32.load
                                        local.set 6
                                        br 3 (;@15;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 6
                                      i32.load
                                      i32.const -4
                                      i32.and
                                      local.set 6
                                      br 2 (;@15;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i64.load
                                    local.tee 9
                                    i64.const -12884901888
                                    i64.lt_u
                                    local.tee 6
                                    br_if 2 (;@14;)
                                    local.get 9
                                    i32.wrap_i64
                                    local.set 6
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 4
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 6
                                  local.get 2
                                  call_indirect (type 0)
                                  i32.const 2
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.add
                                local.set 3
                                local.get 5
                                i32.const 8
                                i32.add
                                local.set 5
                                br 2 (;@12;)
                              end
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            i32.load16_u offset=6
                            local.tee 3
                            i32.const 1
                            i32.eq
                            br_if 7 (;@5;)
                            local.get 0
                            i32.load offset=68
                            local.get 3
                            i32.const 24
                            i32.mul
                            i32.add
                            i32.load offset=12
                            local.tee 3
                            i32.eqz
                            local.tee 5
                            br_if 7 (;@5;)
                            local.get 1
                            i64.extend_i32_u
                            i64.const -4294967296
                            i64.or
                            local.set 9
                          end
                          global.get 1
                          i32.eqz
                          local.get 4
                          i32.const 3
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 9
                            local.get 2
                            local.get 3
                            call_indirect (type 18)
                            i32.const 3
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            return
                          end
                        end
                        loop  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            i32.load offset=60
                            local.get 3
                            i32.gt_s
                            local.set 5
                          end
                          local.get 5
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 3
                              i32.shl
                              local.tee 6
                              local.get 1
                              i32.load offset=56
                              i32.add
                              i64.load
                              local.tee 9
                              i64.const -12884901888
                              i64.ge_u
                              local.set 5
                            end
                            local.get 5
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 5
                              local.get 9
                              i32.wrap_i64
                              global.get 1
                              select
                              local.set 5
                              global.get 1
                              i32.eqz
                              local.get 4
                              i32.const 4
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 5
                                local.get 2
                                call_indirect (type 0)
                                i32.const 4
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              br 2 (;@11;)
                            end
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 1
                          i32.load offset=52
                          local.tee 1
                          i32.eqz
                          br_if 6 (;@5;)
                          br 8 (;@3;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.load8_u offset=5
                        if  ;; label = @11
                          local.get 1
                          i32.load offset=16
                          i64.load
                          local.tee 9
                          i64.const -12884901888
                          i64.lt_u
                          local.tee 1
                          br_if 6 (;@5;)
                          br 9 (;@2;)
                        end
                        local.get 1
                        i32.load offset=28
                        local.tee 1
                        i32.load8_u offset=36
                        i32.const 4
                        i32.and
                        i32.eqz
                        local.tee 3
                        br_if 5 (;@5;)
                        local.get 1
                        i32.const 56
                        i32.sub
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.const 5
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 2
                        call_indirect (type 0)
                        i32.const 5
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        return
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=32
                      local.set 3
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        br_if 1 (;@9;)
                        local.get 1
                        i64.load offset=64
                        local.tee 9
                        i64.const -12884901888
                        i64.ge_u
                        local.set 3
                      end
                      local.get 3
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 3
                        local.get 9
                        i32.wrap_i64
                        global.get 1
                        select
                        local.set 3
                        global.get 1
                        i32.eqz
                        local.get 4
                        i32.const 6
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          local.get 2
                          call_indirect (type 0)
                          i32.const 6
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i64.load offset=16
                        local.tee 9
                        i64.const -12884901888
                        i64.ge_u
                        local.set 3
                      end
                      local.get 3
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 3
                        local.get 9
                        i32.wrap_i64
                        global.get 1
                        select
                        local.set 3
                        global.get 1
                        i32.eqz
                        local.get 4
                        i32.const 7
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          local.get 2
                          call_indirect (type 0)
                          i32.const 7
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.load offset=96
                        local.tee 5
                        i32.eqz
                        local.tee 3
                        br_if 1 (;@9;)
                        local.get 1
                        i32.load offset=72
                        local.set 3
                      end
                      loop  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          local.get 5
                          i32.ge_u
                          local.tee 6
                          br_if 2 (;@9;)
                          local.get 3
                          i64.load
                          local.tee 9
                          i64.const -12884901888
                          i64.ge_u
                          local.set 6
                        end
                        local.get 6
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 5
                          local.get 9
                          i32.wrap_i64
                          global.get 1
                          select
                          local.set 5
                          global.get 1
                          i32.eqz
                          local.get 4
                          i32.const 8
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 5
                            local.get 2
                            call_indirect (type 0)
                            i32.const 8
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          if (result i32)  ;; label = @12
                            local.get 5
                          else
                            local.get 1
                            i32.load offset=96
                          end
                          local.set 5
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i32.const 8
                          i32.add
                          local.set 3
                          br 1 (;@10;)
                        end
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=40
                      local.tee 9
                      i64.const -12884901888
                      i64.ge_u
                      local.set 3
                    end
                    local.get 3
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      local.get 9
                      i32.wrap_i64
                      global.get 1
                      select
                      local.set 3
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.const 9
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        local.get 2
                        call_indirect (type 0)
                        i32.const 9
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i64.load offset=48
                      local.tee 9
                      i64.const -12884901888
                      i64.lt_u
                      local.tee 1
                      br_if 4 (;@5;)
                      br 7 (;@2;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=44
                    local.tee 1
                    i32.eqz
                    br_if 3 (;@5;)
                    br 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 236
                  i32.add
                  local.set 5
                  local.get 1
                  i32.const 240
                  i32.add
                  local.set 3
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.load
                    local.tee 3
                    local.get 5
                    i32.ne
                    local.set 6
                  end
                  local.get 6
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.const 20
                    i32.sub
                    global.get 1
                    select
                    local.set 6
                    global.get 1
                    i32.eqz
                    local.get 4
                    i32.const 10
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      local.get 2
                      call_indirect (type 0)
                      i32.const 10
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 4
                      i32.add
                      local.set 3
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=208
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 11
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 11
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=216
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 12
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 12
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=192
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 13
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 13
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=200
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 14
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 14
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=184
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 15
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 15
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 104
                  i32.add
                  local.set 5
                  i32.const 0
                  local.set 3
                end
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 3
                    i32.const 8
                    i32.eq
                    global.get 1
                    select
                    local.tee 6
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 3
                      i32.const 0
                      global.get 1
                      select
                      local.set 3
                      loop  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=64
                          local.get 3
                          i32.le_s
                          local.tee 5
                          br_if 3 (;@8;)
                          local.get 3
                          i32.const 3
                          i32.shl
                          local.tee 6
                          local.get 1
                          i32.load offset=56
                          i32.add
                          i64.load
                          local.tee 9
                          i64.const -12884901888
                          i64.ge_u
                          local.set 5
                        end
                        local.get 5
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 5
                          local.get 9
                          i32.wrap_i64
                          global.get 1
                          select
                          local.set 5
                          global.get 1
                          i32.eqz
                          local.get 4
                          i32.const 16
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 5
                            local.get 2
                            call_indirect (type 0)
                            i32.const 16
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                          br 1 (;@10;)
                        end
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 3
                      i32.shl
                      local.get 5
                      i32.add
                      i64.load
                      local.tee 9
                      i64.const -12884901888
                      i64.ge_u
                      local.set 6
                    end
                    local.get 6
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 6
                      local.get 9
                      i32.wrap_i64
                      global.get 1
                      select
                      local.set 6
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.const 17
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        local.get 2
                        call_indirect (type 0)
                        i32.const 17
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=168
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 18
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 18
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=176
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 19
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 19
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=96
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 20
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 20
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=80
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 21
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 21
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=88
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 22
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 22
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=72
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 23
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 23
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.load offset=64
                  local.tee 9
                  i64.const -12884901888
                  i64.ge_u
                  local.set 3
                end
                local.get 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 9
                  i32.wrap_i64
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 24
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 24
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=36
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
                  local.get 4
                  i32.const 25
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 25
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=40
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
                  local.get 4
                  i32.const 26
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 26
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=44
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
                  local.get 4
                  i32.const 27
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 27
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=48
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
                  local.get 4
                  i32.const 28
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    local.get 2
                    call_indirect (type 0)
                    i32.const 28
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=52
                  local.tee 1
                  i32.eqz
                  br_if 2 (;@5;)
                  br 4 (;@3;)
                end
              end
              loop  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=32
                    local.get 3
                    i32.le_s
                    local.set 5
                  end
                  local.get 5
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    i32.const 0
                    global.get 1
                    select
                    local.set 3
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.load offset=44
                        local.get 3
                        i32.le_s
                        br_if 3 (;@7;)
                        local.get 1
                        i32.load offset=40
                        local.get 3
                        i32.const 20
                        i32.mul
                        i32.add
                        local.tee 5
                        i32.load offset=8
                        local.set 6
                      end
                      block  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          br_if 1 (;@10;)
                          local.get 5
                          i32.load offset=4
                          local.tee 5
                          i32.eqz
                          local.tee 6
                          br_if 1 (;@10;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 4
                        i32.const 29
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 5
                          local.get 2
                          call_indirect (type 0)
                          i32.const 29
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        br 1 (;@9;)
                      end
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 4
                    i32.shl
                    local.tee 6
                    local.get 1
                    i32.load offset=28
                    i32.add
                    i64.load offset=8
                    local.tee 9
                    i64.const -12884901888
                    i64.ge_u
                    local.set 5
                  end
                  local.get 5
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 5
                    local.get 9
                    i32.wrap_i64
                    global.get 1
                    select
                    local.set 5
                    global.get 1
                    i32.eqz
                    local.get 4
                    i32.const 30
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 5
                      local.get 2
                      call_indirect (type 0)
                      i32.const 30
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.load offset=80
                local.tee 9
                i64.const -12884901888
                i64.ge_u
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 9
                i32.wrap_i64
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 4
                i32.const 31
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call_indirect (type 0)
                  i32.const 31
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.load offset=88
                local.tee 9
                i64.const -12884901888
                i64.ge_u
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 9
                i32.wrap_i64
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 4
                i32.const 32
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call_indirect (type 0)
                  i32.const 32
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.load offset=184
                local.tee 9
                i64.const -12884901888
                i64.ge_u
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 9
                i32.wrap_i64
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 4
                i32.const 33
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call_indirect (type 0)
                  i32.const 33
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.load offset=192
                local.tee 9
                i64.const -12884901888
                i64.ge_u
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 9
                i32.wrap_i64
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 4
                i32.const 34
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call_indirect (type 0)
                  i32.const 34
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.load offset=152
                local.tee 9
                i64.const -12884901888
                i64.ge_u
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 9
                i32.wrap_i64
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 4
                i32.const 35
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call_indirect (type 0)
                  i32.const 35
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.load offset=160
                local.tee 9
                i64.const -12884901888
                i64.ge_u
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 9
                i32.wrap_i64
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 4
                i32.const 36
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call_indirect (type 0)
                  i32.const 36
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.load offset=168
                local.tee 9
                i64.const -12884901888
                i64.ge_u
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 9
                i32.wrap_i64
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 4
                i32.const 37
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call_indirect (type 0)
                  i32.const 37
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.load offset=200
                local.tee 9
                i64.const -12884901888
                i64.lt_u
                local.tee 1
                br_if 1 (;@5;)
                local.get 9
                i32.wrap_i64
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.const 38
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 2
                call_indirect (type 0)
                i32.const 38
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            call $fn_47
            unreachable
          end
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 39
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call_indirect (type 0)
          i32.const 39
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          return
        end
      end
      local.get 1
      local.get 9
      i32.wrap_i64
      global.get 1
      select
      local.set 1
      global.get 1
      i32.eqz
      local.get 4
      i32.const 40
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call_indirect (type 0)
        i32.const 40
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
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
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 9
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
    local.get 7
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store)
  ;; Function 504
  (func $fn_504 (type 6) (param i32 i32 i32)
    (local i32 i32 i32 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i64.load offset=16 align=4
      local.set 6
      local.get 3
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.load8_u offset=4
        i32.eqz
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
          local.get 2
          i64.load offset=24
          local.set 6
          local.get 1
          i32.load
          local.set 4
        end
        block  ;; label = @3
          local.get 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              call $fn_156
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
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            call $fn_35
            i32.const 1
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
          local.get 2
          i64.load offset=32
          local.set 6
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
          call $fn_35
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
          local.get 2
          i32.load
          i32.const 1
          i32.sub
          local.tee 4
          i32.store
          local.get 4
          i32.eqz
          local.set 4
        end
        block  ;; label = @3
          local.get 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=8
              local.tee 4
              local.get 2
              i32.load offset=12
              local.tee 3
              i32.store offset=4
              local.get 3
              local.get 4
              i32.store
              local.get 2
              i64.const 0
              i64.store offset=8 align=4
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
            local.get 5
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 4
              local.get 2
              local.get 0
              call_indirect (type 0)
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
            local.get 2
            i64.const 12884901888
            i64.store offset=32
            local.get 2
            i64.const 12884901888
            i64.store offset=24
            local.get 2
            i32.const 1
            i32.store8 offset=4
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load offset=12
          i32.const 1
          i32.sub
          i32.store offset=12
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
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 6
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store)
  ;; Function 505
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_505 (type 74) (param i32 i64 i64 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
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
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i64.load offset=12 align=4
      local.set 2
      local.get 8
      i32.load offset=20
      local.set 3
      local.get 8
      i32.load offset=24
      local.set 4
      local.get 8
      i32.load offset=28
      local.set 5
      local.get 8
      i32.load offset=32
      local.set 7
      local.get 8
      i32.load offset=36
      local.set 10
      local.get 8
      i32.load offset=40
      local.set 11
      local.get 8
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
        local.get 1
        i32.wrap_i64
        local.tee 10
        i32.load offset=32
        local.tee 7
        i32.load16_u offset=40
        local.tee 5
        local.get 3
        i32.gt_s
        local.set 9
        local.get 7
        i32.load16_u offset=46
        local.get 5
        local.get 3
        local.get 9
        select
        local.tee 11
        local.get 7
        i32.load16_u offset=42
        i32.add
        i32.add
        i32.const 3
        i32.shl
        local.get 7
        i32.load16_u offset=48
        i32.const 2
        i32.shl
        i32.add
        i32.const 104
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
        call $fn_40
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 5
          i32.const 0
          i32.const 104
          memory.fill
          local.get 5
          i32.const 1
          i32.store
          local.get 0
          i32.load offset=16
          local.set 0
          local.get 5
          i32.const 4
          i32.store8 offset=4
          local.get 0
          i32.load offset=80
          local.tee 12
          local.get 5
          i32.const 8
          i32.add
          local.tee 9
          i32.store offset=4
          local.get 5
          local.get 0
          i32.const 80
          i32.add
          i32.store offset=12
          local.get 5
          local.get 12
          i32.store offset=8
          local.get 0
          local.get 9
          i32.store offset=80
          local.get 5
          local.get 7
          i32.load8_u offset=16
          i32.const 4
          i32.or
          i32.store offset=92
          local.get 7
          i32.load offset=20
          local.set 0
          local.get 5
          local.get 5
          i32.const 104
          i32.add
          local.tee 12
          i32.store offset=72
          local.get 5
          local.get 0
          i32.store offset=84
          local.get 1
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 10
            local.get 10
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 5
          local.get 1
          i64.store offset=64
          local.get 2
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 2
            i32.wrap_i64
            local.tee 0
            i32.load
            i32.const 1
            i32.add
            local.set 9
            local.get 0
            local.get 9
            i32.store
          end
          local.get 5
          local.get 11
          i32.store offset=88
          local.get 5
          local.get 3
          i32.store offset=24
          local.get 5
          local.get 2
          i64.store offset=16
          local.get 5
          local.get 12
          local.get 11
          i32.const 3
          i32.shl
          i32.add
          local.tee 0
          i32.store offset=76
          local.get 5
          local.get 7
          i32.load16_u offset=42
          local.tee 10
          i32.const 3
          i32.shl
          local.get 0
          i32.add
          local.tee 0
          i32.store offset=96
          local.get 5
          local.get 7
          i32.load16_u offset=46
          i32.const 3
          i32.shl
          local.get 0
          i32.add
          local.tee 9
          i32.store offset=80
          local.get 7
          i32.load16_u offset=48
          local.set 7
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 0
            local.get 7
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 0
              local.get 3
              i32.const 0
              local.get 3
              i32.const 0
              i32.gt_s
              select
              local.set 7
              loop  ;; label = @6
                local.get 0
                local.get 7
                i32.ne
                if  ;; label = @7
                  local.get 0
                  i32.const 3
                  i32.shl
                  local.tee 9
                  local.get 4
                  i32.add
                  i64.load
                  local.tee 1
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 1
                    i32.wrap_i64
                    local.tee 8
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 8
                    local.get 6
                    i32.store
                  end
                  local.get 9
                  local.get 12
                  i32.add
                  local.get 1
                  i64.store
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  br 1 (;@6;)
                end
              end
              local.get 3
              local.get 10
              local.get 11
              i32.add
              local.tee 0
              i32.gt_s
              local.set 4
              local.get 3
              local.get 0
              local.get 4
              select
              local.set 0
              loop  ;; label = @6
                local.get 0
                local.get 3
                i32.ne
                if  ;; label = @7
                  local.get 12
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.const 12884901888
                  i64.store
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  br 1 (;@6;)
                end
              end
              local.get 5
              i64.const 12884901888
              i64.store offset=48
              local.get 5
              i64.const 12884901888
              i64.store offset=40
              local.get 5
              i32.const 0
              i32.store offset=32
            else
              local.get 0
              i32.const 2
              i32.shl
              local.get 9
              i32.add
              i32.const 0
              i32.store
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              br 1 (;@4;)
            end
          end
        end
        local.get 5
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
    local.get 10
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
  ;; Function 506
  ;; Initial table slot: 66
  (func $fn_506 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i64)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=4 align=4
      local.set 1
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
        local.set 6
      end
      block (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 5
          i32.load
          local.set 4
          local.get 2
          local.get 3
          i64.load
          local.tee 1
          i64.store offset=8
          local.get 0
          i32.load offset=16
          i32.load offset=128
          local.get 2
          i32.gt_u
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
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
          i64.const 25769803776
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=100
          local.tee 3
          i32.const 24
          i32.shr_u
          i32.const 4
          i32.sub
          local.set 5
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  br_table 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                local.get 4
                i32.load8_u offset=176
                br_if 3 (;@3;)
                i32.const 10781
                i32.const 18527
                i32.const 30674
                i32.const 17825
                call $host_b
                unreachable
              end
              i32.const 21287
              i32.const 18527
              i32.const 30678
              i32.const 17825
              call $host_b
              unreachable
            end
            local.get 4
            i32.load8_u offset=176
            i32.eqz
            local.set 5
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.load offset=132
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 4
                  i32.const 1
                  i32.store8 offset=176
                  local.get 1
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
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
                    local.get 4
                    i32.load offset=100
                    local.set 3
                  end
                  i32.const 0
                  local.set 5
                  local.get 4
                  i32.const 0
                  i32.store offset=132
                  local.get 4
                  local.get 1
                  i64.store offset=184
                  local.get 4
                  local.get 3
                  i32.const 16777215
                  i32.and
                  i32.const 83886080
                  i32.or
                  i32.store offset=100
                  local.get 4
                  i64.load32_u offset=156
                  i64.const 32
                  i64.shl
                  local.tee 1
                  i64.const 12884901888
                  i64.ne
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
                    local.get 4
                    local.get 4
                    i32.load offset=144
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 2
                    i32.const 8
                    i32.add
                    local.set 3
                    local.get 4
                    i64.load offset=168
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i64.const 12884901888
                    i32.const 1
                    local.get 3
                    call $fn_29
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_20
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 4
                    i32.load offset=120
                    i32.ge_s
                    br_if 5 (;@3;)
                    local.get 4
                    i32.load offset=116
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 3
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 7
                    local.get 3
                    local.get 7
                    i32.store
                    local.get 2
                    local.get 3
                    i64.extend_i32_u
                    i64.const -12884901888
                    i64.or
                    local.tee 1
                    i64.store
                    local.get 2
                    i32.const 8
                    i32.add
                    local.set 3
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
                    local.get 5
                    local.get 3
                    local.get 5
                    local.get 2
                    call $fn_506
                    drop
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_20
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 5
                    br 1 (;@7;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 10780
                i32.const 18527
                i32.const 30679
                i32.const 17825
                call $host_b
                unreachable
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 11119
              i32.const 18527
              i32.const 30680
              i32.const 17825
              call $host_b
              unreachable
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 15419
            i32.const 18527
            i32.const 30689
            i32.const 17825
            call $host_b
            unreachable
          end
        end
        local.get 1
        i64.const 12884901888
        global.get 1
        select
      end
      local.set 1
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
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 507
  ;; Direct call path from QTS_Eval
  ;; Initial table slot: 38
  (func $via_QTS_Eval_507 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i64)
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
      i64.load offset=12 align=4
      local.set 2
      local.get 4
      i32.load offset=20
      local.set 3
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
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        call $via_QTS_Eval_505
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
        local.get 3
        i32.const 40
        i32.add
        local.set 4
        i64.const 25769803776
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        call $fn_288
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
      local.get 4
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
          local.get 3
          call $via_QTS_Eval_679
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 2
        local.get 1
        global.get 1
        select
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_253
        i32.const 3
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
    i64.store offset=12 align=4
    local.get 5
    local.get 3
    i32.store offset=20
    local.get 5
    local.get 4
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 508
  (func $fn_508 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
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
      i32.load offset=8
      local.set 3
      local.get 2
      i32.load offset=12
      local.set 5
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i64.load offset=20 align=4
      local.set 7
      local.get 2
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        local.get 1
        i32.const 0
        i32.ge_s
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 1
            i32.const -2147483648
            i32.or
            local.set 4
            br 2 (;@2;)
          end
          local.get 5
          i32.const 5
          i32.add
          local.tee 3
          local.get 1
          call $fn_224
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 1
          call $fn_118
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 7
          i32.wrap_i64
          local.set 1
          local.get 0
          i32.load offset=16
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 1
          call $fn_327
          i32.const 1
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
        local.get 5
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
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 5
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 7
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 509
  (func $fn_509 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=8
      local.set 4
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 5
      local.get 2
      i32.load offset=20
      local.set 6
      local.get 2
      i32.load offset=24
      local.set 7
      local.get 2
      i32.load offset=28
      local.set 8
      local.get 2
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
        local.set 9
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
        local.get 0
        i32.load offset=20
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=4
          local.set 5
          local.get 1
          i32.const 1
          i32.shl
          i32.const 16
          i32.add
          local.set 7
          local.get 6
          i32.const 12
          i32.add
          local.set 8
          local.get 0
          i32.load
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 5
          local.get 7
          local.get 8
          call $fn_196
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.const 2
        i32.eq
        local.get 5
        local.get 3
        i32.eqz
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 9
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_430
            i32.const 1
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
          local.get 3
          i32.const 16
          i32.add
          local.set 5
          local.get 0
          i32.load offset=8
          local.set 4
          local.get 6
          i32.load offset=12
          local.set 7
          loop  ;; label = @4
            local.get 4
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 5
              local.get 4
              i32.const 1
              i32.sub
              local.tee 4
              i32.const 1
              i32.shl
              i32.add
              local.get 4
              local.get 5
              i32.add
              i32.load8_u
              i32.store16
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.const 1
          i32.store offset=16
          local.get 0
          local.get 3
          i32.store offset=4
          local.get 0
          local.get 7
          i32.const 1
          i32.shr_u
          local.get 1
          i32.add
          i32.store offset=12
          i32.const 0
          local.set 4
        end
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
    i32.store offset=4
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 5
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    local.get 2
    local.get 7
    i32.store offset=24
    local.get 2
    local.get 8
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
  ;; Function 510
  (func $fn_510 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 16
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 2147483647
        i32.and
        local.set 3
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.eq
          br_if 2 (;@1;)
          local.get 2
          local.get 0
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.get 1
          i32.const 263
          i32.mul
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 2
      local.get 0
      local.get 1
      call $fn_695
      local.set 1
    end
    local.get 1)

  ;; Function 20
  ;; Direct callers in the API: QTS_Dump, QTS_Eval, QTS_ExecutePendingJob, QTS_FreeValuePointer, QTS_GetLength, QTS_GetOwnPropertyNames, QTS_GetSymbolDescriptionOrKey, QTS_IsGlobalSymbol ...
  (func $fn_20 (type 10) (param i32 i64)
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
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 2
          local.get 2
          i32.load
          local.tee 2
          i32.const 1
          i32.sub
          i32.store
          local.get 2
          i32.const 1
          i32.gt_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_463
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
  ;; Function 21
  (func $fn_21 (type 0) (param i32 i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=260
        i32.store offset=280
        local.get 0
        i32.const 256
        i32.add
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_22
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
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 22
  ;; Direct callers in the API: QTS_bjson_encode
  (func $fn_22 (type 0) (param i32 i32)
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
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.eq
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 2
          local.get 1
          i32.store8 offset=15
          local.get 2
          i32.const 15
          i32.add
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 1
          call $fn_97
          i32.const 0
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
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store offset=4
        local.get 2
        local.get 0
        i32.load
        i32.add
        local.get 1
        i32.store8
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
  ;; Function 23
  (func $fn_23 (type 6) (param i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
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
        i32.const 4
        call $fn_352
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
  ;; Function 24
  (func $fn_24 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=8
      local.set 2
      local.get 6
      i32.load offset=12
      local.set 3
      local.get 6
      i32.load offset=16
      local.set 4
      local.get 6
      i32.load offset=20
      local.set 5
      local.get 6
      i64.load offset=24 align=4
      local.set 8
      local.get 6
      i64.load offset=32 align=4
      local.set 9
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
        local.set 7
      end
      block (result i32)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 3
          global.set 0
          local.get 3
          local.get 0
          i32.load
          i32.load offset=16
          i32.load offset=128
          i32.lt_u
          local.set 1
        end
        block  ;; label = @3
          local.get 1
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 4474
              i32.const 0
              call $via_QTS_Dump_28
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
          local.get 5
          local.get 0
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 5
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            call $via_QTS_Dump_270
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=44
            local.tee 2
            i32.store offset=36
            local.get 3
            local.get 2
            i32.store offset=12
            local.get 0
            i32.const 0
            i32.store offset=32
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.store offset=12
              local.get 2
              i32.load8_u
              local.set 1
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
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
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              global.get 1
                                                                              i32.eqz
                                                                              if  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    local.get 1
                                                                                    br_table 0 (;@40;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 5 (;@35;) 4 (;@36;) 5 (;@35;) 5 (;@35;) 3 (;@37;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 26 (;@14;) 5 (;@35;) 21 (;@19;) 27 (;@13;) 9 (;@31;) 8 (;@32;) 15 (;@25;) 22 (;@18;) 27 (;@13;) 26 (;@14;) 26 (;@14;) 14 (;@26;) 16 (;@24;) 26 (;@14;) 17 (;@23;) 10 (;@30;) 6 (;@34;) 11 (;@29;) 13 (;@27;) 13 (;@27;) 13 (;@27;) 13 (;@27;) 13 (;@27;) 13 (;@27;) 13 (;@27;) 13 (;@27;) 13 (;@27;) 26 (;@14;) 26 (;@14;) 18 (;@22;) 20 (;@20;) 19 (;@21;) 25 (;@15;) 26 (;@14;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 26 (;@14;) 7 (;@33;) 26 (;@14;) 23 (;@17;) 8 (;@32;) 1 (;@39;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 8 (;@32;) 26 (;@14;) 24 (;@16;) 26 (;@14;)
                                                                                  end
                                                                                  local.get 2
                                                                                  local.get 0
                                                                                  i32.load offset=48
                                                                                  i32.lt_u
                                                                                  local.tee 1
                                                                                  if  ;; label = @40
                                                                                    i32.const 0
                                                                                    local.set 4
                                                                                    br 30 (;@10;)
                                                                                  end
                                                                                  local.get 5
                                                                                  i32.const -86
                                                                                  i32.store
                                                                                  br 31 (;@8;)
                                                                                end
                                                                                local.get 2
                                                                                i32.const 1
                                                                                i32.add
                                                                                local.set 1
                                                                              end
                                                                              global.get 1
                                                                              i32.eqz
                                                                              local.get 7
                                                                              i32.const 2
                                                                              i32.eq
                                                                              i32.or
                                                                              if  ;; label = @38
                                                                                local.get 0
                                                                                local.get 1
                                                                                call $fn_465
                                                                                i32.const 2
                                                                                global.get 1
                                                                                i32.const 1
                                                                                i32.eq
                                                                                br_if 37 (;@1;)
                                                                                drop
                                                                                local.set 1
                                                                              end
                                                                              global.get 1
                                                                              i32.eqz
                                                                              if  ;; label = @38
                                                                                local.get 1
                                                                                br_if 31 (;@7;)
                                                                                local.get 3
                                                                                local.get 0
                                                                                i32.load offset=44
                                                                                local.tee 1
                                                                                i32.store offset=12
                                                                                br 30 (;@8;)
                                                                              end
                                                                            end
                                                                            global.get 1
                                                                            i32.eqz
                                                                            if  ;; label = @37
                                                                              local.get 2
                                                                              i32.const 1
                                                                              i32.add
                                                                              local.tee 1
                                                                              local.get 2
                                                                              local.get 2
                                                                              i32.load8_u offset=1
                                                                              i32.const 10
                                                                              i32.eq
                                                                              local.tee 4
                                                                              select
                                                                              local.set 2
                                                                            end
                                                                          end
                                                                          global.get 1
                                                                          i32.eqz
                                                                          if  ;; label = @36
                                                                            local.get 3
                                                                            local.get 2
                                                                            i32.const 1
                                                                            i32.add
                                                                            local.tee 1
                                                                            i32.store offset=12
                                                                            br 30 (;@6;)
                                                                          end
                                                                        end
                                                                        global.get 1
                                                                        i32.eqz
                                                                        if  ;; label = @35
                                                                          local.get 3
                                                                          local.get 2
                                                                          i32.const 1
                                                                          i32.add
                                                                          local.tee 1
                                                                          i32.store offset=12
                                                                          br 30 (;@5;)
                                                                        end
                                                                      end
                                                                      global.get 1
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        local.get 2
                                                                        i32.load8_u offset=1
                                                                        local.tee 1
                                                                        i32.const 42
                                                                        i32.ne
                                                                        local.set 4
                                                                      end
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          global.get 1
                                                                          i32.eqz
                                                                          if  ;; label = @36
                                                                            local.get 4
                                                                            if  ;; label = @37
                                                                              local.get 1
                                                                              i32.const 47
                                                                              i32.eq
                                                                              local.tee 4
                                                                              br_if 2 (;@35;)
                                                                              local.get 1
                                                                              i32.const 61
                                                                              i32.ne
                                                                              local.tee 1
                                                                              br_if 3 (;@34;)
                                                                              local.get 3
                                                                              local.get 2
                                                                              i32.const 2
                                                                              i32.add
                                                                              local.tee 1
                                                                              i32.store offset=12
                                                                              local.get 5
                                                                              i32.const -122
                                                                              i32.store
                                                                              br 29 (;@8;)
                                                                            end
                                                                            local.get 2
                                                                            i32.const 2
                                                                            i32.add
                                                                            local.set 2
                                                                          end
                                                                          loop  ;; label = @36
                                                                            global.get 1
                                                                            i32.eqz
                                                                            if  ;; label = @37
                                                                              local.get 3
                                                                              local.get 2
                                                                              i32.store offset=12
                                                                            end
                                                                            block  ;; label = @37
                                                                              loop  ;; label = @38
                                                                                global.get 1
                                                                                i32.eqz
                                                                                if  ;; label = @39
                                                                                  local.get 2
                                                                                  i32.load8_u
                                                                                  local.tee 1
                                                                                  i32.const 10
                                                                                  i32.sub
                                                                                  local.set 4
                                                                                end
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    global.get 1
                                                                                    i32.eqz
                                                                                    if  ;; label = @41
                                                                                      block  ;; label = @42
                                                                                        local.get 4
                                                                                        br_table 2 (;@40;) 3 (;@39;) 3 (;@39;) 2 (;@40;) 0 (;@42;)
                                                                                      end
                                                                                      local.get 1
                                                                                      i32.const 42
                                                                                      i32.ne
                                                                                      local.set 4
                                                                                    end
                                                                                    local.get 4
                                                                                    global.get 1
                                                                                    i32.const 2
                                                                                    i32.eq
                                                                                    i32.or
                                                                                    if  ;; label = @41
                                                                                      global.get 1
                                                                                      i32.eqz
                                                                                      if  ;; label = @42
                                                                                        local.get 1
                                                                                        br_if 3 (;@39;)
                                                                                        local.get 2
                                                                                        local.get 0
                                                                                        i32.load offset=48
                                                                                        i32.lt_u
                                                                                        local.tee 1
                                                                                        br_if 5 (;@37;)
                                                                                      end
                                                                                      global.get 1
                                                                                      i32.eqz
                                                                                      local.get 7
                                                                                      i32.const 3
                                                                                      i32.eq
                                                                                      i32.or
                                                                                      if  ;; label = @42
                                                                                        local.get 0
                                                                                        i32.const 5965
                                                                                        i32.const 0
                                                                                        call $via_QTS_Dump_28
                                                                                        i32.const 3
                                                                                        global.get 1
                                                                                        i32.const 1
                                                                                        i32.eq
                                                                                        br_if 41 (;@1;)
                                                                                        drop
                                                                                      end
                                                                                      global.get 1
                                                                                      i32.eqz
                                                                                      br_if 34 (;@7;)
                                                                                    end
                                                                                    global.get 1
                                                                                    i32.eqz
                                                                                    if  ;; label = @41
                                                                                      local.get 2
                                                                                      i32.load8_u offset=1
                                                                                      i32.const 47
                                                                                      i32.ne
                                                                                      local.tee 1
                                                                                      br_if 4 (;@37;)
                                                                                      local.get 3
                                                                                      local.get 2
                                                                                      i32.const 2
                                                                                      i32.add
                                                                                      local.tee 1
                                                                                      i32.store offset=12
                                                                                      br 36 (;@5;)
                                                                                    end
                                                                                  end
                                                                                  global.get 1
                                                                                  i32.eqz
                                                                                  if  ;; label = @40
                                                                                    local.get 0
                                                                                    i32.const 1
                                                                                    i32.store offset=32
                                                                                    local.get 2
                                                                                    i32.const 1
                                                                                    i32.add
                                                                                    local.set 2
                                                                                    br 4 (;@36;)
                                                                                  end
                                                                                end
                                                                                global.get 1
                                                                                i32.eqz
                                                                                if  ;; label = @39
                                                                                  local.get 1
                                                                                  i32.extend8_s
                                                                                  i32.const 0
                                                                                  i32.ge_s
                                                                                  local.tee 1
                                                                                  br_if 2 (;@37;)
                                                                                  local.get 2
                                                                                  i32.const 6
                                                                                  local.get 3
                                                                                  i32.const 12
                                                                                  i32.add
                                                                                  call $fn_78
                                                                                  local.tee 1
                                                                                  i32.const -2
                                                                                  i32.and
                                                                                  i32.const 8232
                                                                                  i32.eq
                                                                                  if  ;; label = @40
                                                                                    local.get 0
                                                                                    i32.const 1
                                                                                    i32.store offset=32
                                                                                    local.get 3
                                                                                    i32.load offset=12
                                                                                    local.set 2
                                                                                    br 2 (;@38;)
                                                                                  end
                                                                                  local.get 3
                                                                                  i32.load offset=12
                                                                                  local.set 2
                                                                                  local.get 1
                                                                                  i32.const -1
                                                                                  i32.ne
                                                                                  local.tee 1
                                                                                  br_if 1 (;@38;)
                                                                                end
                                                                              end
                                                                              global.get 1
                                                                              i32.eqz
                                                                              if  ;; label = @38
                                                                                local.get 2
                                                                                i32.const 1
                                                                                i32.add
                                                                                local.set 2
                                                                                br 2 (;@36;)
                                                                              end
                                                                            end
                                                                            global.get 1
                                                                            i32.eqz
                                                                            if  ;; label = @37
                                                                              local.get 2
                                                                              i32.const 1
                                                                              i32.add
                                                                              local.set 2
                                                                              br 1 (;@36;)
                                                                            end
                                                                          end
                                                                        end
                                                                        global.get 1
                                                                        i32.eqz
                                                                        if  ;; label = @35
                                                                          local.get 2
                                                                          i32.const 2
                                                                          i32.add
                                                                          local.set 2
                                                                          i32.const 0
                                                                          br 24 (;@11;)
                                                                        end
                                                                      end
                                                                      global.get 1
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        local.get 3
                                                                        local.get 2
                                                                        i32.const 1
                                                                        i32.add
                                                                        local.tee 1
                                                                        i32.store offset=12
                                                                        local.get 5
                                                                        i32.const 47
                                                                        i32.store
                                                                        br 26 (;@8;)
                                                                      end
                                                                    end
                                                                    global.get 1
                                                                    i32.eqz
                                                                    if  ;; label = @33
                                                                      i32.const 92
                                                                      local.set 4
                                                                      local.get 2
                                                                      i32.load8_u offset=1
                                                                      i32.const 117
                                                                      i32.ne
                                                                      local.tee 1
                                                                      br_if 23 (;@10;)
                                                                      local.get 3
                                                                      local.get 2
                                                                      i32.const 1
                                                                      i32.add
                                                                      i32.store offset=4
                                                                      local.get 3
                                                                      i32.const 4
                                                                      i32.add
                                                                      i32.const 1
                                                                      call $via_QTS_Eval_233
                                                                      local.tee 1
                                                                      i32.const 0
                                                                      i32.lt_s
                                                                      br_if 23 (;@10;)
                                                                      local.get 1
                                                                      call $via_QTS_Eval_308
                                                                      i32.eqz
                                                                      br_if 23 (;@10;)
                                                                      local.get 3
                                                                      local.get 3
                                                                      i32.load offset=4
                                                                      local.tee 2
                                                                      i32.store offset=12
                                                                      local.get 3
                                                                      i32.const 1
                                                                      i32.store offset=8
                                                                      br 24 (;@9;)
                                                                    end
                                                                  end
                                                                  global.get 1
                                                                  i32.eqz
                                                                  if  ;; label = @32
                                                                    local.get 3
                                                                    i32.const 0
                                                                    i32.store offset=8
                                                                    local.get 3
                                                                    local.get 2
                                                                    i32.const 1
                                                                    i32.add
                                                                    local.tee 2
                                                                    i32.store offset=12
                                                                    br 23 (;@9;)
                                                                  end
                                                                end
                                                                global.get 1
                                                                i32.eqz
                                                                if  ;; label = @31
                                                                  local.get 3
                                                                  local.get 2
                                                                  i32.const 1
                                                                  i32.add
                                                                  local.tee 6
                                                                  i32.store offset=12
                                                                  local.get 3
                                                                  local.get 2
                                                                  i32.const 2
                                                                  i32.add
                                                                  i32.store offset=4
                                                                  i32.const 92
                                                                  local.set 1
                                                                  block  ;; label = @32
                                                                    local.get 2
                                                                    i32.load8_s offset=1
                                                                    local.tee 4
                                                                    i32.const 92
                                                                    i32.eq
                                                                    if  ;; label = @33
                                                                      local.get 2
                                                                      i32.load8_u offset=2
                                                                      i32.const 117
                                                                      i32.ne
                                                                      br_if 1 (;@32;)
                                                                      local.get 3
                                                                      i32.const 4
                                                                      i32.add
                                                                      i32.const 1
                                                                      call $via_QTS_Eval_233
                                                                      local.set 1
                                                                      br 1 (;@32;)
                                                                    end
                                                                    local.get 4
                                                                    local.tee 1
                                                                    i32.const 0
                                                                    i32.ge_s
                                                                    br_if 0 (;@32;)
                                                                    local.get 6
                                                                    i32.const 6
                                                                    local.get 3
                                                                    i32.const 4
                                                                    i32.add
                                                                    call $fn_78
                                                                    local.set 1
                                                                  end
                                                                  local.get 1
                                                                  call $via_QTS_Eval_308
                                                                  i32.eqz
                                                                  local.set 2
                                                                end
                                                                local.get 2
                                                                global.get 1
                                                                i32.const 2
                                                                i32.eq
                                                                i32.or
                                                                if  ;; label = @31
                                                                  global.get 1
                                                                  i32.eqz
                                                                  local.get 7
                                                                  i32.const 4
                                                                  i32.eq
                                                                  i32.or
                                                                  if  ;; label = @32
                                                                    local.get 0
                                                                    i32.const 15201
                                                                    i32.const 0
                                                                    call $via_QTS_Dump_28
                                                                    i32.const 4
                                                                    global.get 1
                                                                    i32.const 1
                                                                    i32.eq
                                                                    br_if 31 (;@1;)
                                                                    drop
                                                                  end
                                                                  global.get 1
                                                                  i32.eqz
                                                                  br_if 24 (;@7;)
                                                                end
                                                                global.get 1
                                                                i32.eqz
                                                                if  ;; label = @31
                                                                  local.get 3
                                                                  local.get 3
                                                                  i32.load offset=4
                                                                  i32.store offset=12
                                                                  local.get 3
                                                                  i32.const 12
                                                                  i32.add
                                                                  local.set 2
                                                                  local.get 3
                                                                  i32.const 8
                                                                  i32.add
                                                                  local.set 4
                                                                end
                                                                global.get 1
                                                                i32.eqz
                                                                local.get 7
                                                                i32.const 5
                                                                i32.eq
                                                                i32.or
                                                                if  ;; label = @31
                                                                  local.get 0
                                                                  local.get 2
                                                                  local.get 4
                                                                  local.get 1
                                                                  i32.const 1
                                                                  call $fn_613
                                                                  i32.const 5
                                                                  global.get 1
                                                                  i32.const 1
                                                                  i32.eq
                                                                  br_if 30 (;@1;)
                                                                  drop
                                                                  local.set 1
                                                                end
                                                                global.get 1
                                                                i32.eqz
                                                                if  ;; label = @31
                                                                  local.get 1
                                                                  i32.eqz
                                                                  local.tee 2
                                                                  br_if 24 (;@7;)
                                                                  local.get 0
                                                                  i32.const -87
                                                                  i32.store offset=8
                                                                  local.get 0
                                                                  local.get 1
                                                                  i32.store offset=16
                                                                  br 23 (;@8;)
                                                                end
                                                              end
                                                              global.get 1
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                i32.const 46
                                                                local.set 4
                                                                local.get 2
                                                                i32.load8_u offset=1
                                                                local.tee 1
                                                                i32.const 46
                                                                i32.ne
                                                                br_if 2 (;@28;)
                                                                local.get 2
                                                                i32.load8_u offset=2
                                                                i32.const 46
                                                                i32.ne
                                                                local.tee 1
                                                                br_if 20 (;@10;)
                                                                local.get 3
                                                                local.get 2
                                                                i32.const 3
                                                                i32.add
                                                                local.tee 1
                                                                i32.store offset=12
                                                                local.get 5
                                                                i32.const -91
                                                                i32.store
                                                                br 22 (;@8;)
                                                              end
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              local.get 2
                                                              i32.load8_u offset=1
                                                              i32.const 58
                                                              i32.sub
                                                              i32.const 255
                                                              i32.and
                                                              i32.const 246
                                                              i32.lt_u
                                                              local.tee 1
                                                              br_if 2 (;@27;)
                                                              local.get 0
                                                              i32.load offset=52
                                                              i32.load8_u offset=106
                                                              i32.const 1
                                                              i32.and
                                                              i32.eqz
                                                              local.tee 1
                                                              br_if 2 (;@27;)
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            local.get 7
                                                            i32.const 6
                                                            i32.eq
                                                            i32.or
                                                            if  ;; label = @29
                                                              local.get 0
                                                              i32.const 16103
                                                              i32.const 0
                                                              call $via_QTS_Dump_28
                                                              i32.const 6
                                                              global.get 1
                                                              i32.const 1
                                                              i32.eq
                                                              br_if 28 (;@1;)
                                                              drop
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            br_if 21 (;@7;)
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            local.get 1
                                                            i32.const 48
                                                            i32.sub
                                                            i32.const 255
                                                            i32.and
                                                            i32.const 10
                                                            i32.ge_u
                                                            local.tee 1
                                                            br_if 18 (;@10;)
                                                          end
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 3
                                                          i32.const 12
                                                          i32.add
                                                          local.set 4
                                                          local.get 0
                                                          i32.load
                                                          local.set 1
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        local.get 7
                                                        i32.const 7
                                                        i32.eq
                                                        i32.or
                                                        if  ;; label = @27
                                                          local.get 1
                                                          local.get 2
                                                          local.get 4
                                                          i32.const 0
                                                          i32.const 116
                                                          call $fn_328
                                                          i32.const 7
                                                          global.get 1
                                                          i32.const 1
                                                          i32.eq
                                                          br_if 26 (;@1;)
                                                          drop
                                                          local.set 8
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 8
                                                          i64.const -4294967296
                                                          i64.and
                                                          local.tee 9
                                                          i64.const -42949672960
                                                          i64.ne
                                                          local.set 1
                                                        end
                                                        block  ;; label = @27
                                                          global.get 1
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            local.get 1
                                                            if  ;; label = @29
                                                              local.get 9
                                                              i64.const 25769803776
                                                              i64.eq
                                                              local.tee 1
                                                              br_if 22 (;@7;)
                                                              local.get 3
                                                              i32.load offset=12
                                                              i32.const 6
                                                              local.get 3
                                                              i32.const 8
                                                              i32.add
                                                              local.tee 2
                                                              call $fn_78
                                                              call $via_QTS_Eval_379
                                                              i32.eqz
                                                              local.tee 1
                                                              br_if 2 (;@27;)
                                                            end
                                                            local.get 0
                                                            i32.load
                                                            local.set 1
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          local.get 7
                                                          i32.const 8
                                                          i32.eq
                                                          i32.or
                                                          if  ;; label = @28
                                                            local.get 1
                                                            local.get 8
                                                            call $fn_20
                                                            i32.const 8
                                                            global.get 1
                                                            i32.const 1
                                                            i32.eq
                                                            br_if 27 (;@1;)
                                                            drop
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          local.get 7
                                                          i32.const 9
                                                          i32.eq
                                                          i32.or
                                                          if  ;; label = @28
                                                            local.get 0
                                                            i32.const 12449
                                                            i32.const 0
                                                            call $via_QTS_Dump_28
                                                            i32.const 9
                                                            global.get 1
                                                            i32.const 1
                                                            i32.eq
                                                            br_if 27 (;@1;)
                                                            drop
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          br_if 20 (;@7;)
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 0
                                                          local.get 8
                                                          i64.store offset=16
                                                          local.get 0
                                                          i32.const -128
                                                          i32.store offset=8
                                                          br 19 (;@8;)
                                                        end
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        i32.const 42
                                                        local.set 4
                                                        local.get 2
                                                        i32.load8_u offset=1
                                                        local.tee 1
                                                        i32.const 42
                                                        i32.ne
                                                        if  ;; label = @27
                                                          local.get 1
                                                          i32.const 61
                                                          i32.ne
                                                          local.tee 1
                                                          br_if 17 (;@10;)
                                                          local.get 3
                                                          local.get 2
                                                          i32.const 2
                                                          i32.add
                                                          local.tee 1
                                                          i32.store offset=12
                                                          local.get 5
                                                          i32.const -123
                                                          i32.store
                                                          br 19 (;@8;)
                                                        end
                                                        local.get 2
                                                        i32.load8_u offset=2
                                                        i32.const 61
                                                        i32.eq
                                                        if  ;; label = @27
                                                          local.get 3
                                                          local.get 2
                                                          i32.const 3
                                                          i32.add
                                                          local.tee 1
                                                          i32.store offset=12
                                                          local.get 5
                                                          i32.const -112
                                                          i32.store
                                                          br 19 (;@8;)
                                                        end
                                                        local.get 3
                                                        local.get 2
                                                        i32.const 2
                                                        i32.add
                                                        local.tee 1
                                                        i32.store offset=12
                                                        local.get 5
                                                        i32.const -93
                                                        i32.store
                                                        br 18 (;@8;)
                                                      end
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load8_u offset=1
                                                      i32.const 61
                                                      i32.ne
                                                      local.tee 1
                                                      if  ;; label = @26
                                                        i32.const 37
                                                        local.set 4
                                                        br 16 (;@10;)
                                                      end
                                                      local.get 3
                                                      local.get 2
                                                      i32.const 2
                                                      i32.add
                                                      local.tee 1
                                                      i32.store offset=12
                                                      local.get 5
                                                      i32.const -121
                                                      i32.store
                                                      br 17 (;@8;)
                                                    end
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    i32.const 43
                                                    local.set 4
                                                    local.get 2
                                                    i32.load8_u offset=1
                                                    local.tee 1
                                                    i32.const 43
                                                    i32.ne
                                                    if  ;; label = @25
                                                      local.get 1
                                                      i32.const 61
                                                      i32.ne
                                                      local.tee 1
                                                      br_if 15 (;@10;)
                                                      local.get 3
                                                      local.get 2
                                                      i32.const 2
                                                      i32.add
                                                      local.tee 1
                                                      i32.store offset=12
                                                      local.get 5
                                                      i32.const -120
                                                      i32.store
                                                      br 17 (;@8;)
                                                    end
                                                    local.get 3
                                                    local.get 2
                                                    i32.const 2
                                                    i32.add
                                                    local.tee 1
                                                    i32.store offset=12
                                                    local.get 5
                                                    i32.const -107
                                                    i32.store
                                                    br 16 (;@8;)
                                                  end
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const 45
                                                  local.set 4
                                                  local.get 2
                                                  i32.load8_u offset=1
                                                  local.tee 1
                                                  i32.const 45
                                                  i32.ne
                                                  if  ;; label = @24
                                                    local.get 1
                                                    i32.const 61
                                                    i32.ne
                                                    local.tee 1
                                                    br_if 14 (;@10;)
                                                    local.get 3
                                                    local.get 2
                                                    i32.const 2
                                                    i32.add
                                                    local.tee 1
                                                    i32.store offset=12
                                                    local.get 5
                                                    i32.const -119
                                                    i32.store
                                                    br 16 (;@8;)
                                                  end
                                                  block  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=60
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 2
                                                    i32.load8_u offset=2
                                                    i32.const 62
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=32
                                                    local.tee 1
                                                    br_if 12 (;@12;)
                                                    local.get 0
                                                    i32.load offset=40
                                                    local.tee 4
                                                    local.get 0
                                                    i32.load offset=36
                                                    i32.eq
                                                    local.tee 1
                                                    br_if 12 (;@12;)
                                                  end
                                                  local.get 3
                                                  local.get 2
                                                  i32.const 2
                                                  i32.add
                                                  local.tee 1
                                                  i32.store offset=12
                                                  local.get 5
                                                  i32.const -108
                                                  i32.store
                                                  br 15 (;@8;)
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 2
                                                      i32.load8_u offset=1
                                                      local.tee 1
                                                      i32.const 60
                                                      i32.sub
                                                      local.tee 4
                                                      br_table 1 (;@24;) 0 (;@25;) 2 (;@23;)
                                                    end
                                                    local.get 3
                                                    local.get 2
                                                    i32.const 2
                                                    i32.add
                                                    local.tee 1
                                                    i32.store offset=12
                                                    local.get 5
                                                    i32.const -102
                                                    i32.store
                                                    br 16 (;@8;)
                                                  end
                                                  local.get 2
                                                  i32.load8_u offset=2
                                                  i32.const 61
                                                  i32.eq
                                                  if  ;; label = @24
                                                    local.get 3
                                                    local.get 2
                                                    i32.const 3
                                                    i32.add
                                                    local.tee 1
                                                    i32.store offset=12
                                                    local.get 5
                                                    i32.const -118
                                                    i32.store
                                                    br 16 (;@8;)
                                                  end
                                                  local.get 3
                                                  local.get 2
                                                  i32.const 2
                                                  i32.add
                                                  local.tee 1
                                                  i32.store offset=12
                                                  local.get 5
                                                  i32.const -106
                                                  i32.store
                                                  br 15 (;@8;)
                                                end
                                                i32.const 60
                                                local.set 4
                                                local.get 1
                                                i32.const 33
                                                i32.ne
                                                local.tee 1
                                                br_if 12 (;@10;)
                                                local.get 0
                                                i32.load offset=60
                                                i32.eqz
                                                local.tee 1
                                                br_if 12 (;@10;)
                                                local.get 2
                                                i32.load8_u offset=2
                                                i32.const 45
                                                i32.ne
                                                local.tee 1
                                                br_if 12 (;@10;)
                                                local.get 2
                                                i32.load8_u offset=3
                                                i32.const 45
                                                i32.eq
                                                local.tee 1
                                                br_if 10 (;@12;)
                                                br 12 (;@10;)
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              i32.const 62
                                              local.set 4
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load8_u offset=1
                                                  i32.const 61
                                                  i32.sub
                                                  local.tee 1
                                                  br_table 0 (;@23;) 1 (;@22;) 13 (;@10;)
                                                end
                                                local.get 3
                                                local.get 2
                                                i32.const 2
                                                i32.add
                                                local.tee 1
                                                i32.store offset=12
                                                local.get 5
                                                i32.const -100
                                                i32.store
                                                br 14 (;@8;)
                                              end
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 2
                                                    i32.load8_u offset=2
                                                    i32.const 61
                                                    i32.sub
                                                    br_table 1 (;@23;) 0 (;@24;) 2 (;@22;)
                                                  end
                                                  local.get 2
                                                  i32.load8_u offset=3
                                                  i32.const 61
                                                  i32.eq
                                                  if  ;; label = @24
                                                    local.get 3
                                                    local.get 2
                                                    i32.const 4
                                                    i32.add
                                                    local.tee 1
                                                    i32.store offset=12
                                                    local.get 5
                                                    i32.const -116
                                                    i32.store
                                                    br 16 (;@8;)
                                                  end
                                                  local.get 3
                                                  local.get 2
                                                  i32.const 3
                                                  i32.add
                                                  local.tee 1
                                                  i32.store offset=12
                                                  local.get 5
                                                  i32.const -104
                                                  i32.store
                                                  br 15 (;@8;)
                                                end
                                                local.get 3
                                                local.get 2
                                                i32.const 3
                                                i32.add
                                                local.tee 1
                                                i32.store offset=12
                                                local.get 5
                                                i32.const -117
                                                i32.store
                                                br 14 (;@8;)
                                              end
                                              local.get 3
                                              local.get 2
                                              i32.const 2
                                              i32.add
                                              local.tee 1
                                              i32.store offset=12
                                              local.get 5
                                              i32.const -105
                                              i32.store
                                              br 13 (;@8;)
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const 61
                                            local.set 4
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 2
                                                i32.load8_u offset=1
                                                i32.const 61
                                                i32.sub
                                                local.tee 1
                                                br_table 0 (;@22;) 1 (;@21;) 12 (;@10;)
                                              end
                                              local.get 2
                                              i32.load8_u offset=2
                                              i32.const 61
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 3
                                                local.get 2
                                                i32.const 3
                                                i32.add
                                                local.tee 1
                                                i32.store offset=12
                                                local.get 5
                                                i32.const -98
                                                i32.store
                                                br 14 (;@8;)
                                              end
                                              local.get 3
                                              local.get 2
                                              i32.const 2
                                              i32.add
                                              local.tee 1
                                              i32.store offset=12
                                              local.get 5
                                              i32.const -99
                                              i32.store
                                              br 13 (;@8;)
                                            end
                                            local.get 3
                                            local.get 2
                                            i32.const 2
                                            i32.add
                                            local.tee 1
                                            i32.store offset=12
                                            local.get 5
                                            i32.const -92
                                            i32.store
                                            br 12 (;@8;)
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 2
                                          i32.load8_u offset=1
                                          i32.const 61
                                          i32.ne
                                          local.tee 1
                                          if  ;; label = @20
                                            i32.const 33
                                            local.set 4
                                            br 10 (;@10;)
                                          end
                                          local.get 2
                                          i32.load8_u offset=2
                                          i32.const 61
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 2
                                            i32.const 3
                                            i32.add
                                            local.tee 1
                                            i32.store offset=12
                                            local.get 5
                                            i32.const -96
                                            i32.store
                                            br 12 (;@8;)
                                          end
                                          local.get 3
                                          local.get 2
                                          i32.const 2
                                          i32.add
                                          local.tee 1
                                          i32.store offset=12
                                          local.get 5
                                          i32.const -97
                                          i32.store
                                          br 11 (;@8;)
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const 38
                                        local.set 4
                                        local.get 2
                                        i32.load8_u offset=1
                                        local.tee 1
                                        i32.const 38
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 1
                                          i32.const 61
                                          i32.ne
                                          local.tee 1
                                          br_if 9 (;@10;)
                                          local.get 3
                                          local.get 2
                                          i32.const 2
                                          i32.add
                                          local.tee 1
                                          i32.store offset=12
                                          local.get 5
                                          i32.const -115
                                          i32.store
                                          br 11 (;@8;)
                                        end
                                        local.get 2
                                        i32.load8_u offset=2
                                        i32.const 61
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 2
                                          i32.const 3
                                          i32.add
                                          local.tee 1
                                          i32.store offset=12
                                          local.get 5
                                          i32.const -111
                                          i32.store
                                          br 11 (;@8;)
                                        end
                                        local.get 3
                                        local.get 2
                                        i32.const 2
                                        i32.add
                                        local.tee 1
                                        i32.store offset=12
                                        local.get 5
                                        i32.const -95
                                        i32.store
                                        br 10 (;@8;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 2
                                      i32.load8_u offset=1
                                      i32.const 61
                                      i32.ne
                                      local.tee 1
                                      if  ;; label = @18
                                        i32.const 94
                                        local.set 4
                                        br 8 (;@10;)
                                      end
                                      local.get 3
                                      local.get 2
                                      i32.const 2
                                      i32.add
                                      local.tee 1
                                      i32.store offset=12
                                      local.get 5
                                      i32.const -114
                                      i32.store
                                      br 9 (;@8;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 124
                                    local.set 4
                                    local.get 2
                                    i32.load8_u offset=1
                                    local.tee 1
                                    i32.const 124
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 61
                                      i32.ne
                                      local.tee 1
                                      br_if 7 (;@10;)
                                      local.get 3
                                      local.get 2
                                      i32.const 2
                                      i32.add
                                      local.tee 1
                                      i32.store offset=12
                                      local.get 5
                                      i32.const -113
                                      i32.store
                                      br 9 (;@8;)
                                    end
                                    local.get 2
                                    i32.load8_u offset=2
                                    i32.const 61
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 2
                                      i32.const 3
                                      i32.add
                                      local.tee 1
                                      i32.store offset=12
                                      local.get 5
                                      i32.const -110
                                      i32.store
                                      br 9 (;@8;)
                                    end
                                    local.get 3
                                    local.get 2
                                    i32.const 2
                                    i32.add
                                    local.tee 1
                                    i32.store offset=12
                                    local.get 5
                                    i32.const -94
                                    i32.store
                                    br 8 (;@8;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 63
                                  local.set 4
                                  local.get 2
                                  i32.load8_u offset=1
                                  local.tee 1
                                  i32.const 46
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 63
                                    i32.ne
                                    local.tee 1
                                    br_if 6 (;@10;)
                                    local.get 2
                                    i32.load8_u offset=2
                                    i32.const 61
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 2
                                      i32.const 3
                                      i32.add
                                      local.tee 1
                                      i32.store offset=12
                                      local.get 5
                                      i32.const -109
                                      i32.store
                                      br 9 (;@8;)
                                    end
                                    local.get 3
                                    local.get 2
                                    i32.const 2
                                    i32.add
                                    local.tee 1
                                    i32.store offset=12
                                    local.get 5
                                    i32.const -90
                                    i32.store
                                    br 8 (;@8;)
                                  end
                                  local.get 2
                                  i32.load8_u offset=2
                                  i32.const 48
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  i32.const 10
                                  i32.lt_u
                                  local.tee 1
                                  br_if 5 (;@10;)
                                  local.get 3
                                  local.get 2
                                  i32.const 2
                                  i32.add
                                  local.tee 1
                                  i32.store offset=12
                                  local.get 5
                                  i32.const -89
                                  i32.store
                                  br 7 (;@8;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 1
                                i32.extend8_s
                                local.tee 4
                                i32.const 0
                                i32.ge_s
                                local.tee 1
                                br_if 4 (;@10;)
                                local.get 2
                                i32.const 6
                                local.get 3
                                i32.const 12
                                i32.add
                                call $fn_78
                                local.tee 1
                                i32.const -2
                                i32.and
                                i32.const 8232
                                i32.eq
                                local.tee 2
                                br_if 8 (;@6;)
                                local.get 1
                                call $fn_215
                                local.tee 2
                                br_if 9 (;@5;)
                                local.get 1
                                call $via_QTS_Eval_308
                                local.tee 2
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 0
                                  i32.store offset=8
                                  br 6 (;@9;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              local.get 7
                              i32.const 10
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                i32.const 9419
                                i32.const 0
                                call $via_QTS_Dump_28
                                i32.const 10
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              br_if 6 (;@7;)
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.const 1
                              i32.add
                              local.set 2
                              local.get 3
                              i32.const 12
                              i32.add
                              local.set 4
                            end
                            global.get 1
                            i32.eqz
                            local.get 7
                            i32.const 11
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              i32.const 1
                              local.get 2
                              local.get 5
                              local.get 4
                              call $fn_464
                              i32.const 11
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 1
                              i32.eqz
                              local.tee 1
                              br_if 5 (;@8;)
                              br 6 (;@7;)
                            end
                          end
                          local.get 1
                          i32.const 1
                          global.get 1
                          select
                        end
                        local.set 1
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          loop  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  local.get 2
                                  i32.store offset=12
                                  br 1 (;@14;)
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load8_u
                                    local.tee 1
                                    i32.const 10
                                    i32.sub
                                    local.tee 4
                                    br_table 11 (;@5;) 1 (;@15;) 1 (;@15;) 11 (;@5;) 0 (;@16;)
                                  end
                                  local.get 1
                                  br_if 0 (;@15;)
                                  local.get 2
                                  local.get 0
                                  i32.load offset=48
                                  i32.ge_u
                                  local.tee 1
                                  br_if 10 (;@5;)
                                  br 2 (;@13;)
                                end
                                local.get 1
                                i32.extend8_s
                                i32.const 0
                                i32.ge_s
                                br_if 1 (;@13;)
                                local.get 2
                                i32.const 6
                                local.get 3
                                i32.const 12
                                i32.add
                                call $fn_78
                                local.tee 1
                                i32.const -2
                                i32.and
                                i32.const 8232
                                i32.eq
                                local.tee 2
                                br_if 9 (;@5;)
                                local.get 3
                                i32.load offset=12
                                local.set 2
                                local.get 1
                                i32.const -1
                                i32.eq
                                br_if 1 (;@13;)
                              end
                              i32.const 1
                              local.set 1
                              br 1 (;@12;)
                            end
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            i32.const 0
                            local.set 1
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        local.get 4
                        i32.store
                        local.get 3
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 1
                        i32.store offset=12
                        br 2 (;@8;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 12
                      i32.add
                      local.set 2
                      local.get 3
                      i32.const 8
                      i32.add
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 12
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      local.get 4
                      local.get 1
                      i32.const 0
                      call $fn_613
                      i32.const 12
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
                      i32.eqz
                      local.tee 2
                      br_if 2 (;@7;)
                      local.get 0
                      local.get 1
                      i32.store offset=16
                      local.get 3
                      i32.load offset=8
                      local.set 1
                      local.get 0
                      i32.const 0
                      i32.store offset=24
                      local.get 0
                      local.get 1
                      i32.store offset=20
                      local.get 0
                      i32.const -125
                      i32.store offset=8
                      local.get 0
                      call $fn_612
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.load offset=12
                    i32.store offset=44
                    i32.const 0
                    br 6 (;@2;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const -88
                  i32.store
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store offset=32
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.set 2
              br 1 (;@4;)
            end
          end
        end
        local.get 2
        i32.const -1
        global.get 1
        select
      end
      local.set 2
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 16
        i32.add
        global.set 0
        local.get 2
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
    local.get 3
    i32.store offset=12
    local.get 6
    local.get 4
    i32.store offset=16
    local.get 6
    local.get 5
    i32.store offset=20
    local.get 6
    local.get 8
    i64.store offset=24 align=4
    local.get 6
    local.get 9
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 25
  ;; Direct callers in the API: QTS_GetLength, QTS_GetProp, QTS_NewContext
  (func $fn_25 (type 77) (param i32 i64 i32 i64 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=12
      local.set 2
      local.get 7
      i64.load offset=16 align=4
      local.set 3
      local.get 7
      i32.load offset=24
      local.set 4
      local.get 7
      i32.load offset=28
      local.set 5
      local.get 7
      i32.load offset=32
      local.set 6
      local.get 7
      i64.load offset=36 align=4
      local.set 13
      local.get 7
      i32.load offset=44
      local.set 8
      local.get 7
      i32.load offset=48
      local.set 10
      local.get 7
      i32.load offset=52
      local.set 11
      local.get 7
      i32.load offset=56
      local.set 12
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
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 10
        global.set 0
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 14
        i64.const 4294967295
        i64.ne
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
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
                local.get 14
                i32.wrap_i64
                local.tee 6
                i32.const 2
                i32.sub
                local.set 5
                i64.const 25769803776
                local.set 13
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 5
                            br_table 1 (;@11;) 3 (;@9;) 6 (;@6;) 6 (;@6;) 10 (;@2;) 0 (;@12;)
                          end
                          local.get 6
                          i32.const 7
                          i32.add
                          local.tee 5
                          br_table 3 (;@8;) 4 (;@7;) 5 (;@6;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.eqz
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.const 12236
                        call $fn_149
                        i32.const 0
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 7 (;@2;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 9
                    i32.const 1
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.const 18076
                      call $fn_149
                      i32.const 1
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.wrap_i64
                    local.set 6
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        if  ;; label = @11
                          local.get 2
                          i32.const 2147483647
                          i32.and
                          local.tee 5
                          local.get 6
                          i32.load offset=4
                          local.tee 8
                          i32.const 2147483647
                          i32.and
                          i32.ge_u
                          local.tee 11
                          br_if 5 (;@6;)
                          local.get 6
                          i32.const 16
                          i32.add
                          local.set 2
                          local.get 8
                          i32.const 0
                          i32.ge_s
                          local.tee 4
                          br_if 1 (;@10;)
                          local.get 5
                          i32.const 1
                          i32.shl
                          local.tee 4
                          local.get 2
                          i32.add
                          i32.load16_u
                          br 2 (;@9;)
                        end
                        local.get 2
                        i32.const 50
                        i32.ne
                        local.tee 5
                        br_if 4 (;@6;)
                        local.get 6
                        i64.load32_u offset=4
                        i64.const 2147483647
                        i64.and
                        local.set 13
                        br 8 (;@2;)
                      end
                      local.get 2
                      local.get 5
                      i32.add
                      i32.load8_u
                    end
                    i32.const 65535
                    i32.and
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    call $fn_342
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 13
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  local.set 6
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 0
                      i32.lt_s
                      if  ;; label = @10
                        local.get 2
                        i32.const 2147483647
                        i32.and
                        local.tee 5
                        local.get 6
                        i32.load offset=4
                        i32.ge_u
                        local.tee 6
                        br_if 4 (;@6;)
                        loop  ;; label = @11
                          local.get 1
                          i32.wrap_i64
                          local.set 2
                          local.get 1
                          i64.const -4294967296
                          i64.and
                          local.tee 1
                          i64.const -30064771072
                          i64.eq
                          if  ;; label = @12
                            local.get 2
                            i32.const 16
                            i32.add
                            local.set 4
                            local.get 2
                            i32.load offset=4
                            i32.const 0
                            i32.ge_s
                            br_if 3 (;@9;)
                            local.get 4
                            local.get 5
                            i32.const 1
                            i32.shl
                            i32.add
                            i32.load16_u
                            br 4 (;@8;)
                          end
                          local.get 5
                          local.get 2
                          i64.load offset=16
                          local.tee 1
                          i32.wrap_i64
                          i32.load offset=4
                          local.tee 4
                          i32.const 2147483647
                          i32.and
                          local.get 4
                          local.get 1
                          i64.const -4294967296
                          i64.and
                          local.tee 3
                          i64.const -30064771072
                          i64.eq
                          local.tee 8
                          select
                          local.tee 4
                          i32.lt_u
                          local.tee 6
                          br_if 0 (;@11;)
                          local.get 5
                          local.get 4
                          i32.sub
                          local.set 5
                          local.get 2
                          i64.load offset=24
                          local.set 1
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 2
                      i32.const 50
                      i32.ne
                      local.tee 5
                      br_if 3 (;@6;)
                      local.get 6
                      i64.load32_u offset=4
                      local.set 13
                      br 7 (;@2;)
                    end
                    local.get 4
                    local.get 5
                    i32.add
                    i32.load8_u
                  end
                  i32.const 65535
                  i32.and
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 9
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  call $fn_342
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 13
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_539
                local.tee 1
                i32.wrap_i64
                local.tee 6
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
            end
            local.get 6
            local.get 1
            i32.wrap_i64
            global.get 1
            select
            local.set 6
          end
          local.get 11
          local.get 2
          i32.const 2147483647
          i32.and
          global.get 1
          select
          local.set 11
          block  ;; label = @4
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.load offset=20
                local.tee 5
                i32.const 48
                i32.add
                local.set 12
                local.get 5
                i32.load offset=24
                local.get 2
                i32.and
                i32.const -1
                i32.xor
                i32.const 2
                i32.shl
                local.tee 8
                local.get 5
                i32.add
                i32.load
                local.set 5
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 5
                    i32.eqz
                    local.tee 8
                    br_if 2 (;@6;)
                    local.get 12
                    local.get 5
                    i32.const 1
                    i32.sub
                    i32.const 3
                    i32.shl
                    local.tee 5
                    i32.add
                    local.tee 8
                    i32.load offset=4
                    local.get 2
                    i32.ne
                    if  ;; label = @9
                      local.get 8
                      i32.load
                      i32.const 67108863
                      i32.and
                      local.set 5
                      br 1 (;@8;)
                    end
                  end
                  local.get 8
                  i32.load
                  i32.const 30
                  i32.shr_u
                  i32.const 1
                  i32.sub
                  local.set 12
                  local.get 6
                  i32.load offset=24
                  local.get 5
                  i32.add
                  local.set 5
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 12
                          br_table 0 (;@11;) 2 (;@9;) 3 (;@8;) 4 (;@7;)
                        end
                        local.get 5
                        i32.load
                        local.tee 2
                        i32.eqz
                        br_if 7 (;@3;)
                        local.get 2
                        local.get 2
                        i32.load
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.store
                        local.get 2
                        i64.extend_i32_u
                        i64.const -4294967296
                        i64.or
                        local.set 1
                      end
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 4
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 3
                        i32.const 0
                        i32.const 0
                        call $fn_62
                        i32.const 4
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 13
                      end
                      global.get 1
                      i32.eqz
                      br_if 7 (;@2;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      i32.load
                      i32.load offset=16
                      i64.load
                      local.tee 13
                      i64.const -4294967296
                      i64.and
                      local.tee 1
                      i64.const 17179869184
                      i64.eq
                      local.set 4
                    end
                    local.get 4
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 5
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        call $fn_223
                        i32.const 5
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 5 (;@4;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 13
                      i64.const -38654705664
                      i64.lt_u
                      br_if 7 (;@2;)
                      local.get 13
                      i32.wrap_i64
                      local.tee 0
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 2
                      local.get 0
                      local.get 2
                      i32.store
                      br 7 (;@2;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    local.get 2
                    local.get 5
                    local.get 8
                    call $fn_251
                    i32.const 6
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
                    i32.eqz
                    local.tee 5
                    br_if 3 (;@5;)
                    br 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i64.load
                  local.tee 13
                  i64.const -38654705664
                  i64.lt_u
                  br_if 5 (;@2;)
                  local.get 13
                  i32.wrap_i64
                  local.tee 0
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 2
                  local.get 0
                  local.get 2
                  i32.store
                  br 5 (;@2;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.load16_u offset=4
                local.tee 5
                i32.const 1024
                i32.and
                i32.eqz
                local.set 8
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  br_if 1 (;@6;)
                  local.get 5
                  i32.const 2048
                  i32.and
                  local.set 5
                end
                local.get 5
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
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
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      local.get 6
                      i32.load offset=40
                      i32.lt_u
                      local.set 5
                    end
                    local.get 5
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      local.get 6
                      i64.extend_i32_u
                      i64.const -4294967296
                      i64.or
                      global.get 1
                      select
                      local.set 1
                      global.get 1
                      i32.eqz
                      local.get 9
                      i32.const 7
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 11
                        call $fn_164
                        i32.const 7
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 13
                      end
                      global.get 1
                      i32.eqz
                      br_if 7 (;@2;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i32.load16_u offset=6
                      i32.const 33
                      i32.sub
                      i32.const 65535
                      i32.and
                      i32.const 65524
                      i32.ge_u
                      br_if 6 (;@3;)
                      br 3 (;@6;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.load16_u offset=6
                    i32.const 21
                    i32.sub
                    i32.const 65535
                    i32.and
                    i32.const 11
                    i32.gt_u
                    local.tee 5
                    br_if 2 (;@6;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    call $fn_427
                    i32.const 8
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
                    i32.eqz
                    local.tee 8
                    br_if 2 (;@6;)
                    i64.const 25769803776
                    i64.const 12884901888
                    local.get 5
                    i32.const 0
                    i32.lt_s
                    select
                    local.set 13
                    br 6 (;@2;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=16
                  i32.load offset=68
                  local.get 6
                  i32.load16_u offset=6
                  i32.const 24
                  i32.mul
                  i32.add
                  i32.load offset=20
                  local.tee 5
                  i32.eqz
                  local.tee 8
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=20
                  local.set 8
                end
                local.get 8
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    local.get 6
                    i32.load
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.store
                    local.get 6
                    i64.extend_i32_u
                    i64.const -4294967296
                    i64.or
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 2
                    local.get 3
                    local.get 8
                    call_indirect (type 37)
                    i32.const 9
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 13
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 10
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_20
                    i32.const 10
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
                if  ;; label = @7
                  local.get 5
                  i32.load
                  local.tee 5
                  i32.eqz
                  local.tee 8
                  br_if 1 (;@6;)
                  local.get 6
                  local.get 6
                  i32.load
                  i32.const 1
                  i32.add
                  local.tee 8
                  i32.store
                  local.get 6
                  i64.extend_i32_u
                  i64.const -4294967296
                  i64.or
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 9
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  local.get 1
                  local.get 2
                  local.get 5
                  call_indirect (type 24)
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 9
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 12
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  local.tee 8
                  br_if 3 (;@4;)
                  local.get 5
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 10
                  i32.load8_u
                  i32.const 16
                  i32.and
                  local.set 2
                end
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i64.load offset=24
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 13
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_20
                    i32.const 13
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i64.load offset=16
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 9
                  i32.const 14
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 3
                    i32.const 0
                    i32.const 0
                    call $fn_62
                    i32.const 14
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 13
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i64.load offset=8
                  local.set 13
                  br 5 (;@2;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.load offset=20
                local.tee 5
                i32.load offset=44
                local.tee 6
                br_if 1 (;@5;)
              end
            end
            global.get 1
            local.get 4
            i32.or
            i32.eqz
            br_if 1 (;@3;)
            global.get 1
            i32.eqz
            local.get 9
            i32.const 15
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_341
              i32.const 15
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
            local.set 13
            br 2 (;@2;)
          end
        end
        local.get 13
        i64.const 12884901888
        global.get 1
        select
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        i32.const 32
        i32.add
        global.set 0
        local.get 13
        return
      end
      unreachable
    end
    local.set 7
    global.get 2
    i32.load
    local.get 7
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 7
    local.get 0
    i32.store
    local.get 7
    local.get 1
    i64.store offset=4 align=4
    local.get 7
    local.get 2
    i32.store offset=12
    local.get 7
    local.get 3
    i64.store offset=16 align=4
    local.get 7
    local.get 4
    i32.store offset=24
    local.get 7
    local.get 5
    i32.store offset=28
    local.get 7
    local.get 6
    i32.store offset=32
    local.get 7
    local.get 13
    i64.store offset=36 align=4
    local.get 7
    local.get 8
    i32.store offset=44
    local.get 7
    local.get 10
    i32.store offset=48
    local.get 7
    local.get 11
    i32.store offset=52
    local.get 7
    local.get 12
    i32.store offset=56
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 26
  ;; Direct callers in the API: QTS_DefineProp, QTS_Eval, QTS_GetOwnPropertyNames, QTS_GetProp, QTS_SetProp, QTS_bjson_decode
  (func $fn_26 (type 0) (param i32 i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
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
        local.set 2
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 3
      local.get 1
      i32.const 238
      i32.ge_s
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_763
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
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 27
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_27 (type 0) (param i32 i32)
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
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 1
        i32.le_u
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 2
          local.get 1
          i32.store16 offset=14
          local.get 2
          i32.const 14
          i32.add
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 2
          call $fn_97
          i32.const 0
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
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 2
        i32.add
        local.get 1
        i32.store16 align=1
        local.get 0
        local.get 2
        i32.const 2
        i32.add
        i32.store offset=4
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
  ;; Function 28
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_28 (type 6) (param i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 5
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        local.get 5
        local.get 2
        i32.store offset=12
        local.get 0
        i32.load offset=12
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        local.get 2
        call $via_QTS_Dump_621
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
        local.get 5
        i32.const 16
        i32.add
        global.set 0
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
    local.get 5
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 29
  ;; Direct callers in the API: QTS_Call, QTS_NewSymbol
  (func $fn_29 (type 31) (param i32 i64 i64 i32 i32) (result i64)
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
        local.get 5
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i64.const 12884901888
        local.get 3
        local.get 4
        i32.const 2
        call $fn_222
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
  ;; Function 30
  (func $fn_30 (type 0) (param i32 i32)
    (local i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 4
      local.get 2
      i32.load offset=12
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
        local.get 0
        i32.load offset=52
        local.tee 4
        i32.const 256
        i32.add
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 4
        call $fn_204
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      else
        local.get 2
      end
      global.get 1
      i32.or
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.load offset=256
        local.get 4
        i32.load offset=260
        i32.add
        local.get 0
        i32.load
        local.get 1
        call $fn_33
        i32.store align=1
        local.get 4
        local.get 4
        i32.load offset=260
        i32.const 4
        i32.add
        i32.store offset=260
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
    local.get 4
    i32.store offset=8
    local.get 3
    local.get 2
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 31
  (func $fn_31 (type 38) (param i32 i64 i32 i64 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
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
        local.set 3
        local.get 4
        i32.load offset=24
        local.set 4
      end
      local.get 4
      local.get 4
      i32.const 9984
      i32.or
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
        i64.const 12884901888
        i64.const 12884901888
        local.get 4
        call $fn_121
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
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_20
        i32.const 1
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
    i32.store offset=12
    local.get 5
    local.get 3
    i64.store offset=16 align=4
    local.get 5
    local.get 4
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 32
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_32 (type 0) (param i32 i32)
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
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.le_u
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $via_QTS_bjson_encode_604
          i32.const 0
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
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load
        i32.add
        local.get 1
        i32.store align=1
        local.get 0
        local.get 2
        i32.const 4
        i32.add
        i32.store offset=4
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
  ;; Function 33
  (func $fn_33 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 238
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.load offset=56
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 34
  (func $fn_34 (type 48) (param i32 i32 i64)
    (local i64 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=4 align=4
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.load
        local.set 3
        local.get 1
        local.get 2
        i64.store
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        call $fn_20
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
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
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 3
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 35
  (func $fn_35 (type 10) (param i32 i64)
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
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 2
          local.get 2
          i32.load
          local.tee 2
          i32.const 1
          i32.sub
          i32.store
          local.get 2
          i32.const 1
          i32.gt_s
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_463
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
  ;; Function 36
  (func $fn_36 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 5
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=52
        local.tee 5
        call $fn_371
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
        local.get 2
        i32.const 0
        i32.lt_s
        local.set 4
        i32.const -1
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.const 2
        i32.eq
        local.get 7
        local.get 4
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_59
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 5
          else
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=52
          end
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 5
          local.get 1
          call $fn_21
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
          i32.load offset=52
          i32.const 256
          i32.add
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 1
          local.get 2
          call $via_QTS_bjson_encode_32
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
          local.get 0
          i32.load offset=52
          i32.load offset=292
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          local.tee 0
          i32.load
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          local.get 1
          i32.store
          local.get 2
          local.set 3
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 5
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
    i32.const 0)
  ;; Function 37
  (func $fn_37 (type 0) (param i32 i32)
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
      local.get 2
      local.get 1
      i32.const 0
      i32.ge_s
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
        if  ;; label = @3
          local.get 0
          i32.load offset=52
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 2
          i32.const 180
          call $fn_21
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
          i32.load offset=52
          i32.const 256
          i32.add
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 1
          call $via_QTS_bjson_encode_32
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
          i32.load offset=52
          local.tee 0
          i32.load offset=292
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.get 0
          i32.load offset=260
          i32.store offset=4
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
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 38
  ;; Direct callers in the API: QTS_GetOwnPropertyNames
  (func $fn_38 (type 9) (param i32)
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
        i32.const 6686
        i32.const 0
        call $fn_23
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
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
  ;; Function 39
  (func $fn_39 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64)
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
      i32.load offset=12
      local.set 2
      local.get 5
      i64.load offset=16 align=4
      local.set 6
      local.get 5
      i64.load offset=24 align=4
      local.set 7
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 6
        i32.wrap_i64
        local.tee 3
        i32.const 8
        i32.sub
        i32.const -17
        i32.lt_u
        local.set 2
        i32.const 8
        local.get 3
        local.get 2
        select
        i32.const 9
        i32.add
        local.set 3
        i32.const 34
        local.set 2
      end
      block  ;; label = @2
        block (result i64)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          br_table 7 (;@4;) 6 (;@5;) 4 (;@7;) 4 (;@7;) 0 (;@11;) 0 (;@11;) 0 (;@11;) 0 (;@11;) 2 (;@9;) 3 (;@8;) 5 (;@6;) 0 (;@11;) 0 (;@11;) 0 (;@11;) 0 (;@11;) 2 (;@9;) 7 (;@4;) 3 (;@8;) 0 (;@11;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.eqz
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 6605
                        i32.const 0
                        call $fn_23
                        i32.const 0
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i64.const 25769803776
                        return
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i64.const -38654705664
                      i64.lt_u
                      br_if 7 (;@2;)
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
                      br 7 (;@2;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 4
                    local.set 2
                    br 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_41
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
                  i64.const 25769803776
                  local.tee 7
                  local.get 1
                  i64.const -4294967296
                  i64.and
                  local.tee 6
                  i64.const 25769803776
                  i64.eq
                  local.tee 2
                  br_if 4 (;@3;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 5
                  call $fn_137
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                local.get 2
                local.get 6
                i64.const 25769803776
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
                    local.get 1
                    i32.wrap_i64
                    local.tee 2
                    i64.load32_u offset=4
                    i64.const 2147483647
                    i64.and
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    i32.const 50
                    local.get 7
                    i32.const 0
                    call $fn_31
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
                  local.get 1
                  i64.const -38654705664
                  i64.ge_u
                  i32.and
                  if  ;; label = @8
                    local.get 2
                    local.get 2
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 4
                  i32.eq
                  i32.or
                  if (result i32)  ;; label = @8
                    local.get 0
                    local.get 6
                    local.get 1
                    call $fn_179
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  else
                    local.get 2
                  end
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 5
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
                  return
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 6
                local.set 2
                br 2 (;@4;)
              end
            end
            local.get 2
            i32.const 7
            global.get 1
            select
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_137
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.tee 7
            local.get 6
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            drop
            local.get 1
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 1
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
          local.get 4
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 1
            call $fn_179
            drop
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 7
          local.get 6
          global.get 1
          select
        end
        local.set 7
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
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
    local.get 7
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 40
  (func $fn_40 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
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
      i32.load offset=8
      local.set 3
      local.get 2
      i32.load offset=12
      local.set 4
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 3
        i32.const 16
        i32.add
        local.set 4
        local.get 3
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 3
        call_indirect (type 3)
        i32.const 0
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
      local.get 3
      local.get 1
      i32.eqz
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_202
          i32.const 1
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
    local.get 4
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 41
  (func $fn_41 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64)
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
        i32.const 0
        call $fn_547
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
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 42
  (func $fn_42 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.set 5
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    local.get 2
    i32.store offset=12
    i32.const -1
    local.set 9
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 8
          local.get 2
          local.tee 3
          i32.const 4
          i32.add
          local.tee 2
          i32.store offset=12
          local.get 3
          i32.load
          local.tee 7
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.set 10
          loop  ;; label = @4
            local.get 1
            local.tee 4
            local.get 10
            i32.ge_s
            br_if 3 (;@1;)
            local.get 4
            local.get 4
            local.get 5
            i32.add
            local.tee 12
            i32.load8_u
            local.tee 6
            i32.const 2
            i32.shl
            local.tee 13
            i32.load8_u offset=27968
            i32.add
            local.tee 1
            local.get 10
            i32.gt_s
            br_if 3 (;@1;)
            local.get 6
            i32.const 196
            i32.eq
            if  ;; label = @5
              local.get 12
              i32.load offset=1 align=1
              local.set 9
              br 1 (;@4;)
            end
          end
          local.get 6
          local.get 7
          i32.ne
          if  ;; label = @4
            local.get 7
            i32.const 24
            i32.shr_u
            local.get 6
            i32.eq
            local.get 6
            local.get 7
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            i32.eq
            i32.or
            local.get 6
            local.get 7
            i32.const 255
            i32.and
            i32.eq
            i32.or
            i32.eqz
            local.get 6
            local.get 7
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i32.ne
            i32.and
            local.get 6
            i32.eqz
            local.get 7
            i32.const 256
            i32.lt_u
            i32.or
            i32.or
            br_if 3 (;@1;)
            local.get 0
            local.get 6
            i32.store offset=16
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 13
                          i32.const 27968
                          i32.add
                          i32.load8_u offset=3
                          i32.const 5
                          i32.sub
                          br_table 0 (;@11;) 9 (;@2;) 0 (;@11;) 9 (;@2;) 9 (;@2;) 1 (;@10;) 9 (;@2;) 9 (;@2;) 1 (;@10;) 9 (;@2;) 9 (;@2;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 2 (;@9;) 4 (;@7;) 5 (;@6;) 6 (;@5;) 7 (;@4;) 9 (;@2;) 3 (;@8;) 9 (;@2;)
                        end
                        local.get 4
                        local.get 5
                        i32.add
                        i32.load8_u
                        local.set 4
                        local.get 8
                        local.get 3
                        i32.const 8
                        i32.add
                        local.tee 2
                        i32.store offset=12
                        local.get 3
                        i32.load offset=4
                        local.tee 3
                        i32.const -1
                        i32.eq
                        if  ;; label = @11
                          local.get 0
                          local.get 4
                          i32.store offset=20
                          br 9 (;@2;)
                        end
                        local.get 3
                        local.get 4
                        i32.eq
                        br_if 8 (;@2;)
                        br 9 (;@1;)
                      end
                      local.get 4
                      local.get 5
                      i32.add
                      i32.load16_u align=1
                      local.set 4
                      local.get 8
                      local.get 3
                      i32.const 8
                      i32.add
                      local.tee 2
                      i32.store offset=12
                      local.get 3
                      i32.load offset=4
                      local.tee 3
                      i32.const -1
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        local.get 4
                        i32.store offset=20
                        br 8 (;@2;)
                      end
                      local.get 3
                      local.get 4
                      i32.eq
                      br_if 7 (;@2;)
                      br 8 (;@1;)
                    end
                    local.get 0
                    local.get 4
                    local.get 5
                    i32.add
                    i32.load align=1
                    i32.store offset=24
                    br 6 (;@2;)
                  end
                  local.get 0
                  local.get 4
                  local.get 5
                  i32.add
                  local.tee 3
                  i32.load align=1
                  i32.store offset=24
                  local.get 0
                  local.get 3
                  i32.load16_u offset=4 align=1
                  i32.store offset=28
                  br 5 (;@2;)
                end
                local.get 0
                local.get 4
                local.get 5
                i32.add
                i32.load align=1
                i32.store offset=32
                br 4 (;@2;)
              end
              local.get 0
              local.get 4
              local.get 5
              i32.add
              local.tee 3
              i32.load align=1
              i32.store offset=32
              local.get 0
              local.get 3
              i32.load8_u offset=4
              i32.store offset=28
              br 3 (;@2;)
            end
            local.get 0
            local.get 4
            local.get 5
            i32.add
            local.tee 3
            i32.load align=1
            i32.store offset=32
            local.get 0
            local.get 3
            i32.load16_u offset=4 align=1
            i32.store offset=28
            br 2 (;@2;)
          end
          local.get 0
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.load align=1
          i32.store offset=32
          local.get 0
          local.get 3
          i32.load offset=4 align=1
          i32.store offset=24
          local.get 0
          local.get 3
          i32.load8_u offset=8
          i32.store offset=28
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 9
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=8
      i32.const 1
      local.set 11
    end
    local.get 11)
  ;; Function 43
  ;; Direct call path from QTS_bjson_encode
  ;; Direct callers in the API: QTS_bjson_encode
  (func $via_QTS_bjson_encode_43 (type 0) (param i32 i32)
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
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.const 7
        i32.shr_u
        global.get 1
        select
        local.tee 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.const 128
          i32.or
          i32.const 255
          i32.and
          global.get 1
          select
          local.set 1
          global.get 1
          i32.eqz
          local.get 3
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_22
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
            local.set 1
            br 2 (;@2;)
          end
        end
      end
      local.get 1
      local.get 1
      i32.const 255
      i32.and
      global.get 1
      select
      local.set 1
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_22
        i32.const 1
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
  ;; Function 44
  (func $fn_44 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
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
      block (result i32)  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 2
        else
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 0
          i32.load offset=8
          local.get 1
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
            local.get 2
            local.get 1
            i32.store
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 23856
            local.get 2
            call $via_QTS_Dump_28
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          i32.const -1
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if (result i32)  ;; label = @3
          local.get 0
          call $fn_24
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 0
        end
      end
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 0
        return
      end
      unreachable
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
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store
    i32.const 0)
  ;; Function 45
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_45 (type 20) (param i32 i64 i32) (result i32)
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
      local.get 3
      local.get 1
      i64.const -4294967296
      i64.lt_u
      global.get 1
      select
      local.set 3
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            br_if 0 (;@4;)
            local.get 1
            i32.wrap_i64
            local.tee 3
            i32.load16_u offset=6
            local.get 2
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=32
            local.tee 3
            br_if 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_406
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 3
        i32.const 0
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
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
    i32.store
    i32.const 0)
  ;; Function 46
  (func $fn_46 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32)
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 3
        i32.const 9
        i32.add
        local.set 5
        i32.const -1
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          br_table 6 (;@5;) 8 (;@3;) 2 (;@9;) 4 (;@7;) 8 (;@3;) 8 (;@3;) 8 (;@3;) 8 (;@3;) 7 (;@4;) 0 (;@11;) 1 (;@10;) 1 (;@10;) 1 (;@10;) 8 (;@3;) 8 (;@3;) 9 (;@2;) 5 (;@6;) 8 (;@3;)
                        end
                        local.get 1
                        i32.wrap_i64
                        i32.const 0
                        i32.ne
                        return
                      end
                      local.get 1
                      i32.wrap_i64
                      return
                    end
                    local.get 1
                    i32.wrap_i64
                    local.tee 3
                    i32.load offset=4
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.eqz
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_20
                    i32.const 0
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.const 2147483647
                    i32.and
                    i32.const 0
                    i32.ne
                    return
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.wrap_i64
                  local.tee 3
                  i32.load offset=4
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 1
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
                  i32.const 0
                  i32.ne
                  return
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.wrap_i64
                i32.const 0
                i32.ne
                return
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.wrap_i64
              local.tee 2
              i32.const 8
              i32.add
              local.set 3
              local.get 2
              i32.load offset=4
              local.set 2
              block (result i32)  ;; label = @6
                loop  ;; label = @7
                  i32.const 0
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.const 0
                  i32.lt_s
                  br_if 1 (;@6;)
                  drop
                  local.get 2
                  i32.const 2
                  i32.shl
                  local.get 3
                  i32.add
                  i32.load
                  i32.eqz
                  br_if 0 (;@7;)
                end
                i32.const 1
              end
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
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
            if  ;; label = @5
              local.get 3
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 3
            i32.load16_s offset=4
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 4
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
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.ge_s
            return
          end
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 8
        i32.sub
        i32.const -18
        i32.le_u
        i32.and
        if  ;; label = @3
          local.get 1
          i64.const 9221120279990763520
          i64.add
          i64.const 9223372036854775807
          i64.and
          i64.const 1
          i64.sub
          i64.const 9218868437227405312
          i64.lt_u
          return
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 2
        i32.const 1
        global.get 1
        select
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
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
    i32.const 0)
  ;; Function 47
  (func $fn_47 (type 30)
    call $host_q
    unreachable)
  ;; Function 48
  ;; Direct callers in the API: QTS_Call, QTS_DupValuePointer, QTS_Eval, QTS_ExecutePendingJob, QTS_GetGlobalObject, QTS_GetModuleNamespace, QTS_GetOwnPropertyNames, QTS_GetProp ...
  (func $fn_48 (type 33) (param i64) (result i32)
    (local i32)
    i32.const 8
    call $malloc
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i64.store
    end
    local.get 1)
  ;; Function 49
  ;; Direct callers in the API: QTS_Typeof
  (func $fn_49 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    local.get 1
    i64.const -4294967296
    i64.lt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.wrap_i64
    local.tee 3
    i32.load16_u offset=6
    local.tee 2
    i32.const 13
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 2
    i32.const 50
    i32.eq
    if  ;; label = @1
      local.get 3
      i32.load offset=32
      i32.load8_u offset=16
      return
    end
    local.get 0
    i32.load offset=16
    i32.load offset=68
    local.get 2
    i32.const 24
    i32.mul
    i32.add
    i32.load offset=16
    i32.const 0
    i32.ne)
  ;; Function 50
  ;; Direct callers in the API: QTS_DefineProp, QTS_GetProp, QTS_SetProp
  (func $fn_50 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i64)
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
        local.tee 2
        i32.const 0
        i32.lt_s
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 4
        i64.const 0
        i64.ne
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const -2147483648
          i32.or
          return
        end
        local.get 4
        i64.const 4294967288
        i64.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=16
          local.get 2
          call $fn_180
          call $fn_33
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_532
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
        local.tee 4
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 4
        i64.const -34359738368
        i64.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 1
          i32.wrap_i64
          call $fn_180
          return
        end
        local.get 1
        i32.wrap_i64
        local.set 2
        local.get 0
        i32.load offset=16
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_435
        i32.const 1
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
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 51
  (func $fn_51 (type 6) (param i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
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
        i32.const 1
        call $fn_352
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
  ;; Function 52
  (func $fn_52 (type 13) (param i32 i32) (result i64)
    (local i32 i64 i64)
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
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i64.load offset=8 align=4
      local.set 3
      local.get 1
      i32.load offset=4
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
        local.get 2
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        call $fn_761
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
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 53
  (func $fn_53 (type 6) (param i32 i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        global.set 0
        local.get 3
        local.get 2
        i32.store offset=12
        local.get 0
        i32.const 104
        i32.add
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 128
        local.get 1
        local.get 2
        call $fn_350
        drop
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
        local.get 3
        i32.const 16
        i32.add
        global.set 0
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
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 54
  (func $fn_54 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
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
      block (result i32)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          local.get 0
          i32.load offset=12
          i32.ge_s
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.const 1
          i32.add
          global.get 1
          select
          local.set 2
          global.get 1
          i32.eqz
          local.get 4
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 1
            call $fn_326
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 2
          else
            i32.const -1
            local.get 3
            br_if 2 (;@2;)
            drop
            local.get 0
            i32.load offset=8
          end
          local.set 2
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 2
        else
          local.get 0
          local.get 2
          i32.const 1
          i32.add
          i32.store offset=8
          local.get 0
          i32.load offset=4
          i32.const 16
          i32.add
          local.set 3
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.get 1
              i32.store16
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            i32.add
            local.get 1
            i32.store8
          end
          i32.const 0
        end
      end
      local.set 2
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 55
  ;; Direct callers in the API: QTS_Eval, QTS_GetModuleNamespace
  (func $fn_55 (type 6) (param i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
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
        i32.const 6
        call $fn_352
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
  ;; Function 56
  (func $fn_56 (type 6) (param i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=344
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=352
      local.tee 4
      local.get 0
      i32.load offset=348
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=360
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=356
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      local.tee 3
      local.get 2
      i32.store offset=4
      local.get 3
      local.get 1
      i32.store
      local.get 0
      local.get 1
      i32.store offset=360
      local.get 0
      local.get 4
      i32.const 1
      i32.add
      i32.store offset=352
      local.get 0
      local.get 2
      i32.store offset=356
    end)
  ;; Function 57
  (func $fn_57 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=8 align=4
      local.set 2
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
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 50
        local.get 2
        i32.const 0
        call $fn_25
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
      local.get 2
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      i32.and
      if  ;; label = @2
        local.get 1
        i64.const 0
        i64.store
        i32.const -1
        return
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_175
        i32.const 1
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
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 58
  (func $fn_58 (type 57) (param i32 i64 i64 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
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
      i64.load offset=12 align=4
      local.set 2
      local.get 4
      i32.load offset=20
      local.set 3
      local.get 4
      i32.load offset=24
      local.set 5
      local.get 4
      i64.load offset=28 align=4
      local.set 8
      local.get 4
      i32.load offset=36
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
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i32.const 12
        i32.add
        local.set 5
        i64.const 25769803776
        local.set 8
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
        i32.const 0
        i32.const 0
        local.get 5
        call $fn_416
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
        local.tee 2
        i64.const 25769803776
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
            local.get 7
            i32.load offset=12
            local.set 5
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  br_table 0 (;@7;) 1 (;@6;) 3 (;@4;) 1 (;@6;)
                end
                local.get 3
                i32.const 0
                i32.store
                local.get 1
                local.set 8
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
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
              local.get 3
              i32.const 1
              i32.store
              i64.const 12884901888
              local.set 8
              br 3 (;@2;)
            end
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
            i32.const 109
            local.get 1
            i32.const 0
            call $fn_25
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
            br_if 1 (;@3;)
            local.get 3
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
            local.get 2
            call $fn_46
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
            local.get 5
            local.get 3
            i32.store
            i64.const 12884901888
            local.set 8
            local.get 3
            i32.eqz
            local.set 3
          end
          local.get 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 6
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 68
              local.get 1
              i32.const 0
              call $fn_25
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 8
            end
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
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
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
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 16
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
    i64.store offset=12 align=4
    local.get 4
    local.get 3
    i32.store offset=20
    local.get 4
    local.get 5
    i32.store offset=24
    local.get 4
    local.get 8
    i64.store offset=28 align=4
    local.get 4
    local.get 7
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 59
  (func $fn_59 (type 4) (param i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=52
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 1
        call $fn_459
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
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.load offset=52
          i32.const 1
          i32.store offset=268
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
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store
    i32.const 0)
  ;; Function 60
  (func $fn_60 (type 58) (param i32 i64 i32 i64) (result i32)
    (local i32 i32)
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
      local.set 2
      local.get 4
      i64.load offset=16 align=4
      local.set 3
      local.get 4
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
        local.get 5
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 1
        i32.const 16384
        call $fn_162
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
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 61
  (func $fn_61 (type 35) (param i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i64.load offset=12 align=4
      local.set 8
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i32.load offset=24
      local.set 7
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
        local.get 0
        i32.load offset=20
        local.set 1
      end
      i64.const 25769803776
      local.get 8
      i32.const 0
      local.get 6
      local.get 1
      global.get 1
      select
      local.tee 6
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      global.get 1
      select
      select
      local.set 8
      local.get 6
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.eqz
          local.set 4
          local.get 0
          i32.load offset=4
          local.set 1
        end
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            i32.load offset=16
            local.tee 2
            i32.const 16
            i32.add
            local.set 4
            local.get 2
            i32.load offset=4
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 4
            local.get 1
            local.get 2
            call_indirect (type 0)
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
            local.get 0
            i32.const 0
            i32.store offset=4
            local.get 0
            i32.load
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 47
            call $fn_52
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
          if  ;; label = @4
            local.get 8
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 2
          i32.gt_s
          local.set 4
        end
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            i32.load offset=16
            local.tee 6
            i32.const 16
            i32.add
            local.set 7
            local.get 1
            local.set 4
            local.get 2
            local.get 0
            i32.load offset=16
            local.tee 1
            i32.shl
            local.get 1
            i32.sub
            i32.const 17
            i32.add
            local.set 1
            local.get 6
            i32.load offset=8
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 7
            local.get 4
            local.get 1
            local.get 2
            call_indirect (type 1)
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
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 1
            end
            local.get 0
            local.get 1
            i32.store offset=4
          end
        end
        global.get 1
        if (result i64)  ;; label = @3
          local.get 8
        else
          local.get 1
          local.get 0
          i32.load offset=16
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 2
          else
            local.get 1
            local.get 0
            i32.load offset=8
            i32.add
            i32.const 0
            i32.store8 offset=16
            local.get 0
            i32.load offset=16
          end
          i32.const 31
          i32.shl
          local.tee 2
          local.get 1
          i32.load offset=4
          i32.const 2147483647
          i32.and
          i32.or
          i32.store offset=4
          local.get 1
          local.get 0
          i32.load offset=8
          i32.const 2147483647
          i32.and
          local.get 2
          i32.or
          i32.store offset=4
          local.get 0
          i32.const 0
          i32.store offset=4
          local.get 1
          i64.extend_i32_u
          i64.const -30064771072
          i64.or
        end
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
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
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 8
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 7
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 62
  (func $fn_62 (type 31) (param i32 i64 i64 i32 i32) (result i64)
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
        local.get 2
        i64.const 12884901888
        local.get 3
        local.get 4
        i32.const 2
        call $fn_222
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
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 1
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
  ;; Function 63
  ;; Direct call path from QTS_bjson_decode
  ;; Direct callers in the API: QTS_bjson_decode
  (func $via_QTS_bjson_decode_63 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=8
        local.get 0
        i32.load offset=12
        call $fn_347
        local.tee 1
        i32.const 0
        i32.lt_s
        local.set 3
      end
      local.get 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 2
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          call $via_QTS_bjson_decode_206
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
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=8
        local.get 1
        i32.add
        i32.store offset=8
        i32.const 0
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
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store
    i32.const 0)
  ;; Function 64
  ;; Direct callers in the API: QTS_bjson_decode
  (func $fn_64 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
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
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.const 16
        i32.add
        local.set 4
        local.get 2
        i32.load
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 2
        call_indirect (type 3)
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.const 1
        local.get 2
        select
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const 0
          local.get 1
          memory.fill
          local.get 2
          return
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_202
          i32.const 1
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
  ;; Function 65
  (func $fn_65 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64 i64)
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
      i64.load offset=12 align=4
      local.set 4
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_41
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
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
    local.get 4
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 66
  ;; Direct callers in the API: QTS_Dump, QTS_NewContext, QTS_NewRuntime, QTS_Typeof
  (func $fn_66 (type 4) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.tee 1
        i32.const 3
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        loop  ;; label = @3
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          i32.const 3
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load8_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 1
        local.tee 2
        i32.const 4
        i32.add
        local.set 1
        i32.const 16843008
        local.get 2
        i32.load
        local.tee 3
        i32.sub
        local.get 3
        i32.or
        i32.const -2139062144
        i32.and
        i32.const -2139062144
        i32.eq
        br_if 0 (;@2;)
      end
      loop  ;; label = @2
        local.get 2
        local.tee 1
        i32.const 1
        i32.add
        local.set 2
        local.get 1
        i32.load8_u
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 0
    i32.sub)
  ;; Function 67
  ;; Direct callers in the API: QTS_NewArray
  (func $fn_67 (type 35) (param i32) (result i64)
    (local i32 i32 i32 i64 i64)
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
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
      local.set 2
      local.get 1
      i64.load offset=8 align=4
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
        i32.load offset=36
        local.tee 2
        i32.load
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        local.get 1
        i32.store
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 2
        i32.const 0
        call $fn_255
        i32.const 0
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
        return
      end
      unreachable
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
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 4
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 68
  (func $fn_68 (type 1) (param i32 i32 i32) (result i32)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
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
        i32.const 0
        call $fn_284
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
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 69
  (func $fn_69 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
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
      i64.load offset=24 align=4
      local.set 8
      local.get 3
      i64.load offset=32 align=4
      local.set 7
      local.get 3
      i64.load offset=40 align=4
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
        block (result i32)  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            i64.const 12884901888
            local.set 8
            i32.const 0
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=16
          local.tee 5
          i64.load offset=136
          local.set 8
          local.get 5
          i64.const 17179869184
          i64.store offset=136
          i32.const -1
        end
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
        i32.const 6
        local.get 1
        i32.const 0
        call $fn_25
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i64.const -4294967296
        i64.and
        local.tee 9
        i64.const 8589934592
        i64.eq
        local.get 9
        i64.const 12884901888
        i64.eq
        i32.or
        i32.eqz
        local.set 4
      end
      block  ;; label = @2
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const -1
            local.set 4
            local.get 9
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            local.get 1
            i32.const 0
            i32.const 0
            call $fn_62
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          local.get 4
          local.get 5
          global.get 1
          select
          local.set 4
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 1 (;@4;)
              i32.const -1
              local.set 4
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              local.get 5
              local.set 4
              local.get 1
              i64.const -4294967297
              i64.gt_u
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_38
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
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
          local.get 6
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
        local.get 4
        local.get 5
        global.get 1
        select
        local.set 4
      end
      local.get 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_139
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
    i32.store offset=16
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 8
    i64.store offset=24 align=4
    local.get 3
    local.get 7
    i64.store offset=32 align=4
    local.get 3
    local.get 9
    i64.store offset=40 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i32.const 0)
  ;; Function 70
  ;; Direct callers in the API: QTS_IsEqual
  (func $fn_70 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32)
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
      i64.load offset=12 align=4
      local.set 2
      local.get 3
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
        local.get 4
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i32.const 1
        call $fn_784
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
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 71
  ;; Direct call path from QTS_NewContext
  ;; Direct callers in the API: QTS_NewContext
  (func $via_QTS_NewContext_71 (type 78) (param i32 i32 i32 i32 i32 i32 i32 i64 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 96
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 13
      i32.load
      local.set 0
      local.get 13
      i32.load offset=8
      local.set 2
      local.get 13
      i32.load offset=12
      local.set 3
      local.get 13
      i32.load offset=16
      local.set 4
      local.get 13
      i32.load offset=20
      local.set 5
      local.get 13
      i32.load offset=24
      local.set 6
      local.get 13
      i64.load offset=28 align=4
      local.set 7
      local.get 13
      i32.load offset=36
      local.set 8
      local.get 13
      i32.load offset=40
      local.set 9
      local.get 13
      i32.load offset=44
      local.set 10
      local.get 13
      i32.load offset=48
      local.set 11
      local.get 13
      i32.load offset=52
      local.set 12
      local.get 13
      i64.load offset=56 align=4
      local.set 17
      local.get 13
      i32.load offset=64
      local.set 14
      local.get 13
      i64.load offset=68 align=4
      local.set 18
      local.get 13
      i64.load offset=76 align=4
      local.set 19
      local.get 13
      i64.load offset=84 align=4
      local.set 20
      local.get 13
      i32.load offset=92
      local.set 16
      local.get 13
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
        local.set 15
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i64.const -4294967296
        i64.and
        local.tee 19
        i64.const 12884901888
        i64.eq
        local.set 14
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 14
            if  ;; label = @5
              local.get 0
              i32.load offset=56
              i64.load offset=8
              local.tee 20
              i64.const -38654705664
              i64.ge_u
              local.tee 14
              if  ;; label = @6
                local.get 20
                i32.wrap_i64
                local.tee 16
                i32.load
                i32.const 1
                i32.add
                local.set 14
                local.get 16
                local.get 14
                i32.store
              end
              local.get 0
              i64.load offset=64
              local.set 7
              br 2 (;@3;)
            end
            i64.const 25769803776
            local.set 17
          end
          global.get 1
          i32.eqz
          local.get 15
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            i32.const 63
            local.get 7
            i32.const 0
            call $fn_25
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 20
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 20
            i64.const -4294967296
            i64.and
            local.tee 19
            i64.const 25769803776
            i64.eq
            local.tee 14
            br_if 2 (;@2;)
          end
        end
        local.get 14
        local.get 12
        i32.const 4
        i32.and
        global.get 1
        select
        local.set 14
        block  ;; label = @3
          block (result i64)  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 14
                if  ;; label = @7
                  local.get 0
                  i32.load offset=56
                  local.get 1
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  local.tee 18
                  i64.const -38654705664
                  i64.lt_u
                  local.tee 1
                  br_if 2 (;@5;)
                  local.get 18
                  i32.wrap_i64
                  local.tee 1
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 14
                  local.get 1
                  local.get 14
                  i32.store
                  br 2 (;@5;)
                end
                local.get 1
                i32.const 1
                local.get 12
                i32.const 2
                i32.and
                select
                local.set 16
                local.get 11
                i32.const 1
                i32.add
                local.set 14
                i64.const 25769803776
                local.set 17
              end
              global.get 1
              i32.eqz
              local.get 15
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 20
                local.get 16
                local.get 14
                call $via_QTS_NewContext_243
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 18
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.get 18
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                drop
                local.get 1
                i32.const 0
                i32.lt_s
                br_if 1 (;@5;)
                local.get 18
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 18
                  i32.wrap_i64
                  local.tee 16
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 14
                  local.get 16
                  local.get 14
                  i32.store
                end
                local.get 0
                i32.load offset=56
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 1
                local.get 18
                i64.store
              end
            end
            global.get 1
            i32.eqz
            local.get 15
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 18
              local.get 10
              local.get 11
              call $via_QTS_NewContext_194
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            local.get 19
            i64.const 12884901888
            global.get 1
            select
            local.set 19
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                br_if 1 (;@5;)
                local.get 9
                i32.const 3
                i32.add
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 15
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 2
                local.get 4
                local.get 5
                local.get 6
                local.get 7
                local.get 1
                call $via_QTS_NewContext_402
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 17
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 25769803776
                local.set 19
                local.get 17
                i64.const 25769803776
                i64.eq
                local.tee 1
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 15
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 17
                local.get 8
                local.get 9
                call $via_QTS_NewContext_194
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  br_if 1 (;@6;)
                  local.get 12
                  i32.const 1
                  i32.and
                  i32.eqz
                  local.set 1
                end
                local.get 1
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i64.load offset=208
                    local.set 7
                    local.get 17
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 1
                    if  ;; label = @9
                      local.get 17
                      i32.wrap_i64
                      local.tee 1
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get 1
                      local.get 3
                      i32.store
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 15
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    local.get 2
                    local.get 17
                    i32.const 3
                    call $fn_553
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.lt_s
                    local.tee 1
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 3
                  i32.const 1
                  local.get 12
                  i32.const 8
                  i32.lt_u
                  select
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 15
                i32.const 6
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 17
                  local.get 18
                  i32.const 0
                  local.get 1
                  call $via_QTS_NewContext_498
                  drop
                  i32.const 6
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 20
                  local.set 7
                  br 4 (;@3;)
                end
              end
              local.get 19
              local.get 17
              global.get 1
              select
              local.set 19
            end
            global.get 1
            if (result i64)  ;; label = @5
              local.get 7
            else
              local.get 18
              local.set 17
              local.get 19
            end
          end
          local.set 7
          global.get 1
          i32.eqz
          local.get 15
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 17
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
            local.set 17
            local.get 20
            local.set 18
          end
        end
        global.get 1
        i32.eqz
        local.get 15
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 18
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
        local.get 15
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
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
        local.get 17
        return
      end
      unreachable
    end
    local.set 13
    global.get 2
    i32.load
    local.get 13
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 13
    local.get 0
    i32.store
    local.get 13
    local.get 1
    i32.store offset=4
    local.get 13
    local.get 2
    i32.store offset=8
    local.get 13
    local.get 3
    i32.store offset=12
    local.get 13
    local.get 4
    i32.store offset=16
    local.get 13
    local.get 5
    i32.store offset=20
    local.get 13
    local.get 6
    i32.store offset=24
    local.get 13
    local.get 7
    i64.store offset=28 align=4
    local.get 13
    local.get 8
    i32.store offset=36
    local.get 13
    local.get 9
    i32.store offset=40
    local.get 13
    local.get 10
    i32.store offset=44
    local.get 13
    local.get 11
    i32.store offset=48
    local.get 13
    local.get 12
    i32.store offset=52
    local.get 13
    local.get 17
    i64.store offset=56 align=4
    local.get 13
    local.get 14
    i32.store offset=64
    local.get 13
    local.get 18
    i64.store offset=68 align=4
    local.get 13
    local.get 19
    i64.store offset=76 align=4
    local.get 13
    local.get 20
    i64.store offset=84 align=4
    local.get 13
    local.get 16
    i32.store offset=92
    global.get 2
    global.get 2
    i32.load
    i32.const 96
    i32.add
    i32.store
    i64.const 0)
  ;; Function 72
  ;; Direct call path from QTS_RuntimeComputeMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeComputeMemoryUsage
  (func $via_QTS_RuntimeComputeMemoryUsage_72 (type 59) (param i32 i64 i32 i64)
    (local i32 i32 i32)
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
      i32.load offset=12
      local.set 2
      local.get 4
      i64.load offset=16 align=4
      local.set 3
      local.get 4
      i32.load offset=24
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
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_140
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 6
      local.get 2
      i32.eqz
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_20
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
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 1
        i32.const 16384
        call $fn_162
        drop
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_26
        i32.const 3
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
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i64.store offset=16 align=4
    local.get 4
    local.get 6
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store)
  ;; Function 73
  ;; Direct callers in the API: QTS_GetFloat64
  (func $fn_73 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=8 align=4
      local.set 2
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
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 2
      i64.const -38654705664
      i64.ge_u
      i32.and
      if  ;; label = @2
        local.get 2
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
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_105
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
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 74
  (func $fn_74 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const -125
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      i32.eqz
      local.set 2
    end
    local.get 2)
  ;; Function 75
  (func $fn_75 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 4
      local.get 5
      i32.load offset=20
      local.set 6
      local.get 5
      i64.load offset=24 align=4
      local.set 10
      local.get 5
      i32.load offset=32
      local.set 7
      local.get 5
      i32.load offset=36
      local.set 9
      local.get 5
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
        local.set 8
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.load offset=20
                      local.tee 6
                      i32.const 48
                      i32.add
                      local.set 4
                      local.get 6
                      local.get 6
                      i32.load offset=24
                      local.get 3
                      i32.and
                      i32.const -1
                      i32.xor
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set 6
                      loop  ;; label = @10
                        local.get 6
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 6
                        i32.const 1
                        i32.sub
                        i32.const 3
                        i32.shl
                        local.tee 7
                        local.get 4
                        i32.add
                        local.tee 6
                        i32.load offset=4
                        local.get 3
                        i32.ne
                        if  ;; label = @11
                          local.get 6
                          i32.load
                          i32.const 67108863
                          i32.and
                          local.set 6
                          br 1 (;@10;)
                        end
                      end
                      local.get 7
                      local.get 2
                      i32.load offset=24
                      i32.add
                      local.set 4
                      local.get 6
                      i32.load
                      local.set 7
                      local.get 1
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 1
                      i64.const 12884901888
                      i64.store offset=24
                      local.get 1
                      i64.const 12884901888
                      i64.store offset=16
                      local.get 1
                      i64.const 12884901888
                      i64.store offset=8
                      local.get 1
                      local.get 7
                      i32.const 26
                      i32.shr_u
                      i32.const 7
                      i32.and
                      local.tee 7
                      i32.store
                      local.get 6
                      i32.load
                      i32.const 30
                      i32.shr_u
                      i32.const 1
                      i32.sub
                      local.set 9
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 9
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 4 (;@9;)
                            end
                            local.get 1
                            local.get 7
                            i32.const 16
                            i32.or
                            i32.store
                            local.get 4
                            i32.load
                            local.tee 0
                            if  ;; label = @13
                              local.get 0
                              local.get 0
                              i32.load
                              i32.const 1
                              i32.add
                              i32.store
                              local.get 1
                              local.get 0
                              i64.extend_i32_u
                              i64.const -4294967296
                              i64.or
                              i64.store offset=16
                            end
                            local.get 4
                            i32.load offset=4
                            local.tee 0
                            i32.eqz
                            br_if 10 (;@2;)
                            local.get 0
                            local.get 0
                            i32.load
                            i32.const 1
                            i32.add
                            i32.store
                            local.get 1
                            local.get 0
                            i64.extend_i32_u
                            i64.const -4294967296
                            i64.or
                            i64.store offset=24
                            i32.const 1
                            return
                          end
                          local.get 4
                          i32.load
                          i32.load offset=16
                          i64.load
                          local.tee 10
                          i64.const -4294967296
                          i64.and
                          i64.const 17179869184
                          i64.eq
                          local.tee 2
                          br_if 5 (;@6;)
                          local.get 10
                          i64.const -38654705664
                          i64.ge_u
                          if  ;; label = @12
                            local.get 10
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
                          local.get 10
                          i64.store offset=8
                          br 9 (;@2;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 8
                      i32.eqz
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        local.get 3
                        local.get 4
                        local.get 6
                        call $fn_251
                        i32.const 0
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 4
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        i32.eqz
                        local.tee 4
                        br_if 2 (;@8;)
                        br 7 (;@3;)
                      end
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    i64.load
                    local.tee 10
                    i64.const -38654705664
                    i64.ge_u
                    if  ;; label = @9
                      local.get 10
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
                    local.get 10
                    i64.store offset=8
                    br 6 (;@2;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 1
                  local.set 6
                  local.get 7
                  i32.const -1073741825
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 4
                  i32.load
                  i32.load offset=16
                  i64.load32_u offset=4
                  i64.const 32
                  i64.shl
                  local.tee 10
                  i64.const 17179869184
                  i64.ne
                  local.tee 1
                  br_if 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_223
                i32.const 1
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
              i32.const 0
              local.set 6
              local.get 2
              i32.load16_u offset=4
              local.tee 4
              i32.const 1024
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.const 2048
              i32.and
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
                i32.const 0
                i32.ge_s
                br_if 2 (;@4;)
                local.get 3
                i32.const 2147483647
                i32.and
                local.tee 3
                local.get 2
                i32.load offset=40
                local.tee 4
                i32.lt_u
                local.set 6
                local.get 1
                i32.eqz
                local.get 3
                local.get 4
                i32.ge_u
                i32.or
                local.tee 4
                br_if 2 (;@4;)
                local.get 1
                i64.const 12884901888
                i64.store offset=24
                local.get 1
                i64.const 12884901888
                i64.store offset=16
                local.get 1
                i32.const 7
                i32.store
                local.get 2
                i64.extend_i32_u
                i64.const -4294967296
                i64.or
                local.set 10
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                local.get 3
                call $fn_164
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 10
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 10
                i64.store offset=8
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              i32.load offset=68
              local.get 2
              i32.load16_u offset=6
              i32.const 24
              i32.mul
              i32.add
              i32.load offset=20
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.load
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i64.extend_i32_u
              i64.const -4294967296
              i64.or
              local.set 10
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 10
              local.get 3
              local.get 4
              call_indirect (type 24)
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 1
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
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    local.get 5
    local.get 6
    i32.store offset=20
    local.get 5
    local.get 10
    i64.store offset=24 align=4
    local.get 5
    local.get 7
    i32.store offset=32
    local.get 5
    local.get 9
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 76
  (func $fn_76 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i32)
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
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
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
      block  ;; label = @2
        local.get 5
        local.get 1
        i64.const -4294967296
        i64.ge_u
        global.get 1
        select
        local.tee 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 5
          local.get 1
          i32.wrap_i64
          global.get 1
          select
          local.set 5
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.load8_u offset=5
              i32.const 4
              i32.and
              i32.eqz
              local.set 3
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=16
                i32.load offset=68
                local.get 5
                i32.load16_u offset=6
                i32.const 24
                i32.mul
                i32.add
                i32.load offset=20
                local.tee 3
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                i32.load offset=16
                local.tee 3
                i32.eqz
                br_if 1 (;@5;)
                local.get 5
                local.get 5
                i32.load
                i32.const 1
                i32.add
                i32.store
                local.get 5
                i64.extend_i32_u
                i64.const -4294967296
                i64.or
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 2
                local.get 3
                call_indirect (type 20)
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                return
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 5
              i32.load
              i32.const 1
              i32.add
              local.tee 3
              i32.store
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 0
              local.get 5
              local.get 2
              call $fn_75
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            local.get 1
            local.get 5
            i64.extend_i32_u
            i64.const -4294967296
            i64.or
            global.get 1
            select
            local.set 1
            global.get 1
            i32.eqz
            local.get 6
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
            if  ;; label = @5
              local.get 3
              br_if 3 (;@2;)
              local.get 5
              i32.load16_u offset=6
              i32.const 21
              i32.sub
              i32.const 65535
              i32.and
              i32.const 11
              i32.gt_u
              local.set 3
            end
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              br_if 0 (;@5;)
              global.get 1
              i32.eqz
              local.get 6
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_427
                i32.const 4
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
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                i32.const 31
                i32.shr_s
                return
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.load offset=20
              i32.load offset=44
              local.tee 5
              br_if 1 (;@4;)
            end
          end
        end
        local.get 3
        i32.const 0
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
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
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 77
  (func $fn_77 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i32.load offset=20
      local.set 6
      local.get 4
      i32.load offset=24
      local.set 7
      local.get 4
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
        local.set 8
      end
      local.get 5
      local.get 2
      local.get 3
      i32.ge_u
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 3
          local.get 2
          i32.sub
          local.set 5
          local.get 1
          i32.const 16
          i32.add
          local.set 6
          local.get 1
          i32.load offset=4
          i32.const 0
          i32.lt_s
          local.set 1
        end
        block  ;; label = @3
          local.get 1
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            block  ;; label = @5
              global.get 1
              if (result i32)  ;; label = @6
                local.get 7
              else
                i32.const 0
                local.set 3
                local.get 5
                i32.const 0
                local.get 5
                i32.const 0
                i32.gt_s
                select
                local.set 7
                local.get 6
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.set 1
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 3
                  local.get 7
                  i32.ne
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.shl
                    local.get 1
                    i32.add
                    i32.load16_u
                    local.get 2
                    i32.or
                    local.set 2
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    br 1 (;@7;)
                  end
                end
                local.get 5
                local.get 0
                i32.load offset=8
                i32.add
                local.tee 3
                local.get 0
                i32.load offset=12
                local.tee 6
                i32.gt_s
              end
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 8
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call $fn_326
                  i32.const 0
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
                  br_if 2 (;@5;)
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=16
                local.get 2
                i32.const 256
                i32.lt_s
                i32.or
                local.tee 2
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 6
                call $fn_509
                i32.const 1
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
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=16
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  loop  ;; label = @8
                    local.get 3
                    local.get 7
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 3
                    local.get 0
                    i32.load offset=4
                    local.get 0
                    i32.load offset=8
                    i32.add
                    i32.add
                    local.get 3
                    i32.const 1
                    i32.shl
                    local.get 1
                    i32.add
                    i32.load8_u
                    i32.store8 offset=16
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 5
                i32.const 1
                i32.shl
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=4
                local.get 0
                i32.load offset=8
                i32.const 1
                i32.shl
                i32.add
                i32.const 16
                i32.add
                local.get 1
                local.get 2
                memory.copy
              end
              local.get 0
              local.get 5
              local.get 0
              i32.load offset=8
              i32.add
              i32.store offset=8
              br 3 (;@2;)
            end
          end
          local.get 1
          local.get 2
          local.get 6
          i32.add
          global.get 1
          select
          local.set 1
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 5
            call $fn_278
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 6
    i32.store offset=20
    local.get 4
    local.get 7
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 78
  (func $fn_78 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_s
          local.tee 4
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 5
            local.set 1
            local.get 4
            local.set 3
            br 1 (;@3;)
          end
          i32.const -1
          local.set 3
          local.get 4
          i32.const -64
          i32.sub
          i32.const 255
          i32.and
          local.tee 7
          i32.const 61
          i32.gt_u
          br_if 1 (;@2;)
          local.get 7
          i32.const 2
          i32.shl
          i32.load offset=82884
          local.tee 6
          local.get 1
          i32.ge_s
          br_if 1 (;@2;)
          local.get 6
          i32.const 1
          i32.sub
          local.set 7
          local.get 0
          local.get 6
          i32.add
          i32.const 1
          i32.add
          local.set 1
          local.get 4
          local.get 6
          i32.const 82851
          i32.add
          i32.load8_u
          i32.and
          local.set 3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 0
            local.get 6
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.load8_s
              local.tee 4
              i32.const -65
              i32.gt_s
              br_if 4 (;@1;)
              local.get 4
              i32.const 63
              i32.and
              local.get 3
              i32.const 6
              i32.shl
              i32.or
              local.set 3
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              br 1 (;@4;)
            end
          end
          local.get 3
          local.get 7
          i32.const 2
          i32.shl
          i32.load offset=82864
          i32.lt_u
          br_if 2 (;@1;)
        end
        local.get 2
        local.get 1
        i32.store
      end
      local.get 3
      return
    end
    i32.const -1)
  ;; Function 79
  (func $fn_79 (type 0) (param i32 i32)
    (local i64 i32)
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
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i64.load offset=8 align=4
      local.set 2
      local.get 1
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.load offset=16
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_20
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
        local.get 1
        i64.load offset=24
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_20
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.load offset=8
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_20
        i32.const 2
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
    i32.store offset=4
    local.get 3
    local.get 2
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 80
  (func $fn_80 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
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
      local.get 0
      i32.const 0
      local.get 2
      global.get 1
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        local.get 1
        call $fn_49
      end
      global.get 1
      select
      local.tee 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      global.get 1
      select
      select
      local.set 0
      local.get 2
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 10953
          i32.const 0
          call $fn_23
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 0
        i32.const -1
        global.get 1
        select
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
    local.get 0
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    i32.const 0)
  ;; Function 81
  (func $fn_81 (type 21) (param i32 i64 i64) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 5
      i32.load
      local.set 0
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
      local.set 7
      local.get 5
      i64.load offset=32 align=4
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
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 1
        i64.const -4294967296
        i64.lt_u
        local.tee 8
        local.get 2
        i64.const 4294967295
        i64.gt_u
        i32.or
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            br_if 1 (;@3;)
            local.get 1
            i32.wrap_i64
            local.tee 4
            i32.load16_u offset=6
            i32.const 2
            i32.sub
            local.set 8
            local.get 2
            i32.wrap_i64
            local.set 3
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 8
                                      br_table 0 (;@17;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 0 (;@17;) 1 (;@16;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 14 (;@3;) 3 (;@14;) 2 (;@15;) 3 (;@14;) 4 (;@13;) 5 (;@12;) 6 (;@11;) 7 (;@10;) 8 (;@9;) 10 (;@7;) 11 (;@6;) 12 (;@5;) 13 (;@4;) 14 (;@3;)
                                    end
                                    local.get 3
                                    local.get 4
                                    i32.load offset=40
                                    i32.ge_u
                                    br_if 13 (;@3;)
                                    local.get 4
                                    i32.load offset=36
                                    local.get 3
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    i64.load
                                    local.tee 1
                                    i64.const -38654705664
                                    i64.lt_u
                                    br_if 14 (;@2;)
                                    local.get 1
                                    i32.wrap_i64
                                    local.tee 0
                                    i32.load
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    local.get 0
                                    local.get 3
                                    i32.store
                                    br 14 (;@2;)
                                  end
                                  local.get 3
                                  local.get 4
                                  i32.load offset=40
                                  i32.ge_u
                                  br_if 12 (;@3;)
                                  local.get 4
                                  i32.load offset=36
                                  local.get 3
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.load
                                  i32.load offset=16
                                  i64.load
                                  local.tee 1
                                  i64.const -38654705664
                                  i64.lt_u
                                  br_if 13 (;@2;)
                                  local.get 1
                                  i32.wrap_i64
                                  local.tee 0
                                  i32.load
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  local.get 0
                                  local.get 3
                                  i32.store
                                  br 13 (;@2;)
                                end
                                local.get 3
                                local.get 4
                                i32.load offset=40
                                i32.ge_u
                                br_if 11 (;@3;)
                                local.get 3
                                local.get 4
                                i32.load offset=36
                                i32.add
                                i64.load8_s
                                i64.const 4294967295
                                i64.and
                                local.set 1
                                br 12 (;@2;)
                              end
                              local.get 3
                              local.get 4
                              i32.load offset=40
                              i32.ge_u
                              br_if 10 (;@3;)
                              local.get 3
                              local.get 4
                              i32.load offset=36
                              i32.add
                              i64.load8_u
                              local.set 1
                              br 11 (;@2;)
                            end
                            local.get 3
                            local.get 4
                            i32.load offset=40
                            i32.ge_u
                            br_if 9 (;@3;)
                            local.get 4
                            i32.load offset=36
                            local.get 3
                            i32.const 1
                            i32.shl
                            i32.add
                            i64.load16_s
                            i64.const 4294967295
                            i64.and
                            local.set 1
                            br 10 (;@2;)
                          end
                          local.get 3
                          local.get 4
                          i32.load offset=40
                          i32.ge_u
                          br_if 8 (;@3;)
                          local.get 4
                          i32.load offset=36
                          local.get 3
                          i32.const 1
                          i32.shl
                          i32.add
                          i64.load16_u
                          local.set 1
                          br 9 (;@2;)
                        end
                        local.get 3
                        local.get 4
                        i32.load offset=40
                        i32.ge_u
                        br_if 7 (;@3;)
                        local.get 4
                        i32.load offset=36
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i64.load32_u
                        local.set 1
                        br 8 (;@2;)
                      end
                      local.get 3
                      local.get 4
                      i32.load offset=40
                      i32.ge_u
                      br_if 6 (;@3;)
                      local.get 4
                      i32.load offset=36
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 0
                      i32.const 0
                      i32.ge_s
                      if  ;; label = @10
                        local.get 0
                        i64.extend_i32_u
                        local.set 1
                        br 8 (;@2;)
                      end
                      i64.const -42949672960
                      local.get 0
                      f64.convert_i32_u
                      i64.reinterpret_f64
                      local.tee 1
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 1
                      i64.const 9218868437227405312
                      i64.gt_u
                      select
                      local.set 1
                      br 7 (;@2;)
                    end
                    local.get 3
                    local.get 4
                    i32.load offset=40
                    i32.ge_u
                    br_if 5 (;@3;)
                    local.get 4
                    i32.load offset=36
                    local.get 3
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 3
                    i64.load
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.eqz
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_412
                    i32.const 0
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.load offset=40
                  i32.ge_u
                  br_if 4 (;@3;)
                  local.get 4
                  i32.load offset=36
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 3
                  i64.load
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_521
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
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.load offset=40
                i32.ge_u
                br_if 3 (;@3;)
                i64.const -42949672960
                local.get 4
                i32.load offset=36
                local.get 3
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                call $fn_246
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
                local.set 1
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.load offset=40
              i32.ge_u
              br_if 2 (;@3;)
              i64.const -42949672960
              local.get 4
              i32.load offset=36
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              f32.load
              f64.promote_f32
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
              local.set 1
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.load offset=40
            i32.ge_u
            br_if 1 (;@3;)
            i64.const -42949672960
            local.get 4
            i32.load offset=36
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 1
            i64.const 9221120279990763520
            i64.sub
            local.get 1
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            select
            local.set 1
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.and
          local.tee 10
          i64.const 8589934592
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                if (result i32)  ;; label = @7
                  i32.const 12265
                else
                  local.get 10
                  i64.const 12884901888
                  i64.ne
                  local.tee 3
                  br_if 2 (;@5;)
                  i32.const 18129
                end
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
                local.get 2
                call $fn_20
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.get 3
                i32.store
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 8546
                local.get 7
                call $fn_23
                i32.const 3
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
            i32.eqz
            local.get 6
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_50
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_20
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.const 1
            local.get 3
            select
            i32.eqz
            br_if 1 (;@3;)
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
        local.get 6
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          local.get 1
          i32.const 0
          call $fn_25
          i32.const 6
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
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_26
          i32.const 7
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
    i64.store offset=12 align=4
    local.get 5
    local.get 3
    i32.store offset=20
    local.get 5
    local.get 4
    i32.store offset=24
    local.get 5
    local.get 7
    i32.store offset=28
    local.get 5
    local.get 10
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 82
  ;; Direct callers in the API: QTS_Dump, QTS_FreeCString
  (func $fn_82 (type 0) (param i32 i32)
    (local i64 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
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
      local.get 1
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 16
          i32.sub
          i64.extend_i32_u
          i64.const -30064771072
          i64.or
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_20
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
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 83
  (func $fn_83 (type 4) (param i32) (result i32)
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
        i32.const 1
        call $fn_187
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
    i32.store
    i32.const 0)
  ;; Function 84
  (func $fn_84 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=4
      local.set 1
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 6
      local.get 5
      i32.load offset=20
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=120
        local.tee 3
        i32.const 65534
        i32.ge_s
        local.set 6
      end
      local.get 6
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
          i32.const 8191
          i32.const 0
          call $fn_55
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
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 112
        i32.add
        local.set 6
        local.get 1
        i32.const 116
        i32.add
        local.set 5
        local.get 3
        i32.const 1
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.const 20
        local.get 5
        local.get 3
        call $fn_85
        i32.const 1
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
        if (result i32)  ;; label = @3
          i32.const -1
        else
          local.get 1
          local.get 1
          i32.load offset=120
          local.tee 3
          i32.const 1
          i32.add
          i32.store offset=120
          local.get 1
          i32.load offset=112
          local.get 3
          i32.const 20
          i32.mul
          i32.add
          local.tee 3
          i32.const 0
          i32.store offset=16
          local.get 3
          i64.const 0
          i64.store offset=8 align=4
          local.get 3
          i64.const 0
          i64.store align=4
          local.get 0
          local.get 2
          call $fn_33
          local.set 0
          local.get 3
          i32.const -1
          i32.store offset=16
          local.get 3
          local.get 0
          i32.store
          local.get 1
          i32.load offset=120
          i32.const 1
          i32.sub
        end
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 6
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 85
  (func $fn_85 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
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
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=4
      local.set 1
      local.get 6
      i32.load offset=8
      local.set 2
      local.get 6
      i32.load offset=12
      local.set 3
      local.get 6
      i32.load offset=16
      local.set 4
      local.get 6
      i32.load offset=20
      local.set 7
      local.get 6
      i32.load offset=24
      local.set 8
      local.get 6
      i32.load offset=28
      local.set 9
      local.get 6
      i32.load offset=32
      local.set 10
      local.get 6
      i32.load offset=36
      local.set 6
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
        i32.load
        local.get 4
        i32.lt_s
        local.set 7
      end
      local.get 10
      local.get 7
      global.get 1
      select
      local.tee 10
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 9
          global.set 0
          local.get 0
          local.set 7
          local.get 4
          local.get 3
          i32.load
          i32.const 3
          i32.mul
          i32.const 2
          i32.div_s
          local.tee 0
          i32.gt_s
          local.set 8
          local.get 2
          local.get 4
          local.get 0
          local.get 8
          select
          local.tee 0
          i32.mul
          local.set 4
          local.get 9
          i32.const 12
          i32.add
          local.set 8
          local.get 1
          i32.load
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 7
          local.get 6
          local.get 4
          local.get 8
          call $fn_196
          i32.const 0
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
          if (result i32)  ;; label = @4
            local.get 3
            local.get 9
            i32.load offset=12
            local.get 2
            i32.div_u
            local.get 0
            i32.add
            i32.store
            local.get 1
            local.get 4
            i32.store
            i32.const 0
          else
            i32.const -1
          end
          local.set 0
          local.get 9
          i32.const 16
          i32.add
          global.set 0
        end
      end
      i32.const 0
      local.get 0
      global.get 1
      i32.eqz
      local.get 10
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
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    local.get 5
    local.get 7
    i32.store offset=20
    local.get 5
    local.get 8
    i32.store offset=24
    local.get 5
    local.get 9
    i32.store offset=28
    local.get 5
    local.get 10
    i32.store offset=32
    local.get 5
    local.get 6
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 86
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_86 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i64)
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
        local.set 2
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 4
      local.get 1
      i64.const -8589934592
      i64.and
      i64.const 8589934592
      i64.eq
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 2
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 11896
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
      local.get 2
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_41
        i32.const 1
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
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
  ;; Function 87
  (func $fn_87 (type 17) (param i32 i64 i32) (result i64)
    (local i32 i32 i32 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i64.load offset=16 align=4
      local.set 6
      local.get 3
      i32.load offset=24
      local.set 4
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 6
        i64.const 12884901888
        i64.eq
        local.set 4
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 4
          select
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=56
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 6
            i64.const -38654705665
            i64.gt_u
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.eqz
          i32.or
          if  ;; label = @4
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
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              local.get 6
              return
            end
            local.get 6
            i64.const -4294967297
            i64.gt_u
            local.tee 4
            br_if 2 (;@2;)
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
          local.get 5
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
            local.set 4
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              return
            end
            local.get 4
            i32.load offset=56
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i64.load
            local.tee 6
            i64.const -38654705664
            i64.lt_u
            br_if 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.wrap_i64
          local.tee 4
          i32.load
          i32.const 1
          i32.add
          local.set 3
          local.get 4
          local.get 3
          i32.store
        end
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 2
        call $fn_106
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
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
  ;; Function 88
  ;; Direct callers in the API: QTS_GetOwnPropertyNames
  (func $fn_88 (type 13) (param i32 i32) (result i64)
    (local i32 i64 i64)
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
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i64.load offset=8 align=4
      local.set 3
      local.get 1
      i32.load offset=4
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
        local.get 2
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        call $fn_761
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
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 89
  (func $fn_89 (type 6) (param i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 5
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
      local.get 1
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 2
          local.get 3
          i32.ne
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
            if  ;; label = @5
              local.get 3
              i32.const 3
              i32.shl
              local.get 1
              i32.add
              i32.load offset=4
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              call $fn_26
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 2 (;@3;)
            end
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 2
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 1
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
    local.get 5
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 90
  (func $fn_90 (type 3) (param i32 i32) (result i32)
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
      local.get 2
      local.get 1
      i32.const 32769
      i32.ge_s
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
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 14396
          i32.const 0
          call $fn_51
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
          i32.const 0
          return
        end
      end
      local.get 2
      local.get 1
      i32.const 2
      i32.shl
      i32.const 8
      i32.add
      global.get 1
      select
      local.set 2
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_40
        i32.const 1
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
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        i32.const 1
        i32.store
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
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 91
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_91 (type 79) (param i32 i32 i64 i32 i32) (result i32)
    (local i32 i32 i32)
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
      i64.load offset=8 align=4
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i64.const -38654705664
        i64.ge_u
        local.tee 6
        if  ;; label = @3
          local.get 2
          i32.wrap_i64
          local.tee 6
          i32.load
          i32.const 1
          i32.add
          local.set 5
          local.get 6
          local.get 5
          i32.store
        end
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $via_QTS_Dump_662
        i32.const 0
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
        block  ;; label = @3
          local.get 6
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 0
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 0
              local.get 4
              i32.add
              local.tee 0
              i32.const 0
              i32.gt_s
              local.set 3
              local.get 0
              i32.const 0
              local.get 3
              select
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            local.get 3
            i32.le_s
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 3
          i32.store
        end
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
    i32.store offset=4
    local.get 5
    local.get 2
    i64.store offset=8 align=4
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 92
  (func $fn_92 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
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
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.ge_u
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 2
            i32.load16_u offset=6
            i32.const 21
            i32.sub
            i32.const 65535
            i32.and
            i32.const 12
            i32.lt_u
            br_if 2 (;@2;)
          end
          i32.const 0
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 4118
          i32.const 0
          call $fn_23
          i32.const 0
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
    local.get 2
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store
    i32.const 0)
  ;; Function 93
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_93 (type 39) (param i32 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=12 align=4
      local.set 2
      local.get 4
      i32.load offset=20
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
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 2
          i64.const 2147483647
          i64.le_u
          global.get 1
          select
          local.tee 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 2
            i32.wrap_i64
            i32.const -2147483648
            i32.or
            global.get 1
            select
            local.set 5
            global.get 1
            i32.eqz
            local.get 7
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 5
              call $fn_76
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.le_s
              local.tee 6
              br_if 2 (;@3;)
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
              call $fn_81
              i32.const 1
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
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 3 (;@2;)
              i32.const -1
              local.set 5
              br 3 (;@2;)
            end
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
            call $via_QTS_Dump_390
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.eqz
            local.tee 5
            if  ;; label = @5
              i32.const -1
              local.set 5
              br 2 (;@3;)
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
            local.get 1
            local.get 6
            call $fn_76
            i32.const 3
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
            local.get 8
            local.get 5
            i32.const 0
            i32.le_s
            global.get 1
            select
            select
            i32.eqz
            if  ;; label = @5
              i64.const 12884901888
              local.set 2
              br 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 6
              local.get 1
              i32.const 0
              call $fn_25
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
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 1 (;@4;)
              i32.const -1
              local.set 5
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            call $fn_26
            i32.const 5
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
        local.get 2
        i64.const 12884901888
        global.get 1
        select
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 2
        i64.store
        local.get 5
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
    i64.store offset=12 align=4
    local.get 4
    local.get 3
    i32.store offset=20
    local.get 4
    local.get 5
    i32.store offset=24
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 8
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 94
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_94 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=6
      local.tee 4
      i32.const 20
      i32.gt_u
      if  ;; label = @2
        local.get 4
        i32.const 33
        i32.ge_u
        br_if 1 (;@1;)
        i32.const 1
        local.set 1
        block  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 2
          i32.load offset=12
          i32.load offset=32
          local.tee 3
          i32.load8_u offset=8
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=16
          local.tee 5
          local.get 3
          i32.load
          local.tee 3
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          local.get 2
          i32.load offset=24
          br_if 0 (;@3;)
          i32.const 1
          local.set 1
          local.get 3
          i64.extend_i32_s
          local.tee 6
          local.get 5
          i64.extend_i32_u
          local.tee 7
          local.get 2
          i64.load32_u offset=20
          i64.add
          i64.lt_s
          br_if 0 (;@3;)
          local.get 0
          i64.load32_u offset=40
          i32.const 1
          local.get 4
          i32.const 25639
          i32.add
          i32.load8_u
          i32.shl
          i64.extend_i32_s
          i64.mul
          local.get 7
          i64.add
          local.get 6
          i64.gt_s
          local.set 1
        end
        local.get 1
        return
      end
      i32.const 19186
      i32.const 18527
      i32.const 56334
      i32.const 18657
      call $host_b
      unreachable
    end
    i32.const 19223
    i32.const 18527
    i32.const 56335
    i32.const 18657
    call $host_b
    unreachable)
  ;; Function 95
  (func $fn_95 (type 6) (param i32 i32 i32)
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
      if (result i32)  ;; label = @2
        local.get 4
      else
        local.get 0
        i32.load8_u
        i32.const 32
        i32.and
        i32.eqz
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      i32.const 0
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      select
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 0
        call $fn_584
        drop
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
  ;; Function 96
  (func $fn_96 (type 6) (param i32 i32 i32)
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
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 2
              i32.const 3
              i32.le_s
              global.get 1
              select
              local.tee 4
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 4
                local.get 1
                i32.const 85
                i32.sub
                global.get 1
                select
                local.set 4
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  block  ;; label = @16
                                    local.get 4
                                    br_table 0 (;@16;) 2 (;@14;) 3 (;@13;) 4 (;@12;) 5 (;@11;) 6 (;@10;) 7 (;@9;) 8 (;@8;) 9 (;@7;) 11 (;@5;)
                                  end
                                  local.get 2
                                  i32.const 61
                                  i32.sub
                                  i32.const 255
                                  i32.and
                                  local.set 1
                                end
                                global.get 1
                                i32.eqz
                                local.get 3
                                i32.eqz
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 1
                                  call $fn_22
                                  i32.const 0
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  return
                                end
                              end
                              local.get 1
                              local.get 2
                              i32.const 57
                              i32.sub
                              i32.const 255
                              i32.and
                              global.get 1
                              select
                              local.set 1
                              global.get 1
                              i32.eqz
                              local.get 3
                              i32.const 1
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 1
                                call $fn_22
                                i32.const 1
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                return
                              end
                            end
                            local.get 1
                            local.get 2
                            i32.const 53
                            i32.sub
                            i32.const 255
                            i32.and
                            global.get 1
                            select
                            local.set 1
                            global.get 1
                            i32.eqz
                            local.get 3
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 1
                              call $fn_22
                              i32.const 2
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              return
                            end
                          end
                          local.get 1
                          local.get 2
                          i32.const 49
                          i32.sub
                          i32.const 255
                          i32.and
                          global.get 1
                          select
                          local.set 1
                          global.get 1
                          i32.eqz
                          local.get 3
                          i32.const 3
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            call $fn_22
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
                        local.get 1
                        local.get 2
                        i32.const 45
                        i32.sub
                        i32.const 255
                        i32.and
                        global.get 1
                        select
                        local.set 1
                        global.get 1
                        i32.eqz
                        local.get 3
                        i32.const 4
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          call $fn_22
                          i32.const 4
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          return
                        end
                      end
                      local.get 1
                      local.get 2
                      i32.const 41
                      i32.sub
                      i32.const 255
                      i32.and
                      global.get 1
                      select
                      local.set 1
                      global.get 1
                      i32.eqz
                      local.get 3
                      i32.const 5
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_22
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
                    local.get 1
                    local.get 2
                    i32.const 37
                    i32.sub
                    i32.const 255
                    i32.and
                    global.get 1
                    select
                    local.set 1
                    global.get 1
                    i32.eqz
                    local.get 3
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      call $fn_22
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      return
                    end
                  end
                  local.get 1
                  local.get 2
                  i32.const 33
                  i32.sub
                  i32.const 255
                  i32.and
                  global.get 1
                  select
                  local.set 1
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_22
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    return
                  end
                end
                local.get 1
                local.get 2
                i32.const 29
                i32.sub
                i32.const 255
                i32.and
                global.get 1
                select
                local.set 1
                global.get 1
                i32.eqz
                local.get 3
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_22
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  return
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 255
                i32.gt_u
                br_if 2 (;@4;)
                local.get 1
                i32.const 85
                i32.sub
                local.set 4
              end
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      br_table 0 (;@9;) 2 (;@7;) 3 (;@6;) 5 (;@4;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 192
                    call $fn_22
                    i32.const 9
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
                local.get 3
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 193
                  call $fn_22
                  i32.const 10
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
              local.get 3
              i32.const 11
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 194
                call $fn_22
                i32.const 11
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 1
            i32.const 34
            i32.eq
            i32.and
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.const 255
          i32.and
          global.get 1
          select
          local.set 1
          global.get 1
          i32.eqz
          local.get 3
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_22
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 1
          local.get 2
          i32.const 65535
          i32.and
          global.get 1
          select
          local.set 1
          global.get 1
          i32.eqz
          local.get 3
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $via_QTS_bjson_encode_27
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            return
          end
        end
        local.get 1
        local.get 2
        i32.const 20
        i32.sub
        i32.const 255
        i32.and
        global.get 1
        select
        local.set 1
        global.get 1
        i32.eqz
        local.get 3
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_22
          i32.const 14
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
      global.get 1
      i32.eqz
      local.get 3
      i32.const 15
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_22
        i32.const 15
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
    i32.store)
  ;; Function 97
  (func $fn_97 (type 1) (param i32 i32 i32) (result i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 5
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
      block (result i32)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=4
          local.tee 5
          i32.sub
          local.get 2
          i32.lt_u
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 4
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_204
                i32.const 0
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
                i32.const -1
                local.get 3
                br_if 4 (;@2;)
                drop
                local.get 0
                i32.load offset=4
                local.set 5
                br 2 (;@4;)
              end
            end
            global.get 1
            local.get 2
            i32.or
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 5
              local.get 0
              i32.load
              i32.add
              local.get 1
              local.get 2
              memory.copy
            end
            local.get 0
            i32.load offset=4
            local.set 5
          end
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          local.get 0
          local.get 2
          local.get 5
          i32.add
          i32.store offset=4
          i32.const 0
        end
      end
      local.set 5
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 5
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
    i32.const 0)
  ;; Function 98
  (func $fn_98 (type 40) (param i32 i32 i32 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=4
      local.set 3
      local.get 5
      i32.load offset=8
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
      global.get 1
      if (result i32)  ;; label = @2
        local.get 4
      else
        global.get 0
        i32.const 256
        i32.sub
        local.tee 5
        global.set 0
        local.get 4
        i32.const 73728
        i32.and
        local.get 2
        local.get 3
        i32.le_s
        i32.or
        i32.eqz
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 4
          local.get 2
          local.get 3
          i32.sub
          local.tee 3
          i32.const 256
          i32.lt_u
          local.set 1
          local.get 5
          local.get 4
          local.get 3
          i32.const 256
          local.get 1
          select
          call $fn_522
          local.get 1
          i32.eqz
          local.set 1
        end
        local.get 1
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          loop  ;; label = @4
            global.get 1
            i32.eqz
            local.get 6
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              i32.const 256
              call $fn_95
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 256
              i32.sub
              local.tee 3
              i32.const 255
              i32.gt_u
              br_if 1 (;@4;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 3
          call $fn_95
          i32.const 1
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
        local.get 5
        i32.const 256
        i32.add
        global.set 0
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
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 3
    i32.store offset=4
    local.get 1
    local.get 5
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 99
  (func $fn_99 (type 0) (param i32 i32)
    (local i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 4
      local.get 2
      i32.load offset=12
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
        local.get 0
        i32.load offset=52
        local.tee 2
        i32.load offset=284
        local.get 1
        i32.ne
        local.set 4
      end
      local.get 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 4
        local.get 2
        i32.const 256
        i32.add
        global.get 1
        select
        local.set 4
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 4
          i32.const 196
          call $fn_22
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
          local.get 1
          local.get 0
          i32.load offset=40
          i32.sub
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 4
          local.get 0
          call $via_QTS_bjson_encode_32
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
          local.get 2
          local.get 1
          i32.store offset=284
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
    local.get 4
    i32.store offset=8
    local.get 3
    local.get 2
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)

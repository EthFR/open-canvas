  ;; Function 19
  ;; Direct callers in the API: QTS_Dump, QTS_Eval, QTS_ExecutePendingJob, QTS_FreeValuePointer, QTS_GetLength, QTS_GetOwnPropertyNames, QTS_GetSymbolDescriptionOrKey, QTS_IsGlobalSymbol ...
  (func $fn_19 (type 10) (param i32 i64)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -38654705664
      i64.lt_u
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 1
      call $fn_463
    end)
  ;; Function 20
  (func $fn_20 (type 0) (param i32 i32)
    local.get 0
    local.get 0
    i32.load offset=260
    i32.store offset=280
    local.get 0
    i32.const 256
    i32.add
    local.get 1
    call $fn_21)
  ;; Function 21
  ;; Direct callers in the API: QTS_bjson_encode
  (func $fn_21 (type 0) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load offset=8
    i32.eq
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 2
      global.set 0
      local.get 2
      local.get 1
      i32.store8 offset=15
      local.get 0
      local.get 2
      i32.const 15
      i32.add
      i32.const 1
      call $fn_96
      drop
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      return
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 0
    i32.load
    local.get 2
    i32.add
    local.get 1
    i32.store8)
  ;; Function 22
  (func $fn_22 (type 6) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 4
    call $fn_351)
  ;; Function 23
  (func $fn_23 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=16
        i32.load offset=128
        local.get 2
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.const 4474
          i32.const 0
          call $via_QTS_Dump_27
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.const 8
        i32.add
        local.tee 4
        call $via_QTS_Dump_269
        local.get 0
        local.get 0
        i32.load offset=44
        local.tee 1
        i32.store offset=36
        local.get 2
        local.get 1
        i32.store offset=12
        local.get 0
        i32.const 0
        i32.store offset=32
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=12
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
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
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                local.get 1
                                                                                i32.load8_u
                                                                                local.tee 3
                                                                                br_table 0 (;@38;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 4 (;@34;) 3 (;@35;) 4 (;@34;) 4 (;@34;) 2 (;@36;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 4 (;@34;) 20 (;@18;) 26 (;@12;) 8 (;@30;) 7 (;@31;) 14 (;@24;) 21 (;@17;) 26 (;@12;) 25 (;@13;) 25 (;@13;) 13 (;@25;) 15 (;@23;) 25 (;@13;) 16 (;@22;) 9 (;@29;) 5 (;@33;) 10 (;@28;) 12 (;@26;) 12 (;@26;) 12 (;@26;) 12 (;@26;) 12 (;@26;) 12 (;@26;) 12 (;@26;) 12 (;@26;) 12 (;@26;) 25 (;@13;) 25 (;@13;) 17 (;@21;) 19 (;@19;) 18 (;@20;) 24 (;@14;) 25 (;@13;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 25 (;@13;) 6 (;@32;) 25 (;@13;) 22 (;@16;) 7 (;@31;) 1 (;@37;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 7 (;@31;) 25 (;@13;) 23 (;@15;) 25 (;@13;)
                                                                              end
                                                                              local.get 0
                                                                              i32.load offset=48
                                                                              local.get 1
                                                                              i32.gt_u
                                                                              if  ;; label = @38
                                                                                i32.const 0
                                                                                local.set 5
                                                                                br 29 (;@9;)
                                                                              end
                                                                              local.get 4
                                                                              i32.const -86
                                                                              i32.store
                                                                              br 30 (;@7;)
                                                                            end
                                                                            local.get 0
                                                                            local.get 1
                                                                            i32.const 1
                                                                            i32.add
                                                                            call $fn_465
                                                                            br_if 30 (;@6;)
                                                                            local.get 2
                                                                            local.get 0
                                                                            i32.load offset=44
                                                                            i32.store offset=12
                                                                            br 29 (;@7;)
                                                                          end
                                                                          local.get 1
                                                                          i32.const 1
                                                                          i32.add
                                                                          local.get 1
                                                                          local.get 1
                                                                          i32.load8_u offset=1
                                                                          i32.const 10
                                                                          i32.eq
                                                                          select
                                                                          local.set 1
                                                                        end
                                                                        local.get 2
                                                                        local.get 1
                                                                        i32.const 1
                                                                        i32.add
                                                                        i32.store offset=12
                                                                        br 29 (;@5;)
                                                                      end
                                                                      local.get 2
                                                                      local.get 1
                                                                      i32.const 1
                                                                      i32.add
                                                                      i32.store offset=12
                                                                      br 29 (;@4;)
                                                                    end
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        local.get 1
                                                                        i32.load8_u offset=1
                                                                        local.tee 3
                                                                        i32.const 42
                                                                        i32.ne
                                                                        if  ;; label = @35
                                                                          local.get 3
                                                                          i32.const 47
                                                                          i32.eq
                                                                          br_if 1 (;@34;)
                                                                          local.get 3
                                                                          i32.const 61
                                                                          i32.ne
                                                                          br_if 2 (;@33;)
                                                                          local.get 2
                                                                          local.get 1
                                                                          i32.const 2
                                                                          i32.add
                                                                          i32.store offset=12
                                                                          local.get 4
                                                                          i32.const -122
                                                                          i32.store
                                                                          br 28 (;@7;)
                                                                        end
                                                                        local.get 1
                                                                        i32.const 2
                                                                        i32.add
                                                                        local.set 1
                                                                        loop  ;; label = @35
                                                                          local.get 2
                                                                          local.get 1
                                                                          i32.store offset=12
                                                                          block  ;; label = @36
                                                                            loop  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    local.get 1
                                                                                    i32.load8_u
                                                                                    local.tee 3
                                                                                    i32.const 10
                                                                                    i32.sub
                                                                                    br_table 1 (;@39;) 2 (;@38;) 2 (;@38;) 1 (;@39;) 0 (;@40;)
                                                                                  end
                                                                                  local.get 3
                                                                                  i32.const 42
                                                                                  i32.ne
                                                                                  if  ;; label = @40
                                                                                    local.get 3
                                                                                    br_if 2 (;@38;)
                                                                                    local.get 1
                                                                                    local.get 0
                                                                                    i32.load offset=48
                                                                                    i32.lt_u
                                                                                    br_if 4 (;@36;)
                                                                                    local.get 0
                                                                                    i32.const 5965
                                                                                    i32.const 0
                                                                                    call $via_QTS_Dump_27
                                                                                    br 34 (;@6;)
                                                                                  end
                                                                                  local.get 1
                                                                                  i32.load8_u offset=1
                                                                                  i32.const 47
                                                                                  i32.ne
                                                                                  br_if 3 (;@36;)
                                                                                  local.get 2
                                                                                  local.get 1
                                                                                  i32.const 2
                                                                                  i32.add
                                                                                  i32.store offset=12
                                                                                  br 35 (;@4;)
                                                                                end
                                                                                local.get 0
                                                                                i32.const 1
                                                                                i32.store offset=32
                                                                                local.get 1
                                                                                i32.const 1
                                                                                i32.add
                                                                                local.set 1
                                                                                br 3 (;@35;)
                                                                              end
                                                                              local.get 3
                                                                              i32.extend8_s
                                                                              i32.const 0
                                                                              i32.ge_s
                                                                              br_if 1 (;@36;)
                                                                              local.get 1
                                                                              i32.const 6
                                                                              local.get 2
                                                                              i32.const 12
                                                                              i32.add
                                                                              call $fn_77
                                                                              local.tee 3
                                                                              i32.const -2
                                                                              i32.and
                                                                              i32.const 8232
                                                                              i32.eq
                                                                              if  ;; label = @38
                                                                                local.get 0
                                                                                i32.const 1
                                                                                i32.store offset=32
                                                                                local.get 2
                                                                                i32.load offset=12
                                                                                local.set 1
                                                                                br 1 (;@37;)
                                                                              end
                                                                              local.get 2
                                                                              i32.load offset=12
                                                                              local.set 1
                                                                              local.get 3
                                                                              i32.const -1
                                                                              i32.ne
                                                                              br_if 0 (;@37;)
                                                                            end
                                                                            local.get 1
                                                                            i32.const 1
                                                                            i32.add
                                                                            local.set 1
                                                                            br 1 (;@35;)
                                                                          end
                                                                          local.get 1
                                                                          i32.const 1
                                                                          i32.add
                                                                          local.set 1
                                                                          br 0 (;@35;)
                                                                        end
                                                                        unreachable
                                                                      end
                                                                      local.get 1
                                                                      i32.const 2
                                                                      i32.add
                                                                      local.set 1
                                                                      i32.const 0
                                                                      br 23 (;@10;)
                                                                    end
                                                                    local.get 2
                                                                    local.get 1
                                                                    i32.const 1
                                                                    i32.add
                                                                    i32.store offset=12
                                                                    local.get 4
                                                                    i32.const 47
                                                                    i32.store
                                                                    br 25 (;@7;)
                                                                  end
                                                                  i32.const 92
                                                                  local.set 5
                                                                  local.get 1
                                                                  i32.load8_u offset=1
                                                                  i32.const 117
                                                                  i32.ne
                                                                  br_if 22 (;@9;)
                                                                  local.get 2
                                                                  local.get 1
                                                                  i32.const 1
                                                                  i32.add
                                                                  i32.store offset=4
                                                                  local.get 2
                                                                  i32.const 4
                                                                  i32.add
                                                                  i32.const 1
                                                                  call $via_QTS_Eval_232
                                                                  local.tee 3
                                                                  i32.const 0
                                                                  i32.lt_s
                                                                  br_if 22 (;@9;)
                                                                  local.get 3
                                                                  call $via_QTS_Eval_307
                                                                  i32.eqz
                                                                  br_if 22 (;@9;)
                                                                  local.get 2
                                                                  local.get 2
                                                                  i32.load offset=4
                                                                  i32.store offset=12
                                                                  local.get 2
                                                                  i32.const 1
                                                                  i32.store offset=8
                                                                  br 23 (;@8;)
                                                                end
                                                                local.get 2
                                                                i32.const 0
                                                                i32.store offset=8
                                                                local.get 2
                                                                local.get 1
                                                                i32.const 1
                                                                i32.add
                                                                i32.store offset=12
                                                                br 22 (;@8;)
                                                              end
                                                              local.get 2
                                                              local.get 1
                                                              i32.const 1
                                                              i32.add
                                                              local.tee 6
                                                              i32.store offset=12
                                                              local.get 2
                                                              local.get 1
                                                              i32.const 2
                                                              i32.add
                                                              i32.store offset=4
                                                              i32.const 92
                                                              local.set 3
                                                              block  ;; label = @30
                                                                local.get 1
                                                                i32.load8_s offset=1
                                                                local.tee 5
                                                                i32.const 92
                                                                i32.eq
                                                                if  ;; label = @31
                                                                  local.get 1
                                                                  i32.load8_u offset=2
                                                                  i32.const 117
                                                                  i32.ne
                                                                  br_if 1 (;@30;)
                                                                  local.get 2
                                                                  i32.const 4
                                                                  i32.add
                                                                  i32.const 1
                                                                  call $via_QTS_Eval_232
                                                                  local.set 3
                                                                  br 1 (;@30;)
                                                                end
                                                                local.get 5
                                                                local.tee 3
                                                                i32.const 0
                                                                i32.ge_s
                                                                br_if 0 (;@30;)
                                                                local.get 6
                                                                i32.const 6
                                                                local.get 2
                                                                i32.const 4
                                                                i32.add
                                                                call $fn_77
                                                                local.set 3
                                                              end
                                                              local.get 3
                                                              call $via_QTS_Eval_307
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                local.get 0
                                                                i32.const 15201
                                                                i32.const 0
                                                                call $via_QTS_Dump_27
                                                                br 24 (;@6;)
                                                              end
                                                              local.get 2
                                                              local.get 2
                                                              i32.load offset=4
                                                              i32.store offset=12
                                                              local.get 0
                                                              local.get 2
                                                              i32.const 12
                                                              i32.add
                                                              local.get 2
                                                              i32.const 8
                                                              i32.add
                                                              local.get 3
                                                              i32.const 1
                                                              call $fn_613
                                                              local.tee 3
                                                              i32.eqz
                                                              br_if 23 (;@6;)
                                                              local.get 0
                                                              i32.const -87
                                                              i32.store offset=8
                                                              local.get 0
                                                              local.get 3
                                                              i32.store offset=16
                                                              br 22 (;@7;)
                                                            end
                                                            i32.const 46
                                                            local.set 5
                                                            local.get 1
                                                            i32.load8_u offset=1
                                                            local.tee 3
                                                            i32.const 46
                                                            i32.ne
                                                            br_if 1 (;@27;)
                                                            local.get 1
                                                            i32.load8_u offset=2
                                                            i32.const 46
                                                            i32.ne
                                                            br_if 19 (;@9;)
                                                            local.get 2
                                                            local.get 1
                                                            i32.const 3
                                                            i32.add
                                                            i32.store offset=12
                                                            local.get 4
                                                            i32.const -91
                                                            i32.store
                                                            br 21 (;@7;)
                                                          end
                                                          local.get 1
                                                          i32.load8_u offset=1
                                                          i32.const 58
                                                          i32.sub
                                                          i32.const 255
                                                          i32.and
                                                          i32.const 246
                                                          i32.lt_u
                                                          br_if 1 (;@26;)
                                                          local.get 0
                                                          i32.load offset=52
                                                          i32.load8_u offset=106
                                                          i32.const 1
                                                          i32.and
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                          local.get 0
                                                          i32.const 16103
                                                          i32.const 0
                                                          call $via_QTS_Dump_27
                                                          br 21 (;@6;)
                                                        end
                                                        local.get 3
                                                        i32.const 48
                                                        i32.sub
                                                        i32.const 255
                                                        i32.and
                                                        i32.const 10
                                                        i32.ge_u
                                                        br_if 17 (;@9;)
                                                      end
                                                      block  ;; label = @26
                                                        local.get 0
                                                        i32.load
                                                        local.get 1
                                                        local.get 2
                                                        i32.const 12
                                                        i32.add
                                                        i32.const 0
                                                        i32.const 116
                                                        call $fn_327
                                                        local.tee 7
                                                        i64.const -4294967296
                                                        i64.and
                                                        local.tee 8
                                                        i64.const -42949672960
                                                        i64.ne
                                                        if  ;; label = @27
                                                          local.get 8
                                                          i64.const 25769803776
                                                          i64.eq
                                                          br_if 21 (;@6;)
                                                          local.get 2
                                                          i32.load offset=12
                                                          i32.const 6
                                                          local.get 2
                                                          i32.const 8
                                                          i32.add
                                                          call $fn_77
                                                          call $via_QTS_Eval_378
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                        end
                                                        local.get 0
                                                        i32.load
                                                        local.get 7
                                                        call $fn_19
                                                        local.get 0
                                                        i32.const 12449
                                                        i32.const 0
                                                        call $via_QTS_Dump_27
                                                        br 20 (;@6;)
                                                      end
                                                      local.get 0
                                                      local.get 7
                                                      i64.store offset=16
                                                      local.get 0
                                                      i32.const -128
                                                      i32.store offset=8
                                                      br 18 (;@7;)
                                                    end
                                                    i32.const 42
                                                    local.set 5
                                                    local.get 1
                                                    i32.load8_u offset=1
                                                    local.tee 3
                                                    i32.const 42
                                                    i32.ne
                                                    if  ;; label = @25
                                                      local.get 3
                                                      i32.const 61
                                                      i32.ne
                                                      br_if 16 (;@9;)
                                                      local.get 2
                                                      local.get 1
                                                      i32.const 2
                                                      i32.add
                                                      i32.store offset=12
                                                      local.get 4
                                                      i32.const -123
                                                      i32.store
                                                      br 18 (;@7;)
                                                    end
                                                    local.get 1
                                                    i32.load8_u offset=2
                                                    i32.const 61
                                                    i32.eq
                                                    if  ;; label = @25
                                                      local.get 2
                                                      local.get 1
                                                      i32.const 3
                                                      i32.add
                                                      i32.store offset=12
                                                      local.get 4
                                                      i32.const -112
                                                      i32.store
                                                      br 18 (;@7;)
                                                    end
                                                    local.get 2
                                                    local.get 1
                                                    i32.const 2
                                                    i32.add
                                                    i32.store offset=12
                                                    local.get 4
                                                    i32.const -93
                                                    i32.store
                                                    br 17 (;@7;)
                                                  end
                                                  local.get 1
                                                  i32.load8_u offset=1
                                                  i32.const 61
                                                  i32.ne
                                                  if  ;; label = @24
                                                    i32.const 37
                                                    local.set 5
                                                    br 15 (;@9;)
                                                  end
                                                  local.get 2
                                                  local.get 1
                                                  i32.const 2
                                                  i32.add
                                                  i32.store offset=12
                                                  local.get 4
                                                  i32.const -121
                                                  i32.store
                                                  br 16 (;@7;)
                                                end
                                                i32.const 43
                                                local.set 5
                                                local.get 1
                                                i32.load8_u offset=1
                                                local.tee 3
                                                i32.const 43
                                                i32.ne
                                                if  ;; label = @23
                                                  local.get 3
                                                  i32.const 61
                                                  i32.ne
                                                  br_if 14 (;@9;)
                                                  local.get 2
                                                  local.get 1
                                                  i32.const 2
                                                  i32.add
                                                  i32.store offset=12
                                                  local.get 4
                                                  i32.const -120
                                                  i32.store
                                                  br 16 (;@7;)
                                                end
                                                local.get 2
                                                local.get 1
                                                i32.const 2
                                                i32.add
                                                i32.store offset=12
                                                local.get 4
                                                i32.const -107
                                                i32.store
                                                br 15 (;@7;)
                                              end
                                              i32.const 45
                                              local.set 5
                                              local.get 1
                                              i32.load8_u offset=1
                                              local.tee 3
                                              i32.const 45
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 3
                                                i32.const 61
                                                i32.ne
                                                br_if 13 (;@9;)
                                                local.get 2
                                                local.get 1
                                                i32.const 2
                                                i32.add
                                                i32.store offset=12
                                                local.get 4
                                                i32.const -119
                                                i32.store
                                                br 15 (;@7;)
                                              end
                                              block  ;; label = @22
                                                local.get 0
                                                i32.load offset=60
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 1
                                                i32.load8_u offset=2
                                                i32.const 62
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 0
                                                i32.load offset=32
                                                br_if 11 (;@11;)
                                                local.get 0
                                                i32.load offset=36
                                                local.get 0
                                                i32.load offset=40
                                                i32.eq
                                                br_if 11 (;@11;)
                                              end
                                              local.get 2
                                              local.get 1
                                              i32.const 2
                                              i32.add
                                              i32.store offset=12
                                              local.get 4
                                              i32.const -108
                                              i32.store
                                              br 14 (;@7;)
                                            end
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 1
                                                  i32.load8_u offset=1
                                                  local.tee 3
                                                  i32.const 60
                                                  i32.sub
                                                  br_table 1 (;@22;) 0 (;@23;) 2 (;@21;)
                                                end
                                                local.get 2
                                                local.get 1
                                                i32.const 2
                                                i32.add
                                                i32.store offset=12
                                                local.get 4
                                                i32.const -102
                                                i32.store
                                                br 15 (;@7;)
                                              end
                                              local.get 1
                                              i32.load8_u offset=2
                                              i32.const 61
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 2
                                                local.get 1
                                                i32.const 3
                                                i32.add
                                                i32.store offset=12
                                                local.get 4
                                                i32.const -118
                                                i32.store
                                                br 15 (;@7;)
                                              end
                                              local.get 2
                                              local.get 1
                                              i32.const 2
                                              i32.add
                                              i32.store offset=12
                                              local.get 4
                                              i32.const -106
                                              i32.store
                                              br 14 (;@7;)
                                            end
                                            i32.const 60
                                            local.set 5
                                            local.get 3
                                            i32.const 33
                                            i32.ne
                                            br_if 11 (;@9;)
                                            local.get 0
                                            i32.load offset=60
                                            i32.eqz
                                            br_if 11 (;@9;)
                                            local.get 1
                                            i32.load8_u offset=2
                                            i32.const 45
                                            i32.ne
                                            br_if 11 (;@9;)
                                            local.get 1
                                            i32.load8_u offset=3
                                            i32.const 45
                                            i32.eq
                                            br_if 9 (;@11;)
                                            br 11 (;@9;)
                                          end
                                          i32.const 62
                                          local.set 5
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 1
                                              i32.load8_u offset=1
                                              i32.const 61
                                              i32.sub
                                              br_table 0 (;@21;) 1 (;@20;) 12 (;@9;)
                                            end
                                            local.get 2
                                            local.get 1
                                            i32.const 2
                                            i32.add
                                            i32.store offset=12
                                            local.get 4
                                            i32.const -100
                                            i32.store
                                            br 13 (;@7;)
                                          end
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 1
                                                i32.load8_u offset=2
                                                i32.const 61
                                                i32.sub
                                                br_table 1 (;@21;) 0 (;@22;) 2 (;@20;)
                                              end
                                              local.get 1
                                              i32.load8_u offset=3
                                              i32.const 61
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 2
                                                local.get 1
                                                i32.const 4
                                                i32.add
                                                i32.store offset=12
                                                local.get 4
                                                i32.const -116
                                                i32.store
                                                br 15 (;@7;)
                                              end
                                              local.get 2
                                              local.get 1
                                              i32.const 3
                                              i32.add
                                              i32.store offset=12
                                              local.get 4
                                              i32.const -104
                                              i32.store
                                              br 14 (;@7;)
                                            end
                                            local.get 2
                                            local.get 1
                                            i32.const 3
                                            i32.add
                                            i32.store offset=12
                                            local.get 4
                                            i32.const -117
                                            i32.store
                                            br 13 (;@7;)
                                          end
                                          local.get 2
                                          local.get 1
                                          i32.const 2
                                          i32.add
                                          i32.store offset=12
                                          local.get 4
                                          i32.const -105
                                          i32.store
                                          br 12 (;@7;)
                                        end
                                        i32.const 61
                                        local.set 5
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 1
                                            i32.load8_u offset=1
                                            i32.const 61
                                            i32.sub
                                            br_table 0 (;@20;) 1 (;@19;) 11 (;@9;)
                                          end
                                          local.get 1
                                          i32.load8_u offset=2
                                          i32.const 61
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 2
                                            local.get 1
                                            i32.const 3
                                            i32.add
                                            i32.store offset=12
                                            local.get 4
                                            i32.const -98
                                            i32.store
                                            br 13 (;@7;)
                                          end
                                          local.get 2
                                          local.get 1
                                          i32.const 2
                                          i32.add
                                          i32.store offset=12
                                          local.get 4
                                          i32.const -99
                                          i32.store
                                          br 12 (;@7;)
                                        end
                                        local.get 2
                                        local.get 1
                                        i32.const 2
                                        i32.add
                                        i32.store offset=12
                                        local.get 4
                                        i32.const -92
                                        i32.store
                                        br 11 (;@7;)
                                      end
                                      local.get 1
                                      i32.load8_u offset=1
                                      i32.const 61
                                      i32.ne
                                      if  ;; label = @18
                                        i32.const 33
                                        local.set 5
                                        br 9 (;@9;)
                                      end
                                      local.get 1
                                      i32.load8_u offset=2
                                      i32.const 61
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 1
                                        i32.const 3
                                        i32.add
                                        i32.store offset=12
                                        local.get 4
                                        i32.const -96
                                        i32.store
                                        br 11 (;@7;)
                                      end
                                      local.get 2
                                      local.get 1
                                      i32.const 2
                                      i32.add
                                      i32.store offset=12
                                      local.get 4
                                      i32.const -97
                                      i32.store
                                      br 10 (;@7;)
                                    end
                                    i32.const 38
                                    local.set 5
                                    local.get 1
                                    i32.load8_u offset=1
                                    local.tee 3
                                    i32.const 38
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 61
                                      i32.ne
                                      br_if 8 (;@9;)
                                      local.get 2
                                      local.get 1
                                      i32.const 2
                                      i32.add
                                      i32.store offset=12
                                      local.get 4
                                      i32.const -115
                                      i32.store
                                      br 10 (;@7;)
                                    end
                                    local.get 1
                                    i32.load8_u offset=2
                                    i32.const 61
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 1
                                      i32.const 3
                                      i32.add
                                      i32.store offset=12
                                      local.get 4
                                      i32.const -111
                                      i32.store
                                      br 10 (;@7;)
                                    end
                                    local.get 2
                                    local.get 1
                                    i32.const 2
                                    i32.add
                                    i32.store offset=12
                                    local.get 4
                                    i32.const -95
                                    i32.store
                                    br 9 (;@7;)
                                  end
                                  local.get 1
                                  i32.load8_u offset=1
                                  i32.const 61
                                  i32.ne
                                  if  ;; label = @16
                                    i32.const 94
                                    local.set 5
                                    br 7 (;@9;)
                                  end
                                  local.get 2
                                  local.get 1
                                  i32.const 2
                                  i32.add
                                  i32.store offset=12
                                  local.get 4
                                  i32.const -114
                                  i32.store
                                  br 8 (;@7;)
                                end
                                i32.const 124
                                local.set 5
                                local.get 1
                                i32.load8_u offset=1
                                local.tee 3
                                i32.const 124
                                i32.ne
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 61
                                  i32.ne
                                  br_if 6 (;@9;)
                                  local.get 2
                                  local.get 1
                                  i32.const 2
                                  i32.add
                                  i32.store offset=12
                                  local.get 4
                                  i32.const -113
                                  i32.store
                                  br 8 (;@7;)
                                end
                                local.get 1
                                i32.load8_u offset=2
                                i32.const 61
                                i32.eq
                                if  ;; label = @15
                                  local.get 2
                                  local.get 1
                                  i32.const 3
                                  i32.add
                                  i32.store offset=12
                                  local.get 4
                                  i32.const -110
                                  i32.store
                                  br 8 (;@7;)
                                end
                                local.get 2
                                local.get 1
                                i32.const 2
                                i32.add
                                i32.store offset=12
                                local.get 4
                                i32.const -94
                                i32.store
                                br 7 (;@7;)
                              end
                              i32.const 63
                              local.set 5
                              local.get 1
                              i32.load8_u offset=1
                              local.tee 3
                              i32.const 46
                              i32.ne
                              if  ;; label = @14
                                local.get 3
                                i32.const 63
                                i32.ne
                                br_if 5 (;@9;)
                                local.get 1
                                i32.load8_u offset=2
                                i32.const 61
                                i32.eq
                                if  ;; label = @15
                                  local.get 2
                                  local.get 1
                                  i32.const 3
                                  i32.add
                                  i32.store offset=12
                                  local.get 4
                                  i32.const -109
                                  i32.store
                                  br 8 (;@7;)
                                end
                                local.get 2
                                local.get 1
                                i32.const 2
                                i32.add
                                i32.store offset=12
                                local.get 4
                                i32.const -90
                                i32.store
                                br 7 (;@7;)
                              end
                              local.get 1
                              i32.load8_u offset=2
                              i32.const 48
                              i32.sub
                              i32.const 255
                              i32.and
                              i32.const 10
                              i32.lt_u
                              br_if 4 (;@9;)
                              local.get 2
                              local.get 1
                              i32.const 2
                              i32.add
                              i32.store offset=12
                              local.get 4
                              i32.const -89
                              i32.store
                              br 6 (;@7;)
                            end
                            local.get 3
                            i32.extend8_s
                            local.tee 5
                            i32.const 0
                            i32.ge_s
                            br_if 3 (;@9;)
                            local.get 1
                            i32.const 6
                            local.get 2
                            i32.const 12
                            i32.add
                            call $fn_77
                            local.tee 3
                            i32.const -2
                            i32.and
                            i32.const 8232
                            i32.eq
                            br_if 7 (;@5;)
                            local.get 3
                            call $fn_214
                            br_if 8 (;@4;)
                            local.get 3
                            call $via_QTS_Eval_307
                            if  ;; label = @13
                              local.get 2
                              i32.const 0
                              i32.store offset=8
                              br 5 (;@8;)
                            end
                            local.get 0
                            i32.const 9419
                            i32.const 0
                            call $via_QTS_Dump_27
                            br 6 (;@6;)
                          end
                          local.get 0
                          local.get 3
                          i32.const 1
                          local.get 1
                          i32.const 1
                          i32.add
                          local.get 4
                          local.get 2
                          i32.const 12
                          i32.add
                          call $fn_464
                          i32.eqz
                          br_if 4 (;@7;)
                          br 5 (;@6;)
                        end
                        i32.const 1
                      end
                      local.set 3
                      loop  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              local.get 1
                              i32.store offset=12
                              br 1 (;@12;)
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load8_u
                                local.tee 3
                                i32.const 10
                                i32.sub
                                br_table 10 (;@4;) 1 (;@13;) 1 (;@13;) 10 (;@4;) 0 (;@14;)
                              end
                              local.get 3
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 0
                              i32.load offset=48
                              i32.ge_u
                              br_if 9 (;@4;)
                              br 2 (;@11;)
                            end
                            local.get 3
                            i32.extend8_s
                            i32.const 0
                            i32.ge_s
                            br_if 1 (;@11;)
                            local.get 1
                            i32.const 6
                            local.get 2
                            i32.const 12
                            i32.add
                            call $fn_77
                            local.tee 3
                            i32.const -2
                            i32.and
                            i32.const 8232
                            i32.eq
                            br_if 8 (;@4;)
                            local.get 2
                            i32.load offset=12
                            local.set 1
                            local.get 3
                            i32.const -1
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          i32.const 1
                          local.set 3
                          br 1 (;@10;)
                        end
                        local.get 1
                        i32.const 1
                        i32.add
                        local.set 1
                        i32.const 0
                        local.set 3
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 4
                    local.get 5
                    i32.store
                    local.get 2
                    local.get 1
                    i32.const 1
                    i32.add
                    i32.store offset=12
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 2
                  i32.const 12
                  i32.add
                  local.get 2
                  i32.const 8
                  i32.add
                  local.get 3
                  i32.const 0
                  call $fn_613
                  local.tee 3
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 3
                  i32.store offset=16
                  local.get 2
                  i32.load offset=8
                  local.set 3
                  local.get 0
                  i32.const 0
                  i32.store offset=24
                  local.get 0
                  local.get 3
                  i32.store offset=20
                  local.get 0
                  i32.const -125
                  i32.store offset=8
                  local.get 0
                  call $fn_612
                end
                local.get 0
                local.get 2
                i32.load offset=12
                i32.store offset=44
                i32.const 0
                br 5 (;@1;)
              end
              local.get 4
              i32.const -88
              i32.store
              br 3 (;@2;)
            end
            local.get 0
            i32.const 1
            i32.store offset=32
          end
          local.get 2
          i32.load offset=12
          local.set 1
          br 0 (;@3;)
        end
        unreachable
      end
      i32.const -1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 24
  ;; Direct callers in the API: QTS_GetLength, QTS_GetProp, QTS_NewContext
  (func $fn_24 (type 75) (param i32 i64 i32 i64 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.const 32
          i64.shr_u
          local.tee 12
          i64.const 4294967295
          i64.ne
          if  ;; label = @4
            i64.const 25769803776
            local.set 11
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 12
                        i32.wrap_i64
                        local.tee 6
                        i32.const 2
                        i32.sub
                        br_table 1 (;@9;) 2 (;@8;) 5 (;@5;) 5 (;@5;) 9 (;@1;) 0 (;@10;)
                      end
                      local.get 6
                      i32.const 7
                      i32.add
                      br_table 2 (;@7;) 3 (;@6;) 4 (;@5;)
                    end
                    local.get 0
                    local.get 2
                    i32.const 12236
                    call $fn_148
                    br 7 (;@1;)
                  end
                  local.get 0
                  local.get 2
                  i32.const 18076
                  call $fn_148
                  br 6 (;@1;)
                end
                local.get 1
                i32.wrap_i64
                local.set 6
                local.get 0
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 2
                      i32.const 2147483647
                      i32.and
                      local.tee 5
                      local.get 6
                      i32.load offset=4
                      local.tee 7
                      i32.const 2147483647
                      i32.and
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 6
                      i32.const 16
                      i32.add
                      local.set 2
                      local.get 7
                      i32.const 0
                      i32.ge_s
                      br_if 1 (;@8;)
                      local.get 2
                      local.get 5
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      br 2 (;@7;)
                    end
                    local.get 2
                    i32.const 50
                    i32.ne
                    br_if 3 (;@5;)
                    local.get 6
                    i64.load32_u offset=4
                    i64.const 2147483647
                    i64.and
                    local.set 11
                    br 7 (;@1;)
                  end
                  local.get 2
                  local.get 5
                  i32.add
                  i32.load8_u
                end
                i32.const 65535
                i32.and
                call $fn_341
                local.set 11
                br 5 (;@1;)
              end
              local.get 1
              i32.wrap_i64
              local.set 6
              local.get 0
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 2
                    i32.const 2147483647
                    i32.and
                    local.tee 5
                    local.get 6
                    i32.load offset=4
                    i32.ge_u
                    br_if 3 (;@5;)
                    loop  ;; label = @9
                      local.get 1
                      i32.wrap_i64
                      local.set 2
                      local.get 1
                      i64.const -4294967296
                      i64.and
                      i64.const -30064771072
                      i64.eq
                      if  ;; label = @10
                        local.get 2
                        i32.const 16
                        i32.add
                        local.set 4
                        local.get 2
                        i32.load offset=4
                        i32.const 0
                        i32.ge_s
                        br_if 3 (;@7;)
                        local.get 4
                        local.get 5
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        br 4 (;@6;)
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
                      i64.const -30064771072
                      i64.eq
                      select
                      local.tee 4
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 4
                      i32.sub
                      local.set 5
                      local.get 2
                      i64.load offset=24
                      local.set 1
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 2
                  i32.const 50
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 6
                  i64.load32_u offset=4
                  local.set 11
                  br 6 (;@1;)
                end
                local.get 4
                local.get 5
                i32.add
                i32.load8_u
              end
              i32.const 65535
              i32.and
              call $fn_341
              local.set 11
              br 4 (;@1;)
            end
            local.get 0
            local.get 1
            call $fn_538
            i32.wrap_i64
            local.tee 6
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i32.wrap_i64
          local.set 6
        end
        local.get 2
        i32.const 2147483647
        i32.and
        local.set 9
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            i32.load offset=20
            local.tee 5
            i32.const 48
            i32.add
            local.set 10
            local.get 5
            local.get 5
            i32.load offset=24
            local.get 2
            i32.and
            i32.const -1
            i32.xor
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 5
            block  ;; label = @5
              loop  ;; label = @6
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                local.get 10
                local.get 5
                i32.const 1
                i32.sub
                i32.const 3
                i32.shl
                local.tee 5
                i32.add
                local.tee 7
                i32.load offset=4
                i32.ne
                if  ;; label = @7
                  local.get 7
                  i32.load
                  i32.const 67108863
                  i32.and
                  local.set 5
                  br 1 (;@6;)
                end
              end
              local.get 6
              i32.load offset=24
              local.get 5
              i32.add
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i32.load
                      i32.const 30
                      i32.shr_u
                      i32.const 1
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;)
                    end
                    local.get 5
                    i32.load
                    local.tee 2
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.const 1
                    i32.add
                    i32.store
                    local.get 0
                    local.get 2
                    i64.extend_i32_u
                    i64.const -4294967296
                    i64.or
                    local.get 3
                    i32.const 0
                    i32.const 0
                    call $fn_61
                    local.set 11
                    br 7 (;@1;)
                  end
                  local.get 5
                  i32.load
                  i32.load offset=16
                  i64.load
                  local.tee 11
                  i64.const -4294967296
                  i64.and
                  i64.const 17179869184
                  i64.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    call $fn_222
                    br 5 (;@3;)
                  end
                  local.get 11
                  i64.const -38654705664
                  i64.lt_u
                  br_if 6 (;@1;)
                  local.get 11
                  i32.wrap_i64
                  local.tee 0
                  local.get 0
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  br 6 (;@1;)
                end
                local.get 0
                local.get 6
                local.get 2
                local.get 5
                local.get 7
                call $fn_250
                i32.eqz
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              local.get 5
              i64.load
              local.tee 11
              i64.const -38654705664
              i64.lt_u
              br_if 4 (;@1;)
              local.get 11
              i32.wrap_i64
              local.tee 0
              local.get 0
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 6
              i32.load16_u offset=4
              local.tee 5
              i32.const 1024
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const 2048
              i32.and
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 6
                  i32.load offset=40
                  local.get 9
                  i32.gt_u
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    i64.extend_i32_u
                    i64.const -4294967296
                    i64.or
                    local.get 9
                    call $fn_163
                    local.set 11
                    br 7 (;@1;)
                  end
                  local.get 6
                  i32.load16_u offset=6
                  i32.const 33
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 65524
                  i32.ge_u
                  br_if 5 (;@2;)
                  br 2 (;@5;)
                end
                local.get 6
                i32.load16_u offset=6
                i32.const 21
                i32.sub
                i32.const 65535
                i32.and
                i32.const 11
                i32.gt_u
                br_if 1 (;@5;)
                local.get 0
                local.get 2
                call $fn_427
                local.tee 5
                i32.eqz
                br_if 1 (;@5;)
                i64.const 25769803776
                i64.const 12884901888
                local.get 5
                i32.const 0
                i32.lt_s
                select
                local.set 11
                br 5 (;@1;)
              end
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
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=20
              local.tee 7
              if  ;; label = @6
                local.get 6
                local.get 6
                i32.load
                i32.const 1
                i32.add
                i32.store
                local.get 0
                local.get 6
                i64.extend_i32_u
                i64.const -4294967296
                i64.or
                local.tee 1
                local.get 2
                local.get 3
                local.get 7
                call_indirect (type 44)
                local.set 11
                local.get 0
                local.get 1
                call $fn_19
                br 5 (;@1;)
              end
              local.get 5
              i32.load
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 6
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 0
              local.get 8
              local.get 6
              i64.extend_i32_u
              i64.const -4294967296
              i64.or
              local.tee 1
              local.get 2
              local.get 5
              call_indirect (type 24)
              local.set 5
              local.get 0
              local.get 1
              call $fn_19
              local.get 5
              i32.const 0
              i32.lt_s
              br_if 2 (;@3;)
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.load8_u
              i32.const 16
              i32.and
              if  ;; label = @6
                local.get 0
                local.get 8
                i64.load offset=24
                call $fn_19
                local.get 0
                local.get 8
                i64.load offset=16
                local.get 3
                i32.const 0
                i32.const 0
                call $fn_61
                local.set 11
                br 5 (;@1;)
              end
              local.get 8
              i64.load offset=8
              local.set 11
              br 4 (;@1;)
            end
            local.get 6
            i32.load offset=20
            i32.load offset=44
            local.tee 6
            br_if 0 (;@4;)
          end
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 2
          call $fn_340
        end
        i64.const 25769803776
        local.set 11
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 11
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 11)
  ;; Function 25
  ;; Direct callers in the API: QTS_DefineProp, QTS_Eval, QTS_GetOwnPropertyNames, QTS_GetProp, QTS_SetProp, QTS_bjson_decode
  (func $fn_25 (type 0) (param i32 i32)
    local.get 1
    i32.const 238
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 1
      call $fn_763
    end)
  ;; Function 26
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_26 (type 0) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.sub
    i32.const 1
    i32.le_u
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 2
      global.set 0
      local.get 2
      local.get 1
      i32.store16 offset=14
      local.get 0
      local.get 2
      i32.const 14
      i32.add
      i32.const 2
      call $fn_96
      drop
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      return
    end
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
    i32.store offset=4)
  ;; Function 27
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_27 (type 6) (param i32 i32 i32)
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
    local.get 0
    i32.load offset=12
    local.get 1
    local.get 2
    call $via_QTS_Dump_621
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 28
  ;; Direct callers in the API: QTS_Call, QTS_NewSymbol
  (func $fn_28 (type 27) (param i32 i64 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    i64.const 12884901888
    local.get 3
    local.get 4
    i32.const 2
    call $fn_221)
  ;; Function 29
  (func $fn_29 (type 0) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=52
    local.tee 2
    i32.const 256
    i32.add
    i32.const 4
    call $fn_203
    i32.eqz
    if  ;; label = @1
      local.get 2
      i32.load offset=256
      local.get 2
      i32.load offset=260
      i32.add
      local.get 0
      i32.load
      local.get 1
      call $fn_32
      i32.store align=1
      local.get 2
      local.get 2
      i32.load offset=260
      i32.const 4
      i32.add
      i32.store offset=260
    end)
  ;; Function 30
  (func $fn_30 (type 36) (param i32 i64 i32 i64 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i64.const 12884901888
    i64.const 12884901888
    local.get 4
    i32.const 9984
    i32.or
    call $fn_120
    local.get 0
    local.get 3
    call $fn_19)
  ;; Function 31
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_31 (type 0) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.sub
    i32.const 3
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_bjson_encode_604
      drop
      return
    end
    local.get 0
    i32.load
    local.get 2
    i32.add
    local.get 1
    i32.store align=1
    local.get 0
    local.get 2
    i32.const 4
    i32.add
    i32.store offset=4)
  ;; Function 32
  (func $fn_32 (type 3) (param i32 i32) (result i32)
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
  ;; Function 33
  (func $fn_33 (type 52) (param i32 i32 i64)
    (local i64)
    local.get 1
    i64.load
    local.set 3
    local.get 1
    local.get 2
    i64.store
    local.get 0
    local.get 3
    call $fn_19)
  ;; Function 34
  (func $fn_34 (type 10) (param i32 i64)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -38654705664
      i64.lt_u
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call $fn_463
    end)
  ;; Function 35
  (func $fn_35 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=52
    local.tee 4
    call $fn_370
    i32.eqz
    if  ;; label = @1
      i32.const -1
      return
    end
    i32.const -1
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      if (result i32)  ;; label = @2
        local.get 0
        call $fn_58
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=52
      else
        local.get 4
      end
      local.get 1
      call $fn_20
      local.get 0
      i32.load offset=52
      i32.const 256
      i32.add
      local.get 2
      call $via_QTS_bjson_encode_31
      local.get 0
      i32.load offset=52
      i32.load offset=292
      local.get 2
      i32.const 20
      i32.mul
      i32.add
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 2
      local.set 3
    end
    local.get 3)
  ;; Function 36
  (func $fn_36 (type 0) (param i32 i32)
    local.get 1
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=52
      i32.const 180
      call $fn_20
      local.get 0
      i32.load offset=52
      i32.const 256
      i32.add
      local.get 1
      call $via_QTS_bjson_encode_31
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
    end)
  ;; Function 37
  ;; Direct callers in the API: QTS_GetOwnPropertyNames
  (func $fn_37 (type 9) (param i32)
    local.get 0
    i32.const 6686
    i32.const 0
    call $fn_22)
  ;; Function 38
  (func $fn_38 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64)
    i32.const 34
    local.set 2
    block  ;; label = @1
      block (result i64)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      i32.const 8
                      local.get 1
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      local.tee 3
                      local.get 3
                      i32.const 8
                      i32.sub
                      i32.const -17
                      i32.lt_u
                      select
                      i32.const 9
                      i32.add
                      br_table 6 (;@3;) 5 (;@4;) 3 (;@6;) 3 (;@6;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 1 (;@8;) 2 (;@7;) 4 (;@5;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 1 (;@8;) 6 (;@3;) 2 (;@7;) 0 (;@9;)
                    end
                    local.get 0
                    i32.const 6605
                    i32.const 0
                    call $fn_22
                    i64.const 25769803776
                    return
                  end
                  local.get 1
                  i64.const -38654705664
                  i64.lt_u
                  br_if 6 (;@1;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 0
                  local.get 0
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  br 6 (;@1;)
                end
                i32.const 4
                local.set 2
                br 3 (;@3;)
              end
              i64.const 25769803776
              local.get 0
              local.get 1
              call $fn_40
              local.tee 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              br_if 3 (;@2;)
              drop
              local.get 0
              i32.const 5
              call $fn_136
              local.tee 4
              i64.const 25769803776
              i64.ne
              if  ;; label = @6
                local.get 0
                local.get 4
                i32.const 50
                local.get 1
                i32.wrap_i64
                local.tee 2
                i64.load32_u offset=4
                i64.const 2147483647
                i64.and
                i32.const 0
                call $fn_30
                drop
                local.get 1
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 4
                local.get 1
                call $fn_178
                drop
              end
              local.get 0
              local.get 1
              call $fn_19
              local.get 4
              return
            end
            i32.const 6
            local.set 2
            br 1 (;@3;)
          end
          i32.const 7
          local.set 2
        end
        i64.const 25769803776
        local.get 0
        local.get 2
        call $fn_136
        local.tee 4
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        drop
        local.get 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 2
          local.get 2
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 0
        local.get 4
        local.get 1
        call $fn_178
        drop
        local.get 4
      end
      return
    end
    local.get 1)
  ;; Function 39
  (func $fn_39 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    i32.load
    call_indirect (type 3)
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $fn_201
    end
    local.get 1)
  ;; Function 40
  (func $fn_40 (type 7) (param i32 i64) (result i64)
    local.get 0
    local.get 1
    i32.const 0
    call $fn_546)
  ;; Function 41
  (func $fn_41 (type 1) (param i32 i32 i32) (result i32)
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
  ;; Function 42
  ;; Direct call path from QTS_bjson_encode
  ;; Direct callers in the API: QTS_bjson_encode
  (func $via_QTS_bjson_encode_42 (type 0) (param i32 i32)
    (local i32)
    loop  ;; label = @1
      local.get 1
      i32.const 7
      i32.shr_u
      local.tee 2
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 128
        i32.or
        i32.const 255
        i32.and
        call $fn_21
        local.get 2
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 0
    local.get 1
    i32.const 255
    i32.and
    call $fn_21)
  ;; Function 43
  (func $fn_43 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.store
        local.get 0
        i32.const 23856
        local.get 2
        call $via_QTS_Dump_27
        i32.const -1
        br 1 (;@1;)
      end
      local.get 0
      call $fn_23
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 44
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_44 (type 20) (param i32 i64 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.wrap_i64
        local.tee 3
        i32.load16_u offset=6
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=32
        local.tee 3
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_406
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 45
  (func $fn_45 (type 11) (param i32 i64) (result i32)
    (local i32 i32)
    i32.const -1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      local.tee 3
                      i32.const 9
                      i32.add
                      br_table 5 (;@4;) 7 (;@2;) 2 (;@7;) 3 (;@6;) 7 (;@2;) 7 (;@2;) 7 (;@2;) 7 (;@2;) 6 (;@3;) 0 (;@9;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 7 (;@2;) 7 (;@2;) 8 (;@1;) 4 (;@5;) 7 (;@2;)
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
                i32.load offset=4
                local.get 0
                local.get 1
                call $fn_19
                i32.const 2147483647
                i32.and
                i32.const 0
                i32.ne
                return
              end
              local.get 1
              i32.wrap_i64
              i32.load offset=4
              local.get 0
              local.get 1
              call $fn_19
              i32.const 0
              i32.ne
              return
            end
            local.get 1
            i32.wrap_i64
            i32.const 0
            i32.ne
            return
          end
          local.get 1
          i32.wrap_i64
          local.tee 2
          i32.const 8
          i32.add
          local.set 3
          local.get 2
          i32.load offset=4
          local.set 2
          block (result i32)  ;; label = @4
            loop  ;; label = @5
              i32.const 0
              local.get 2
              i32.const 1
              i32.sub
              local.tee 2
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              drop
              local.get 3
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eqz
              br_if 0 (;@5;)
            end
            i32.const 1
          end
          local.get 0
          local.get 1
          call $fn_19
          return
        end
        local.get 1
        i32.wrap_i64
        i32.load16_s offset=4
        local.get 0
        local.get 1
        call $fn_19
        i32.const 0
        i32.ge_s
        return
      end
      local.get 3
      i32.const 8
      i32.sub
      i32.const -18
      i32.le_u
      if  ;; label = @2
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
      local.get 0
      local.get 1
      call $fn_19
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 46
  (func $fn_46 (type 33)
    call $host_q
    unreachable)
  ;; Function 47
  ;; Direct callers in the API: QTS_Call, QTS_DupValuePointer, QTS_Eval, QTS_ExecutePendingJob, QTS_GetGlobalObject, QTS_GetModuleNamespace, QTS_GetOwnPropertyNames, QTS_GetProp ...
  (func $fn_47 (type 32) (param i64) (result i32)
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
  ;; Function 48
  ;; Direct callers in the API: QTS_Typeof
  (func $fn_48 (type 11) (param i32 i64) (result i32)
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
  ;; Function 49
  ;; Direct callers in the API: QTS_DefineProp, QTS_GetProp, QTS_SetProp
  (func $fn_49 (type 11) (param i32 i64) (result i32)
    (local i64 i32)
    local.get 1
    i32.wrap_i64
    local.tee 3
    i32.const 0
    i32.lt_s
    local.get 1
    i64.const 32
    i64.shr_u
    local.tee 2
    i64.const 0
    i64.ne
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.const -2147483648
      i32.or
      return
    end
    local.get 2
    i64.const 4294967288
    i64.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 3
      call $fn_179
      call $fn_32
      return
    end
    local.get 0
    local.get 1
    call $fn_531
    local.tee 1
    i64.const -4294967296
    i64.and
    local.tee 2
    i64.const 25769803776
    i64.eq
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 2
    i64.const -34359738368
    i64.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 1
      i32.wrap_i64
      call $fn_179
      return
    end
    local.get 0
    i32.load offset=16
    local.get 1
    i32.wrap_i64
    call $fn_435)
  ;; Function 50
  (func $fn_50 (type 6) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1
    call $fn_351)
  ;; Function 51
  (func $fn_51 (type 13) (param i32 i32) (result i64)
    local.get 0
    local.get 1
    i32.const 1
    call $fn_761)
  ;; Function 52
  (func $fn_52 (type 6) (param i32 i32 i32)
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
    i32.const 104
    i32.add
    i32.const 128
    local.get 1
    local.get 2
    call $fn_349
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 53
  (func $fn_53 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      i32.ge_s
      if  ;; label = @2
        i32.const -1
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        local.get 1
        call $fn_325
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.load offset=8
        local.set 2
      end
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
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          i32.store16
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        i32.add
        local.get 1
        i32.store8
      end
      i32.const 0
    end)
  ;; Function 54
  ;; Direct callers in the API: QTS_Eval, QTS_GetModuleNamespace
  (func $fn_54 (type 6) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 6
    call $fn_351)
  ;; Function 55
  (func $fn_55 (type 6) (param i32 i32 i32)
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
  ;; Function 56
  (func $fn_56 (type 14) (param i32 i32 i64) (result i32)
    local.get 0
    local.get 2
    i32.const 50
    local.get 2
    i32.const 0
    call $fn_24
    local.tee 2
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.eq
    if  ;; label = @1
      local.get 1
      i64.const 0
      i64.store
      i32.const -1
      return
    end
    local.get 0
    local.get 1
    local.get 2
    call $fn_174)
  ;; Function 57
  (func $fn_57 (type 53) (param i32 i64 i64 i32) (result i64)
    (local i64 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        i32.const 0
        i32.const 0
        local.get 5
        i32.const 12
        i32.add
        call $fn_416
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load offset=12
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            local.get 3
            i32.const 0
            i32.store
            local.get 1
            local.set 4
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          call $fn_19
          local.get 3
          i32.const 1
          i32.store
          i64.const 12884901888
          local.set 4
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.const 109
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 2
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        local.get 2
        call $fn_45
        local.tee 3
        i32.store
        i64.const 12884901888
        local.set 4
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 68
          local.get 1
          i32.const 0
          call $fn_24
          local.set 4
        end
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 3
      i32.const 0
      i32.store
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 58
  (func $fn_58 (type 4) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=52
    call $fn_459
    local.tee 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=52
      i32.const 1
      i32.store offset=268
    end
    local.get 1)
  ;; Function 59
  (func $fn_59 (type 54) (param i32 i64 i32 i64) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 1
    i32.const 16384
    call $fn_161)
  ;; Function 60
  (func $fn_60 (type 34) (param i32) (result i64)
    (local i32 i32 i32 i64)
    i64.const 25769803776
    local.set 4
    local.get 0
    i32.load offset=20
    if (result i64)  ;; label = @1
      i64.const 25769803776
    else
      local.get 0
      i32.load offset=4
      local.set 1
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=16
        local.tee 2
        i32.const 16
        i32.add
        local.get 1
        local.get 2
        i32.load offset=4
        call_indirect (type 0)
        local.get 0
        i32.const 0
        i32.store offset=4
        local.get 0
        i32.load
        i32.const 47
        call $fn_51
        return
      end
      local.get 0
      i32.load offset=12
      local.get 2
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load
        i32.load offset=16
        local.tee 3
        i32.const 16
        i32.add
        local.get 1
        local.get 2
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.shl
        local.get 1
        i32.sub
        i32.const 17
        i32.add
        local.get 3
        i32.load offset=8
        call_indirect (type 1)
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          local.set 1
        end
        local.get 0
        local.get 1
        i32.store offset=4
      end
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 2
      if (result i32)  ;; label = @2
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
    end)
  ;; Function 61
  (func $fn_61 (type 27) (param i32 i64 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 2
    i64.const 12884901888
    local.get 3
    local.get 4
    i32.const 2
    call $fn_221
    local.get 0
    local.get 1
    call $fn_19)
  ;; Function 62
  ;; Direct call path from QTS_bjson_decode
  ;; Direct callers in the API: QTS_bjson_decode
  (func $via_QTS_bjson_decode_62 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    call $fn_346
    local.tee 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      call $via_QTS_bjson_decode_205
      i32.const -1
      return
    end
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 1
    i32.add
    i32.store offset=8
    i32.const 0)
  ;; Function 63
  ;; Direct callers in the API: QTS_bjson_decode
  (func $fn_63 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.const 16
      i32.add
      local.get 1
      local.get 2
      i32.load
      call_indirect (type 3)
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 0
        local.get 1
        memory.fill
        local.get 2
        return
      end
      local.get 0
      call $fn_201
    end
    local.get 2)
  ;; Function 64
  (func $fn_64 (type 7) (param i32 i64) (result i64)
    (local i64)
    local.get 0
    local.get 1
    call $fn_40
    local.get 0
    local.get 1
    call $fn_19)
  ;; Function 65
  ;; Direct callers in the API: QTS_Dump, QTS_NewContext, QTS_NewRuntime, QTS_Typeof
  (func $fn_65 (type 4) (param i32) (result i32)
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
  ;; Function 66
  ;; Direct callers in the API: QTS_NewArray
  (func $fn_66 (type 34) (param i32) (result i64)
    (local i32)
    local.get 0
    i32.load offset=36
    local.tee 1
    local.get 1
    i32.load
    i32.const 1
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.const 2
    i32.const 0
    call $fn_254)
  ;; Function 67
  (func $fn_67 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    call $fn_283)
  ;; Function 68
  (func $fn_68 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i64 i64 i64)
    block (result i32)  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        i64.const 12884901888
        local.set 5
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=16
      local.tee 3
      i64.load offset=136
      local.set 5
      local.get 3
      i64.const 17179869184
      i64.store offset=136
      i32.const -1
    end
    local.set 3
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 6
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
      if  ;; label = @2
        i32.const -1
        local.set 4
        local.get 6
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
        local.get 0
        local.get 7
        local.get 1
        i32.const 0
        i32.const 0
        call $fn_61
        local.set 1
        block (result i32)  ;; label = @3
          local.get 3
          local.get 2
          br_if 0 (;@3;)
          drop
          i32.const -1
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          drop
          local.get 3
          local.get 1
          i64.const -4294967297
          i64.gt_u
          br_if 0 (;@3;)
          drop
          local.get 0
          call $fn_37
          i32.const -1
        end
        local.set 4
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 3
      local.set 4
    end
    local.get 2
    if  ;; label = @1
      local.get 0
      local.get 5
      call $fn_138
    end
    local.get 4)
  ;; Function 69
  ;; Direct callers in the API: QTS_IsEqual
  (func $fn_69 (type 25) (param i32 i64 i64) (result i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 1
    call $fn_784)
  ;; Function 70
  ;; Direct call path from QTS_NewContext
  ;; Direct callers in the API: QTS_NewContext
  (func $via_QTS_NewContext_70 (type 76) (param i32 i32 i32 i32 i32 i32 i32 i64 i32 i32 i32 i32 i32) (result i64)
    (local i64 i64 i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 7
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=56
          i64.load offset=8
          local.tee 15
          i64.const -38654705664
          i64.ge_u
          if  ;; label = @4
            local.get 15
            i32.wrap_i64
            local.tee 16
            local.get 16
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 0
          i64.load offset=64
          local.set 7
          br 1 (;@2;)
        end
        i64.const 25769803776
        local.set 13
        local.get 0
        local.get 7
        i32.const 63
        local.get 7
        i32.const 0
        call $fn_24
        local.tee 15
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 12
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get 0
              i32.load offset=56
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              i64.load
              local.tee 14
              i64.const -38654705664
              i64.lt_u
              br_if 1 (;@4;)
              local.get 14
              i32.wrap_i64
              local.tee 1
              local.get 1
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 1 (;@4;)
            end
            i64.const 25769803776
            local.set 13
            local.get 0
            local.get 15
            local.get 1
            i32.const 1
            local.get 12
            i32.const 2
            i32.and
            select
            local.get 11
            i32.const 1
            i32.add
            call $via_QTS_NewContext_242
            local.tee 14
            i64.const 25769803776
            i64.eq
            if  ;; label = @5
              i64.const 12884901888
              local.set 7
              br 2 (;@3;)
            end
            local.get 1
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 14
            i64.const -38654705664
            i64.ge_u
            if  ;; label = @5
              local.get 14
              i32.wrap_i64
              local.tee 16
              local.get 16
              i32.load
              i32.const 1
              i32.add
              i32.store
            end
            local.get 0
            i32.load offset=56
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            local.get 14
            i64.store
          end
          block (result i64)  ;; label = @4
            i64.const 12884901888
            local.get 0
            local.get 14
            local.get 10
            local.get 11
            call $via_QTS_NewContext_193
            br_if 0 (;@4;)
            drop
            i64.const 25769803776
            local.get 0
            local.get 3
            local.get 2
            local.get 4
            local.get 5
            local.get 6
            local.get 7
            local.get 9
            i32.const 3
            i32.add
            call $via_QTS_NewContext_402
            local.tee 13
            i64.const 25769803776
            i64.eq
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              local.get 0
              local.get 13
              local.get 8
              local.get 9
              call $via_QTS_NewContext_193
              br_if 0 (;@5;)
              local.get 12
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 0
                i64.load offset=208
                local.set 7
                local.get 13
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 13
                  i32.wrap_i64
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 0
                local.get 7
                local.get 2
                local.get 13
                i32.const 3
                call $fn_552
                i32.const 0
                i32.lt_s
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 13
              local.get 14
              i32.const 0
              i32.const 3
              i32.const 1
              local.get 12
              i32.const 8
              i32.lt_u
              select
              call $via_QTS_NewContext_498
              drop
              local.get 15
              local.set 7
              br 3 (;@2;)
            end
            local.get 13
          end
          local.set 7
          local.get 14
          local.set 13
        end
        local.get 0
        local.get 13
        call $fn_19
        i64.const 25769803776
        local.set 13
        local.get 15
        local.set 14
      end
      local.get 0
      local.get 14
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
    end
    local.get 13)
  ;; Function 71
  ;; Direct call path from QTS_RuntimeComputeMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeComputeMemoryUsage
  (func $via_QTS_RuntimeComputeMemoryUsage_71 (type 55) (param i32 i64 i32 i64)
    local.get 0
    local.get 2
    call $fn_139
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 3
      call $fn_19
      return
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 1
    i32.const 16384
    call $fn_161
    drop
    local.get 0
    local.get 2
    call $fn_25)
  ;; Function 72
  ;; Direct callers in the API: QTS_GetFloat64
  (func $fn_72 (type 14) (param i32 i32 i64) (result i32)
    (local i32)
    local.get 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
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
    local.get 2
    call $fn_104)
  ;; Function 73
  (func $fn_73 (type 3) (param i32 i32) (result i32)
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
  ;; Function 74
  (func $fn_74 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  local.get 2
                  i32.load offset=20
                  local.tee 4
                  i32.const 48
                  i32.add
                  local.set 5
                  local.get 4
                  local.get 4
                  i32.load offset=24
                  local.get 3
                  i32.and
                  i32.const -1
                  i32.xor
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 4
                  loop  ;; label = @8
                    local.get 4
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 3
                    local.get 5
                    local.get 4
                    i32.const 1
                    i32.sub
                    i32.const 3
                    i32.shl
                    local.tee 6
                    i32.add
                    local.tee 4
                    i32.load offset=4
                    i32.ne
                    if  ;; label = @9
                      local.get 4
                      i32.load
                      i32.const 67108863
                      i32.and
                      local.set 4
                      br 1 (;@8;)
                    end
                  end
                  local.get 2
                  i32.load offset=24
                  local.get 6
                  i32.add
                  local.set 5
                  local.get 4
                  i32.load
                  local.set 6
                  local.get 1
                  i32.eqz
                  br_if 1 (;@6;)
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
                  local.get 6
                  i32.const 26
                  i32.shr_u
                  i32.const 7
                  i32.and
                  local.tee 6
                  i32.store
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.load
                          i32.const 30
                          i32.shr_u
                          i32.const 1
                          i32.sub
                          br_table 0 (;@11;) 1 (;@10;) 2 (;@9;) 3 (;@8;)
                        end
                        local.get 1
                        local.get 6
                        i32.const 16
                        i32.or
                        i32.store
                        local.get 5
                        i32.load
                        local.tee 0
                        if  ;; label = @11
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
                        local.get 5
                        i32.load offset=4
                        local.tee 0
                        i32.eqz
                        br_if 9 (;@1;)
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
                      local.get 5
                      i32.load
                      i32.load offset=16
                      i64.load
                      local.tee 7
                      i64.const -4294967296
                      i64.and
                      i64.const 17179869184
                      i64.eq
                      br_if 4 (;@5;)
                      local.get 7
                      i64.const -38654705664
                      i64.ge_u
                      if  ;; label = @10
                        local.get 7
                        i32.wrap_i64
                        local.tee 0
                        local.get 0
                        i32.load
                        i32.const 1
                        i32.add
                        i32.store
                      end
                      local.get 1
                      local.get 7
                      i64.store offset=8
                      br 8 (;@1;)
                    end
                    local.get 0
                    local.get 2
                    local.get 3
                    local.get 5
                    local.get 4
                    call $fn_250
                    i32.eqz
                    br_if 1 (;@7;)
                    br 6 (;@2;)
                  end
                end
                local.get 5
                i64.load
                local.tee 7
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 7
                  i32.wrap_i64
                  local.tee 0
                  local.get 0
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 1
                local.get 7
                i64.store offset=8
                br 5 (;@1;)
              end
              i32.const 1
              local.set 4
              local.get 6
              i32.const -1073741825
              i32.gt_s
              br_if 2 (;@3;)
              local.get 5
              i32.load
              i32.load offset=16
              i64.load32_u offset=4
              i64.const 32
              i64.shl
              i64.const 17179869184
              i64.ne
              br_if 2 (;@3;)
            end
            local.get 0
            local.get 3
            call $fn_222
            br 2 (;@2;)
          end
          i32.const 0
          local.set 4
          local.get 2
          i32.load16_u offset=4
          local.tee 5
          i32.const 1024
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 2048
          i32.and
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.ge_s
            br_if 1 (;@3;)
            local.get 3
            i32.const 2147483647
            i32.and
            local.tee 3
            local.get 2
            i32.load offset=40
            local.tee 5
            i32.lt_u
            local.set 4
            local.get 1
            i32.eqz
            local.get 3
            local.get 5
            i32.ge_u
            i32.or
            br_if 1 (;@3;)
            local.get 1
            i64.const 12884901888
            i64.store offset=24
            local.get 1
            i64.const 12884901888
            i64.store offset=16
            local.get 1
            i32.const 7
            i32.store
            local.get 1
            local.get 0
            local.get 2
            i64.extend_i32_u
            i64.const -4294967296
            i64.or
            local.get 3
            call $fn_163
            i64.store offset=8
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=16
          i32.load offset=68
          local.get 2
          i32.load16_u offset=6
          i32.const 24
          i32.mul
          i32.add
          i32.load offset=20
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 2
          i64.extend_i32_u
          i64.const -4294967296
          i64.or
          local.get 3
          local.get 5
          call_indirect (type 24)
          local.set 4
        end
        local.get 4
        return
      end
      i32.const -1
      return
    end
    i32.const 1)
  ;; Function 75
  (func $fn_75 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=5
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            i32.load offset=68
            local.get 3
            i32.load16_u offset=6
            i32.const 24
            i32.mul
            i32.add
            i32.load offset=20
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
            local.get 0
            local.get 3
            i64.extend_i32_u
            i64.const -4294967296
            i64.or
            local.tee 1
            local.get 2
            local.get 4
            call_indirect (type 20)
            local.get 0
            local.get 1
            call $fn_19
            return
          end
          local.get 3
          local.get 3
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 0
          i32.const 0
          local.get 3
          local.get 2
          call $fn_74
          local.set 4
          local.get 0
          local.get 3
          i64.extend_i32_u
          i64.const -4294967296
          i64.or
          call $fn_19
          local.get 4
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 3
            i32.load16_u offset=6
            i32.const 21
            i32.sub
            i32.const 65535
            i32.and
            i32.const 11
            i32.gt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            call $fn_427
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 31
            i32.shr_s
            return
          end
          local.get 3
          i32.load offset=20
          i32.load offset=44
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 4
    end
    local.get 4)
  ;; Function 76
  (func $fn_76 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.sub
      local.set 4
      local.get 1
      i32.const 16
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i32.const 0
          local.set 3
          local.get 4
          i32.const 0
          local.get 4
          i32.const 0
          i32.gt_s
          select
          local.set 6
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 6
            i32.eq
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 1
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.or
              local.set 2
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 4
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=12
            local.tee 5
            i32.gt_s
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 2
              call $fn_325
              i32.eqz
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=16
            local.get 2
            i32.const 256
            i32.lt_s
            i32.or
            br_if 0 (;@4;)
            local.get 0
            local.get 5
            call $fn_509
            br_if 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=16
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 3
                local.get 6
                i32.eq
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=4
                local.get 0
                i32.load offset=8
                i32.add
                local.get 3
                i32.add
                local.get 1
                local.get 3
                i32.const 1
                i32.shl
                i32.add
                i32.load8_u
                i32.store8 offset=16
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 4
            i32.const 1
            i32.shl
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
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
          local.get 0
          i32.load offset=8
          local.get 4
          i32.add
          i32.store offset=8
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        local.get 5
        i32.add
        local.get 4
        call $fn_277
        return
      end
      i32.const -1
      return
    end
    i32.const 0)
  ;; Function 77
  (func $fn_77 (type 1) (param i32 i32 i32) (result i32)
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
  ;; Function 78
  (func $fn_78 (type 0) (param i32 i32)
    local.get 0
    local.get 1
    i64.load offset=16
    call $fn_19
    local.get 0
    local.get 1
    i64.load offset=24
    call $fn_19
    local.get 0
    local.get 1
    i64.load offset=8
    call $fn_19)
  ;; Function 79
  (func $fn_79 (type 11) (param i32 i64) (result i32)
    (local i32)
    local.get 0
    local.get 1
    call $fn_48
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 0
      i32.const 10953
      i32.const 0
      call $fn_22
      i32.const -1
    end)
  ;; Function 80
  (func $fn_80 (type 21) (param i32 i64 i64) (result i64)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.lt_u
        local.get 2
        i64.const 4294967295
        i64.gt_u
        i32.or
        br_if 0 (;@2;)
        local.get 2
        i32.wrap_i64
        local.set 3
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
                                  local.get 1
                                  i32.wrap_i64
                                  local.tee 4
                                  i32.load16_u offset=6
                                  i32.const 2
                                  i32.sub
                                  br_table 0 (;@15;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 0 (;@15;) 1 (;@14;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 13 (;@2;) 3 (;@12;) 2 (;@13;) 3 (;@12;) 4 (;@11;) 5 (;@10;) 6 (;@9;) 7 (;@8;) 8 (;@7;) 9 (;@6;) 10 (;@5;) 11 (;@4;) 12 (;@3;) 13 (;@2;)
                                end
                                local.get 4
                                i32.load offset=40
                                local.get 3
                                i32.le_u
                                br_if 12 (;@2;)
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
                                br_if 13 (;@1;)
                                local.get 1
                                i32.wrap_i64
                                local.tee 0
                                local.get 0
                                i32.load
                                i32.const 1
                                i32.add
                                i32.store
                                br 13 (;@1;)
                              end
                              local.get 4
                              i32.load offset=40
                              local.get 3
                              i32.le_u
                              br_if 11 (;@2;)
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
                              br_if 12 (;@1;)
                              local.get 1
                              i32.wrap_i64
                              local.tee 0
                              local.get 0
                              i32.load
                              i32.const 1
                              i32.add
                              i32.store
                              br 12 (;@1;)
                            end
                            local.get 4
                            i32.load offset=40
                            local.get 3
                            i32.le_u
                            br_if 10 (;@2;)
                            local.get 4
                            i32.load offset=36
                            local.get 3
                            i32.add
                            i64.load8_s
                            i64.const 4294967295
                            i64.and
                            local.set 1
                            br 11 (;@1;)
                          end
                          local.get 4
                          i32.load offset=40
                          local.get 3
                          i32.le_u
                          br_if 9 (;@2;)
                          local.get 4
                          i32.load offset=36
                          local.get 3
                          i32.add
                          i64.load8_u
                          local.set 1
                          br 10 (;@1;)
                        end
                        local.get 4
                        i32.load offset=40
                        local.get 3
                        i32.le_u
                        br_if 8 (;@2;)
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
                        br 9 (;@1;)
                      end
                      local.get 4
                      i32.load offset=40
                      local.get 3
                      i32.le_u
                      br_if 7 (;@2;)
                      local.get 4
                      i32.load offset=36
                      local.get 3
                      i32.const 1
                      i32.shl
                      i32.add
                      i64.load16_u
                      local.set 1
                      br 8 (;@1;)
                    end
                    local.get 4
                    i32.load offset=40
                    local.get 3
                    i32.le_u
                    br_if 6 (;@2;)
                    local.get 4
                    i32.load offset=36
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i64.load32_u
                    local.set 1
                    br 7 (;@1;)
                  end
                  local.get 4
                  i32.load offset=40
                  local.get 3
                  i32.le_u
                  br_if 5 (;@2;)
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
                  if  ;; label = @8
                    local.get 0
                    i64.extend_i32_u
                    local.set 1
                    br 7 (;@1;)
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
                  br 6 (;@1;)
                end
                local.get 4
                i32.load offset=40
                local.get 3
                i32.le_u
                br_if 4 (;@2;)
                local.get 0
                local.get 4
                i32.load offset=36
                local.get 3
                i32.const 3
                i32.shl
                i32.add
                i64.load
                call $fn_412
                local.set 1
                br 5 (;@1;)
              end
              local.get 4
              i32.load offset=40
              local.get 3
              i32.le_u
              br_if 3 (;@2;)
              local.get 0
              local.get 4
              i32.load offset=36
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              i64.load
              call $fn_521
              local.set 1
              br 4 (;@1;)
            end
            local.get 4
            i32.load offset=40
            local.get 3
            i32.le_u
            br_if 2 (;@2;)
            i64.const -42949672960
            local.get 4
            i32.load offset=36
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            call $fn_245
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
            br 3 (;@1;)
          end
          local.get 4
          i32.load offset=40
          local.get 3
          i32.le_u
          br_if 1 (;@2;)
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
          br 2 (;@1;)
        end
        local.get 4
        i32.load offset=40
        local.get 3
        i32.le_u
        br_if 0 (;@2;)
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
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            local.tee 6
            i64.const 8589934592
            i64.eq
            if (result i32)  ;; label = @5
              i32.const 12265
            else
              local.get 6
              i64.const 12884901888
              i64.ne
              br_if 1 (;@4;)
              i32.const 18129
            end
            local.set 3
            local.get 0
            local.get 2
            call $fn_19
            local.get 5
            local.get 3
            i32.store
            local.get 0
            i32.const 8546
            local.get 5
            call $fn_22
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          call $fn_49
          local.set 3
          local.get 0
          local.get 2
          call $fn_19
          local.get 3
          br_if 1 (;@2;)
        end
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 3
      local.get 1
      i32.const 0
      call $fn_24
      local.set 1
      local.get 0
      local.get 3
      call $fn_25
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 81
  ;; Direct callers in the API: QTS_Dump, QTS_FreeCString
  (func $fn_81 (type 0) (param i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 16
      i32.sub
      i64.extend_i32_u
      i64.const -30064771072
      i64.or
      call $fn_19
    end)
  ;; Function 82
  (func $fn_82 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 1
    call $fn_186)
  ;; Function 83
  (func $fn_83 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load offset=120
    local.tee 4
    i32.const 65534
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 8191
      i32.const 0
      call $fn_54
      i32.const -1
      return
    end
    i32.const -1
    local.set 3
    local.get 0
    local.get 1
    i32.const 112
    i32.add
    i32.const 20
    local.get 1
    i32.const 116
    i32.add
    local.get 4
    i32.const 1
    i32.add
    call $fn_84
    if (result i32)  ;; label = @1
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
      call $fn_32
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
    end)
  ;; Function 84
  (func $fn_84 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 3
    i32.load
    local.get 4
    i32.lt_s
    if (result i32)  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 5
      global.set 0
      local.get 0
      local.get 1
      i32.load
      local.get 4
      local.get 3
      i32.load
      i32.const 3
      i32.mul
      i32.const 2
      i32.div_s
      local.tee 0
      local.get 0
      local.get 4
      i32.lt_s
      select
      local.tee 0
      local.get 2
      i32.mul
      local.get 5
      i32.const 12
      i32.add
      call $fn_195
      local.tee 4
      if (result i32)  ;; label = @2
        local.get 3
        local.get 5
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
      local.get 5
      i32.const 16
      i32.add
      global.set 0
    else
      i32.const 0
    end)
  ;; Function 85
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_85 (type 7) (param i32 i64) (result i64)
    local.get 1
    i64.const -8589934592
    i64.and
    i64.const 8589934592
    i64.eq
    if  ;; label = @1
      local.get 0
      i32.const 11896
      i32.const 0
      call $fn_22
      i64.const 25769803776
      return
    end
    local.get 0
    local.get 1
    call $fn_40)
  ;; Function 86
  (func $fn_86 (type 17) (param i32 i64 i32) (result i64)
    (local i64 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=56
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 3
          i64.const -38654705665
          i64.gt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        i32.const 63
        local.get 1
        i32.const 0
        call $fn_24
        local.tee 3
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 3
          return
        end
        local.get 3
        i64.const -4294967297
        i64.gt_u
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        call $fn_19
        local.get 0
        local.get 1
        call $fn_398
        local.tee 4
        i32.eqz
        if  ;; label = @3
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
        local.tee 3
        i64.const -38654705664
        i64.lt_u
        br_if 1 (;@1;)
      end
      local.get 3
      i32.wrap_i64
      local.tee 4
      local.get 4
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 3
    local.get 2
    call $fn_105
    local.get 0
    local.get 3
    call $fn_19)
  ;; Function 87
  ;; Direct callers in the API: QTS_GetOwnPropertyNames
  (func $fn_87 (type 13) (param i32 i32) (result i64)
    local.get 0
    local.get 1
    i32.const 0
    call $fn_761)
  ;; Function 88
  (func $fn_88 (type 6) (param i32 i32 i32)
    (local i32)
    local.get 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 3
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i32.load offset=4
          call $fn_25
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 1
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 89
  (func $fn_89 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 32769
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.const 14396
      i32.const 0
      call $fn_50
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    i32.const 8
    i32.add
    call $fn_39
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1
    i32.store
    local.get 0)
  ;; Function 90
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_90 (type 77) (param i32 i32 i64 i32 i32) (result i32)
    (local i32)
    local.get 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.tee 5
      local.get 5
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $via_QTS_Dump_662
      local.tee 5
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 0
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.add
          local.tee 0
          i32.const 0
          local.get 0
          i32.const 0
          i32.gt_s
          select
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.store
    end
    local.get 5)
  ;; Function 91
  (func $fn_91 (type 11) (param i32 i64) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.ge_u
      if  ;; label = @2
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
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 2
      local.get 0
      i32.const 4118
      i32.const 0
      call $fn_22
    end
    local.get 2)
  ;; Function 92
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_92 (type 37) (param i32 i64 i64 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.const 2147483647
        i64.le_u
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          i32.wrap_i64
          i32.const -2147483648
          i32.or
          call $fn_75
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          local.get 2
          call $fn_80
          local.tee 2
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.ne
          br_if 2 (;@1;)
          i32.const -1
          local.set 4
          br 2 (;@1;)
        end
        local.get 0
        local.get 2
        call $via_QTS_Dump_389
        local.tee 5
        i32.eqz
        if  ;; label = @3
          i32.const -1
          local.set 4
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          local.get 1
          local.get 5
          call $fn_75
          local.tee 4
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i64.const 12884901888
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          local.get 5
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 2
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.ne
          br_if 0 (;@3;)
          i32.const -1
          local.set 4
        end
        local.get 0
        local.get 5
        call $fn_25
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 2
    end
    local.get 3
    local.get 2
    i64.store
    local.get 4)
  ;; Function 93
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_93 (type 4) (param i32) (result i32)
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
  ;; Function 94
  (func $fn_94 (type 6) (param i32 i32 i32)
    local.get 0
    i32.load8_u
    i32.const 32
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 0
      call $fn_583
      drop
    end)
  ;; Function 95
  (func $fn_95 (type 6) (param i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 3
            i32.le_s
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.const 85
                                i32.sub
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;) 3 (;@11;) 4 (;@10;) 5 (;@9;) 6 (;@8;) 7 (;@7;) 8 (;@6;) 10 (;@4;)
                              end
                              local.get 0
                              local.get 2
                              i32.const 61
                              i32.sub
                              i32.const 255
                              i32.and
                              call $fn_21
                              return
                            end
                            local.get 0
                            local.get 2
                            i32.const 57
                            i32.sub
                            i32.const 255
                            i32.and
                            call $fn_21
                            return
                          end
                          local.get 0
                          local.get 2
                          i32.const 53
                          i32.sub
                          i32.const 255
                          i32.and
                          call $fn_21
                          return
                        end
                        local.get 0
                        local.get 2
                        i32.const 49
                        i32.sub
                        i32.const 255
                        i32.and
                        call $fn_21
                        return
                      end
                      local.get 0
                      local.get 2
                      i32.const 45
                      i32.sub
                      i32.const 255
                      i32.and
                      call $fn_21
                      return
                    end
                    local.get 0
                    local.get 2
                    i32.const 41
                    i32.sub
                    i32.const 255
                    i32.and
                    call $fn_21
                    return
                  end
                  local.get 0
                  local.get 2
                  i32.const 37
                  i32.sub
                  i32.const 255
                  i32.and
                  call $fn_21
                  return
                end
                local.get 0
                local.get 2
                i32.const 33
                i32.sub
                i32.const 255
                i32.and
                call $fn_21
                return
              end
              local.get 0
              local.get 2
              i32.const 29
              i32.sub
              i32.const 255
              i32.and
              call $fn_21
              return
            end
            local.get 2
            i32.const 255
            i32.gt_u
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 85
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 4 (;@3;)
                end
                local.get 0
                i32.const 192
                call $fn_21
                br 5 (;@1;)
              end
              local.get 0
              i32.const 193
              call $fn_21
              br 4 (;@1;)
            end
            local.get 0
            i32.const 194
            call $fn_21
            br 3 (;@1;)
          end
          local.get 1
          i32.const 34
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 255
        i32.and
        call $fn_21
        local.get 0
        local.get 2
        i32.const 65535
        i32.and
        call $via_QTS_bjson_encode_26
        return
      end
      local.get 0
      local.get 2
      i32.const 20
      i32.sub
      i32.const 255
      i32.and
      call $fn_21
      return
    end
    local.get 0
    local.get 2
    call $fn_21)
  ;; Function 96
  (func $fn_96 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.sub
          i32.gt_u
          if  ;; label = @4
            i32.const -1
            local.get 0
            local.get 2
            call $fn_203
            br_if 3 (;@1;)
            drop
            local.get 0
            i32.load offset=4
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 3
          i32.add
          local.get 1
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=4
        local.set 3
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      i32.store offset=4
      i32.const 0
    end)
  ;; Function 97
  (func $fn_97 (type 38) (param i32 i32 i32 i32 i32)
    (local i32)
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
    if  ;; label = @1
      local.get 5
      local.get 1
      local.get 2
      local.get 3
      i32.sub
      local.tee 3
      i32.const 256
      local.get 3
      i32.const 256
      i32.lt_u
      local.tee 1
      select
      call $fn_520
      local.get 1
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.const 256
          call $fn_94
          local.get 3
          i32.const 256
          i32.sub
          local.tee 3
          i32.const 255
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 5
      local.get 3
      call $fn_94
    end
    local.get 5
    i32.const 256
    i32.add
    global.set 0)
  ;; Function 98
  (func $fn_98 (type 0) (param i32 i32)
    (local i32 i32)
    local.get 1
    local.get 0
    i32.load offset=52
    local.tee 2
    i32.load offset=284
    i32.ne
    if  ;; label = @1
      local.get 2
      i32.const 256
      i32.add
      local.tee 3
      i32.const 196
      call $fn_21
      local.get 3
      local.get 1
      local.get 0
      i32.load offset=40
      i32.sub
      call $via_QTS_bjson_encode_31
      local.get 2
      local.get 1
      i32.store offset=284
    end)
  ;; Function 99
  (func $fn_99 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    call $via_QTS_Eval_557
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

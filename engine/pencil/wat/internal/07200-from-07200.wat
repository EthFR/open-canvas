  ;; Function 7200
  ;; Initial table slot: 5949
  (func $fn_7200 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=5320
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=5320
    local.get 0
    i32.const 1830076
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1196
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
    i32.const 1830244
    i32.store
    local.get 0
    i32.load offset=1192
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1192
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $fn_774
    call $free)
  ;; Function 7201
  ;; Initial table slot: 5948
  (func $fn_7201 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=5320
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=5320
    local.get 0
    i32.const 1830076
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1196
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
    i32.const 1830244
    i32.store
    local.get 0
    i32.load offset=1192
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1192
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $fn_774)
  ;; Function 7202
  ;; Public source: SkBmpRLECodec::getSampler(bool) | src/codec/SkBmpRLECodec.cpp | match: exact
  ;; Initial table slot: 5951
  (func $fn_7202 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=5320
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      local.get 0
      i32.store offset=8
      local.get 2
      i32.const 1
      i32.store offset=4
      local.get 2
      i32.const 1830220
      i32.store
      local.get 0
      local.get 2
      i32.store offset=5320
    end
    local.get 2)
  ;; Function 7203
  ;; Public source: SkBmpRLECodec::skipRows(int) | src/codec/SkBmpRLECodec.cpp | match: exact
  ;; Initial table slot: 5954
  (func $fn_7203 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=4
    local.get 1
    i32.const 4
    i32.const 3
    call $via_image_encode_to_bytes_560
    local.get 0
    local.get 3
    i32.const 0
    i32.const 0
    local.get 0
    i32.const 180
    i32.add
    local.get 0
    i32.load
    i32.load offset=128
    call_indirect (type 10)
    local.get 3
    call $fn_211
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 1
    i32.eq)
  ;; Function 7204
  ;; Initial table slot: 5953
  (func $fn_7204 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 19
    global.set 0
    local.get 1
    i32.load offset=16
    local.set 5
    block (result i64)  ;; label = @1
      i64.const 1
      local.get 0
      i32.load offset=5316
      local.tee 10
      local.get 0
      i32.load offset=4
      local.tee 14
      i32.gt_s
      br_if 0 (;@1;)
      drop
      i64.const 0
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 14
      local.get 10
      i32.div_s
      i64.extend_i32_u
    end
    local.set 23
    local.get 1
    i32.load
    local.tee 10
    if  ;; label = @1
      local.get 10
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 19
    i32.const 48
    i32.add
    local.tee 14
    local.get 10
    i32.store
    local.get 14
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 14
    local.get 23
    local.get 5
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.store offset=12 align=4
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 5324
            i32.add
            local.set 4
            local.get 5
            local.get 0
            i32.load offset=5324
            local.tee 1
            i32.le_s
            br_if 2 (;@2;)
            local.get 23
            i32.wrap_i64
            local.set 10
            i32.const 0
            br 1 (;@3;)
          end
          local.get 14
          local.get 2
          local.get 3
          local.get 4
          i32.load
          call $fn_1663
          local.get 0
          i32.const 5324
          i32.add
          local.set 4
          local.get 5
          local.get 0
          i32.load offset=5324
          local.tee 1
          i32.le_s
          br_if 1 (;@2;)
          local.get 14
          i32.load offset=12
          local.set 10
          local.get 2
          local.get 1
          local.get 3
          i32.mul
          i32.add
        end
        local.set 2
        local.get 4
        i32.const 0
        i32.store
        local.get 14
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 19
        i32.const 28
        i32.add
        local.tee 12
        local.get 4
        i32.store
        local.get 12
        local.get 14
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 12
        local.get 10
        i64.extend_i32_u
        local.get 5
        local.get 1
        i32.sub
        local.tee 15
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=12 align=4
        local.get 14
        local.get 12
        call $fn_390
        local.get 14
        local.get 12
        i64.load offset=12 align=4
        i64.store offset=12 align=4
        local.get 12
        call $fn_211
        drop
        local.get 14
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 12
        local.get 1
        i32.store
        local.get 12
        local.get 14
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 12
        local.get 14
        i64.load offset=12 align=4
        local.tee 23
        i64.store offset=12 align=4
        i32.const 0
        local.set 1
        local.get 3
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.set 1
            local.get 0
            i32.load offset=200
            i32.eqz
            br_if 0 (;@4;)
            local.get 19
            i32.const 68
            i32.add
            local.tee 10
            local.get 12
            i32.const 6
            call $fn_824
            local.get 10
            i32.load
            local.set 6
            local.get 10
            i32.const 0
            i32.store
            local.get 19
            i32.const 8
            i32.add
            local.tee 5
            local.get 6
            i32.store
            local.get 5
            local.get 10
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 5
            local.get 23
            i64.store offset=12 align=4
            local.get 10
            call $fn_211
            drop
            local.get 12
            local.get 5
            call $fn_390
            local.get 12
            local.get 5
            i64.load offset=12 align=4
            i64.store offset=12 align=4
            local.get 5
            call $fn_211
            drop
            local.get 14
            i32.load offset=4
            i32.const 16
            i32.ne
            br_if 0 (;@4;)
            i32.const 0
            local.set 5
            local.get 14
            i32.load offset=12
            local.tee 1
            i64.extend_i32_s
            local.get 15
            i64.extend_i32_s
            i64.mul
            local.tee 23
            i32.wrap_i64
            local.tee 4
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 1
            i32.const 1073741823
            i32.gt_u
            br_if 1 (;@3;)
            local.get 23
            i64.const 2147483648
            i64.add
            i64.const 4294967295
            i64.gt_u
            br_if 1 (;@3;)
            local.get 4
            i32.const 1073741823
            i32.gt_u
            br_if 1 (;@3;)
            local.get 4
            i32.const 2
            i32.shl
            local.tee 4
            call $allocate_or_abort_207
            local.set 5
            local.get 0
            i32.load offset=1192
            local.set 10
            local.get 0
            local.get 5
            i32.store offset=1192
            local.get 10
            if  ;; label = @5
              local.get 10
              call $free
              local.get 0
              i32.load offset=1192
              local.set 5
            end
            local.get 4
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 4
              memory.fill
            end
            local.get 1
            i32.const 2
            i32.shl
            local.set 4
            local.get 0
            i32.load offset=1192
            local.set 1
          end
          local.get 0
          local.set 6
          local.get 4
          local.set 10
          i32.const 0
          local.set 5
          i32.const 0
          local.set 4
          global.get 0
          i32.const 16
          i32.sub
          local.tee 18
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 12
              i32.load offset=16
              local.tee 15
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=4
              local.set 16
              local.get 6
              i32.const 1212
              i32.add
              local.set 13
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.load offset=5308
                  local.tee 8
                  local.get 6
                  i32.load offset=5312
                  local.tee 0
                  i32.sub
                  local.tee 7
                  i32.const 1
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 7
                  if  ;; label = @8
                    local.get 13
                    local.get 0
                    local.get 13
                    i32.add
                    local.get 7
                    memory.copy
                  end
                  i32.const 0
                  local.set 0
                  local.get 6
                  i32.load offset=148
                  local.tee 9
                  local.get 7
                  local.get 13
                  i32.add
                  local.get 6
                  i32.load offset=5312
                  local.get 9
                  i32.load
                  i32.load offset=8
                  call_indirect (type 5)
                  local.set 9
                  local.get 6
                  i32.const 0
                  i32.store offset=5312
                  local.get 6
                  local.get 7
                  local.get 9
                  i32.add
                  local.tee 8
                  i32.store offset=5308
                  local.get 8
                  i32.const 2
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 4
                  local.set 0
                  br 3 (;@4;)
                end
                local.get 6
                local.get 0
                i32.const 1
                i32.add
                local.tee 9
                i32.store offset=5312
                local.get 0
                local.get 13
                i32.add
                i32.load8_u
                local.set 11
                local.get 6
                local.get 0
                i32.const 2
                i32.add
                local.tee 7
                i32.store offset=5312
                local.get 9
                local.get 13
                i32.add
                i32.load8_u
                local.set 9
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 11
                      i32.eqz
                      if  ;; label = @10
                        local.get 15
                        local.set 0
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 9
                            br_table 3 (;@9;) 8 (;@4;) 0 (;@12;) 1 (;@11;)
                          end
                          block  ;; label = @12
                            local.get 8
                            local.get 7
                            i32.sub
                            local.tee 0
                            i32.const 1
                            i32.gt_u
                            br_if 0 (;@12;)
                            local.get 0
                            if  ;; label = @13
                              local.get 13
                              local.get 7
                              local.get 13
                              i32.add
                              local.get 0
                              memory.copy
                            end
                            i32.const 0
                            local.set 7
                            local.get 6
                            i32.load offset=148
                            local.tee 9
                            local.get 0
                            local.get 13
                            i32.add
                            local.get 6
                            i32.load offset=5312
                            local.get 9
                            i32.load
                            i32.load offset=8
                            call_indirect (type 5)
                            local.set 9
                            local.get 6
                            i32.const 0
                            i32.store offset=5312
                            local.get 6
                            local.get 0
                            local.get 9
                            i32.add
                            local.tee 0
                            i32.store offset=5308
                            local.get 0
                            i32.const 2
                            i32.ge_u
                            br_if 0 (;@12;)
                            local.get 4
                            local.set 0
                            br 8 (;@4;)
                          end
                          local.get 6
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 0
                          i32.store offset=5312
                          local.get 7
                          local.get 13
                          i32.add
                          i32.load8_u
                          local.set 9
                          local.get 6
                          local.get 7
                          i32.const 2
                          i32.add
                          i32.store offset=5312
                          local.get 16
                          local.get 5
                          local.get 9
                          i32.add
                          local.tee 5
                          i32.lt_s
                          if  ;; label = @12
                            local.get 4
                            local.set 0
                            br 8 (;@4;)
                          end
                          local.get 4
                          local.get 0
                          local.get 13
                          i32.add
                          i32.load8_u
                          i32.add
                          local.tee 4
                          local.get 15
                          i32.le_s
                          br_if 4 (;@7;)
                          local.get 6
                          local.get 4
                          local.get 15
                          i32.sub
                          i32.store offset=5324
                          br 6 (;@5;)
                        end
                        block  ;; label = @11
                          local.get 8
                          local.get 7
                          i32.sub
                          local.tee 0
                          block (result i32)  ;; label = @12
                            local.get 6
                            i32.load16_u offset=1182
                            local.tee 8
                            i32.const 15
                            i32.le_u
                            if  ;; label = @13
                              local.get 9
                              i32.const 8
                              local.get 8
                              i32.const 255
                              i32.and
                              i32.div_u
                              local.tee 8
                              i32.add
                              i32.const 1
                              i32.sub
                              i32.const 65535
                              i32.and
                              local.get 8
                              i32.div_u
                              br 1 (;@12;)
                            end
                            local.get 8
                            i32.const 3
                            i32.shr_u
                            local.get 9
                            i32.mul
                          end
                          local.tee 21
                          i32.const 1
                          i32.add
                          i32.const 4194302
                          i32.and
                          local.tee 8
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 0
                          if  ;; label = @12
                            local.get 13
                            local.get 7
                            local.get 13
                            i32.add
                            local.get 0
                            memory.copy
                          end
                          local.get 6
                          i32.load offset=148
                          local.tee 7
                          local.get 0
                          local.get 13
                          i32.add
                          local.get 6
                          i32.load offset=5312
                          local.get 7
                          i32.load
                          i32.load offset=8
                          call_indirect (type 5)
                          local.set 7
                          local.get 6
                          i32.const 0
                          i32.store offset=5312
                          local.get 6
                          local.get 0
                          local.get 7
                          i32.add
                          local.tee 0
                          i32.store offset=5308
                          local.get 0
                          local.get 8
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 4
                          local.set 0
                          br 7 (;@4;)
                        end
                        block  ;; label = @11
                          local.get 5
                          local.get 16
                          i32.ge_s
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 4
                            local.set 0
                            block (result i32)  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 6
                                      i32.load16_u offset=1182
                                      i32.const 4
                                      i32.sub
                                      br_table 0 (;@17;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 1 (;@16;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 13 (;@4;) 2 (;@15;) 13 (;@4;)
                                    end
                                    local.get 6
                                    local.get 6
                                    i32.load offset=5312
                                    local.tee 0
                                    i32.const 1
                                    i32.add
                                    i32.store offset=5312
                                    local.get 6
                                    local.get 1
                                    local.get 10
                                    local.get 12
                                    local.get 5
                                    local.get 4
                                    local.get 0
                                    local.get 13
                                    i32.add
                                    i32.load8_u
                                    local.tee 7
                                    i32.const 4
                                    i32.shr_u
                                    call $fn_3013
                                    local.get 5
                                    i32.const 1
                                    i32.add
                                    local.set 0
                                    local.get 9
                                    i32.const 255
                                    i32.and
                                    i32.const 1
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 0
                                      local.set 5
                                      br 6 (;@11;)
                                    end
                                    local.get 6
                                    local.get 1
                                    local.get 10
                                    local.get 12
                                    local.get 0
                                    local.get 4
                                    local.get 7
                                    i32.const 15
                                    i32.and
                                    call $fn_3013
                                    local.get 5
                                    i32.const 2
                                    i32.add
                                    local.set 5
                                    i32.const 254
                                    br 3 (;@13;)
                                  end
                                  local.get 6
                                  local.get 6
                                  i32.load offset=5312
                                  local.tee 0
                                  i32.const 1
                                  i32.add
                                  i32.store offset=5312
                                  local.get 6
                                  local.get 1
                                  local.get 10
                                  local.get 12
                                  local.get 5
                                  local.get 4
                                  local.get 0
                                  local.get 13
                                  i32.add
                                  i32.load8_u
                                  call $fn_3013
                                  br 1 (;@14;)
                                end
                                local.get 6
                                local.get 6
                                i32.load offset=5312
                                local.tee 8
                                i32.const 1
                                i32.add
                                local.tee 0
                                i32.store offset=5312
                                local.get 8
                                local.get 13
                                i32.add
                                i32.load8_u
                                local.set 7
                                local.get 6
                                local.get 8
                                i32.const 2
                                i32.add
                                local.tee 11
                                i32.store offset=5312
                                local.get 0
                                local.get 13
                                i32.add
                                i32.load8_u
                                local.set 0
                                local.get 6
                                local.get 8
                                i32.const 3
                                i32.add
                                i32.store offset=5312
                                local.get 11
                                local.get 13
                                i32.add
                                i32.load8_u
                                local.set 8
                                block  ;; label = @15
                                  local.get 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 5
                                  local.get 6
                                  i32.load offset=5316
                                  local.tee 11
                                  i32.const 2
                                  i32.div_s
                                  local.tee 17
                                  i32.lt_s
                                  br_if 0 (;@15;)
                                  local.get 5
                                  local.get 11
                                  i32.div_s
                                  local.tee 20
                                  local.get 12
                                  i32.load offset=12
                                  i32.ge_s
                                  br_if 0 (;@15;)
                                  local.get 5
                                  local.get 17
                                  i32.sub
                                  local.get 11
                                  i32.rem_s
                                  br_if 0 (;@15;)
                                  local.get 12
                                  i32.load offset=16
                                  local.get 4
                                  i32.const -1
                                  i32.xor
                                  i32.add
                                  local.get 4
                                  local.get 6
                                  i32.load offset=1184
                                  select
                                  local.set 17
                                  local.get 20
                                  local.set 11
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 12
                                        i32.load offset=4
                                        i32.const 2
                                        i32.sub
                                        br_table 2 (;@16;) 3 (;@15;) 0 (;@18;) 3 (;@15;) 1 (;@17;) 3 (;@15;)
                                      end
                                      local.get 1
                                      local.get 10
                                      local.get 17
                                      i32.mul
                                      i32.add
                                      local.get 11
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.get 0
                                      i32.const 8
                                      i32.shl
                                      local.get 8
                                      i32.or
                                      local.get 7
                                      i32.const 16
                                      i32.shl
                                      i32.or
                                      i32.const -16777216
                                      i32.or
                                      i32.store
                                      br 2 (;@15;)
                                    end
                                    local.get 1
                                    local.get 10
                                    local.get 17
                                    i32.mul
                                    i32.add
                                    local.get 11
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.get 0
                                    i32.const 8
                                    i32.shl
                                    local.get 8
                                    i32.const 16
                                    i32.shl
                                    i32.or
                                    local.get 7
                                    i32.or
                                    i32.const -16777216
                                    i32.or
                                    i32.store
                                    br 1 (;@15;)
                                  end
                                  local.get 1
                                  local.get 10
                                  local.get 17
                                  i32.mul
                                  i32.add
                                  local.get 11
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  local.get 0
                                  i32.const 3
                                  i32.shl
                                  i32.const 2016
                                  i32.and
                                  local.get 8
                                  i32.const 8
                                  i32.shl
                                  i32.const 63488
                                  i32.and
                                  i32.or
                                  local.get 7
                                  i32.const 3
                                  i32.shr_u
                                  i32.or
                                  i32.store16
                                end
                              end
                              local.get 5
                              i32.const 1
                              i32.add
                              local.set 5
                              i32.const 255
                            end
                            local.get 9
                            i32.add
                            local.tee 9
                            i32.const 255
                            i32.and
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 5
                            local.get 16
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 21
                        i32.const 1
                        i32.and
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 6
                        local.get 6
                        i32.load offset=5312
                        i32.const 1
                        i32.add
                        i32.store offset=5312
                        br 3 (;@7;)
                      end
                      local.get 16
                      local.get 5
                      local.get 11
                      i32.add
                      local.tee 0
                      local.get 0
                      local.get 16
                      i32.gt_s
                      select
                      local.set 0
                      local.get 6
                      i32.load16_u offset=1182
                      local.tee 11
                      i32.const 24
                      i32.eq
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          local.get 7
                          i32.sub
                          local.tee 8
                          i32.const 1
                          i32.gt_u
                          br_if 0 (;@11;)
                          local.get 8
                          if  ;; label = @12
                            local.get 13
                            local.get 7
                            local.get 13
                            i32.add
                            local.get 8
                            memory.copy
                          end
                          i32.const 0
                          local.set 7
                          local.get 6
                          i32.load offset=148
                          local.tee 11
                          local.get 8
                          local.get 13
                          i32.add
                          local.get 6
                          i32.load offset=5312
                          local.get 11
                          i32.load
                          i32.load offset=8
                          call_indirect (type 5)
                          local.set 11
                          local.get 6
                          i32.const 0
                          i32.store offset=5312
                          local.get 6
                          local.get 8
                          local.get 11
                          i32.add
                          local.tee 8
                          i32.store offset=5308
                          local.get 8
                          i32.const 2
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 4
                          local.set 0
                          br 7 (;@4;)
                        end
                        local.get 6
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 11
                        i32.store offset=5312
                        local.get 7
                        local.get 13
                        i32.add
                        i32.load8_u
                        local.set 8
                        local.get 6
                        local.get 7
                        i32.const 2
                        i32.add
                        i32.store offset=5312
                        local.get 5
                        local.get 16
                        i32.ge_s
                        br_if 3 (;@7;)
                        local.get 1
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 11
                        local.get 13
                        i32.add
                        i32.load8_u
                        local.tee 7
                        local.get 8
                        i32.const 8
                        i32.shl
                        local.tee 11
                        local.get 9
                        i32.const 16
                        i32.shl
                        i32.or
                        i32.or
                        i32.const -16777216
                        i32.or
                        local.set 17
                        local.get 7
                        i32.const 8
                        i32.shl
                        i32.const 63488
                        i32.and
                        local.get 8
                        i32.const 3
                        i32.shl
                        i32.const 2016
                        i32.and
                        local.get 9
                        i32.const 3
                        i32.shr_u
                        i32.or
                        i32.or
                        local.set 8
                        local.get 7
                        i32.const 16
                        i32.shl
                        local.get 9
                        i32.or
                        local.get 11
                        i32.or
                        i32.const -16777216
                        i32.or
                        local.set 11
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 5
                            local.get 6
                            i32.load offset=5316
                            local.tee 20
                            local.tee 7
                            i32.const 2
                            i32.div_s
                            local.tee 9
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 12
                            i32.load offset=12
                            local.get 5
                            local.get 7
                            i32.div_s
                            i32.le_s
                            br_if 0 (;@12;)
                            local.get 5
                            local.get 9
                            i32.sub
                            local.get 7
                            i32.rem_s
                            br_if 0 (;@12;)
                            local.get 12
                            i32.load offset=16
                            local.get 4
                            i32.const -1
                            i32.xor
                            i32.add
                            local.get 4
                            local.get 6
                            i32.load offset=1184
                            select
                            local.set 7
                            local.get 5
                            local.get 20
                            i32.div_s
                            local.set 9
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 12
                                  i32.load offset=4
                                  i32.const 2
                                  i32.sub
                                  br_table 2 (;@13;) 3 (;@12;) 0 (;@15;) 3 (;@12;) 1 (;@14;) 3 (;@12;)
                                end
                                local.get 1
                                local.get 7
                                local.get 10
                                i32.mul
                                i32.add
                                local.get 9
                                i32.const 2
                                i32.shl
                                i32.add
                                local.get 17
                                i32.store
                                br 2 (;@12;)
                              end
                              local.get 1
                              local.get 7
                              local.get 10
                              i32.mul
                              i32.add
                              local.get 9
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 11
                              i32.store
                              br 1 (;@12;)
                            end
                            local.get 1
                            local.get 7
                            local.get 10
                            i32.mul
                            i32.add
                            local.get 9
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 8
                            i32.store16
                          end
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 0
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                        br 3 (;@7;)
                      end
                      local.get 18
                      local.get 9
                      i32.store8 offset=15
                      local.get 18
                      local.get 9
                      i32.store8 offset=14
                      local.get 11
                      i32.const 4
                      i32.eq
                      if  ;; label = @10
                        local.get 18
                        local.get 9
                        i32.const 15
                        i32.and
                        i32.store8 offset=15
                        local.get 18
                        local.get 9
                        i32.const 4
                        i32.shr_u
                        i32.store8 offset=14
                      end
                      local.get 5
                      local.get 16
                      i32.ge_s
                      br_if 2 (;@7;)
                      i32.const 0
                      local.set 9
                      local.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 0
                        local.get 5
                        i32.gt_s
                        select
                        local.set 5
                        br 3 (;@7;)
                      end
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          local.get 6
                          i32.load offset=5316
                          local.tee 11
                          local.tee 7
                          i32.const 2
                          i32.div_s
                          local.tee 8
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 12
                          i32.load offset=12
                          local.get 5
                          local.get 7
                          i32.div_s
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 5
                          local.get 8
                          i32.sub
                          local.get 7
                          i32.rem_s
                          br_if 0 (;@11;)
                          local.get 18
                          i32.const 14
                          i32.add
                          local.get 9
                          i32.add
                          i32.load8_u
                          local.set 7
                          local.get 12
                          i32.load offset=16
                          local.get 4
                          i32.const -1
                          i32.xor
                          i32.add
                          local.get 4
                          local.get 6
                          i32.load offset=1184
                          select
                          local.set 8
                          local.get 5
                          local.get 11
                          i32.div_s
                          local.set 11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 12
                              i32.load offset=4
                              i32.const 2
                              i32.sub
                              br_table 1 (;@12;) 2 (;@11;) 0 (;@13;) 2 (;@11;) 0 (;@13;) 2 (;@11;)
                            end
                            local.get 1
                            local.get 8
                            local.get 10
                            i32.mul
                            i32.add
                            local.get 11
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 6
                            i32.load offset=1196
                            i32.load offset=8
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            i32.store
                            br 1 (;@11;)
                          end
                          local.get 1
                          local.get 8
                          local.get 10
                          i32.mul
                          i32.add
                          local.get 11
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 6
                          i32.load offset=1196
                          i32.load offset=8
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 7
                          i32.const 8
                          i32.shl
                          i32.const 63488
                          i32.and
                          local.get 7
                          i32.const 5
                          i32.shr_u
                          i32.const 2016
                          i32.and
                          i32.or
                          local.get 7
                          i32.const 19
                          i32.shr_u
                          i32.const 31
                          i32.and
                          i32.or
                          i32.store16
                        end
                        local.get 9
                        i32.const 1
                        i32.xor
                        local.set 9
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 0
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      br 2 (;@7;)
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    i32.const 0
                    local.set 5
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 0
                  local.get 5
                  i32.gt_s
                  select
                  local.set 5
                end
                local.get 4
                local.get 15
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 15
            local.set 0
          end
          local.get 18
          i32.const 16
          i32.add
          global.set 0
          local.get 0
          local.set 5
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=200
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 6
            local.get 2
            local.get 1
            local.get 14
            i32.load offset=12
            call $fn_1086
            local.get 2
            local.get 3
            i32.add
            local.set 2
            local.get 1
            local.get 10
            i32.add
            local.set 1
            local.get 22
            i32.const 1
            i32.add
            local.tee 22
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 12
        call $fn_211
        drop
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      local.get 5
      i32.sub
      i32.store
    end
    local.get 14
    call $fn_211
    drop
    local.get 19
    i32.const 80
    i32.add
    global.set 0
    local.get 5)
  ;; Function 7205
  ;; Initial table slot: 5952
  (func $fn_7205 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 9
    local.set 10
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=5324
      local.get 0
      i32.const 1
      i32.store offset=5316
      i32.const 6
      local.set 10
      i32.const 6
      local.get 1
      i32.load offset=4
      local.get 0
      i32.load offset=200
      select
      local.set 3
      global.get 0
      i32.const 1024
      i32.sub
      local.tee 7
      global.set 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.tee 1
            i32.load16_u offset=1182
            local.tee 0
            i32.const 9
            i32.ge_u
            if  ;; label = @5
              local.get 1
              i32.load offset=1208
              local.set 2
              br 1 (;@4;)
            end
            i32.const 1
            local.get 0
            i32.shl
            local.tee 5
            local.get 1
            i32.load offset=1200
            local.tee 0
            local.get 0
            local.get 5
            i32.gt_u
            select
            local.get 5
            local.get 0
            select
            local.tee 2
            local.get 1
            i32.load offset=1204
            i32.mul
            local.tee 4
            call $allocate_or_abort_207
            local.set 6
            local.get 1
            i32.load offset=148
            local.tee 0
            local.get 6
            local.get 4
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            local.get 4
            i32.ne
            br_if 1 (;@3;)
            i32.const 0
            local.set 0
            block  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 6
                i32.const 2
                i32.add
                local.set 8
                local.get 6
                i32.const 1
                i32.add
                local.set 9
                i32.const 5946
                i32.const 5947
                local.get 3
                i32.const 6
                i32.eq
                select
                local.set 11
                loop  ;; label = @7
                  local.get 7
                  local.get 0
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 255
                  local.get 8
                  local.get 1
                  i32.load offset=1204
                  local.get 0
                  i32.mul
                  local.tee 3
                  i32.add
                  i32.load8_u
                  local.get 3
                  local.get 9
                  i32.add
                  i32.load8_u
                  local.get 3
                  local.get 6
                  i32.add
                  i32.load8_u
                  local.get 11
                  call_indirect (type 8)
                  i32.store
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 2
                local.tee 0
                local.get 5
                i32.ge_u
                br_if 1 (;@5;)
              end
              block  ;; label = @6
                local.get 5
                local.get 2
                i32.sub
                local.tee 8
                i32.const 4
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 0
                local.get 8
                i32.const -4
                i32.and
                local.tee 9
                i32.add
                local.set 2
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  local.get 7
                  local.get 0
                  local.get 3
                  i32.add
                  i32.const 2
                  i32.shl
                  i32.add
                  v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
                  v128.store align=4
                  local.get 3
                  i32.const 4
                  i32.add
                  local.tee 3
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 8
                local.get 9
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 7
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                i32.const -16777216
                i32.store
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
            end
            i32.const 16
            call $allocate_or_abort_207
            local.get 7
            local.get 5
            call $fn_3037
            local.set 2
            local.get 1
            i32.load offset=1196
            local.set 0
            local.get 1
            local.get 2
            i32.store offset=1196
            block  ;; label = @5
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 6
            call $free
            i32.const 0
            local.get 1
            i32.load offset=1208
            local.tee 2
            local.get 4
            i32.lt_u
            br_if 2 (;@2;)
            drop
          end
          local.get 1
          i32.load offset=148
          local.tee 0
          i32.const 0
          local.get 2
          local.get 4
          i32.sub
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          local.get 1
          i32.load offset=1208
          local.get 4
          i32.sub
          i32.eq
          br 1 (;@2;)
        end
        local.get 6
        call $free
        i32.const 0
      end
      local.get 7
      i32.const 1024
      i32.add
      global.set 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=148
      local.tee 0
      local.get 1
      i32.const 1212
      i32.add
      i32.const 4096
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      local.tee 0
      i32.store offset=5308
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 10
      local.get 1
      i32.const 0
      i32.store offset=5312
    end
    local.get 10)
  ;; Function 7206
  ;; Public source: SkBmpRLECodec::onGetPixels(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&, int*) | src/codec/SkBmpRLECodec.cpp | match: exact
  ;; Initial table slot: 5950
  (func $fn_7206 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 4
    i32.load offset=4
    if  ;; label = @1
      i32.const 9
      return
    end
    local.get 0
    local.get 1
    local.get 4
    local.get 0
    i32.load
    i32.load offset=124
    call_indirect (type 5)
    local.tee 6
    if (result i32)  ;; label = @1
      local.get 6
    else
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 0
      i32.load
      i32.load offset=128
      call_indirect (type 10)
      local.get 1
      i32.load offset=16
      local.tee 0
      i32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 5
      local.get 0
      i32.store
      i32.const 1
    end)
  ;; Function 7207
  ;; Public source: portable::css_lab_to_xyz(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 393
  (func $fn_7207 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 5
    v128.const i32x4 0x3b03126f 0x3b03126f 0x3b03126f 0x3b03126f
    f32x4.mul
    local.get 4
    v128.const i32x4 0x41800000 0x41800000 0x41800000 0x41800000
    f32x4.add
    v128.const i32x4 0x3c0d3dcb 0x3c0d3dcb 0x3c0d3dcb 0x3c0d3dcb
    f32x4.mul
    local.tee 5
    f32x4.add
    local.tee 12
    local.get 12
    local.get 12
    f32x4.mul
    f32x4.mul
    local.tee 13
    local.get 12
    v128.const i32x4 0x42e80000 0x42e80000 0x42e80000 0x42e80000
    f32x4.mul
    v128.const i32x4 0xc1800000 0xc1800000 0xc1800000 0xc1800000
    f32x4.add
    v128.const i32x4 0x3a911aa6 0x3a911aa6 0x3a911aa6 0x3a911aa6
    f32x4.mul
    local.get 13
    v128.const i32x4 0x3c111aa7 0x3c111aa7 0x3c111aa7 0x3c111aa7
    f32x4.gt
    v128.bitselect
    v128.const i32x4 0x3f76dc14 0x3f76dc14 0x3f76dc14 0x3f76dc14
    f32x4.mul
    local.get 5
    local.get 5
    local.get 5
    f32x4.mul
    f32x4.mul
    local.get 4
    v128.const i32x4 0x3a911aa6 0x3a911aa6 0x3a911aa6 0x3a911aa6
    f32x4.mul
    local.get 4
    v128.const i32x4 0x41000001 0x41000001 0x41000001 0x41000001
    f32x4.gt
    v128.bitselect
    local.get 5
    local.get 6
    v128.const i32x4 0xbba3d70a 0xbba3d70a 0xbba3d70a 0xbba3d70a
    f32x4.mul
    f32x4.add
    local.tee 4
    local.get 4
    local.get 4
    f32x4.mul
    f32x4.mul
    local.tee 5
    local.get 4
    v128.const i32x4 0x42e80000 0x42e80000 0x42e80000 0x42e80000
    f32x4.mul
    v128.const i32x4 0xc1800000 0xc1800000 0xc1800000 0xc1800000
    f32x4.add
    v128.const i32x4 0x3a911aa6 0x3a911aa6 0x3a911aa6 0x3a911aa6
    f32x4.mul
    local.get 5
    v128.const i32x4 0x3c111aa7 0x3c111aa7 0x3c111aa7 0x3c111aa7
    f32x4.gt
    v128.bitselect
    v128.const i32x4 0x3f533a0d 0x3f533a0d 0x3f533a0d 0x3f533a0d
    f32x4.mul
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7208
  ;; Public source: SkBmpMaskCodec::getSampler(bool) | src/codec/SkBmpMaskCodec.cpp | match: exact
  ;; Initial table slot: 5943
  (func $fn_7208 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=1204)
  ;; Function 7209
  ;; Public source: SkBmpMaskCodec::~SkBmpMaskCodec() | match: likely
  ;; Initial table slot: 5941
  (func $fn_7209 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=1204
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1204
    local.get 0
    i32.const 1829932
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=1200
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1200
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $fn_1908
    call $free)
  ;; Function 7210
  ;; Public source: SkBmpMaskCodec::~SkBmpMaskCodec() | src/codec/SkBmpMaskCodec.cpp | match: exact
  ;; Initial table slot: 5940
  (func $fn_7210 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1204
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1204
    local.get 0
    i32.const 1829932
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=1200
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1200
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    call $fn_1908)
  ;; Function 7211
  ;; Public source: SkBmpMaskCodec::decodeRows(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&) | src/codec/SkBmpMaskCodec.cpp | match: exact
  ;; Initial table slot: 5945
  (func $fn_7211 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 4
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=1196
      local.set 6
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=148
        local.tee 5
        local.get 6
        local.get 0
        i32.load offset=1188
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        local.get 0
        i32.load offset=1188
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        local.get 3
        local.get 4
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        local.get 1
        local.get 0
        i32.load offset=1184
        select
        i32.mul
        i32.add
        local.set 7
        local.get 0
        i32.load offset=1204
        local.set 5
        block  ;; label = @3
          local.get 0
          i32.load offset=200
          if  ;; label = @4
            local.get 0
            i32.load offset=1192
            local.get 6
            local.get 5
            i32.load offset=20
            local.get 5
            i32.load offset=8
            local.get 5
            i32.load offset=32
            local.get 5
            i32.load offset=24
            local.get 5
            i32.load offset=12
            call_indirect (type 11)
            local.get 0
            local.get 7
            local.get 0
            i32.load offset=1192
            local.get 0
            i32.load offset=1204
            i32.load offset=20
            call $fn_1086
            br 1 (;@3;)
          end
          local.get 7
          local.get 6
          local.get 5
          i32.load offset=20
          local.get 5
          i32.load offset=8
          local.get 5
          i32.load offset=32
          local.get 5
          i32.load offset=24
          local.get 5
          i32.load offset=12
          call_indirect (type 11)
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 4
      local.set 1
    end
    local.get 1
    local.get 4
    local.get 1
    local.get 4
    i32.lt_s
    select)
  ;; Function 7212
  ;; Initial table slot: 5944
  (func $fn_7212 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      i32.const -1
      local.get 1
      i32.load offset=12
      local.tee 4
      i32.const 2
      i32.shl
      local.get 4
      i32.const 1073741823
      i32.gt_u
      select
      call $allocate_or_abort_207
      local.set 3
      local.get 0
      i32.load offset=1192
      local.set 4
      local.get 0
      local.get 3
      i32.store offset=1192
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    local.get 1
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 6
    i32.const 32
    i32.add
    local.tee 4
    local.get 3
    i32.store
    local.get 4
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 4
    local.get 1
    i64.load offset=12 align=4
    local.tee 8
    i64.store offset=12 align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 52
      i32.add
      local.tee 5
      local.get 4
      i32.const 6
      call $fn_824
      local.get 5
      i32.load
      local.set 7
      local.get 5
      i32.const 0
      i32.store
      local.get 6
      i32.const 12
      i32.add
      local.tee 3
      local.get 7
      i32.store
      local.get 3
      local.get 5
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 3
      local.get 8
      i64.store offset=12 align=4
      local.get 5
      call $fn_211
      drop
      local.get 4
      local.get 3
      call $fn_390
      local.get 4
      local.get 3
      i64.load offset=12 align=4
      i64.store offset=12 align=4
      local.get 3
      call $fn_211
      drop
      local.get 1
      i32.load offset=8
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i64.load offset=12 align=4
      local.set 8
      local.get 5
      local.get 4
      i32.const 3
      call $fn_858
      local.get 5
      i32.load
      local.set 1
      local.get 5
      i32.const 0
      i32.store
      local.get 3
      local.get 1
      i32.store
      local.get 3
      local.get 5
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 3
      local.get 8
      i64.store offset=12 align=4
      local.get 5
      call $fn_211
      drop
      local.get 4
      local.get 3
      call $fn_390
      local.get 4
      local.get 3
      i64.load offset=12 align=4
      i64.store offset=12 align=4
      local.get 3
      call $fn_211
      drop
    end
    local.get 0
    i32.load offset=16
    i32.eqz
    local.set 5
    local.get 0
    i32.load offset=1200
    local.set 7
    i32.const 0
    local.set 1
    i32.const 0
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load16_u offset=1182
              i32.const 16
              i32.sub
              br_table 0 (;@5;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 1 (;@4;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 4 (;@1;) 2 (;@3;) 4 (;@1;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load offset=4
                  i32.const 2
                  i32.sub
                  br_table 2 (;@5;) 5 (;@2;) 0 (;@7;) 5 (;@2;) 1 (;@6;) 5 (;@2;)
                end
                local.get 5
                if  ;; label = @7
                  i32.const 5916
                  local.set 1
                  br 5 (;@2;)
                end
                i32.const 5917
                i32.const 5918
                i32.const 0
                local.get 4
                i32.load offset=8
                local.tee 1
                i32.const 2
                i32.eq
                select
                local.get 1
                i32.const 3
                i32.eq
                select
                local.set 1
                br 4 (;@2;)
              end
              local.get 5
              if  ;; label = @6
                i32.const 5919
                local.set 1
                br 4 (;@2;)
              end
              i32.const 5920
              i32.const 5921
              i32.const 0
              local.get 4
              i32.load offset=8
              local.tee 1
              i32.const 2
              i32.eq
              select
              local.get 1
              i32.const 3
              i32.eq
              select
              local.set 1
              br 3 (;@2;)
            end
            i32.const 5922
            local.set 1
            br 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.load offset=4
                i32.const 2
                i32.sub
                br_table 2 (;@4;) 4 (;@2;) 0 (;@6;) 4 (;@2;) 1 (;@5;) 4 (;@2;)
              end
              local.get 5
              if  ;; label = @6
                i32.const 5923
                local.set 1
                br 4 (;@2;)
              end
              i32.const 5924
              i32.const 5925
              i32.const 0
              local.get 4
              i32.load offset=8
              local.tee 1
              i32.const 2
              i32.eq
              select
              local.get 1
              i32.const 3
              i32.eq
              select
              local.set 1
              br 3 (;@2;)
            end
            local.get 5
            if  ;; label = @5
              i32.const 5926
              local.set 1
              br 3 (;@2;)
            end
            i32.const 5927
            i32.const 5928
            i32.const 0
            local.get 4
            i32.load offset=8
            local.tee 1
            i32.const 2
            i32.eq
            select
            local.get 1
            i32.const 3
            i32.eq
            select
            local.set 1
            br 2 (;@2;)
          end
          i32.const 5929
          local.set 1
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=4
              i32.const 2
              i32.sub
              br_table 2 (;@3;) 3 (;@2;) 0 (;@5;) 3 (;@2;) 1 (;@4;) 3 (;@2;)
            end
            local.get 5
            if  ;; label = @5
              i32.const 5930
              local.set 1
              br 3 (;@2;)
            end
            i32.const 5931
            i32.const 5932
            i32.const 0
            local.get 4
            i32.load offset=8
            local.tee 1
            i32.const 2
            i32.eq
            select
            local.get 1
            i32.const 3
            i32.eq
            select
            local.set 1
            br 2 (;@2;)
          end
          local.get 5
          if  ;; label = @4
            i32.const 5933
            local.set 1
            br 2 (;@2;)
          end
          i32.const 5934
          i32.const 5935
          i32.const 0
          local.get 4
          i32.load offset=8
          local.tee 1
          i32.const 2
          i32.eq
          select
          local.get 1
          i32.const 3
          i32.eq
          select
          local.set 1
          br 1 (;@2;)
        end
        i32.const 5936
        local.set 1
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          local.get 4
          i32.load offset=12
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=8
        local.get 2
        i32.load
        local.tee 2
        i32.sub
      end
      local.set 5
      i32.const 36
      call $allocate_or_abort_207
      local.tee 3
      local.get 2
      i32.store offset=32
      local.get 3
      local.get 2
      i32.store offset=28
      local.get 3
      i32.const 1
      i32.store offset=24
      local.get 3
      local.get 5
      i32.store offset=20
      local.get 3
      local.get 5
      i32.store offset=16
      local.get 3
      local.get 1
      i32.store offset=12
      local.get 3
      local.get 7
      i32.store offset=8
      local.get 3
      i32.const 1
      i32.store offset=4
      local.get 3
      i32.const 1829908
      i32.store
    end
    local.get 0
    i32.load offset=1204
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=1204
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    call $fn_211
    drop
    local.get 6
    i32.const -64
    i32.sub
    global.set 0
    i32.const 0)
  ;; Function 7213
  ;; Public source: SkMaskSwizzler::onSetSampleX(int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5939
  (func $fn_7213 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.store offset=24
    local.get 0
    local.get 0
    i32.load offset=28
    local.get 1
    i32.const 2
    i32.div_s
    i32.add
    i32.store offset=32
    local.get 0
    i32.load offset=16
    local.tee 2
    local.get 1
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=20
      i32.const 1
      return
    end
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=20
      i32.const 0
      return
    end
    local.get 0
    local.get 2
    local.get 1
    i32.div_s
    local.tee 0
    i32.store offset=20
    local.get 0)
  ;; Function 7214
  ;; Initial table slot: 5936
  (func $fn_7214 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 2
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load
        local.tee 5
        call $fn_618
        local.set 7
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_617
        i32.const 3
        i32.shl
        i32.const 2016
        i32.and
        local.get 7
        i32.const 8
        i32.shl
        i32.const 63488
        i32.and
        i32.or
        local.get 3
        local.get 5
        call $fn_616
        i32.const 3
        i32.shr_u
        i32.or
        i32.store16
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7215
  ;; Initial table slot: 5935
  (func $fn_7215 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 2
      i32.shl
      local.set 9
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load
        local.tee 5
        call $fn_618
        local.set 7
        local.get 3
        local.get 5
        call $fn_617
        local.set 6
        local.get 3
        local.get 5
        call $fn_616
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_947
        local.tee 5
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 8
          i32.shl
          local.get 7
          i32.const 16
          i32.shl
          i32.or
          local.get 8
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 5
          local.get 6
          i32.mul
          i32.const 128
          i32.add
          local.tee 6
          i32.const 8
          i32.shr_u
          local.get 6
          i32.add
          i32.const 261888
          i32.and
          local.get 5
          local.get 7
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 5
          i32.const 24
          i32.shl
          i32.or
          i32.or
          local.get 5
          local.get 8
          i32.mul
          i32.const 128
          i32.add
          local.tee 5
          i32.const 8
          i32.shr_u
          local.get 5
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
        end
        i32.store
        local.get 4
        local.get 9
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7216
  ;; Public source: swizzle_mask32_to_bgra_unpremul(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5934
  (func $fn_7216 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 2
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load
        local.tee 5
        call $fn_618
        local.set 7
        local.get 3
        local.get 5
        call $fn_617
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_616
        local.get 3
        local.get 5
        call $fn_947
        i32.const 24
        i32.shl
        local.get 7
        i32.const 16
        i32.shl
        i32.or
        local.get 8
        i32.const 8
        i32.shl
        i32.or
        i32.or
        i32.store
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7217
  ;; Public source: swizzle_mask32_to_bgra_opaque(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5933
  (func $fn_7217 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 2
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load
        local.tee 5
        call $fn_618
        local.set 7
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_617
        i32.const 8
        i32.shl
        local.get 7
        i32.const 16
        i32.shl
        i32.or
        local.get 3
        local.get 5
        call $fn_616
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7218
  ;; Public source: portable::hsl_to_rgb(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 392
  (func $fn_7218 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 6
    local.get 5
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 6
    local.get 6
    f32x4.add
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.add
    f32x4.abs
    f32x4.sub
    f32x4.mul
    local.tee 5
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.add
    local.tee 12
    local.get 12
    f32x4.floor
    f32x4.sub
    v128.const i32x4 0x40c00000 0x40c00000 0x40c00000 0x40c00000
    f32x4.mul
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.abs
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    local.tee 12
    v128.const i32x4 0xbf000000 0xbf000000 0xbf000000 0xbf000000
    f32x4.add
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    local.get 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    f32x4.mul
    f32x4.add
    local.get 6
    local.get 5
    local.get 4
    v128.const i32x4 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab 0x3f2aaaab
    f32x4.add
    local.tee 12
    local.get 12
    f32x4.floor
    f32x4.sub
    v128.const i32x4 0x40c00000 0x40c00000 0x40c00000 0x40c00000
    f32x4.mul
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.abs
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    local.tee 12
    v128.const i32x4 0xbf000000 0xbf000000 0xbf000000 0xbf000000
    f32x4.add
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    local.get 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    f32x4.mul
    f32x4.add
    local.get 6
    local.get 5
    local.get 4
    v128.const i32x4 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab
    f32x4.add
    local.tee 4
    local.get 4
    f32x4.floor
    f32x4.sub
    v128.const i32x4 0x40c00000 0x40c00000 0x40c00000 0x40c00000
    f32x4.mul
    v128.const i32x4 0xc0400000 0xc0400000 0xc0400000 0xc0400000
    f32x4.add
    f32x4.abs
    v128.const i32x4 0xbf800000 0xbf800000 0xbf800000 0xbf800000
    f32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.pmax
    local.tee 4
    v128.const i32x4 0xbf000000 0xbf000000 0xbf000000 0xbf000000
    f32x4.add
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.lt
    v128.bitselect
    f32x4.mul
    f32x4.add
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7219
  ;; Initial table slot: 5932
  (func $fn_7219 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 2
      i32.shl
      local.set 9
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load
        local.tee 5
        call $fn_618
        local.set 7
        local.get 3
        local.get 5
        call $fn_617
        local.set 6
        local.get 3
        local.get 5
        call $fn_616
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_947
        local.tee 5
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 16
          i32.shl
          local.get 6
          i32.const 8
          i32.shl
          i32.or
          local.get 7
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 5
          local.get 6
          i32.mul
          i32.const 128
          i32.add
          local.tee 6
          i32.const 8
          i32.shr_u
          local.get 6
          i32.add
          i32.const 261888
          i32.and
          local.get 5
          local.get 8
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 5
          i32.const 24
          i32.shl
          local.get 5
          local.get 7
          i32.mul
          i32.const 128
          i32.add
          local.tee 5
          i32.const 8
          i32.shr_u
          local.get 5
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
          i32.or
          i32.or
        end
        i32.store
        local.get 4
        local.get 9
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7220
  ;; Public source: swizzle_mask32_to_rgba_unpremul(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5931
  (func $fn_7220 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 2
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load
        local.tee 5
        call $fn_618
        local.set 7
        local.get 3
        local.get 5
        call $fn_617
        local.set 8
        local.get 3
        local.get 5
        call $fn_616
        local.set 9
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        local.get 5
        call $fn_947
        i32.const 24
        i32.shl
        i32.or
        local.get 8
        i32.const 8
        i32.shl
        i32.or
        local.get 9
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7221
  ;; Public source: swizzle_mask32_to_rgba_opaque(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5930
  (func $fn_7221 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 2
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 4
        i32.load
        local.tee 5
        call $fn_618
        local.get 3
        local.get 5
        call $fn_617
        i32.const 8
        i32.shl
        i32.or
        local.get 3
        local.get 5
        call $fn_616
        i32.const 16
        i32.shl
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7222
  ;; Initial table slot: 5929
  (func $fn_7222 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 5
      i32.const 3
      i32.mul
      local.set 6
      local.get 1
      local.get 4
      i32.const 3
      i32.mul
      i32.add
      local.set 5
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.load16_u align=1
        local.get 5
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.tee 1
        call $fn_618
        local.set 7
        local.get 0
        local.get 4
        i32.const 1
        i32.shl
        i32.add
        local.get 3
        local.get 1
        call $fn_617
        i32.const 3
        i32.shl
        i32.const 2016
        i32.and
        local.get 7
        i32.const 8
        i32.shl
        i32.const 63488
        i32.and
        i32.or
        local.get 3
        local.get 1
        call $fn_616
        i32.const 3
        i32.shr_u
        i32.or
        i32.store16
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7223
  ;; Initial table slot: 5928
  (func $fn_7223 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 5
      i32.const 3
      i32.mul
      local.set 9
      local.get 1
      local.get 4
      i32.const 3
      i32.mul
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.load16_u align=1
        local.get 5
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.tee 4
        call $fn_618
        local.set 7
        local.get 3
        local.get 4
        call $fn_617
        local.set 6
        local.get 3
        local.get 4
        call $fn_616
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 4
        call $fn_947
        local.tee 4
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 8
          i32.shl
          local.get 7
          i32.const 16
          i32.shl
          i32.or
          local.get 8
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 4
          local.get 6
          i32.mul
          i32.const 128
          i32.add
          local.tee 6
          i32.const 8
          i32.shr_u
          local.get 6
          i32.add
          i32.const 261888
          i32.and
          local.get 4
          local.get 7
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 4
          i32.const 24
          i32.shl
          i32.or
          i32.or
          local.get 4
          local.get 8
          i32.mul
          i32.const 128
          i32.add
          local.tee 4
          i32.const 8
          i32.shr_u
          local.get 4
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
        end
        i32.store
        local.get 5
        local.get 9
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7224
  ;; Public source: swizzle_mask24_to_bgra_unpremul(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5927
  (func $fn_7224 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 5
      i32.const 3
      i32.mul
      local.set 6
      local.get 1
      local.get 4
      i32.const 3
      i32.mul
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.load16_u align=1
        local.get 5
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.tee 4
        call $fn_618
        local.set 7
        local.get 3
        local.get 4
        call $fn_617
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 4
        call $fn_616
        local.get 3
        local.get 4
        call $fn_947
        i32.const 24
        i32.shl
        local.get 7
        i32.const 16
        i32.shl
        i32.or
        local.get 8
        i32.const 8
        i32.shl
        i32.or
        i32.or
        i32.store
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7225
  ;; Public source: swizzle_mask24_to_bgra_opaque(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5926
  (func $fn_7225 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 5
      i32.const 3
      i32.mul
      local.set 6
      local.get 1
      local.get 4
      i32.const 3
      i32.mul
      i32.add
      local.set 5
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.load16_u align=1
        local.get 5
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.tee 1
        call $fn_618
        local.set 7
        local.get 0
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 1
        call $fn_617
        i32.const 8
        i32.shl
        local.get 7
        i32.const 16
        i32.shl
        i32.or
        local.get 3
        local.get 1
        call $fn_616
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7226
  ;; Initial table slot: 5925
  (func $fn_7226 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 5
      i32.const 3
      i32.mul
      local.set 9
      local.get 1
      local.get 4
      i32.const 3
      i32.mul
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.load16_u align=1
        local.get 5
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.tee 4
        call $fn_618
        local.set 7
        local.get 3
        local.get 4
        call $fn_617
        local.set 6
        local.get 3
        local.get 4
        call $fn_616
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 4
        call $fn_947
        local.tee 4
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 16
          i32.shl
          local.get 6
          i32.const 8
          i32.shl
          i32.or
          local.get 7
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 4
          local.get 6
          i32.mul
          i32.const 128
          i32.add
          local.tee 6
          i32.const 8
          i32.shr_u
          local.get 6
          i32.add
          i32.const 261888
          i32.and
          local.get 4
          local.get 8
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 4
          i32.const 24
          i32.shl
          local.get 4
          local.get 7
          i32.mul
          i32.const 128
          i32.add
          local.tee 4
          i32.const 8
          i32.shr_u
          local.get 4
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
          i32.or
          i32.or
        end
        i32.store
        local.get 5
        local.get 9
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7227
  ;; Public source: swizzle_mask24_to_rgba_unpremul(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5924
  (func $fn_7227 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 5
      i32.const 3
      i32.mul
      local.set 6
      local.get 1
      local.get 4
      i32.const 3
      i32.mul
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 3
        local.get 5
        i32.load16_u align=1
        local.get 5
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.tee 4
        call $fn_618
        local.set 7
        local.get 3
        local.get 4
        call $fn_617
        local.set 8
        local.get 3
        local.get 4
        call $fn_616
        local.set 9
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        local.get 4
        call $fn_947
        i32.const 24
        i32.shl
        i32.or
        local.get 8
        i32.const 8
        i32.shl
        i32.or
        local.get 9
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7228
  ;; Public source: swizzle_mask24_to_rgba_opaque(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5923
  (func $fn_7228 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 5
      i32.const 3
      i32.mul
      local.set 6
      local.get 1
      local.get 4
      i32.const 3
      i32.mul
      i32.add
      local.set 5
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 0
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        i32.load16_u align=1
        local.get 5
        i32.load8_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.tee 1
        call $fn_618
        local.get 3
        local.get 1
        call $fn_617
        i32.const 8
        i32.shl
        i32.or
        local.get 3
        local.get 1
        call $fn_616
        i32.const 16
        i32.shl
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 5
        local.get 6
        i32.add
        local.set 5
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7229
  ;; Public source: portable::rgb_to_hsl(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 391
  (func $fn_7229 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    f32x4.sub
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 6
    local.get 5
    f32x4.pmax
    local.get 4
    f32x4.pmax
    local.tee 12
    local.get 6
    local.get 5
    f32x4.pmin
    local.get 4
    f32x4.pmin
    local.tee 13
    f32x4.sub
    local.tee 15
    f32x4.div
    local.tee 14
    f32x4.mul
    v128.const i32x4 0x40800000 0x40800000 0x40800000 0x40800000
    f32x4.add
    local.get 6
    local.get 4
    f32x4.sub
    local.get 14
    f32x4.mul
    v128.const i32x4 0x40000000 0x40000000 0x40000000 0x40000000
    f32x4.add
    local.get 12
    local.get 5
    f32x4.ne
    v128.bitselect
    v128.const i32x4 0x40c00000 0x40c00000 0x40c00000 0x40c00000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    local.get 6
    f32x4.lt
    v128.bitselect
    local.get 5
    local.get 6
    f32x4.sub
    local.get 14
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 4
    f32x4.ne
    v128.bitselect
    v128.const i32x4 0x3e2aaaab 0x3e2aaaab 0x3e2aaaab 0x3e2aaaab
    f32x4.mul
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 12
    local.get 13
    f32x4.ne
    local.tee 4
    v128.bitselect
    local.get 15
    v128.const i32x4 0x40000000 0x40000000 0x40000000 0x40000000
    local.get 12
    f32x4.sub
    local.get 13
    f32x4.sub
    local.get 12
    local.get 13
    f32x4.add
    local.tee 5
    local.get 5
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.gt
    v128.bitselect
    f32x4.div
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    v128.bitselect
    local.get 5
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7230
  ;; Initial table slot: 5922
  (func $fn_7230 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 1
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load16_u
        local.tee 5
        call $fn_618
        local.set 7
        local.get 0
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_617
        i32.const 3
        i32.shl
        i32.const 2016
        i32.and
        local.get 7
        i32.const 8
        i32.shl
        i32.const 63488
        i32.and
        i32.or
        local.get 3
        local.get 5
        call $fn_616
        i32.const 3
        i32.shr_u
        i32.or
        i32.store16
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7231
  ;; Initial table slot: 5921
  (func $fn_7231 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 1
      i32.shl
      local.set 9
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load16_u
        local.tee 5
        call $fn_618
        local.set 7
        local.get 3
        local.get 5
        call $fn_617
        local.set 6
        local.get 3
        local.get 5
        call $fn_616
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_947
        local.tee 5
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 6
          i32.const 8
          i32.shl
          local.get 7
          i32.const 16
          i32.shl
          i32.or
          local.get 8
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 5
          local.get 6
          i32.mul
          i32.const 128
          i32.add
          local.tee 6
          i32.const 8
          i32.shr_u
          local.get 6
          i32.add
          i32.const 261888
          i32.and
          local.get 5
          local.get 7
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 5
          i32.const 24
          i32.shl
          i32.or
          i32.or
          local.get 5
          local.get 8
          i32.mul
          i32.const 128
          i32.add
          local.tee 5
          i32.const 8
          i32.shr_u
          local.get 5
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
        end
        i32.store
        local.get 4
        local.get 9
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7232
  ;; Public source: swizzle_mask16_to_bgra_unpremul(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5920
  (func $fn_7232 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 1
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load16_u
        local.tee 5
        call $fn_618
        local.set 7
        local.get 3
        local.get 5
        call $fn_617
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_616
        local.get 3
        local.get 5
        call $fn_947
        i32.const 24
        i32.shl
        local.get 7
        i32.const 16
        i32.shl
        i32.or
        local.get 8
        i32.const 8
        i32.shl
        i32.or
        i32.or
        i32.store
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7233
  ;; Public source: swizzle_mask16_to_bgra_opaque(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5919
  (func $fn_7233 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 1
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load16_u
        local.tee 5
        call $fn_618
        local.set 7
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_617
        i32.const 8
        i32.shl
        local.get 7
        i32.const 16
        i32.shl
        i32.or
        local.get 3
        local.get 5
        call $fn_616
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7234
  ;; Initial table slot: 5918
  (func $fn_7234 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 1
      i32.shl
      local.set 9
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load16_u
        local.tee 5
        call $fn_618
        local.set 7
        local.get 3
        local.get 5
        call $fn_617
        local.set 6
        local.get 3
        local.get 5
        call $fn_616
        local.set 8
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 5
        call $fn_947
        local.tee 5
        i32.const 255
        i32.eq
        if (result i32)  ;; label = @3
          local.get 8
          i32.const 16
          i32.shl
          local.get 6
          i32.const 8
          i32.shl
          i32.or
          local.get 7
          i32.or
          i32.const -16777216
          i32.or
        else
          local.get 5
          local.get 6
          i32.mul
          i32.const 128
          i32.add
          local.tee 6
          i32.const 8
          i32.shr_u
          local.get 6
          i32.add
          i32.const 261888
          i32.and
          local.get 5
          local.get 8
          i32.mul
          i32.const 257
          i32.mul
          i32.const 32896
          i32.add
          i32.const 33488896
          i32.and
          local.get 5
          i32.const 24
          i32.shl
          local.get 5
          local.get 7
          i32.mul
          i32.const 128
          i32.add
          local.tee 5
          i32.const 8
          i32.shr_u
          local.get 5
          i32.add
          i32.const 8
          i32.shr_u
          i32.or
          i32.or
          i32.or
        end
        i32.store
        local.get 4
        local.get 9
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7235
  ;; Public source: swizzle_mask16_to_rgba_unpremul(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5917
  (func $fn_7235 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 1
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load16_u
        local.tee 5
        call $fn_618
        local.set 7
        local.get 3
        local.get 5
        call $fn_617
        local.set 8
        local.get 3
        local.get 5
        call $fn_616
        local.set 9
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        local.get 5
        call $fn_947
        i32.const 24
        i32.shl
        i32.or
        local.get 8
        i32.const 8
        i32.shl
        i32.or
        local.get 9
        i32.const 16
        i32.shl
        i32.or
        i32.store
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7236
  ;; Public source: swizzle_mask16_to_rgba_opaque(void*, unsigned char const*, int, SkMasks*, unsigned int, unsigned int) | src/codec/SkMaskSwizzler.cpp | match: exact
  ;; Initial table slot: 5916
  (func $fn_7236 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 4
      i32.const 1
      i32.shl
      i32.add
      local.set 4
      i32.const 0
      local.set 1
      local.get 5
      i32.const 1
      i32.shl
      local.set 6
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        local.get 4
        i32.load16_u
        local.tee 5
        call $fn_618
        local.get 3
        local.get 5
        call $fn_617
        i32.const 8
        i32.shl
        i32.or
        local.get 3
        local.get 5
        call $fn_616
        i32.const 16
        i32.shl
        i32.or
        i32.const -16777216
        i32.or
        i32.store
        local.get 4
        local.get 6
        i32.add
        local.set 4
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7237
  ;; Public source: portable::ootf(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 390
  (func $fn_7237 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=12
    local.get 4
    local.get 1
    v128.load32_splat
    f32x4.mul
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    f32x4.add
    local.get 6
    local.get 1
    v128.load32_splat offset=8
    f32x4.mul
    f32x4.add
    local.tee 13
    f32x4.abs
    local.tee 4
    f32x4.convert_i32x4_u
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 12
    v128.const i32x4 0xbfbfbf75 0xbfbfbf75 0xbfbfbf75 0xbfbfbf75
    f32x4.mul
    f32x4.add
    v128.const i32x4 0xbfdce9a3 0xbfdce9a3 0xbfdce9a3 0xbfdce9a3
    local.get 12
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.add
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0xbfbebc8d 0xbfbebc8d 0xbfbebc8d 0xbfbebc8d
    f32x4.mul
    f32x4.add
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 13
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 13
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    local.tee 4
    f32x4.mul
    local.get 5
    local.get 4
    f32x4.mul
    local.get 6
    local.get 4
    f32x4.mul
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7238
  ;; Initial table slot: 5913
  (func $fn_7238 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_u offset=1221)
  ;; Function 7239
  ;; Initial table slot: 5912
  (func $fn_7239 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=1216)
  ;; Function 7240
  ;; Initial table slot: 5910
  (func $fn_7240 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=1216
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1216
    local.get 0
    i32.const 1829764
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1200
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
    call $fn_1908
    call $free)
  ;; Function 7241
  ;; Initial table slot: 5909
  (func $fn_7241 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1216
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1216
    local.get 0
    i32.const 1829764
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1200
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
    call $fn_1908)
  ;; Function 7242
  ;; Initial table slot: 5915
  (func $fn_7242 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=148
          local.tee 6
          local.get 0
          i32.load offset=1196
          local.get 0
          i32.load offset=1188
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          local.get 0
          i32.load offset=1188
          i32.ne
          if  ;; label = @4
            local.get 5
            local.set 4
            br 3 (;@1;)
          end
          local.get 2
          local.get 3
          local.get 1
          i32.load offset=16
          local.get 5
          i32.const -1
          i32.xor
          i32.add
          local.get 5
          local.get 0
          i32.load offset=1184
          select
          i32.mul
          i32.add
          local.set 6
          local.get 0
          i32.load offset=1216
          local.set 7
          block  ;; label = @4
            local.get 0
            i32.load offset=200
            i32.const 2
            i32.eq
            if  ;; label = @5
              local.get 7
              local.get 0
              i32.load offset=1192
              local.get 0
              i32.load offset=1196
              call $fn_1447
              local.get 0
              local.get 6
              local.get 0
              i32.load offset=1192
              local.get 0
              i32.load offset=1216
              i32.load offset=48
              call $fn_1086
              br 1 (;@4;)
            end
            local.get 7
            local.get 6
            local.get 0
            i32.load offset=1196
            call $fn_1447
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
      local.get 0
      i32.load8_u offset=1221
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=1220
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=148
      local.set 5
      local.get 0
      i32.load offset=1172
      local.tee 6
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 1
        local.get 2
        local.get 3
        call $fn_4389
        br 1 (;@1;)
      end
      local.get 5
      local.get 5
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.set 7
      local.get 0
      i32.load offset=148
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=44
      call_indirect (type 1)
      local.tee 9
      local.get 0
      i32.load offset=148
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      local.get 0
      i32.load offset=1188
      local.get 0
      i32.load offset=8
      local.get 4
      local.get 6
      i32.add
      i32.sub
      i32.mul
      i32.add
      local.get 0
      i32.load offset=1224
      local.get 6
      i32.mul
      i32.add
      local.tee 5
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      local.get 8
      i32.const 4
      i32.add
      local.get 5
      local.get 7
      i32.add
      local.get 9
      local.get 5
      i32.sub
      i32.const 0
      call $fn_1360
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      call $fn_4389
      local.get 0
      i32.const 908796
      i32.store
      local.get 0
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
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 7243
  ;; Initial table slot: 5914
  (func $fn_7243 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      i32.const -1
      local.get 1
      i32.load offset=12
      local.tee 4
      i32.const 2
      i32.shl
      local.get 4
      i32.const 1073741823
      i32.gt_u
      select
      call $allocate_or_abort_207
      local.set 3
      local.get 0
      i32.load offset=1192
      local.set 4
      local.get 0
      local.get 3
      i32.store offset=1192
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    local.get 1
    i32.load offset=4
    local.set 6
    local.get 1
    i32.load offset=8
    local.set 9
    global.get 0
    i32.const 1024
    i32.sub
    local.tee 5
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.tee 4
        i32.load16_u offset=1182
        local.tee 0
        i32.const 8
        i32.le_u
        if  ;; label = @3
          i32.const 1
          local.get 0
          i32.shl
          local.tee 7
          local.get 4
          i32.load offset=1204
          local.tee 0
          local.get 0
          local.get 7
          i32.gt_u
          select
          local.get 7
          local.get 0
          select
          local.tee 3
          local.get 4
          i32.load offset=1208
          i32.mul
          local.tee 10
          call $allocate_or_abort_207
          local.set 8
          local.get 4
          i32.load offset=148
          local.tee 0
          local.get 8
          local.get 10
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          local.get 10
          i32.ne
          br_if 1 (;@2;)
          i32.const 0
          local.set 0
          block  ;; label = @4
            local.get 3
            if  ;; label = @5
              i32.const 5907
              i32.const 5908
              local.get 4
              i32.load offset=200
              local.tee 11
              i32.eqz
              local.get 6
              i32.const 6
              i32.ne
              i32.and
              local.tee 12
              select
              local.tee 6
              local.get 6
              i32.const 5418
              i32.const 5417
              local.get 12
              select
              local.get 4
              i32.load8_u offset=1220
              i32.const 1
              i32.and
              select
              local.get 11
              select
              local.get 6
              local.get 9
              i32.const 2
              i32.eq
              select
              local.set 9
              local.get 8
              i32.const 3
              i32.add
              local.set 11
              local.get 8
              i32.const 2
              i32.add
              local.set 12
              local.get 8
              i32.const 1
              i32.add
              local.set 13
              loop  ;; label = @6
                local.get 12
                local.get 4
                i32.load offset=1208
                local.get 0
                i32.mul
                local.tee 6
                i32.add
                i32.load8_u
                local.set 14
                local.get 6
                local.get 13
                i32.add
                i32.load8_u
                local.set 15
                local.get 6
                local.get 8
                i32.add
                i32.load8_u
                local.set 16
                local.get 5
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                local.get 4
                i32.load8_u offset=1220
                if (result i32)  ;; label = @7
                  i32.const 255
                else
                  local.get 6
                  local.get 11
                  i32.add
                  i32.load8_u
                end
                local.get 14
                local.get 15
                local.get 16
                local.get 9
                call_indirect (type 8)
                i32.store
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
              local.tee 0
              local.get 7
              i32.ge_u
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 7
              local.get 3
              i32.sub
              local.tee 9
              i32.const 4
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.set 3
                br 1 (;@5;)
              end
              local.get 0
              local.get 9
              i32.const -4
              i32.and
              local.tee 11
              i32.add
              local.set 3
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 5
                local.get 0
                local.get 6
                i32.add
                i32.const 2
                i32.shl
                i32.add
                v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
                v128.store align=4
                local.get 6
                i32.const 4
                i32.add
                local.tee 6
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 9
              local.get 11
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 5
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.const -16777216
              i32.store
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=200
              br_table 1 (;@4;) 0 (;@5;) 1 (;@4;) 0 (;@5;)
            end
            local.get 4
            local.get 5
            local.get 5
            local.get 7
            call $fn_1086
          end
          i32.const 16
          call $allocate_or_abort_207
          local.get 5
          local.get 7
          call $fn_3037
          local.set 3
          local.get 4
          i32.load offset=1200
          local.set 0
          local.get 4
          local.get 3
          i32.store offset=1200
          block  ;; label = @4
            local.get 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 8
          call $free
        end
        local.get 4
        i32.load8_u offset=1221
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.get 4
          i32.load offset=1212
          local.tee 0
          local.get 10
          i32.lt_u
          br_if 2 (;@1;)
          drop
          i32.const 0
          local.get 4
          i32.load offset=148
          local.tee 3
          i32.const 0
          local.get 0
          local.get 10
          i32.sub
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          local.get 4
          i32.load offset=1212
          local.get 10
          i32.sub
          i32.ne
          br_if 2 (;@1;)
          drop
        end
        i32.const 1
        br 1 (;@1;)
      end
      local.get 8
      call $free
      i32.const 0
    end
    local.get 5
    i32.const 1024
    i32.add
    global.set 0
    if (result i32)  ;; label = @1
      global.get 0
      i32.const 224
      i32.sub
      local.tee 0
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load8_u offset=1221
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load16_u offset=1182
          local.tee 3
          i32.const 8
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 72
            i32.add
            i32.const 0
            i32.const 0
            i32.const 4
            local.get 4
            i32.load offset=16
            local.get 3
            i32.const 0
            local.get 3
            call $via_image_encode_to_bytes_680
            br 2 (;@2;)
          end
          local.get 3
          i32.const 24
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 72
          i32.add
          i32.const 0
          i32.const 0
          i32.const 7
          i32.const 0
          i32.const 8
          i32.const 0
          i32.const 8
          call $via_image_encode_to_bytes_680
          br 1 (;@2;)
        end
        local.get 0
        i32.const 72
        i32.add
        i32.const 0
        i32.const 0
        local.get 4
        i32.load offset=12
        local.get 4
        i32.load offset=16
        local.get 4
        i32.load8_u offset=20
        local.tee 3
        i32.const 0
        local.get 3
        call $via_image_encode_to_bytes_680
      end
      local.get 4
      i32.load offset=1200
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 3
        i32.load offset=8
      else
        i32.const 0
      end
      local.set 7
      local.get 1
      i32.load
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      i32.const 52
      i32.add
      local.tee 3
      local.get 5
      i32.store
      local.get 3
      local.get 1
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 3
      local.get 1
      i64.load offset=12 align=4
      local.tee 17
      i64.store offset=12 align=4
      local.get 0
      local.get 2
      i32.load offset=16
      i32.store offset=48
      local.get 0
      local.get 2
      v128.load align=4
      v128.store offset=32 align=8
      local.get 4
      i32.load offset=200
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 212
        i32.add
        local.tee 5
        local.get 3
        i32.const 6
        call $fn_824
        local.get 5
        i32.load
        local.set 8
        local.get 5
        i32.const 0
        i32.store
        local.get 0
        i32.const 12
        i32.add
        local.tee 2
        local.get 8
        i32.store
        local.get 2
        local.get 5
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 2
        local.get 17
        i64.store offset=12 align=4
        local.get 5
        call $fn_211
        drop
        local.get 3
        local.get 2
        call $fn_390
        local.get 3
        local.get 2
        i64.load offset=12 align=4
        i64.store offset=12 align=4
        local.get 2
        call $fn_211
        drop
        local.get 1
        i32.load offset=8
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 3
          i64.load offset=12 align=4
          local.set 17
          local.get 5
          local.get 3
          i32.const 3
          call $fn_858
          local.get 5
          i32.load
          local.set 1
          local.get 5
          i32.const 0
          i32.store
          local.get 2
          local.get 1
          i32.store
          local.get 2
          local.get 5
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 2
          local.get 17
          i64.store offset=12 align=4
          local.get 5
          call $fn_211
          drop
          local.get 3
          local.get 2
          call $fn_390
          local.get 3
          local.get 2
          i64.load offset=12 align=4
          i64.store offset=12 align=4
          local.get 2
          call $fn_211
          drop
        end
        local.get 0
        i32.const 1
        i32.store offset=32
      end
      local.get 0
      i32.const 72
      i32.add
      local.get 7
      local.get 3
      local.get 0
      i32.const 32
      i32.add
      i32.const 0
      call $fn_1915
      local.set 2
      local.get 4
      i32.load offset=1216
      local.set 1
      local.get 4
      local.get 2
      i32.store offset=1216
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 3
      call $fn_211
      drop
      local.get 0
      i32.const 72
      i32.add
      call $via_image_encode_to_bytes_466
      drop
      local.get 0
      i32.const 224
      i32.add
      global.set 0
      i32.const 0
    else
      i32.const 6
    end)
  ;; Function 7244
  ;; Public source: portable::HLGinvish(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 389
  (func $fn_7244 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=4
    local.tee 14
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    v128.load32_splat offset=8
    local.tee 15
    local.get 4
    f32x4.abs
    local.get 1
    f32.load offset=24
    f32.const 0x1p+0 (;=1;)
    f32.add
    f32x4.splat
    local.tee 16
    f32x4.div
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 12
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 12
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    f32x4.mul
    local.get 1
    v128.load32_splat offset=20
    local.tee 12
    local.get 1
    v128.load32_splat offset=12
    local.tee 17
    local.get 4
    local.get 1
    v128.load32_splat offset=16
    local.tee 18
    f32x4.sub
    local.tee 13
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 13
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 13
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 13
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    v128.const i32x4 0x3f317218 0x3f317218 0x3f317218 0x3f317218
    f32x4.mul
    f32x4.mul
    f32x4.add
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.le
    v128.bitselect
    v128.or
    local.get 5
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    local.get 14
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 15
    local.get 5
    f32x4.abs
    local.get 16
    f32x4.div
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 5
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 5
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 5
    local.get 5
    f32x4.floor
    f32x4.sub
    local.tee 5
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 5
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 5
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 5
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    f32x4.mul
    local.get 12
    local.get 17
    local.get 4
    local.get 18
    f32x4.sub
    local.tee 5
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 5
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 5
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 5
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    v128.const i32x4 0x3f317218 0x3f317218 0x3f317218 0x3f317218
    f32x4.mul
    f32x4.mul
    f32x4.add
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.le
    v128.bitselect
    v128.or
    local.get 6
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    local.get 14
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 15
    local.get 6
    f32x4.abs
    local.get 16
    f32x4.div
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 5
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 5
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 5
    local.get 5
    f32x4.floor
    f32x4.sub
    local.tee 5
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 5
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 5
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 5
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    f32x4.mul
    local.get 12
    local.get 17
    local.get 4
    local.get 18
    f32x4.sub
    local.tee 5
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 5
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 5
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 5
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    v128.const i32x4 0x3f317218 0x3f317218 0x3f317218 0x3f317218
    f32x4.mul
    f32x4.mul
    f32x4.add
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.le
    v128.bitselect
    v128.or
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7245
  ;; Public source: SkWuffsCodec::~SkWuffsCodec() | match: likely
  ;; Initial table slot: 5882
  (func $fn_7245 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=1440
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=1444
      local.get 0
      i32.load offset=1448
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=1420
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1420
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=1424
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=1216
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1216
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=1220
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=1204
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1204
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=1208
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=1200
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1200
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_774
    call $free)
  ;; Function 7246
  ;; Public source: SkWuffsCodec::~SkWuffsCodec() | src/codec/SkWuffsCodec.cpp | match: exact
  ;; Initial table slot: 5881
  (func $fn_7246 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1440
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=1444
      local.get 0
      i32.load offset=1448
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=1420
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1420
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=1424
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=1216
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1216
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=1220
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=1204
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1204
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=1208
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=1200
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1200
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    call $fn_774)
  ;; Function 7247
  ;; Initial table slot: 5993
  (func $fn_7247 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 2
    if (result i32)  ;; label = @1
      local.get 2
      i32.load
    else
      i32.const 0
    end
    local.set 5
    local.get 1
    local.get 8
    i32.const 12
    i32.add
    local.get 1
    select
    local.set 4
    global.get 0
    i32.const 4336
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 6
            i32.store
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 1)
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=40
            call_indirect (type 1)
            local.set 3
          end
          block  ;; label = @4
            local.get 5
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 3
            if  ;; label = @5
              local.get 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 2
            local.get 0
            call $fn_5303
            i32.const 12
            call $allocate_or_abort_207
            local.get 2
            local.get 2
            i32.load
            i32.store offset=208
            local.get 2
            i32.const 0
            i32.store
            local.get 2
            i32.const 208
            i32.add
            call $fn_3394
            local.set 1
            block  ;; label = @5
              local.get 2
              i32.load offset=208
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
              local.tee 5
              if  ;; label = @6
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
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            block  ;; label = @5
              local.get 2
              i32.load
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=4
              local.tee 3
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                local.get 0
                i32.load offset=8
                local.get 3
                call_indirect (type 2)
              end
              local.get 0
              call $free
            end
            i32.const 1
            local.set 3
          end
          local.get 2
          i32.const 0
          i32.store8 offset=200
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=184 align=8
          local.get 2
          i32.const 4096
          i32.store offset=180
          local.get 2
          local.get 2
          i32.const 208
          i32.add
          i32.store offset=176
          local.get 2
          i32.const 0
          i32.store8 offset=168
          local.get 2
          i64.const 0
          i64.store offset=160
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=144 align=8
          block  ;; label = @4
            i32.const 65000
            i32.const 0
            call $fn_313
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 8
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              local.get 2
              i32.const 144
              i32.add
              local.get 2
              i32.const 176
              i32.add
              local.get 1
              call $fn_4392
              local.tee 0
              br_if 0 (;@5;)
              i32.const 6
              local.set 0
              local.get 2
              i32.load offset=152
              local.tee 6
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=156
              local.tee 7
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 2
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=8
              local.get 2
              i64.load offset=8
              local.tee 13
              i64.eqz
              br_if 3 (;@2;)
              i32.const 8
              local.set 0
              local.get 13
              i64.const 4294967295
              i64.gt_u
              br_if 0 (;@5;)
              local.get 13
              i32.wrap_i64
              local.tee 9
              i32.const 0
              call $fn_313
              local.tee 10
              br_if 3 (;@2;)
            end
            local.get 4
            local.get 0
            i32.store
            local.get 5
            call $free_if_nonzero_208
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 6
      local.get 7
      i32.const 9
      i32.const 6
      local.get 2
      i32.load offset=144
      i32.const -2130671480
      i32.eq
      select
      i32.const 0
      i32.const 2
      local.get 2
      i32.load8_u offset=168
      select
      i32.const 8
      i32.const 0
      i32.const 8
      call $via_image_encode_to_bytes_680
      local.get 4
      i32.const 0
      i32.store
      i32.const 5552
      call $allocate_or_abort_207
      local.get 2
      i32.load offset=184
      local.set 4
      local.get 2
      i32.load offset=176
      local.set 11
      local.get 2
      i64.load offset=144
      local.set 13
      local.get 2
      i32.load offset=152
      local.set 6
      local.get 2
      i32.load offset=156
      local.set 7
      local.get 2
      i64.load offset=160
      local.set 14
      local.get 2
      i32.const 4328
      i32.add
      local.tee 12
      local.get 2
      i32.load offset=204
      i32.store
      local.get 2
      local.get 2
      v128.load offset=188 align=4
      v128.store offset=4312 align=8
      local.get 2
      i32.const 12
      i32.const 0
      i32.const 1
      call $fn_1445
      local.tee 0
      i64.const 0
      i64.store offset=1232
      local.get 0
      local.get 14
      i64.store offset=1224
      local.get 0
      i32.const 4806
      i32.store offset=1220
      local.get 0
      local.get 5
      i32.store offset=1216
      local.get 0
      local.get 9
      i32.store offset=1212
      local.get 0
      i32.const 4806
      i32.store offset=1208
      local.get 0
      local.get 10
      i32.store offset=1204
      local.get 0
      local.get 1
      i32.store offset=1200
      local.get 0
      i32.const 1829600
      i32.store offset=1184
      local.get 0
      i32.const 1829472
      i32.store
      local.get 0
      i32.const 0
      i32.store offset=1420
      local.get 0
      local.get 7
      i32.store offset=1292
      local.get 0
      local.get 6
      i32.store offset=1288
      local.get 0
      local.get 13
      i64.store offset=1280
      local.get 0
      i32.const 1240
      i32.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 0
      i32.const 1256
      i32.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 0
      i32.const 1271
      i32.add
      i32.const 0
      i32.store align=1
      local.get 0
      i32.const 1296
      i32.add
      i32.const 0
      i32.const 80
      memory.fill
      local.get 0
      i32.const 1415
      i32.add
      i32.const 0
      i32.store align=1
      local.get 0
      i64.const 0
      i64.store offset=1408
      local.get 0
      i64.const 0
      i64.store offset=1428 align=4
      local.get 0
      i32.const 4806
      i32.store offset=1424
      local.get 0
      i32.const 1436
      i32.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 1452
      i32.add
      i32.const 0
      i32.store16
      local.get 0
      local.get 3
      i32.store8 offset=5550
      local.get 0
      local.get 7
      i32.store offset=1192
      local.get 0
      local.get 6
      i32.store offset=1188
      local.get 0
      local.get 0
      i32.store offset=1196
      local.get 0
      i32.const 1454
      i32.add
      local.set 1
      local.get 4
      if  ;; label = @2
        local.get 1
        local.get 11
        local.get 4
        memory.copy
      end
      local.get 0
      local.get 4
      i32.store offset=1384
      local.get 0
      i32.const 4096
      i32.store offset=1380
      local.get 0
      local.get 1
      i32.store offset=1376
      local.get 0
      local.get 2
      v128.load offset=4312 align=8
      v128.store offset=1388 align=4
      local.get 0
      i32.const 1404
      i32.add
      local.get 12
      i32.load
      i32.store
      local.get 2
      call $via_image_encode_to_bytes_466
      drop
    end
    local.get 2
    i32.const 4336
    i32.add
    global.set 0
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 7248
  ;; Public source: SkGifDecoder::IsGif(void const*, unsigned long) | src/codec/SkWuffsCodec.cpp | match: exact
  ;; Initial table slot: 5994
  (func $fn_7248 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 4
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load align=1
      i32.const 944130375
      i32.eq
    else
      i32.const 0
    end)
  ;; Function 7249
  ;; Initial table slot: 5893
  (func $fn_7249 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load offset=1200
    local.tee 3
    if  ;; label = @1
      local.get 2
      i32.const 12
      i32.add
      local.get 3
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 2)
      block  ;; label = @2
        local.get 2
        i32.load offset=12
        local.tee 3
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=1200
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=56
        call_indirect (type 1)
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        if (result i32)  ;; label = @3
          local.get 2
          i32.const 8
          i32.add
          local.get 0
          local.get 0
          local.get 0
          i32.load
          i32.load offset=44
          call_indirect (type 1)
          call $fn_3336
          local.get 2
          i32.load offset=8
        else
          i32.const 0
        end
        i32.store
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        local.get 2
        i32.load offset=12
        local.tee 0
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
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      return
    end
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 1005
    i32.store offset=4
    local.get 0
    i32.const 50515
    i32.store offset=8
    local.get 0
    i32.const 44989
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 7250
  ;; Public source: SkWuffsCodec::onIsAnimated() | src/codec/SkWuffsCodec.cpp | match: exact
  ;; Initial table slot: 5888
  (func $fn_7250 (type 1) (param i32) (result i32)
    i32.const 1
    i32.const 2
    local.get 0
    i32.load8_u offset=1452
    i32.const 1
    i32.and
    select
    i32.const 0
    local.get 0
    i32.load offset=1444
    local.get 0
    i32.load offset=1440
    i32.sub
    i32.const 64
    i32.le_u
    select)
  ;; Function 7251
  ;; Public source: SkWuffsCodec::onGetRepetitionCount() | src/codec/SkWuffsCodec.cpp | match: exact
  ;; Initial table slot: 5887
  (func $fn_7251 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 2147483647
    local.get 0
    i32.load offset=1216
    call $fn_4400
    local.tee 0
    i32.const 1
    i32.sub
    local.tee 1
    local.get 1
    i32.const 2147483647
    i32.ge_u
    select
    i32.const -1
    local.get 0
    select)
  ;; Function 7252
  ;; Public source: SkWuffsCodec::onGetFrameInfo(int, SkCodec::FrameInfo*) const | src/codec/SkWuffsCodec.cpp | match: exact
  ;; Initial table slot: 5886
  (func $fn_7252 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=5550
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1440
      local.tee 4
      i32.const 0
      i32.ne
      local.get 1
      local.get 0
      i32.load offset=1444
      local.get 4
      i32.sub
      i32.const 6
      i32.shr_s
      i32.lt_u
      i32.and
      local.set 3
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.const 6
      i32.shl
      i32.add
      local.get 2
      local.get 0
      i64.load offset=1432
      local.get 1
      i64.extend_i32_u
      i64.gt_u
      call $fn_4381
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 7253
  ;; Initial table slot: 5885
  (func $fn_7253 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 v128)
    local.get 0
    i32.load8_u offset=5550
    i32.const 1
    i32.eq
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=1408
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=1452
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 10
        global.set 0
        block  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=1444
          local.get 0
          i32.load offset=1440
          i32.sub
          i32.const 6
          i32.shr_s
          local.tee 1
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 0
          local.get 1
          local.get 2
          i32.ge_u
          select
          local.tee 7
          call $fn_4394
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 7
            i32.const 2147483647
            i32.eq
            br_if 0 (;@4;)
            local.get 0
            i32.const 1440
            i32.add
            local.set 6
            local.get 0
            i32.const 1184
            i32.add
            local.set 13
            local.get 0
            i32.const 1232
            i32.add
            local.set 14
            loop  ;; label = @5
              local.get 0
              call $fn_4393
              local.tee 1
              if  ;; label = @6
                local.get 1
                i32.const 845040
                i32.eq
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
              local.get 0
              i32.load offset=1444
              local.tee 1
              local.get 0
              i32.load offset=1440
              i32.sub
              i32.const 6
              i32.shr_s
              local.get 7
              i32.le_u
              if  ;; label = @6
                local.get 10
                local.get 14
                i32.store offset=12
                local.get 0
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=1448
                  local.get 1
                  i32.gt_u
                  if  ;; label = @8
                    local.get 0
                    i64.load offset=1256
                    local.set 18
                    local.get 1
                    i32.const 0
                    i32.store offset=36
                    local.get 1
                    i32.const -2
                    i32.store offset=12
                    local.get 1
                    i32.const 0
                    i32.store8 offset=8
                    local.get 1
                    local.get 18
                    i64.store32 offset=4
                    local.get 1
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=16 align=8
                    local.get 1
                    i32.const 1829452
                    i32.store
                    local.get 1
                    local.get 0
                    i64.load offset=1264
                    i64.store offset=48
                    local.get 1
                    local.get 0
                    i32.load8_u offset=1273
                    i32.const 1
                    i32.xor
                    i32.store offset=56
                    local.get 0
                    i32.load offset=1240
                    local.set 5
                    local.get 0
                    i32.load offset=1244
                    local.set 4
                    local.get 0
                    i32.load offset=1232
                    local.set 2
                    local.get 1
                    local.get 0
                    i32.load offset=1236
                    local.tee 3
                    i32.store offset=20
                    local.get 1
                    local.get 2
                    i32.store offset=16
                    local.get 1
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 4
                    local.get 3
                    i32.sub
                    local.tee 8
                    i32.const 0
                    local.get 4
                    local.get 8
                    i32.ge_u
                    select
                    i64.extend_i32_s
                    local.get 3
                    i64.extend_i32_s
                    i64.add
                    local.tee 18
                    local.get 18
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 18
                    local.get 18
                    i64.const -2147483647
                    i64.le_s
                    select
                    i64.store32 offset=28
                    local.get 1
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 5
                    local.get 2
                    i32.sub
                    local.tee 4
                    i32.const 0
                    local.get 4
                    local.get 5
                    i32.le_u
                    select
                    i64.extend_i32_s
                    local.get 2
                    i64.extend_i32_s
                    i64.add
                    local.tee 18
                    local.get 18
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 18
                    local.get 18
                    i64.const -2147483647
                    i64.le_s
                    select
                    i64.store32 offset=24
                    local.get 1
                    i32.const 2
                    i32.const 3
                    i32.const 1
                    local.get 0
                    i32.load8_u offset=1272
                    local.tee 2
                    i32.const 2
                    i32.eq
                    select
                    local.get 2
                    i32.const 1
                    i32.eq
                    select
                    i32.store offset=32
                    local.get 1
                    local.get 0
                    i64.load offset=1248
                    i64.const 705600
                    i64.div_u
                    i64.store32 offset=36
                    local.get 1
                    local.get 0
                    i32.load8_u offset=1274
                    i32.store offset=40
                    local.get 1
                    i32.const -64
                    i32.sub
                    br 1 (;@7;)
                  end
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=4
                      local.tee 8
                      local.get 6
                      i32.load
                      local.tee 5
                      i32.sub
                      local.tee 2
                      i32.const 6
                      i32.shr_s
                      local.tee 15
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.const 67108864
                      i32.lt_u
                      if  ;; label = @10
                        i32.const 67108863
                        local.get 6
                        i32.load offset=8
                        local.get 5
                        i32.sub
                        local.tee 4
                        i32.const 5
                        i32.shr_s
                        local.tee 3
                        local.get 1
                        local.get 1
                        local.get 3
                        i32.lt_u
                        select
                        local.get 4
                        i32.const 2147483584
                        i32.ge_u
                        select
                        local.tee 1
                        i32.const 67108864
                        i32.ge_u
                        br_if 1 (;@9;)
                        local.get 1
                        i32.const 6
                        i32.shl
                        local.tee 16
                        call $allocate_or_abort_207
                        local.set 11
                        local.get 10
                        i32.load offset=12
                        local.tee 1
                        i64.load offset=24
                        local.set 18
                        local.get 2
                        local.get 11
                        i32.add
                        local.tee 3
                        i32.const -2
                        i32.store offset=12
                        local.get 3
                        i32.const 0
                        i32.store8 offset=8
                        local.get 3
                        local.get 18
                        i64.store32 offset=4
                        local.get 3
                        i32.const 1829452
                        i32.store
                        local.get 3
                        local.get 1
                        i64.load offset=32
                        i64.store offset=48
                        local.get 3
                        local.get 1
                        i32.load8_u offset=41
                        i32.const 1
                        i32.xor
                        i32.store offset=56
                        local.get 1
                        i32.load offset=8
                        local.set 4
                        local.get 1
                        i32.load offset=12
                        local.set 9
                        local.get 1
                        i32.load
                        local.set 2
                        local.get 3
                        local.get 1
                        i32.load offset=4
                        local.tee 12
                        i32.store offset=20
                        local.get 3
                        local.get 2
                        i32.store offset=16
                        local.get 3
                        i64.const -2147483647
                        i64.const 2147483647
                        local.get 9
                        local.get 12
                        i32.sub
                        local.tee 17
                        i32.const 0
                        local.get 9
                        local.get 17
                        i32.ge_u
                        select
                        i64.extend_i32_s
                        local.get 12
                        i64.extend_i32_s
                        i64.add
                        local.tee 18
                        local.get 18
                        i64.const 2147483647
                        i64.ge_s
                        select
                        local.tee 18
                        local.get 18
                        i64.const -2147483647
                        i64.le_s
                        select
                        i64.store32 offset=28
                        local.get 3
                        i64.const -2147483647
                        i64.const 2147483647
                        local.get 4
                        local.get 2
                        i32.sub
                        local.tee 9
                        i32.const 0
                        local.get 4
                        local.get 9
                        i32.ge_u
                        select
                        i64.extend_i32_s
                        local.get 2
                        i64.extend_i32_s
                        i64.add
                        local.tee 18
                        local.get 18
                        i64.const 2147483647
                        i64.ge_s
                        select
                        local.tee 18
                        local.get 18
                        i64.const -2147483647
                        i64.le_s
                        select
                        i64.store32 offset=24
                        local.get 3
                        i32.const 2
                        i32.const 3
                        i32.const 1
                        local.get 1
                        i32.load8_u offset=40
                        local.tee 2
                        i32.const 2
                        i32.eq
                        select
                        local.get 2
                        i32.const 1
                        i32.eq
                        select
                        i32.store offset=32
                        local.get 3
                        local.get 1
                        i64.load offset=16
                        i64.const 705600
                        i64.div_u
                        i64.store32 offset=36
                        local.get 3
                        local.get 1
                        i32.load8_u offset=42
                        i32.store offset=40
                        local.get 3
                        local.get 15
                        i32.const 6
                        i32.shl
                        i32.sub
                        local.set 4
                        local.get 5
                        local.get 8
                        i32.ne
                        if  ;; label = @11
                          local.get 5
                          local.set 2
                          local.get 4
                          local.set 1
                          loop  ;; label = @12
                            local.get 1
                            local.get 2
                            v128.load offset=4 align=4
                            v128.store offset=4 align=4
                            local.get 2
                            v128.load offset=20 align=4
                            local.set 19
                            local.get 2
                            i64.load offset=36 align=4
                            local.set 18
                            local.get 1
                            i32.const 1829452
                            i32.store
                            local.get 1
                            local.get 18
                            i64.store offset=36 align=4
                            local.get 1
                            local.get 19
                            v128.store offset=20 align=4
                            local.get 1
                            local.get 2
                            i64.load offset=48
                            i64.store offset=48
                            local.get 1
                            local.get 2
                            i32.load offset=56
                            i32.store offset=56
                            local.get 1
                            i32.const -64
                            i32.sub
                            local.set 1
                            local.get 2
                            i32.const -64
                            i32.sub
                            local.tee 2
                            local.get 8
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 6
                        local.get 11
                        local.get 16
                        i32.add
                        i32.store offset=8
                        local.get 6
                        local.get 3
                        i32.const -64
                        i32.sub
                        local.tee 1
                        i32.store offset=4
                        local.get 6
                        local.get 4
                        i32.store
                        local.get 5
                        if  ;; label = @11
                          local.get 5
                          call $free
                        end
                        local.get 1
                        br 2 (;@8;)
                      end
                      call $fn_225
                      unreachable
                    end
                    call $fn_237
                    unreachable
                  end
                end
                local.tee 1
                i32.store offset=1444
                local.get 13
                local.get 1
                i32.const -64
                i32.add
                call $fn_4380
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              i32.const 2147483647
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.const 1
          i32.store8 offset=1452
        end
        local.get 10
        i32.const 16
        i32.add
        global.set 0
        i64.const 0
        local.set 18
        block  ;; label = @3
          local.get 0
          i32.load offset=1216
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.tee 2
          i32.const 1019964529
          i32.ne
          local.get 2
          i32.const 123397074
          i32.ne
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i64.load offset=104
          local.set 18
        end
        local.get 0
        i64.load offset=1432
        local.get 18
        i64.ge_u
        br_if 0 (;@2;)
        local.get 0
        local.get 18
        i64.store offset=1432
      end
      local.get 0
      i32.load offset=1444
      local.get 0
      i32.load offset=1440
      i32.sub
      i32.const 6
      i32.shr_s
    else
      i32.const 1
    end)
  ;; Function 7254
  ;; Public source: portable::HLGish(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 388
  (func $fn_7254 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    f32.load offset=24
    f32.const 0x1p+0 (;=1;)
    f32.add
    f32x4.splat
    local.tee 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    v128.load32_splat offset=8
    local.tee 17
    local.get 4
    f32x4.abs
    local.tee 15
    local.get 1
    v128.load32_splat offset=4
    local.tee 18
    f32x4.mul
    local.tee 12
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 12
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 13
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 13
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 13
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 13
    local.get 13
    f32x4.floor
    f32x4.sub
    local.tee 13
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 13
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 13
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 13
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 1
    v128.load32_splat offset=16
    local.tee 13
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    v128.load32_splat offset=12
    local.tee 19
    local.get 15
    local.get 1
    v128.load32_splat offset=20
    local.tee 15
    f32x4.sub
    f32x4.mul
    v128.const i32x4 0x3fb8aa3b 0x3fb8aa3b 0x3fb8aa3b 0x3fb8aa3b
    f32x4.mul
    local.tee 14
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 14
    local.get 14
    f32x4.floor
    f32x4.sub
    local.tee 14
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 14
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 14
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 14
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    f32x4.add
    local.get 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.le
    v128.bitselect
    local.get 4
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    f32x4.mul
    local.get 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 17
    local.get 5
    f32x4.abs
    local.tee 14
    local.get 18
    f32x4.mul
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 12
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 12
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 13
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 19
    local.get 14
    local.get 15
    f32x4.sub
    f32x4.mul
    v128.const i32x4 0x3fb8aa3b 0x3fb8aa3b 0x3fb8aa3b 0x3fb8aa3b
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    f32x4.add
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.le
    v128.bitselect
    local.get 5
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    f32x4.mul
    local.get 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 17
    local.get 6
    f32x4.abs
    local.tee 12
    local.get 18
    f32x4.mul
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 5
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 5
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 5
    local.get 5
    f32x4.floor
    f32x4.sub
    local.tee 5
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 5
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 5
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 5
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 13
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 19
    local.get 12
    local.get 15
    f32x4.sub
    f32x4.mul
    v128.const i32x4 0x3fb8aa3b 0x3fb8aa3b 0x3fb8aa3b 0x3fb8aa3b
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 5
    local.get 5
    f32x4.floor
    f32x4.sub
    local.tee 5
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 5
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 5
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 5
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    f32x4.add
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.le
    v128.bitselect
    local.get 6
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    f32x4.mul
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7255
  ;; Initial table slot: 5889
  (func $fn_7255 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1184
    i32.add)
  ;; Function 7256
  ;; Public source: SkWuffsCodec::onIncrementalDecode(int*) | src/codec/SkWuffsCodec.cpp | match: exact
  ;; Initial table slot: 5892
  (func $fn_7256 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=1408
    i32.eqz
    if  ;; label = @1
      i32.const 8
      return
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=176
      i32.store
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=1417
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          call $fn_3014
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          i32.const 1
          i32.const 2
          local.get 1
          i32.const 845168
          i32.eq
          select
          return
        end
        local.get 0
        call $fn_4395
        local.tee 1
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 1408
      i32.add
      local.tee 0
      i64.const 0
      i64.store
      i32.const 0
      local.set 1
      local.get 0
      i32.const 0
      i32.store16 offset=8
    end
    local.get 1)
  ;; Function 7257
  ;; Public source: SkWuffsCodec::onGetPixels(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&, int*) | src/codec/SkWuffsCodec.cpp | match: exact
  ;; Initial table slot: 5884
  (func $fn_7257 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call $fn_4396
      local.tee 4
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1408
      i32.eqz
      if  ;; label = @2
        i32.const 8
        return
      end
      local.get 5
      if  ;; label = @2
        local.get 5
        local.get 0
        i32.load offset=176
        i32.store
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=1417
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          call $fn_3014
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          i32.const 1
          i32.const 2
          local.get 1
          i32.const 845168
          i32.eq
          select
          return
        end
        local.get 0
        call $fn_4395
        local.tee 4
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 1408
      i32.add
      local.tee 0
      i64.const 0
      i64.store
      i32.const 0
      local.set 4
      local.get 0
      i32.const 0
      i32.store16 offset=8
    end
    local.get 4)
  ;; Function 7258
  ;; Public source: SkWuffsFrameHolder::onGetFrame(int) const | src/codec/SkWuffsCodec.cpp | match: exact
  ;; Initial table slot: 5896
  (func $fn_7258 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 0
    i32.ge_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.load offset=1440
      local.tee 2
      local.get 1
      i32.const 6
      i32.shl
      i32.add
      i32.const 0
      local.get 1
      local.get 0
      i32.load offset=1444
      local.get 2
      i32.sub
      i32.const 6
      i32.shr_s
      i32.lt_u
      select
    else
      i32.const 0
    end)
  ;; Function 7259
  ;; Public source: portable::PQish(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 387
  (func $fn_7259 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=24
    local.tee 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    v128.load32_splat offset=4
    local.tee 17
    local.get 1
    v128.load32_splat offset=8
    local.tee 18
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    f32x4.abs
    local.tee 12
    f32x4.convert_i32x4_u
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 12
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 15
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 15
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    local.get 1
    v128.load32_splat offset=12
    local.tee 15
    f32x4.mul
    local.tee 13
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 13
    local.get 13
    f32x4.floor
    f32x4.sub
    local.tee 13
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 13
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 13
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 13
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 12
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.tee 12
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.get 1
    v128.load32_splat offset=16
    local.tee 13
    local.get 1
    v128.load32_splat offset=20
    local.tee 19
    local.get 12
    f32x4.mul
    f32x4.add
    f32x4.div
    local.tee 12
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 12
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 14
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 14
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 14
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 14
    local.get 14
    f32x4.floor
    f32x4.sub
    local.tee 14
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 14
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 14
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 14
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 12
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 4
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 17
    local.get 18
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    f32x4.abs
    local.tee 4
    f32x4.convert_i32x4_u
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 12
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 12
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    local.get 15
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.tee 4
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.get 13
    local.get 19
    local.get 4
    f32x4.mul
    f32x4.add
    f32x4.div
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 12
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 12
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 5
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 17
    local.get 18
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    f32x4.abs
    local.tee 4
    f32x4.convert_i32x4_u
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 5
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 5
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    local.get 15
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 5
    local.get 5
    f32x4.floor
    f32x4.sub
    local.tee 5
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 5
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 5
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 5
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.tee 4
    f32x4.mul
    f32x4.add
    f32x4.pmax
    local.get 13
    local.get 19
    local.get 4
    f32x4.mul
    f32x4.add
    f32x4.div
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 5
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 5
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 5
    local.get 5
    f32x4.floor
    f32x4.sub
    local.tee 5
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 5
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 5
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 5
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 6
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7260
  ;; Public source: wuffs_gif__decoder__tell_me_more | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5877
  (func $fn_7260 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64 i64)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 845296
      return
    end
    local.get 0
    i32.load
    local.tee 7
    i32.const 1019964529
    i32.ne
    if  ;; label = @1
      i32.const 845472
      i32.const 845584
      local.get 7
      i32.const 123397074
      i32.eq
      select
      return
    end
    local.get 1
    i32.const 0
    local.get 3
    select
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 123397074
      i32.store
      i32.const 845232
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        br_table 1 (;@1;) 0 (;@2;) 1 (;@1;) 0 (;@2;)
      end
      local.get 0
      i32.const 123397074
      i32.store
      i32.const 845616
      return
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.load offset=184
    i32.const 1
    i32.le_u
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 3
        i32.load
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.load offset=8
        i32.add
        local.set 8
        local.get 1
        local.get 3
        i32.load offset=12
        i32.add
        local.set 5
        local.get 1
      end
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=188
              br_table 0 (;@5;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 2 (;@3;)
            end
            local.get 0
            i32.load8_u offset=32
            i32.const 16
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 845264
              local.set 4
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=36
            br_if 0 (;@4;)
            i32.const 845664
            local.set 4
            br 2 (;@2;)
          end
          block (result i32)  ;; label = @4
            block  ;; label = @5
              i64.const -1
              local.get 3
              i64.load offset=16
              local.tee 10
              local.get 5
              local.get 7
              i32.sub
              i64.extend_i32_s
              i64.add
              local.tee 9
              local.get 9
              local.get 10
              i64.lt_u
              select
              local.tee 9
              local.get 0
              i64.load offset=40
              local.tee 11
              i64.ne
              if  ;; label = @6
                i32.const 1
                local.set 6
                local.get 2
                br_if 1 (;@5;)
                i32.const 845136
                br 2 (;@4;)
              end
              local.get 5
              local.get 8
              i32.eq
              if  ;; label = @6
                i32.const 2
                local.set 6
                i32.const 845168
                local.get 2
                i32.eqz
                br_if 2 (;@4;)
                drop
                local.get 2
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=8
                local.get 2
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=8
                i32.const 845168
                br 2 (;@4;)
              end
              local.get 5
              i64.load8_u
              local.tee 11
              i64.eqz
              if  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 0
                  i32.load offset=36
                  local.set 7
                  local.get 2
                  local.get 9
                  i64.store offset=24
                  local.get 2
                  local.get 9
                  i64.store offset=16
                  local.get 2
                  i64.const 0
                  i64.store offset=8
                  local.get 2
                  local.get 7
                  i32.store offset=4
                  local.get 2
                  i32.const 3
                  i32.store
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 0
                i64.const 0
                i64.store offset=40
                local.get 0
                i32.const 0
                i32.store offset=36
                local.get 0
                local.get 0
                i32.load8_u offset=32
                i32.const 239
                i32.and
                i32.store8 offset=32
                br 3 (;@3;)
              end
              local.get 0
              i64.const -1
              i64.const -1
              local.get 10
              local.get 5
              local.get 0
              i32.load offset=36
              local.tee 4
              i32.const 1481461792
              i32.ne
              i32.add
              local.tee 5
              local.get 7
              i32.sub
              i64.extend_i32_s
              i64.add
              local.tee 9
              local.get 9
              local.get 10
              i64.lt_u
              select
              local.tee 10
              local.get 4
              i32.const 1481461792
              i32.eq
              i64.extend_i32_u
              local.get 11
              i64.add
              i64.add
              local.tee 9
              local.get 9
              local.get 10
              i64.lt_u
              select
              local.tee 9
              i64.store offset=40
              local.get 2
              i32.eqz
              if  ;; label = @6
                i32.const 3
                local.set 6
                i32.const 845104
                br 2 (;@4;)
              end
              local.get 2
              local.get 9
              i64.store offset=24
              local.get 2
              local.get 10
              i64.store offset=16
              local.get 2
              i64.const 0
              i64.store offset=8
              local.get 2
              local.get 4
              i32.store offset=4
              i32.const 3
              local.set 6
              local.get 2
              i32.const 3
              i32.store
              i32.const 845104
              br 1 (;@4;)
            end
            local.get 2
            local.get 11
            i64.store offset=8
            local.get 2
            i64.const 2
            i64.store
            local.get 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=8
            i32.const 845136
          end
          local.set 4
          local.get 6
          i32.const 0
          local.get 4
          i32.load8_u
          i32.const 36
          i32.eq
          select
          local.set 6
        end
        local.get 0
        local.get 6
        i32.store offset=188
      end
      local.get 1
      if  ;; label = @2
        local.get 3
        local.get 5
        local.get 1
        i32.sub
        i32.store offset=12
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 845168
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.load8_u offset=24
                i32.eqz
                br_if 1 (;@5;)
                i32.const 846192
                local.set 4
                br 2 (;@4;)
              end
              local.get 4
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 4
            i32.load8_u
            local.tee 3
            i32.const 36
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            i32.const 1
            i32.store offset=184
            local.get 0
            i32.const 2
            i32.const 0
            local.get 4
            i32.load8_u
            i32.const 36
            i32.eq
            select
            i32.store offset=4
          end
          local.get 4
          i32.load8_u
          local.set 3
        end
        local.get 3
        i32.const 255
        i32.and
        i32.const 35
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 123397074
          i32.store
        end
        local.get 4
        return
      end
      local.get 0
      i32.const 0
      i32.store offset=184
      i32.const 0
      return
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store offset=184
    i32.const 0)
  ;; Function 7261
  ;; Public source: wuffs_gif__decoder__set_report_metadata | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5876
  (func $fn_7261 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const 1019964529
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 1481461792
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 1229144912
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.store8 offset=33
        i32.const 0
        return
      end
      local.get 0
      local.get 2
      i32.store8 offset=34
    end
    i32.const 0)
  ;; Function 7262
  ;; Public source: wuffs_gif__decoder__num_decoded_frames | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5873
  (func $fn_7262 (type 16) (param i32) (result i64)
    (local i64 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 2
      i32.const 1019964529
      i32.ne
      local.get 2
      i32.const 123397074
      i32.ne
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i64.load offset=104
      local.set 1
    end
    local.get 1)
  ;; Function 7263
  ;; Public source: wuffs_gif__decoder__num_decoded_frame_configs | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5872
  (func $fn_7263 (type 16) (param i32) (result i64)
    (local i64 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 2
      i32.const 1019964529
      i32.ne
      local.get 2
      i32.const 123397074
      i32.ne
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i64.load offset=96
      local.set 1
    end
    local.get 1)
  ;; Function 7264
  ;; Public source: portable::gamma_(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 386
  (func $fn_7264 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    f32x4.abs
    local.tee 12
    f32x4.convert_i32x4_u
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 12
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 14
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 14
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    local.get 0
    i32.load offset=4
    v128.load32_splat
    local.tee 14
    f32x4.mul
    local.tee 13
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 13
    local.get 13
    f32x4.floor
    f32x4.sub
    local.tee 13
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 13
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 13
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 13
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 12
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 12
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 4
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    f32x4.abs
    local.tee 4
    f32x4.convert_i32x4_u
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 12
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 12
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    local.get 14
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 5
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    f32x4.abs
    local.tee 4
    f32x4.convert_i32x4_u
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 5
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 5
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    local.get 14
    f32x4.mul
    local.tee 5
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 5
    local.get 5
    f32x4.floor
    f32x4.sub
    local.tee 5
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 5
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 5
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 5
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    local.get 6
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7265
  ;; Public source: wuffs_base__pixel_swizzler__bgr_565__index_binary_alpha__src_over | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5860
  (func $fn_7265 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 3
    i32.const 1024
    i32.eq
    if (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.shr_u
        local.tee 1
        local.get 5
        local.get 1
        local.get 5
        i32.lt_u
        select
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store16 align=1
          end
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 1
          i32.const 1
          i32.sub
        else
          local.get 1
        end
        local.set 3
        local.get 1
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 5
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.store16 align=1
          end
          local.get 2
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 5
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.store16 offset=2 align=1
          end
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 3
          i32.const 2
          i32.sub
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i64.extend_i32_u
    else
      i64.const 0
    end)
  ;; Function 7266
  ;; Public source: wuffs_base__pixel_swizzler__xxxx__index_binary_alpha__src_over | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5858
  (func $fn_7266 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 3
    i32.const 1024
    i32.eq
    if (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.shr_u
        local.tee 1
        local.get 5
        local.get 1
        local.get 5
        i32.lt_u
        select
        local.tee 1
        i32.const 3
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        local.set 3
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 5
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.store align=1
          end
          local.get 2
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 5
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.store offset=4 align=1
          end
          local.get 2
          local.get 4
          i32.load8_u offset=2
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 5
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.store offset=8 align=1
          end
          local.get 2
          local.get 4
          i32.load8_u offset=3
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 5
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.store offset=12 align=1
          end
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 3
          i32.const 4
          i32.sub
          local.tee 3
          i32.const 3
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.load8_u
        i32.const 2
        i32.shl
        i32.add
        i32.load align=1
        local.tee 5
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.store align=1
        end
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.load8_u offset=1
        i32.const 2
        i32.shl
        i32.add
        i32.load align=1
        local.tee 5
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.store offset=4 align=1
        end
        local.get 3
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.load8_u offset=2
        i32.const 2
        i32.shl
        i32.add
        i32.load align=1
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.store offset=8 align=1
      end
      local.get 1
      i64.extend_i32_u
    else
      i64.const 0
    end)
  ;; Function 7267
  ;; Public source: wuffs_base__pixel_swizzler__xxx__index_binary_alpha__src_over | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5856
  (func $fn_7267 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 3
    i32.const 1024
    i32.eq
    if (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 3
        i32.div_u
        local.tee 1
        local.get 5
        local.get 1
        local.get 5
        i32.lt_u
        select
        local.tee 1
        i32.const 3
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.set 5
          br 1 (;@2;)
        end
        local.get 1
        local.set 5
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store8
            local.get 0
            local.get 3
            i32.const 16
            i32.shr_u
            i32.store8 offset=2
            local.get 0
            local.get 3
            i32.const 8
            i32.shr_u
            i32.store8 offset=1
          end
          local.get 2
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store8 offset=3
            local.get 0
            local.get 3
            i32.const 16
            i32.shr_u
            i32.store8 offset=5
            local.get 0
            local.get 3
            i32.const 8
            i32.shr_u
            i32.store8 offset=4
          end
          local.get 2
          local.get 4
          i32.load8_u offset=2
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store8 offset=6
            local.get 0
            local.get 3
            i32.const 16
            i32.shr_u
            i32.store8 offset=8
            local.get 0
            local.get 3
            i32.const 8
            i32.shr_u
            i32.store8 offset=7
          end
          local.get 2
          local.get 4
          i32.load8_u offset=3
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store8 offset=9
            local.get 0
            local.get 3
            i32.const 16
            i32.shr_u
            i32.store8 offset=11
            local.get 0
            local.get 3
            i32.const 8
            i32.shr_u
            i32.store8 offset=10
          end
          local.get 0
          i32.const 12
          i32.add
          local.set 0
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 5
          i32.const 4
          i32.sub
          local.tee 5
          i32.const 3
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.load8_u
        i32.const 2
        i32.shl
        i32.add
        i32.load align=1
        local.tee 3
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.store8
          local.get 0
          local.get 3
          i32.const 16
          i32.shr_u
          i32.store8 offset=2
          local.get 0
          local.get 3
          i32.const 8
          i32.shr_u
          i32.store8 offset=1
        end
        local.get 5
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.load8_u offset=1
        i32.const 2
        i32.shl
        i32.add
        i32.load align=1
        local.tee 3
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.store8 offset=3
          local.get 0
          local.get 3
          i32.const 16
          i32.shr_u
          i32.store8 offset=5
          local.get 0
          local.get 3
          i32.const 8
          i32.shr_u
          i32.store8 offset=4
        end
        local.get 5
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.load8_u offset=2
        i32.const 2
        i32.shl
        i32.add
        i32.load align=1
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.store8 offset=6
        local.get 0
        local.get 2
        i32.const 16
        i32.shr_u
        i32.store8 offset=8
        local.get 0
        local.get 2
        i32.const 8
        i32.shr_u
        i32.store8 offset=7
      end
      local.get 1
      i64.extend_i32_u
    else
      i64.const 0
    end)
  ;; Function 7268
  ;; Public source: portable::parametric(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 385
  (func $fn_7268 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=24
    local.tee 14
    local.get 4
    f32x4.abs
    local.tee 13
    local.get 1
    v128.load32_splat offset=12
    local.tee 15
    f32x4.mul
    f32x4.add
    local.get 1
    v128.load32_splat offset=20
    local.tee 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 1
    v128.load32_splat
    local.tee 17
    local.get 1
    v128.load32_splat offset=8
    local.tee 18
    local.get 13
    local.get 1
    v128.load32_splat offset=4
    local.tee 19
    f32x4.mul
    f32x4.add
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 12
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 12
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    f32x4.add
    local.get 13
    local.get 1
    v128.load32_splat offset=16
    local.tee 13
    f32x4.le
    v128.bitselect
    v128.or
    local.get 5
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    local.get 14
    local.get 5
    f32x4.abs
    local.tee 5
    local.get 15
    f32x4.mul
    f32x4.add
    local.get 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 17
    local.get 18
    local.get 5
    local.get 19
    f32x4.mul
    f32x4.add
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 12
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 12
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 12
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 12
    local.get 12
    f32x4.floor
    f32x4.sub
    local.tee 12
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 12
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 12
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    f32x4.add
    local.get 5
    local.get 13
    f32x4.le
    v128.bitselect
    v128.or
    local.get 6
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    local.get 14
    local.get 6
    f32x4.abs
    local.tee 5
    local.get 15
    f32x4.mul
    f32x4.add
    local.get 16
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 17
    local.get 18
    local.get 5
    local.get 19
    f32x4.mul
    f32x4.add
    local.tee 4
    f32x4.convert_i32x4_s
    v128.const i32x4 0x34000000 0x34000000 0x34000000 0x34000000
    f32x4.mul
    v128.const i32x4 0xc2f87377 0xc2f87377 0xc2f87377 0xc2f87377
    f32x4.add
    local.get 4
    v128.const i32x4 0x007fffff 0x007fffff 0x007fffff 0x007fffff
    v128.and
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    v128.or
    local.tee 6
    v128.const i32x4 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75 0x3fbfbf75
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3 0x3fdce9a3
    local.get 6
    v128.const i32x4 0x3eb444f9 0x3eb444f9 0x3eb444f9 0x3eb444f9
    f32x4.add
    f32x4.div
    f32x4.sub
    f32x4.mul
    local.tee 6
    v128.const i32x4 0x42f28c51 0x42f28c51 0x42f28c51 0x42f28c51
    f32x4.add
    local.get 6
    local.get 6
    f32x4.floor
    f32x4.sub
    local.tee 6
    v128.const i32x4 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d 0x3fbebc8d
    f32x4.mul
    f32x4.sub
    v128.const i32x4 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe 0x41ddd2fe
    v128.const i32x4 0x409af5f8 0x409af5f8 0x409af5f8 0x409af5f8
    local.get 6
    f32x4.sub
    f32x4.div
    f32x4.add
    v128.const i32x4 0x4b000000 0x4b000000 0x4b000000 0x4b000000
    f32x4.mul
    f32x4.pmax
    local.tee 6
    f32x4.nearest
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    local.get 6
    v128.const i32x4 0x4eff0000 0x4eff0000 0x4eff0000 0x4eff0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    local.get 4
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.ne
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    f32x4.ne
    v128.and
    v128.bitselect
    f32x4.add
    local.get 5
    local.get 13
    f32x4.le
    v128.bitselect
    v128.or
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7269
  ;; Public source: wuffs_base__pixel_swizzler__xxxxxxxx__index_binary_alpha__src_over | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5853
  (func $fn_7269 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    local.get 3
    i32.const 1024
    i32.eq
    if (result i64)  ;; label = @1
      local.get 1
      i32.const 3
      i32.shr_u
      local.tee 1
      local.get 5
      local.get 1
      local.get 5
      i32.lt_u
      select
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.set 5
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 24
            i32.shr_u
            i32.const 257
            i32.mul
            local.tee 6
            i32.store8 offset=6
            local.get 0
            local.get 3
            i32.const 255
            i32.and
            i32.const 257
            i32.mul
            local.tee 7
            i32.store8
            local.get 0
            local.get 6
            i32.const 8
            i32.shr_u
            i32.store8 offset=7
            local.get 0
            local.get 3
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 257
            i32.mul
            local.tee 6
            i32.store8 offset=4
            local.get 0
            local.get 7
            i32.const 8
            i32.shr_u
            i32.store8 offset=1
            local.get 0
            local.get 6
            i32.const 8
            i32.shr_u
            i32.store8 offset=5
            local.get 0
            local.get 3
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 16842752
            i32.mul
            local.tee 3
            i32.const 24
            i32.shr_u
            i32.store8 offset=3
            local.get 0
            local.get 3
            i32.const 16
            i32.shr_u
            i32.store8 offset=2
          end
          local.get 0
          i32.const 8
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 5
          i32.const 1
          i32.sub
          local.tee 5
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i64.extend_i32_u
    else
      i64.const 0
    end)
  ;; Function 7270
  ;; Public source: wuffs_base__pixel_swizzler__bgr_565__index__src | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5861
  (func $fn_7270 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 3
    i32.const 1024
    i32.eq
    if (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.shr_u
        local.tee 1
        local.get 5
        local.get 1
        local.get 5
        i32.lt_u
        select
        local.tee 1
        i32.const 3
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u align=1
          i32.store16 align=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u align=1
          i32.store16 offset=2 align=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=2
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u align=1
          i32.store16 offset=4 align=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=3
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u align=1
          i32.store16 offset=6 align=1
          local.get 0
          i32.const 8
          i32.add
          local.set 0
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 3
          i32.const 4
          i32.sub
          local.tee 3
          i32.const 3
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u align=1
          i32.store16 align=1
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 3
          i32.const 1
          i32.sub
        else
          local.get 3
        end
        local.set 5
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u align=1
          i32.store16 align=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load16_u align=1
          i32.store16 offset=2 align=1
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
          i32.sub
          local.tee 5
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i64.extend_i32_u
    else
      i64.const 0
    end)
  ;; Function 7271
  ;; Public source: wuffs_base__pixel_swizzler__xxx__index__src | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5857
  (func $fn_7271 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 3
    i32.const 1024
    i32.eq
    if (result i64)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 3
          i32.div_u
          local.tee 1
          local.get 5
          local.get 1
          local.get 5
          i32.lt_u
          select
          local.tee 1
          i32.const 4
          i32.gt_u
          if  ;; label = @4
            local.get 1
            local.set 3
            loop  ;; label = @5
              local.get 0
              local.get 2
              local.get 4
              i32.load8_u
              i32.const 2
              i32.shl
              i32.add
              i32.load align=1
              i32.store align=1
              local.get 0
              local.get 2
              local.get 4
              i32.load8_u offset=1
              i32.const 2
              i32.shl
              i32.add
              i32.load align=1
              i32.store offset=3 align=1
              local.get 0
              local.get 2
              local.get 4
              i32.load8_u offset=2
              i32.const 2
              i32.shl
              i32.add
              i32.load align=1
              i32.store offset=6 align=1
              local.get 0
              local.get 2
              local.get 4
              i32.load8_u offset=3
              i32.const 2
              i32.shl
              i32.add
              i32.load align=1
              i32.store offset=9 align=1
              local.get 4
              i32.const 4
              i32.add
              local.set 4
              local.get 0
              i32.const 12
              i32.add
              local.set 0
              local.get 3
              i32.const 4
              i32.sub
              local.tee 3
              i32.const 4
              i32.gt_u
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 1
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 5
          i32.store8
          local.get 0
          local.get 5
          i32.const 16
          i32.shr_u
          i32.store8 offset=2
          local.get 0
          local.get 5
          i32.const 8
          i32.shr_u
          i32.store8 offset=1
          local.get 0
          i32.const 3
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 3
          i32.const 1
          i32.sub
        else
          local.get 3
        end
        local.set 5
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          i32.store8
          local.get 0
          local.get 3
          i32.const 16
          i32.shr_u
          i32.store8 offset=2
          local.get 0
          local.get 3
          i32.const 8
          i32.shr_u
          i32.store8 offset=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          i32.store8 offset=3
          local.get 0
          local.get 3
          i32.const 16
          i32.shr_u
          i32.store8 offset=5
          local.get 0
          local.get 3
          i32.const 8
          i32.shr_u
          i32.store8 offset=4
          local.get 0
          i32.const 6
          i32.add
          local.set 0
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 5
          i32.const 2
          i32.sub
          local.tee 5
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i64.extend_i32_u
    else
      i64.const 0
    end)
  ;; Function 7272
  ;; Public source: wuffs_base__pixel_swizzler__xxxx__index__src | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5859
  (func $fn_7272 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i64)
    local.get 3
    i32.const 1024
    i32.eq
    if (result i64)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 2
        i32.shr_u
        local.tee 1
        local.get 5
        local.get 1
        local.get 5
        i32.lt_u
        select
        local.tee 1
        i32.const 3
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          i32.store align=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          i32.store offset=4 align=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=2
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          i32.store offset=8 align=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=3
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          i32.store offset=12 align=1
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 3
          i32.const 4
          i32.sub
          local.tee 3
          i32.const 3
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          i32.store align=1
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 3
          i32.const 1
          i32.sub
        else
          local.get 3
        end
        local.set 5
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          i32.store align=1
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          i32.store offset=4 align=1
          local.get 0
          i32.const 8
          i32.add
          local.set 0
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 5
          i32.const 2
          i32.sub
          local.tee 5
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i64.extend_i32_u
    else
      i64.const 0
    end)
  ;; Function 7273
  ;; Public source: wuffs_base__pixel_swizzler__xxxxxxxx__index__src | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5854
  (func $fn_7273 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i64)
    local.get 3
    i32.const 1024
    i32.eq
    if (result i64)  ;; label = @1
      local.get 1
      i32.const 3
      i32.shr_u
      local.tee 1
      local.get 5
      local.get 1
      local.get 5
      i32.lt_u
      select
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load align=1
          local.tee 3
          i32.const 24
          i32.shr_u
          i32.const 257
          i32.mul
          local.tee 6
          i32.store8 offset=6
          local.get 0
          local.get 3
          i32.const 255
          i32.and
          i32.const 257
          i32.mul
          local.tee 7
          i32.store8
          local.get 0
          local.get 6
          i32.const 8
          i32.shr_u
          i32.store8 offset=7
          local.get 0
          local.get 3
          i32.const 16
          i32.shr_u
          i32.const 255
          i32.and
          i32.const 257
          i32.mul
          local.tee 6
          i32.store8 offset=4
          local.get 0
          local.get 7
          i32.const 8
          i32.shr_u
          i32.store8 offset=1
          local.get 0
          local.get 6
          i32.const 8
          i32.shr_u
          i32.store8 offset=5
          local.get 0
          local.get 3
          i32.const 8
          i32.shr_u
          i32.const 255
          i32.and
          i32.const 16842752
          i32.mul
          local.tee 3
          i32.const 24
          i32.shr_u
          i32.store8 offset=3
          local.get 0
          local.get 3
          i32.const 16
          i32.shr_u
          i32.store8 offset=2
          local.get 0
          i32.const 8
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 5
          i32.const 1
          i32.sub
          local.tee 5
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i64.extend_i32_u
    else
      i64.const 0
    end)
  ;; Function 7274
  ;; Public source: wuffs_base__pixel_swizzler__copy_1_1 | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5855
  (func $fn_7274 (type 59) (param i32 i32 i32 i32 i32 i32) (result i64)
    block  ;; label = @1
      local.get 1
      local.get 5
      local.get 1
      local.get 5
      i32.lt_u
      select
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      local.get 1
      memory.copy
    end
    local.get 1
    i64.extend_i32_u)
  ;; Function 7275
  ;; Public source: wuffs_base__pixel_swizzler__transparent_black_src | third_party/externals/wuffs/release/c/wuffs-v0.3.c | match: exact
  ;; Initial table slot: 5863
  (func $fn_7275 (type 154) (param i32 i32 i32 i32 i64 i32) (result i64)
    (local i64)
    local.get 5
    local.get 4
    local.get 1
    local.get 5
    i32.div_u
    i64.extend_i32_u
    local.tee 6
    local.get 4
    local.get 6
    i64.lt_u
    select
    local.tee 4
    i32.wrap_i64
    i32.mul
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.const 0
      local.get 1
      memory.fill
    end
    local.get 4)
  ;; Function 7276
  ;; Initial table slot: 5862
  (func $fn_7276 (type 154) (param i32 i32 i32 i32 i64 i32) (result i64)
    (local i64)
    local.get 4
    local.get 1
    local.get 5
    i32.div_u
    i64.extend_i32_u
    local.tee 6
    local.get 4
    local.get 6
    i64.lt_u
    select)
  ;; Function 7277
  ;; Initial table slot: 5845
  (func $fn_7277 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 1192
    i32.add)
  ;; Function 7278
  ;; Public source: SkScalingCodec::onDimensionsSupported(SkISize const&) | src/codec/SkWebpCodec.cpp (shared by several files) | match: exact
  ;; Initial table slot: 5836
  (func $fn_7278 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load
    local.tee 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load offset=4
    local.tee 1
    local.get 0
    i32.load offset=8
    i32.le_s
    local.get 2
    local.get 0
    i32.load offset=4
    i32.le_s
    i32.and
    local.get 1
    i32.const 0
    i32.gt_s
    i32.and)
  ;; Function 7279
  ;; Public source: portable::matrix_4x3(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 384
  (func $fn_7279 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    v128.load32_splat offset=32
    local.get 5
    local.get 1
    v128.load32_splat offset=16
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    local.get 1
    v128.load32_splat offset=36
    local.get 5
    local.get 1
    v128.load32_splat offset=20
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=8
    f32x4.mul
    local.get 1
    v128.load32_splat offset=40
    local.get 5
    local.get 1
    v128.load32_splat offset=24
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=12
    f32x4.mul
    local.get 1
    v128.load32_splat offset=44
    local.get 5
    local.get 1
    v128.load32_splat offset=28
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7280
  ;; Public source: SkScalingCodec::onGetScaledDimensions(float) const | src/codec/SkWebpCodec.cpp (shared by several files) | match: exact
  ;; Initial table slot: 5835
  (func $fn_7280 (type 34) (param i32 i32 f32)
    (local v128 v128)
    local.get 0
    i32.const 1
    v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
    local.get 2
    f32x4.splat
    local.get 1
    v128.load64_zero offset=4 align=4
    f32x4.convert_i32x4_s
    f32x4.mul
    f64x2.promote_low_f32x4
    v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
    f64x2.add
    f64x2.floor
    local.tee 3
    f64x2.extract_lane 0
    f32.demote_f64
    f32x4.splat
    local.get 3
    f64x2.extract_lane 1
    f32.demote_f64
    f32x4.replace_lane 1
    f32x4.pmin
    local.tee 3
    f32x4.extract_lane 1
    i32.trunc_sat_f32_s
    local.tee 1
    local.get 1
    i32.const 1
    i32.le_s
    select
    i32.const 1
    local.get 3
    v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
    f32x4.gt
    local.tee 4
    i64x2.extend_low_i32x4_s
    i32x4.extract_lane 2
    i32.const 1
    i32.and
    select
    i32.store offset=4
    local.get 0
    i32.const 1
    local.get 3
    f32x4.extract_lane 0
    i32.trunc_sat_f32_s
    local.tee 0
    local.get 0
    i32.const 1
    i32.le_s
    select
    i32.const 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 1
    i32.and
    select
    i32.store)
  ;; Function 7281
  ;; Initial table slot: 5833
  (func $fn_7281 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1829352
    i32.store offset=1192
    local.get 0
    i32.load offset=1204
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=1208
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 48
          i32.sub
          local.tee 3
          local.get 3
          i32.load
          i32.load
          call_indirect (type 1)
          drop
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=1204
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=1208
      local.get 0
      i32.load offset=1212
      drop
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1188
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
    i32.load offset=1184
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1184
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_1909
    end
    local.get 0
    call $fn_774
    call $free)
  ;; Function 7282
  ;; Initial table slot: 5832
  (func $fn_7282 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1829352
    i32.store offset=1192
    local.get 0
    i32.load offset=1204
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=1208
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 48
          i32.sub
          local.tee 3
          local.get 3
          i32.load
          i32.load
          call_indirect (type 1)
          drop
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=1204
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=1208
      local.get 0
      i32.load offset=1212
      drop
      local.get 2
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=1188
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
    i32.load offset=1184
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1184
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_1909
    end
    local.get 0
    call $fn_774)
  ;; Function 7283
  ;; Public source: SkWebpCodec::FrameHolder::~FrameHolder() | match: likely
  ;; Initial table slot: 5848
  (func $fn_7283 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1829352
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.set 3
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 48
          i32.sub
          local.tee 2
          local.get 2
          i32.load
          i32.load
          call_indirect (type 1)
          drop
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=12
        local.set 3
      end
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      i32.load offset=20
      drop
      local.get 3
      call $free
    end
    local.get 0
    call $free)
  ;; Function 7284
  ;; Public source: SkWebpCodec::FrameHolder::~FrameHolder() | src/codec/SkWebpCodec.cpp | match: exact
  ;; Initial table slot: 5847
  (func $fn_7284 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1829352
    i32.store
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.set 3
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 48
          i32.sub
          local.tee 2
          local.get 2
          i32.load
          i32.load
          call_indirect (type 1)
          drop
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=12
        local.set 3
      end
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      i32.load offset=20
      drop
      local.get 3
      call $free
    end
    local.get 0)
  ;; Function 7285
  ;; Initial table slot: 5991
  (func $fn_7285 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    select
    local.set 6
    global.get 0
    i32.const 4240
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 6
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          if  ;; label = @4
            local.get 3
            i32.const 144
            i32.add
            local.get 0
            local.get 0
            i32.load
            i32.load offset=48
            call_indirect (type 1)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=44
            call_indirect (type 1)
            i32.const 14
            i32.const 0
            call $fn_687
            local.get 3
            i32.load offset=144
            local.set 1
            br 1 (;@3;)
          end
          local.get 3
          i32.const 0
          i32.store offset=68
          local.get 3
          i64.const 0
          i64.store offset=60 align=4
          local.get 3
          i32.const 908872
          i32.store offset=56
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 3
              i32.const 144
              i32.add
              local.tee 1
              i32.const 12
              local.get 0
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              local.tee 5
              i32.const 12
              i32.lt_u
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=144
              i32.const 1179011410
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=152
              i32.const 1346520407
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.const 56
              i32.add
              local.get 1
              local.get 5
              call $fn_396
              drop
              block  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=16
                call_indirect (type 1)
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 0
                    local.get 3
                    i32.const 144
                    i32.add
                    local.tee 5
                    i32.const 8
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 5)
                    local.tee 7
                    i32.const 8
                    i32.lt_u
                    br_if 3 (;@5;)
                    local.get 3
                    i32.const 56
                    i32.add
                    local.tee 8
                    local.get 5
                    local.get 7
                    call $fn_396
                    drop
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.load offset=144
                        local.tee 7
                        i32.const 1480085590
                        i32.ne
                        if  ;; label = @11
                          local.get 7
                          i32.const 1278758998
                          i32.ne
                          if  ;; label = @12
                            local.get 7
                            i32.const 540561494
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 0
                            local.get 5
                            i32.const 10
                            local.get 0
                            i32.load
                            i32.load offset=8
                            call_indirect (type 5)
                            local.tee 1
                            i32.const 3
                            i32.lt_u
                            br_if 7 (;@5;)
                            local.get 8
                            local.get 5
                            local.get 1
                            call $fn_396
                            drop
                            local.get 3
                            i32.const 16
                            i32.add
                            local.get 8
                            call $fn_492
                            br 6 (;@6;)
                          end
                          local.get 0
                          local.get 3
                          i32.const 144
                          i32.add
                          local.tee 1
                          i32.const 5
                          local.get 0
                          i32.load
                          i32.load offset=8
                          call_indirect (type 5)
                          local.tee 4
                          i32.const 5
                          i32.lt_u
                          br_if 6 (;@5;)
                          local.get 3
                          i32.const 56
                          i32.add
                          local.tee 5
                          local.get 1
                          local.get 4
                          call $fn_396
                          drop
                          local.get 3
                          i32.const 16
                          i32.add
                          local.get 5
                          call $fn_492
                          br 5 (;@6;)
                        end
                        local.get 1
                        local.get 3
                        i32.load offset=148
                        i32.const 10
                        i32.ne
                        i32.or
                        i32.const 1
                        i32.and
                        br_if 5 (;@5;)
                        local.get 0
                        local.get 3
                        i32.const 144
                        i32.add
                        local.tee 1
                        i32.const 10
                        local.get 0
                        i32.load
                        i32.load offset=8
                        call_indirect (type 5)
                        local.tee 4
                        i32.const 10
                        i32.lt_u
                        br_if 5 (;@5;)
                        local.get 3
                        i32.const 56
                        i32.add
                        local.get 1
                        local.get 4
                        call $fn_396
                        drop
                        local.get 3
                        i32.load8_u offset=144
                        local.tee 1
                        i32.const 8
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 1
                          i32.const 2
                          i32.and
                          i32.const 1
                          i32.shr_u
                          local.set 4
                          br 2 (;@9;)
                        end
                        loop  ;; label = @11
                          local.get 3
                          i32.const 56
                          i32.add
                          local.tee 4
                          local.get 3
                          i32.const 144
                          i32.add
                          local.tee 1
                          local.get 0
                          local.get 1
                          i32.const 4096
                          local.get 0
                          i32.load
                          i32.load offset=8
                          call_indirect (type 5)
                          call $fn_396
                          drop
                          local.get 0
                          local.get 0
                          i32.load
                          i32.load offset=16
                          call_indirect (type 1)
                          i32.eqz
                          br_if 0 (;@11;)
                        end
                        local.get 3
                        i32.const 16
                        i32.add
                        local.get 4
                        call $fn_492
                        local.get 3
                        i32.load offset=16
                        local.set 1
                        local.get 4
                        call $fn_341
                        drop
                        local.get 1
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 0
                        local.get 0
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                        i32.const 0
                        local.set 0
                        br 7 (;@3;)
                      end
                      local.get 1
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      i32.load offset=148
                      local.tee 1
                      i32.const 1
                      i32.and
                      local.get 1
                      i32.add
                      local.tee 5
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 0
                          local.get 3
                          i32.const 144
                          i32.add
                          local.tee 8
                          i32.const 4096
                          local.get 5
                          local.get 5
                          i32.const 4096
                          i32.ge_u
                          select
                          local.get 0
                          i32.load
                          i32.load offset=8
                          call_indirect (type 5)
                          local.tee 1
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          i32.const 56
                          i32.add
                          local.get 8
                          local.get 1
                          call $fn_396
                          drop
                          local.get 5
                          local.get 1
                          i32.sub
                          local.tee 5
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      i32.const 1179471425
                      i32.eq
                      local.get 4
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 16
                      i32.add
                      local.get 3
                      i32.const 56
                      i32.add
                      call $fn_492
                      br 3 (;@6;)
                    end
                    i32.const 1
                    local.set 1
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=16
                    call_indirect (type 1)
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.const 16
                i32.add
                local.get 3
                i32.const 56
                i32.add
                call $fn_492
              end
              local.get 3
              i32.load offset=16
              local.set 1
              local.get 3
              i32.const 56
              i32.add
              call $fn_341
              drop
              i32.const 1
              local.set 10
              local.get 1
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 3
            i32.const 56
            i32.add
            call $fn_341
            drop
          end
          local.get 6
          i32.const 1
          i32.store
          i32.const 0
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        local.get 1
        i32.load offset=12
        i32.store offset=136
        local.get 3
        local.get 1
        i32.load offset=16
        i32.store offset=140
        local.get 3
        i32.const 136
        i32.add
        local.get 3
        i32.const 132
        i32.add
        call $fn_4415
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load offset=132
                  i32.const 1
                  i32.add
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 6
                i32.const 6
                i32.store
                br 2 (;@4;)
              end
              local.get 6
              i32.const 1
              i32.store
              br 1 (;@4;)
            end
            local.get 7
            if (result i32)  ;; label = @5
              local.get 7
              i32.load offset=32
            else
              i32.const 0
            end
            local.set 8
            local.get 7
            if (result i32)  ;; label = @5
              local.get 7
              i32.load offset=36
            else
              i32.const 0
            end
            local.tee 11
            i64.extend_i32_s
            local.get 8
            i64.extend_i32_s
            i64.mul
            i64.const 536870912
            i64.sub
            i64.const -2684354561
            i64.le_u
            if  ;; label = @5
              local.get 6
              i32.const 6
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            i32.const 0
            i32.store offset=128
            block  ;; label = @5
              local.get 7
              i32.const 75013
              local.get 3
              i32.const 144
              i32.add
              call $fn_4413
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 56
              i32.add
              local.get 3
              i32.load offset=152
              local.get 3
              i32.load offset=156
              call $fn_395
              local.get 3
              local.get 3
              i32.load offset=56
              i32.store offset=124
              local.get 3
              i32.const 0
              i32.store offset=56
              local.get 3
              i32.const 124
              i32.add
              call $fn_3080
              local.set 4
              local.get 3
              i32.load offset=128
              local.set 5
              local.get 3
              local.get 4
              i32.store offset=128
              local.get 5
              if  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load offset=964
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=8
                    local.tee 9
                    if  ;; label = @9
                      local.get 4
                      local.get 9
                      i32.const 1
                      i32.sub
                      i32.store offset=8
                      local.get 9
                      br_if 1 (;@8;)
                    end
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=16
                    call_indirect (type 0)
                  end
                end
                block  ;; label = @7
                  local.get 5
                  i32.load offset=956
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=4
                  local.tee 9
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=12
                    local.get 4
                    i32.load offset=8
                    local.get 9
                    call_indirect (type 2)
                  end
                  local.get 4
                  call $free
                end
                local.get 5
                call $free
              end
              block  ;; label = @6
                local.get 3
                i32.load offset=124
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=4
                local.tee 5
                if  ;; label = @7
                  local.get 4
                  i32.load offset=12
                  local.get 4
                  i32.load offset=8
                  local.get 5
                  call_indirect (type 2)
                end
                local.get 4
                call $free
              end
              local.get 3
              i32.load offset=56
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
              i32.load offset=4
              local.tee 5
              if  ;; label = @6
                local.get 4
                i32.load offset=12
                local.get 4
                i32.load offset=8
                local.get 5
                call_indirect (type 2)
              end
              local.get 4
              call $free
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=128
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              call $fn_1940
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 128
              i32.add
              call $fn_4419
            end
            local.get 3
            i32.const 1
            i32.store offset=120
            local.get 7
            i32.const 77944
            local.get 3
            i32.const 144
            i32.add
            call $fn_4413
            if  ;; label = @5
              local.get 3
              i32.load offset=152
              local.get 3
              i32.load offset=156
              local.get 3
              i32.const 120
              i32.add
              call $fn_4446
              drop
            end
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.const 1
                local.get 3
                i32.const 56
                i32.add
                call $fn_3015
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.store
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=92
                      local.get 3
                      i32.load offset=96
                      local.get 3
                      i32.const 16
                      i32.add
                      call $fn_3041
                      br_table 2 (;@7;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 0 (;@9;) 1 (;@8;) 0 (;@9;) 1 (;@8;)
                    end
                    local.get 6
                    i32.const 1
                    i32.store
                    br 2 (;@6;)
                  end
                  local.get 6
                  i32.const 6
                  i32.store
                  br 1 (;@6;)
                end
                i32.const 1
                local.set 5
                block  ;; label = @7
                  local.get 3
                  i32.load offset=100
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=72
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=76
                  local.get 11
                  i32.ne
                  local.set 5
                end
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.load offset=32
                        br_table 2 (;@8;) 0 (;@10;) 2 (;@8;) 1 (;@9;)
                      end
                      i32.const 11
                      i32.const 10
                      local.get 5
                      select
                      br 2 (;@7;)
                    end
                    local.get 6
                    i32.const 6
                    i32.store
                    br 2 (;@6;)
                  end
                  i32.const 9
                  i32.const 8
                  local.get 5
                  select
                end
                local.set 9
                local.get 6
                i32.const 0
                i32.store
                local.get 3
                i32.load offset=128
                local.set 6
                local.get 3
                i32.const 0
                i32.store offset=128
                local.get 3
                i32.const 144
                i32.add
                local.tee 4
                local.get 8
                local.get 11
                local.get 9
                local.get 5
                i32.const 8
                local.get 6
                i32.const 8
                call $via_image_encode_to_bytes_680
                i32.const 1220
                call $allocate_or_abort_207
                local.get 3
                local.get 1
                i32.store offset=12
                local.get 4
                i32.const 13
                local.get 0
                local.get 3
                i32.load offset=120
                call $fn_1445
                local.tee 5
                local.get 7
                i32.store offset=1184
                local.get 5
                i32.const 1829224
                i32.store
                local.get 3
                i32.const 12
                i32.add
                local.tee 0
                i32.load
                local.set 1
                local.get 0
                i32.const 0
                i32.store
                local.get 5
                i64.const 0
                i64.store offset=1204 align=4
                local.get 5
                i32.const 1829352
                i32.store offset=1192
                local.get 5
                local.get 1
                i32.store offset=1188
                local.get 5
                i32.const 1209
                i32.add
                i64.const 0
                i64.store align=1
                local.get 5
                local.get 10
                i32.store8 offset=1217
                local.get 5
                local.get 5
                i64.load offset=4 align=4
                i64.store offset=1196 align=4
                local.get 0
                call $via_image_encode_to_bytes_833
                local.get 4
                call $via_image_encode_to_bytes_466
                drop
                i32.const 0
                local.set 7
                i32.const 0
                local.set 0
                i32.const 0
                br 1 (;@5;)
              end
              i32.const 0
              local.set 5
              local.get 1
            end
            local.set 4
            local.get 3
            i32.load offset=128
            local.set 6
            local.get 3
            i32.const 0
            i32.store offset=128
            local.get 6
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 6
              i32.load offset=964
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              br_if 0 (;@5;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              block  ;; label = @6
                local.get 1
                i32.load offset=8
                local.tee 8
                if  ;; label = @7
                  local.get 1
                  local.get 8
                  i32.const 1
                  i32.sub
                  i32.store offset=8
                  local.get 8
                  br_if 1 (;@6;)
                end
                local.get 1
                local.get 1
                i32.load
                i32.load offset=16
                call_indirect (type 0)
              end
            end
            block  ;; label = @5
              local.get 6
              i32.load offset=956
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
              i32.load offset=4
              local.tee 8
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.get 1
                i32.load offset=8
                local.get 8
                call_indirect (type 2)
              end
              local.get 1
              call $free
            end
            local.get 6
            call $free
            br 1 (;@3;)
          end
          i32.const 0
          local.set 5
          local.get 1
          local.set 4
        end
        local.get 7
        if  ;; label = @3
          local.get 7
          call $fn_1909
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 4
          i32.load offset=12
          local.get 4
          i32.load offset=8
          local.get 1
          call_indirect (type 2)
        end
        local.get 4
        call $free
      end
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 4240
    i32.add
    global.set 0
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 7286
  ;; Public source: SkWebpDecoder::IsWebp(void const*, unsigned long) | src/codec/SkWebpCodec.cpp | match: likely
  ;; Initial table slot: 5992
  (func $fn_7286 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.const 14
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load align=1
      i32.const 1179011410
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      i32.const 74854
      i32.const 6
      call $fn_219
      i32.eqz
      local.set 2
    end
    local.get 2)
  ;; Function 7287
  ;; Initial table slot: 5838
  (func $fn_7287 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128 v128 v128 v128 f32 f32)
    global.get 0
    i32.const 720
    i32.sub
    local.tee 14
    global.set 0
    local.get 4
    i32.load offset=8
    local.set 8
    block  ;; label = @1
      local.get 14
      i32.const 520
      i32.add
      local.tee 7
      if (result i32)  ;; label = @2
        local.get 7
        i32.const 0
        i32.const 200
        memory.fill
        local.get 7
        i32.const 40
        i32.add
        local.tee 7
        if (result i32)  ;; label = @3
          local.get 7
          i32.const 0
          i32.const 84
          memory.fill
          i32.const 1
        else
          i32.const 0
        end
        i32.const 0
        i32.ne
      else
        i32.const 0
      end
      i32.eqz
      if  ;; label = @2
        i32.const 6
        local.set 40
        br 1 (;@1;)
      end
      local.get 14
      i32.const 560
      i32.add
      i32.const 6
      local.set 40
      block  ;; label = @2
        local.get 0
        call $fn_4410
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 40
        local.get 0
        i32.load offset=1184
        local.get 8
        i32.const 1
        i32.add
        local.get 14
        i32.const 456
        i32.add
        call $fn_3015
        drop
        i32.const 1
        local.set 38
        local.get 8
        if  ;; label = @3
          local.get 0
          i32.load offset=1204
          local.get 8
          i32.const 48
          i32.mul
          i32.add
          i32.load offset=12
          i32.const -1
          i32.eq
          local.set 38
        end
        local.get 14
        local.get 14
        i32.load offset=468
        local.tee 33
        i32.store offset=444
        local.get 14
        local.get 14
        i32.load offset=464
        local.tee 22
        i32.store offset=440
        local.get 14
        i64.const -2147483647
        i64.const 2147483647
        local.get 14
        i64.load32_s offset=476
        local.get 33
        i64.extend_i32_s
        i64.add
        local.tee 58
        local.get 58
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 58
        local.get 58
        i64.const -2147483647
        i64.le_s
        select
        i32.wrap_i64
        local.tee 9
        i32.store offset=452
        local.get 14
        i64.const -2147483647
        i64.const 2147483647
        local.get 14
        i64.load32_s offset=472
        local.get 22
        i64.extend_i32_s
        i64.add
        local.tee 58
        local.get 58
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 58
        local.get 58
        i64.const -2147483647
        i64.le_s
        select
        i32.wrap_i64
        local.tee 36
        i32.store offset=448
        block  ;; label = @3
          local.get 22
          br_if 0 (;@3;)
          local.get 33
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.get 36
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 9
          i32.ne
          local.set 40
        end
        local.get 38
        local.get 40
        i32.and
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          i32.load
          call $fn_1663
          local.get 14
          i32.load offset=444
          local.set 33
          local.get 14
          i32.load offset=440
          local.set 22
          local.get 14
          i32.load offset=448
          local.set 36
          local.get 14
          i32.load offset=452
          local.set 9
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load offset=4
            local.tee 7
            i32.eqz
            if  ;; label = @5
              local.get 9
              local.get 33
              i32.sub
              local.set 7
              local.get 36
              local.get 22
              i32.sub
              local.set 10
              br 1 (;@4;)
            end
            local.get 14
            local.get 7
            v128.load align=4
            v128.store offset=384 align=8
            local.get 14
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            local.get 14
            local.get 14
            i32.const 384
            i32.add
            local.get 14
            i32.const 440
            i32.add
            call $fn_248
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 40
              br 3 (;@2;)
            end
            local.get 14
            i64.const -2147483647
            i64.const 2147483647
            i32.const 0
            local.get 14
            i32.load offset=384
            local.tee 10
            local.get 22
            local.get 10
            local.get 22
            i32.lt_s
            select
            local.tee 9
            i32.sub
            i64.extend_i32_s
            local.tee 60
            local.get 14
            i64.load32_s offset=440
            i64.add
            local.tee 58
            local.get 58
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 58
            local.get 58
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=440
            local.get 14
            i64.const -2147483647
            i64.const 2147483647
            i32.const 0
            local.get 14
            i32.load offset=388
            local.tee 7
            local.get 33
            local.get 7
            local.get 33
            i32.lt_s
            select
            local.tee 8
            i32.sub
            i64.extend_i32_s
            local.tee 59
            local.get 14
            i64.load32_s offset=444
            i64.add
            local.tee 58
            local.get 58
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 58
            local.get 58
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=444
            local.get 14
            i64.const -2147483647
            i64.const 2147483647
            local.get 14
            i64.load32_s offset=448
            local.get 60
            i64.add
            local.tee 58
            local.get 58
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 58
            local.get 58
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=448
            local.get 14
            i64.const -2147483647
            i64.const 2147483647
            local.get 14
            i64.load32_s offset=452
            local.get 59
            i64.add
            local.tee 58
            local.get 58
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 58
            local.get 58
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=452
            local.get 14
            i64.const -2147483647
            i64.const 2147483647
            local.get 59
            local.get 7
            i64.extend_i32_s
            i64.add
            local.tee 58
            local.get 58
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 58
            local.get 58
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=388
            local.get 14
            i64.const -2147483647
            i64.const 2147483647
            local.get 60
            local.get 10
            i64.extend_i32_s
            i64.add
            local.tee 58
            local.get 58
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 58
            local.get 58
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=384
            local.get 14
            i64.const -2147483647
            i64.const 2147483647
            local.get 14
            i64.load32_s offset=392
            local.get 60
            i64.add
            local.tee 58
            local.get 58
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 58
            local.get 58
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=392
            local.get 14
            i64.const -2147483647
            i64.const 2147483647
            local.get 14
            i64.load32_s offset=396
            local.get 59
            i64.add
            local.tee 58
            local.get 58
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 58
            local.get 58
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=396
            local.get 14
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            local.get 14
            local.get 14
            i32.const 440
            i32.add
            local.get 14
            i32.const 384
            i32.add
            call $fn_248
            drop
            local.get 14
            i32.const 1
            i32.store offset=652
            local.get 14
            local.get 14
            i64.load offset=384
            i64.store offset=656 align=4
            local.get 14
            local.get 14
            i32.load offset=12
            local.get 14
            i32.load offset=4
            i32.sub
            local.tee 7
            i32.store offset=668
            local.get 14
            local.get 14
            i32.load offset=8
            local.get 14
            i32.load
            i32.sub
            local.tee 10
            i32.store offset=664
            local.get 33
            local.get 8
            i32.sub
            local.set 33
            local.get 22
            local.get 9
            i32.sub
            local.set 22
            local.get 4
            i32.load offset=4
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=8
            local.get 4
            i32.load
            i32.sub
            local.set 9
            local.get 4
            i32.load offset=12
            local.get 4
            i32.load offset=4
            i32.sub
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=4
          local.set 9
          local.get 0
          i32.load offset=8
        end
        local.set 8
        local.get 1
        i64.load offset=12 align=4
        local.tee 58
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            local.get 58
            i32.wrap_i64
            local.tee 36
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 8
            i32.ne
            br_if 0 (;@4;)
            local.get 10
            local.set 36
            local.get 7
            local.set 4
            br 1 (;@3;)
          end
          local.get 14
          i32.const 1
          i32.store offset=672
          local.get 40
          if  ;; label = @4
            i32.const 0
            local.set 40
            local.get 36
            f32.convert_i32_s
            local.get 9
            f32.convert_i32_s
            f32.div
            local.tee 65
            local.get 10
            f32.convert_i32_s
            f32.mul
            i32.trunc_sat_f32_s
            local.tee 36
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            f32.convert_i32_s
            local.get 8
            f32.convert_i32_s
            f32.div
            local.tee 66
            local.get 7
            f32.convert_i32_s
            f32.mul
            i32.trunc_sat_f32_s
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 65
            local.get 22
            f32.convert_i32_s
            f32.mul
            i32.trunc_sat_f32_s
            local.set 22
            local.get 66
            local.get 33
            f32.convert_i32_s
            f32.mul
            i32.trunc_sat_f32_s
            local.set 33
          end
          local.get 14
          local.get 4
          i32.store offset=680
          local.get 14
          local.get 36
          i32.store offset=676
        end
        local.get 38
        local.get 14
        i32.load offset=504
        i32.const 0
        i32.ne
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 14
          i32.load offset=500
          i32.const 0
          i32.ne
          local.set 48
        end
        local.get 1
        local.tee 43
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 14
        i32.const 420
        i32.add
        local.tee 28
        local.get 1
        i32.store
        local.get 28
        local.get 43
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 28
        local.get 43
        i64.load offset=12 align=4
        local.tee 58
        i64.store offset=12 align=4
        block  ;; label = @3
          local.get 14
          i32.load offset=500
          i32.eqz
          if  ;; label = @4
            local.get 14
            i32.const 384
            i32.add
            local.tee 7
            local.get 28
            i32.const 1
            call $fn_858
            local.get 7
            i32.load
            local.set 1
            local.get 7
            i32.const 0
            i32.store
            local.get 14
            local.get 1
            i32.store
            local.get 14
            local.get 7
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 14
            local.get 58
            i64.store offset=12 align=4
            local.get 7
            call $fn_211
            drop
            local.get 28
            local.get 14
            call $fn_390
            local.get 28
            local.get 14
            i64.load offset=12 align=4
            i64.store offset=12 align=4
            local.get 14
            call $fn_211
            drop
            br 1 (;@3;)
          end
          local.get 48
          local.get 0
          i32.load offset=200
          i32.const 0
          i32.ne
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 14
          i32.const 384
          i32.add
          local.tee 7
          local.get 28
          i32.const 3
          call $fn_858
          local.get 7
          i32.load
          local.set 1
          local.get 7
          i32.const 0
          i32.store
          local.get 14
          local.get 1
          i32.store
          local.get 14
          local.get 7
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 14
          local.get 58
          i64.store offset=12 align=4
          local.get 7
          call $fn_211
          drop
          local.get 28
          local.get 14
          call $fn_390
          local.get 28
          local.get 14
          i64.load offset=12 align=4
          i64.store offset=12 align=4
          local.get 14
          call $fn_211
          drop
        end
        local.get 0
        i32.load offset=200
        if  ;; label = @3
          local.get 28
          i64.load offset=12 align=4
          local.set 58
          local.get 14
          i32.const 384
          i32.add
          local.tee 7
          local.get 28
          i32.const 6
          call $fn_824
          local.get 7
          i32.load
          local.set 1
          local.get 7
          i32.const 0
          i32.store
          local.get 14
          local.get 1
          i32.store
          local.get 14
          local.get 7
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 14
          local.get 58
          i64.store offset=12 align=4
          local.get 7
          call $fn_211
          drop
          local.get 28
          local.get 14
          call $fn_390
          local.get 28
          local.get 14
          i64.load offset=12 align=4
          i64.store offset=12 align=4
          local.get 14
          call $fn_211
          drop
        end
        local.get 14
        i32.const 384
        i32.add
        local.tee 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 1
        i64.const 0
        i64.store offset=16 align=4
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i64.const 0
        i64.store offset=24 align=4
        local.get 1
        local.set 38
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=200
              if  ;; label = @6
                local.get 48
                local.get 43
                i32.load offset=4
                i32.const -3
                i32.and
                i32.const 4
                i32.ne
                i32.or
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 48
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 38
            local.get 28
            call $fn_1204
            br 1 (;@3;)
          end
          local.get 38
          local.get 28
          local.get 2
          local.get 3
          i32.const 0
          i32.const 0
          call $fn_714
          drop
        end
        local.get 28
        i32.load offset=8
        local.set 1
        i32.const 6
        local.set 40
        i32.const 6
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 28
                i32.load offset=4
                i32.const 2
                i32.sub
                br_table 3 (;@3;) 2 (;@4;) 1 (;@5;) 2 (;@4;) 0 (;@6;) 2 (;@4;)
              end
              i32.const 8
              i32.const 3
              local.get 1
              i32.const 2
              i32.eq
              select
              local.set 10
              br 2 (;@3;)
            end
            i32.const 7
            i32.const 1
            local.get 1
            i32.const 2
            i32.eq
            select
            local.set 10
            br 1 (;@3;)
          end
          i32.const 13
          local.set 10
        end
        local.get 14
        i32.const 1
        i32.store offset=572
        local.get 14
        local.get 10
        i32.store offset=560
        local.get 14
        local.get 38
        local.get 22
        local.get 33
        call $fn_1110
        i32.store offset=576
        local.get 14
        local.get 38
        i32.load offset=8
        local.tee 1
        i32.store offset=580
        local.get 14
        local.get 38
        i32.const 12
        i32.add
        local.get 1
        call $fn_857
        i32.store offset=584
        global.get 0
        i32.const 48
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i64.const 0
        i64.store offset=40
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=24 align=8
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=8 align=8
        block  ;; label = @3
          local.get 14
          i32.const 520
          i32.add
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.get 7
            i32.const 8
            i32.add
            call $fn_4411
            local.set 10
            br 1 (;@3;)
          end
          local.get 1
          i32.const 40
          i32.add
          local.get 1
          call $fn_4411
          local.tee 10
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 10
            br 1 (;@3;)
          end
          local.get 10
          local.get 1
          i32.const 124
          i32.add
          i32.store offset=24
        end
        local.get 7
        i32.const 48
        i32.add
        global.set 0
        local.get 10
        if  ;; label = @3
          local.get 14
          i32.const 0
          i32.store offset=380
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 14
              i32.load offset=492
              local.set 9
              local.get 14
              i32.load offset=496
              local.set 8
              i32.const 2
              local.set 1
              block  ;; label = @6
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i32.eqz
                br_if 0 (;@6;)
                i32.const 3
                i32.const 5
                i32.const 0
                local.get 10
                i32.load
                local.tee 1
                i32.const 6
                i32.ne
                select
                local.get 1
                i32.const 7
                i32.eq
                select
                local.tee 1
                i32.const 5
                i32.ne
                br_if 0 (;@6;)
                i32.const 2
                local.set 1
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 10
                    i32.load offset=176
                    br_table 0 (;@8;) 2 (;@6;) 1 (;@7;) 2 (;@6;)
                  end
                  local.get 10
                  i32.const 2
                  i32.store offset=176
                end
                local.get 10
                i32.load offset=192
                local.tee 1
                if (result i32)  ;; label = @7
                  local.get 1
                  local.get 10
                  i32.load offset=180
                  i32.add
                else
                  i32.const 0
                end
                local.set 7
                i32.const 2
                local.set 1
                local.get 8
                local.get 10
                i32.load offset=188
                i32.lt_u
                br_if 0 (;@6;)
                local.get 10
                local.get 8
                i32.store offset=188
                local.get 10
                local.get 9
                i32.store offset=192
                local.get 10
                local.get 8
                i32.store offset=184
                local.get 9
                local.get 10
                i32.load offset=180
                local.tee 1
                i32.add
                local.get 7
                i32.sub
                local.set 11
                local.get 10
                local.get 10
                i32.load offset=192
                local.get 1
                i32.add
                local.tee 7
                i32.store offset=132
                local.get 10
                local.get 10
                i32.load offset=184
                local.get 1
                i32.sub
                local.tee 1
                i32.store offset=128
                block  ;; label = @7
                  local.get 10
                  i32.load offset=64
                  local.tee 13
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load offset=60
                  i32.eqz
                  if  ;; label = @8
                    local.get 13
                    i32.load offset=316
                    local.set 7
                    block  ;; label = @9
                      local.get 11
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 13
                      i32.const 320
                      i32.add
                      local.set 1
                      i32.const 0
                      local.set 8
                      loop  ;; label = @10
                        local.get 1
                        local.get 8
                        i32.const 28
                        i32.mul
                        i32.add
                        local.get 11
                        call $fn_4478
                        local.get 8
                        i32.const 1
                        i32.add
                        local.tee 8
                        local.get 7
                        i32.le_u
                        br_if 0 (;@10;)
                      end
                      local.get 10
                      i32.load offset=176
                      i32.const 2
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 13
                      i32.const 12
                      i32.add
                      local.get 11
                      call $fn_4478
                    end
                    local.get 10
                    i32.load offset=192
                    local.get 10
                    i32.load offset=184
                    i32.add
                    local.get 13
                    local.get 7
                    i32.const 28
                    i32.mul
                    i32.add
                    local.tee 9
                    i32.load offset=332
                    local.tee 8
                    i32.sub
                    local.set 7
                    local.get 9
                    local.get 8
                    i32.store offset=332
                    local.get 9
                    local.get 7
                    local.get 8
                    i32.add
                    local.tee 1
                    i32.store offset=336
                    local.get 9
                    local.get 1
                    i32.const 3
                    i32.sub
                    local.get 8
                    local.get 7
                    i32.const 3
                    i32.gt_u
                    select
                    i32.store offset=340
                    local.get 10
                    i32.load
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 10
                    i32.load offset=60
                    br_if 1 (;@7;)
                    local.get 10
                    i32.load offset=64
                    local.tee 1
                    i32.load offset=2352
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 1
                    i32.load offset=2360
                    br_if 1 (;@7;)
                    local.get 13
                    local.get 13
                    i32.load offset=2352
                    local.get 11
                    i32.add
                    local.tee 7
                    i32.store offset=2352
                    local.get 13
                    i32.load offset=2348
                    local.tee 8
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 8
                    i32.load offset=20
                    local.tee 1
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 8
                    i32.load offset=8
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 1
                    i32.const 24
                    i32.add
                    local.get 7
                    i32.const 1
                    i32.add
                    local.get 13
                    i32.load offset=2356
                    i32.const 1
                    i32.sub
                    call $fn_4477
                    br 1 (;@7;)
                  end
                  local.get 13
                  i32.const 24
                  i32.add
                  local.get 7
                  local.get 1
                  call $fn_4477
                end
                global.get 0
                i32.const 48
                i32.sub
                local.tee 25
                global.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 10
                    i32.load
                    local.tee 9
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      i32.load offset=184
                      local.set 7
                      local.get 10
                      i32.load offset=192
                      local.set 1
                      local.get 10
                      i32.load offset=180
                      local.set 8
                      local.get 25
                      i32.const 0
                      i32.store offset=16
                      local.get 25
                      local.get 7
                      local.get 8
                      i32.sub
                      i32.store offset=12
                      local.get 25
                      local.get 1
                      local.get 8
                      i32.add
                      i32.store offset=8
                      i32.const 5
                      local.set 7
                      global.get 0
                      i32.const 16
                      i32.sub
                      local.tee 8
                      global.set 0
                      local.get 8
                      i32.const 0
                      i32.store offset=8
                      local.get 8
                      local.get 25
                      i32.const 8
                      i32.add
                      local.tee 1
                      i32.load
                      local.get 1
                      i32.load offset=4
                      i32.const 0
                      i32.const 0
                      i32.const 0
                      local.get 8
                      i32.const 8
                      i32.add
                      i32.const 0
                      local.get 1
                      call $fn_4468
                      i32.store offset=12
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          i32.load offset=12
                          local.tee 1
                          if  ;; label = @12
                            local.get 1
                            i32.const 7
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 8
                            i32.load offset=8
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 8
                          i32.load offset=8
                          i32.eqz
                          br_if 1 (;@10;)
                        end
                        local.get 8
                        i32.const 4
                        i32.store offset=12
                      end
                      local.get 8
                      i32.load offset=12
                      local.set 1
                      local.get 8
                      i32.const 16
                      i32.add
                      global.set 0
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            br_table 1 (;@11;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 0 (;@12;) 2 (;@10;) 0 (;@12;)
                          end
                          local.get 10
                          i32.load
                          i32.const 3
                          i32.eq
                          if  ;; label = @12
                            local.get 10
                            i32.load offset=64
                            local.get 10
                            i32.const 68
                            i32.add
                            call $fn_893
                            drop
                          end
                          local.get 10
                          i32.const 7
                          i32.store
                          local.get 1
                          local.set 7
                          local.get 10
                          i32.load
                          local.set 9
                          br 3 (;@8;)
                        end
                        local.get 10
                        local.get 25
                        i32.load offset=32
                        i32.store offset=292
                        local.get 10
                        local.get 25
                        i32.load offset=40
                        local.tee 1
                        i32.store offset=60
                        block  ;; label = @11
                          local.get 1
                          i32.eqz
                          if  ;; label = @12
                            block  ;; label = @13
                              i64.const 1
                              i32.const 2380
                              call $via_image_encode_to_bytes_619
                              local.tee 7
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 7
                              i32.const 0
                              i32.store
                              local.get 7
                              i32.const 76486
                              i32.store offset=8
                              local.get 7
                              i32.const 128
                              i32.add
                              i32.const 1827948
                              i32.load
                              call_indirect (type 0)
                              local.get 7
                              i32.const 0
                              i32.store offset=316
                              local.get 7
                              i32.const 0
                              i32.store offset=4
                              i32.const 1827888
                              i32.load
                              local.tee 1
                              i32.const 1828016
                              i32.load
                              i32.eq
                              br_if 0 (;@13;)
                              i32.const 1868272
                              block (result i32)  ;; label = @14
                                block  ;; label = @15
                                  local.get 1
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 2
                                  local.get 1
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 5342
                                  br 1 (;@14;)
                                end
                                i32.const 5343
                              end
                              i32.store
                              i32.const 1828016
                              i32.const 1827888
                              i32.load
                              i32.store
                            end
                            local.get 7
                            i32.eqz
                            if  ;; label = @13
                              i32.const 1
                              local.set 7
                              local.get 10
                              i32.load
                              local.set 9
                              br 5 (;@8;)
                            end
                            local.get 7
                            i32.const 1
                            i32.store offset=40
                            local.get 10
                            local.get 7
                            i32.store offset=64
                            local.get 7
                            local.get 25
                            i32.load offset=24
                            i32.store offset=2352
                            local.get 7
                            local.get 25
                            i32.load offset=28
                            i32.store offset=2356
                            local.get 25
                            i32.load offset=20
                            local.set 7
                            local.get 10
                            i32.const 1
                            i32.store
                            br 1 (;@11;)
                          end
                          i64.const 1
                          i32.const 288
                          call $via_image_encode_to_bytes_619
                          local.tee 1
                          if  ;; label = @12
                            local.get 1
                            i64.const 8589934592
                            i64.store
                            call $via_image_encode_to_bytes_1933
                          end
                          local.get 1
                          i32.eqz
                          if  ;; label = @12
                            i32.const 1
                            local.set 7
                            local.get 10
                            i32.load
                            local.set 9
                            br 4 (;@8;)
                          end
                          local.get 10
                          local.get 1
                          i32.store offset=64
                          local.get 25
                          i32.load offset=20
                          local.set 7
                          local.get 10
                          i32.const 4
                          i32.store
                        end
                        local.get 10
                        local.get 7
                        local.get 10
                        i32.load offset=180
                        i32.add
                        local.tee 1
                        i32.store offset=180
                        local.get 10
                        local.get 10
                        i32.load offset=192
                        local.get 1
                        i32.add
                        i32.store offset=132
                        local.get 10
                        local.get 10
                        i32.load offset=184
                        local.get 1
                        i32.sub
                        i32.store offset=128
                        i32.const 0
                        local.set 7
                      end
                      local.get 10
                      i32.load
                      local.set 9
                      br 1 (;@8;)
                    end
                    i32.const 5
                    local.set 7
                    local.get 10
                    i32.load offset=64
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  i32.const 1
                  local.set 8
                  local.get 9
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    i32.const 5
                    local.set 7
                    local.get 10
                    i32.load offset=184
                    local.get 10
                    i32.load offset=180
                    local.tee 1
                    i32.sub
                    local.tee 9
                    i32.const 10
                    i32.ge_u
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        i32.load offset=192
                        local.get 1
                        i32.add
                        local.tee 8
                        local.get 9
                        local.get 10
                        i32.load offset=292
                        local.get 25
                        i32.const 8
                        i32.add
                        local.get 25
                        i32.const 44
                        i32.add
                        call $via_image_encode_to_bytes_3042
                        i32.eqz
                        if  ;; label = @11
                          i32.const 3
                          local.set 7
                          i32.const 7
                          local.set 8
                          local.get 10
                          i32.load
                          i32.const 3
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 10
                          i32.load offset=64
                          local.get 10
                          i32.const 68
                          i32.add
                          call $fn_893
                          drop
                          br 1 (;@10;)
                        end
                        local.get 8
                        i32.load16_u align=1
                        local.set 7
                        local.get 8
                        i32.load8_u offset=2
                        local.set 1
                        local.get 10
                        local.get 8
                        i32.store offset=132
                        local.get 10
                        local.get 9
                        i32.store offset=128
                        local.get 10
                        local.get 7
                        local.get 1
                        i32.const 16
                        i32.shl
                        i32.or
                        i32.const 5
                        i32.shr_u
                        i32.const 10
                        i32.add
                        i32.store offset=196
                        i32.const 0
                        local.set 7
                        i32.const 2
                        local.set 8
                      end
                      local.get 10
                      local.get 8
                      i32.store
                    end
                    local.get 8
                    local.set 9
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        i32.const 2
                        i32.ne
                        br_if 0 (;@10;)
                        i32.const 5
                        local.set 7
                        local.get 10
                        i32.load offset=196
                        local.get 10
                        i32.load offset=184
                        local.get 10
                        i32.load offset=180
                        i32.sub
                        i32.gt_u
                        br_if 1 (;@9;)
                        local.get 10
                        i32.load offset=4
                        local.set 41
                        block  ;; label = @11
                          block  ;; label = @12
                            block (result i32)  ;; label = @13
                              local.get 10
                              i32.const 68
                              i32.add
                              local.tee 31
                              local.set 21
                              block  ;; label = @14
                                local.get 10
                                i32.load offset=64
                                local.tee 6
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 6
                                i32.const 0
                                i32.store
                                local.get 6
                                i32.const 76486
                                i32.store offset=8
                                block  ;; label = @15
                                  local.get 21
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 2
                                    i32.store
                                    local.get 6
                                    i32.const 111083
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  local.get 21
                                  i32.load offset=60
                                  local.tee 13
                                  i32.const 3
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 7
                                    i32.store
                                    local.get 6
                                    i32.const 107450
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  local.get 21
                                  i32.load offset=64
                                  local.tee 19
                                  i32.load8_u offset=1
                                  local.set 11
                                  local.get 19
                                  i32.load8_u offset=2
                                  local.set 9
                                  local.get 6
                                  local.get 19
                                  i32.load8_u
                                  local.tee 15
                                  i32.const 4
                                  i32.shr_u
                                  i32.const 1
                                  i32.and
                                  local.tee 8
                                  i32.store8 offset=46
                                  local.get 6
                                  local.get 15
                                  i32.const 1
                                  i32.shr_u
                                  i32.const 7
                                  i32.and
                                  local.tee 7
                                  i32.store8 offset=45
                                  local.get 6
                                  local.get 15
                                  i32.const 1
                                  i32.and
                                  local.tee 1
                                  i32.eqz
                                  i32.store8 offset=44
                                  local.get 6
                                  local.get 15
                                  local.get 11
                                  i32.const 8
                                  i32.shl
                                  i32.or
                                  local.get 9
                                  i32.const 16
                                  i32.shl
                                  i32.or
                                  i32.const 5
                                  i32.shr_u
                                  local.tee 18
                                  i32.store offset=48
                                  local.get 7
                                  i32.const 4
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 3
                                    i32.store
                                    local.get 6
                                    i32.const 107044
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  local.get 8
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 4
                                    i32.store
                                    local.get 6
                                    i32.const 107773
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  local.get 13
                                  i32.const 3
                                  i32.sub
                                  local.set 7
                                  local.get 19
                                  i32.const 3
                                  i32.add
                                  local.set 23
                                  local.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 7
                                    i32.const 6
                                    i32.le_u
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 7
                                      i32.store
                                      local.get 6
                                      i32.const 42268
                                      i32.store offset=8
                                      br 2 (;@15;)
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 23
                                        i32.load8_u
                                        i32.const 157
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 19
                                        i32.load8_u offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 19
                                        i32.load8_u offset=5
                                        i32.const 42
                                        i32.eq
                                        br_if 1 (;@17;)
                                      end
                                      local.get 6
                                      i32.const 3
                                      i32.store
                                      local.get 6
                                      i32.const 63750
                                      i32.store offset=8
                                      br 2 (;@15;)
                                    end
                                    local.get 6
                                    local.get 19
                                    i32.load8_u offset=6
                                    local.get 19
                                    i32.load8_u offset=7
                                    i32.const 8
                                    i32.shl
                                    i32.const 16128
                                    i32.and
                                    i32.or
                                    local.tee 8
                                    i32.store16 offset=52
                                    local.get 6
                                    local.get 19
                                    i32.load8_u offset=7
                                    i32.const 6
                                    i32.shr_u
                                    i32.store8 offset=56
                                    local.get 6
                                    local.get 19
                                    i32.load8_u offset=8
                                    local.get 19
                                    i32.load8_u offset=9
                                    i32.const 8
                                    i32.shl
                                    i32.const 16128
                                    i32.and
                                    i32.or
                                    local.tee 7
                                    i32.store16 offset=54
                                    local.get 19
                                    i32.load8_u offset=9
                                    local.set 1
                                    local.get 6
                                    local.get 7
                                    i32.const 15
                                    i32.add
                                    i32.const 4
                                    i32.shr_u
                                    i32.store offset=296
                                    local.get 6
                                    local.get 8
                                    i32.const 15
                                    i32.add
                                    i32.const 4
                                    i32.shr_u
                                    i32.store offset=292
                                    local.get 6
                                    local.get 1
                                    i32.const 6
                                    i32.shr_u
                                    i32.store8 offset=57
                                    local.get 21
                                    i32.const 0
                                    i32.store offset=84
                                    local.get 21
                                    local.get 7
                                    i32.store offset=4
                                    local.get 21
                                    local.get 8
                                    i32.store
                                    local.get 21
                                    local.get 7
                                    i32.store offset=100
                                    local.get 21
                                    local.get 8
                                    i32.store offset=96
                                    local.get 21
                                    i32.const 0
                                    i32.store offset=92
                                    local.get 21
                                    local.get 7
                                    i32.store offset=88
                                    local.get 21
                                    local.get 8
                                    i32.store offset=80
                                    local.get 21
                                    i64.const 0
                                    i64.store offset=72 align=4
                                    local.get 21
                                    local.get 7
                                    i32.store offset=16
                                    local.get 21
                                    local.get 8
                                    i32.store offset=12
                                    local.get 6
                                    i32.const 65535
                                    i32.store16 offset=908
                                    local.get 6
                                    i32.const 255
                                    i32.store8 offset=910
                                    local.get 6
                                    i32.const 0
                                    i32.store offset=124
                                    local.get 6
                                    v128.const i32x4 0x00000000 0x00000000 0x00000001 0x00000000
                                    v128.store offset=108 align=4
                                    local.get 19
                                    i32.const 10
                                    i32.add
                                    local.set 23
                                    local.get 6
                                    i32.load offset=48
                                    local.set 18
                                    local.get 13
                                    i32.const 10
                                    i32.sub
                                    local.set 7
                                  end
                                  local.get 7
                                  local.get 18
                                  i32.lt_u
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.const 7
                                    i32.store
                                    local.get 6
                                    i32.const 54511
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  i32.const 12
                                  i32.add
                                  local.tee 16
                                  local.get 23
                                  local.get 18
                                  call $fn_3046
                                  local.get 6
                                  i32.load offset=48
                                  local.set 9
                                  local.get 6
                                  i32.load8_u offset=44
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    i32.store8 offset=58
                                    local.get 6
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    i32.store8 offset=59
                                  end
                                  local.get 6
                                  local.get 16
                                  i32.const 1
                                  call $fn_385
                                  local.tee 1
                                  i32.store offset=108
                                  block  ;; label = @16
                                    local.get 1
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 16
                                      i32.const 1
                                      call $fn_385
                                      i32.store offset=112
                                      local.get 16
                                      i32.const 1
                                      call $fn_385
                                      if  ;; label = @18
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        i32.store offset=116
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          i32.const 7
                                          call $fn_635
                                        else
                                          i32.const 0
                                        end
                                        i32.store8 offset=120
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          i32.const 7
                                          call $fn_635
                                        else
                                          i32.const 0
                                        end
                                        i32.store8 offset=121
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          i32.const 7
                                          call $fn_635
                                        else
                                          i32.const 0
                                        end
                                        i32.store8 offset=122
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          i32.const 7
                                          call $fn_635
                                        else
                                          i32.const 0
                                        end
                                        i32.store8 offset=123
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          i32.const 6
                                          call $fn_635
                                        else
                                          i32.const 0
                                        end
                                        i32.store8 offset=124
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          i32.const 6
                                          call $fn_635
                                        else
                                          i32.const 0
                                        end
                                        i32.store8 offset=125
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          i32.const 6
                                          call $fn_635
                                        else
                                          i32.const 0
                                        end
                                        i32.store8 offset=126
                                        local.get 6
                                        local.get 16
                                        i32.const 1
                                        call $fn_385
                                        if (result i32)  ;; label = @19
                                          local.get 16
                                          i32.const 6
                                          call $fn_635
                                        else
                                          i32.const 0
                                        end
                                        i32.store8 offset=127
                                      end
                                      local.get 6
                                      i32.load offset=112
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 6
                                      local.get 16
                                      i32.const 1
                                      call $fn_385
                                      if (result i32)  ;; label = @18
                                        local.get 16
                                        i32.const 8
                                        call $fn_385
                                      else
                                        i32.const 255
                                      end
                                      i32.store8 offset=908
                                      local.get 6
                                      local.get 16
                                      i32.const 1
                                      call $fn_385
                                      if (result i32)  ;; label = @18
                                        local.get 16
                                        i32.const 8
                                        call $fn_385
                                      else
                                        i32.const 255
                                      end
                                      i32.store8 offset=909
                                      local.get 16
                                      i32.const 1
                                      call $fn_385
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 6
                                        i32.const 255
                                        i32.store8 offset=910
                                        br 2 (;@16;)
                                      end
                                      local.get 6
                                      local.get 16
                                      i32.const 8
                                      call $fn_385
                                      i32.store8 offset=910
                                      br 1 (;@16;)
                                    end
                                    local.get 6
                                    i32.const 0
                                    i32.store offset=112
                                  end
                                  local.get 6
                                  i32.load offset=36
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.const 3
                                    i32.store
                                    local.get 6
                                    i32.const 42213
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  local.get 16
                                  i32.const 1
                                  call $fn_385
                                  i32.store offset=60
                                  local.get 6
                                  local.get 16
                                  i32.const 6
                                  call $fn_385
                                  i32.store offset=64
                                  local.get 6
                                  local.get 16
                                  i32.const 3
                                  call $fn_385
                                  i32.store offset=68
                                  local.get 6
                                  local.get 16
                                  i32.const 1
                                  call $fn_385
                                  local.tee 1
                                  i32.store offset=72
                                  block  ;; label = @16
                                    local.get 1
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 16
                                      i32.const 6
                                      call $fn_635
                                      i32.store offset=76
                                    end
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 16
                                      i32.const 6
                                      call $fn_635
                                      i32.store offset=80
                                    end
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 16
                                      i32.const 6
                                      call $fn_635
                                      i32.store offset=84
                                    end
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 16
                                      i32.const 6
                                      call $fn_635
                                      i32.store offset=88
                                    end
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 16
                                      i32.const 6
                                      call $fn_635
                                      i32.store offset=92
                                    end
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 16
                                      i32.const 6
                                      call $fn_635
                                      i32.store offset=96
                                    end
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 16
                                      i32.const 6
                                      call $fn_635
                                      i32.store offset=100
                                    end
                                    local.get 16
                                    i32.const 1
                                    call $fn_385
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 6
                                    local.get 16
                                    i32.const 6
                                    call $fn_635
                                    i32.store offset=104
                                  end
                                  local.get 6
                                  local.get 6
                                  i32.load offset=64
                                  if (result i32)  ;; label = @16
                                    i32.const 1
                                    i32.const 2
                                    local.get 6
                                    i32.load offset=60
                                    select
                                  else
                                    i32.const 0
                                  end
                                  i32.store offset=2312
                                  local.get 16
                                  i32.load offset=24
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.const 3
                                    i32.store
                                    local.get 6
                                    i32.const 42241
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  block (result i32)  ;; label = @16
                                    local.get 9
                                    local.get 23
                                    i32.add
                                    local.set 1
                                    local.get 6
                                    i32.const -1
                                    local.get 6
                                    i32.const 12
                                    i32.add
                                    i32.const 2
                                    call $fn_385
                                    local.tee 8
                                    i32.shl
                                    i32.const -1
                                    i32.xor
                                    local.tee 15
                                    i32.store offset=316
                                    i32.const 7
                                    local.get 7
                                    local.get 9
                                    i32.sub
                                    local.tee 7
                                    local.get 15
                                    i32.const 3
                                    i32.mul
                                    local.tee 9
                                    i32.lt_u
                                    br_if 0 (;@16;)
                                    drop
                                    local.get 1
                                    local.get 7
                                    i32.add
                                    local.set 13
                                    local.get 7
                                    local.get 9
                                    i32.sub
                                    local.set 7
                                    local.get 1
                                    local.get 9
                                    i32.add
                                    local.set 23
                                    local.get 8
                                    if  ;; label = @17
                                      i32.const 1
                                      local.get 15
                                      local.get 15
                                      i32.const 1
                                      i32.le_u
                                      select
                                      local.set 11
                                      local.get 6
                                      i32.const 320
                                      i32.add
                                      local.set 9
                                      loop  ;; label = @18
                                        local.get 9
                                        local.get 24
                                        i32.const 28
                                        i32.mul
                                        i32.add
                                        local.get 23
                                        local.get 1
                                        i32.load16_u align=1
                                        local.get 1
                                        i32.load8_u offset=2
                                        i32.const 16
                                        i32.shl
                                        i32.or
                                        local.tee 8
                                        local.get 7
                                        local.get 7
                                        local.get 8
                                        i32.gt_u
                                        select
                                        local.tee 8
                                        call $fn_3046
                                        local.get 7
                                        local.get 8
                                        i32.sub
                                        local.set 7
                                        local.get 8
                                        local.get 23
                                        i32.add
                                        local.set 23
                                        local.get 1
                                        i32.const 3
                                        i32.add
                                        local.set 1
                                        local.get 24
                                        i32.const 1
                                        i32.add
                                        local.tee 24
                                        local.get 11
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 6
                                    local.get 15
                                    i32.const 28
                                    i32.mul
                                    i32.add
                                    i32.const 320
                                    i32.add
                                    local.get 23
                                    local.get 7
                                    call $fn_3046
                                    i32.const 0
                                    local.get 13
                                    local.get 23
                                    i32.gt_u
                                    br_if 0 (;@16;)
                                    drop
                                    i32.const 5
                                    i32.const 7
                                    local.get 6
                                    i32.load offset=40
                                    select
                                  end
                                  local.tee 1
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    br_if 2 (;@14;)
                                    local.get 6
                                    local.get 1
                                    i32.store
                                    local.get 6
                                    i32.const 34263
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 18
                                  i32.const 0
                                  local.set 24
                                  local.get 6
                                  i32.const 12
                                  i32.add
                                  local.tee 1
                                  i32.const 7
                                  call $fn_385
                                  local.set 7
                                  local.get 1
                                  i32.const 1
                                  call $fn_385
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 4
                                    call $fn_635
                                    local.set 24
                                  end
                                  local.get 1
                                  i32.const 1
                                  call $fn_385
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 4
                                    call $fn_635
                                    local.set 18
                                  end
                                  local.get 1
                                  i32.const 1
                                  call $fn_385
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 4
                                    call $fn_635
                                    local.set 34
                                  end
                                  local.get 1
                                  i32.const 1
                                  call $fn_385
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 4
                                    call $fn_635
                                    local.set 26
                                  end
                                  local.get 1
                                  i32.const 1
                                  call $fn_385
                                  if (result i32)  ;; label = @16
                                    local.get 1
                                    i32.const 4
                                    call $fn_635
                                  else
                                    i32.const 0
                                  end
                                  local.set 13
                                  local.get 7
                                  local.set 1
                                  local.get 6
                                  i32.load offset=108
                                  local.tee 8
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load8_s offset=120
                                    i32.const 0
                                    local.get 1
                                    local.get 6
                                    i32.load offset=116
                                    select
                                    i32.add
                                    local.set 1
                                  end
                                  local.get 6
                                  local.get 1
                                  local.get 13
                                  i32.add
                                  local.tee 11
                                  i32.store offset=804
                                  local.get 6
                                  i32.const 117
                                  local.get 1
                                  local.get 26
                                  i32.add
                                  local.tee 9
                                  local.get 9
                                  i32.const 117
                                  i32.ge_u
                                  select
                                  i32.const 0
                                  local.get 9
                                  i32.const 0
                                  i32.ge_s
                                  select
                                  i32.const 841440
                                  i32.add
                                  i32.load8_u
                                  i32.store offset=796
                                  local.get 6
                                  i32.const 127
                                  local.get 1
                                  local.get 1
                                  i32.const 127
                                  i32.ge_u
                                  select
                                  i32.const 0
                                  local.get 1
                                  i32.const 0
                                  i32.ge_s
                                  select
                                  i32.const 1
                                  i32.shl
                                  i32.const 841568
                                  i32.add
                                  i32.load16_u
                                  i32.store offset=784
                                  local.get 6
                                  i32.const 127
                                  local.get 1
                                  local.get 24
                                  i32.add
                                  local.tee 9
                                  local.get 9
                                  i32.const 127
                                  i32.ge_u
                                  select
                                  i32.const 0
                                  local.get 9
                                  i32.const 0
                                  i32.ge_s
                                  select
                                  i32.const 841440
                                  i32.add
                                  i32.load8_u
                                  i32.store offset=780
                                  local.get 6
                                  i32.const 127
                                  local.get 11
                                  local.get 11
                                  i32.const 127
                                  i32.ge_u
                                  select
                                  i32.const 0
                                  local.get 11
                                  i32.const 0
                                  i32.ge_s
                                  select
                                  i32.const 1
                                  i32.shl
                                  i32.const 841568
                                  i32.add
                                  i32.load16_u
                                  i32.store offset=800
                                  local.get 6
                                  i32.const 127
                                  local.get 1
                                  local.get 18
                                  i32.add
                                  local.tee 9
                                  local.get 9
                                  i32.const 127
                                  i32.ge_u
                                  select
                                  i32.const 0
                                  local.get 9
                                  i32.const 0
                                  i32.ge_s
                                  select
                                  i32.const 841440
                                  i32.add
                                  i32.load8_u
                                  i32.const 1
                                  i32.shl
                                  i32.store offset=788
                                  local.get 6
                                  i32.const 8
                                  i32.const 127
                                  local.get 1
                                  local.get 34
                                  i32.add
                                  local.tee 1
                                  local.get 1
                                  i32.const 127
                                  i32.ge_u
                                  select
                                  i32.const 0
                                  local.get 1
                                  i32.const 0
                                  i32.ge_s
                                  select
                                  local.tee 1
                                  i32.const 1
                                  i32.shl
                                  i32.const 841568
                                  i32.add
                                  i32.load16_u
                                  i32.const 101581
                                  i32.mul
                                  i32.const 16
                                  i32.shr_u
                                  local.get 1
                                  i32.const 2
                                  i32.lt_u
                                  select
                                  i32.store offset=792
                                  block  ;; label = @16
                                    local.get 8
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 6
                                      local.get 6
                                      v128.load offset=780 align=4
                                      v128.store offset=812 align=4
                                      local.get 6
                                      local.get 6
                                      v128.load offset=796 align=4
                                      v128.store offset=828 align=4
                                      local.get 6
                                      local.get 6
                                      v128.load offset=780 align=4
                                      v128.store offset=844 align=4
                                      local.get 6
                                      local.get 6
                                      v128.load offset=796 align=4
                                      v128.store offset=860 align=4
                                      local.get 6
                                      local.get 6
                                      v128.load offset=780 align=4
                                      v128.store offset=876 align=4
                                      local.get 6
                                      local.get 6
                                      v128.load offset=796 align=4
                                      v128.store offset=892 align=4
                                      br 1 (;@16;)
                                    end
                                    local.get 6
                                    i32.const 0
                                    local.get 7
                                    local.get 6
                                    i32.load offset=116
                                    select
                                    local.tee 1
                                    local.get 6
                                    i32.load8_s offset=121
                                    i32.add
                                    local.tee 15
                                    local.get 13
                                    i32.add
                                    local.tee 9
                                    i32.store offset=836
                                    local.get 6
                                    local.get 1
                                    local.get 6
                                    i32.load8_s offset=122
                                    i32.add
                                    local.tee 11
                                    local.get 13
                                    i32.add
                                    local.tee 8
                                    i32.store offset=868
                                    local.get 6
                                    i32.const 117
                                    local.get 15
                                    local.get 26
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 117
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.store offset=828
                                    local.get 6
                                    i32.const 127
                                    local.get 15
                                    local.get 15
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 15
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.store offset=816
                                    local.get 6
                                    i32.const 127
                                    local.get 15
                                    local.get 24
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.store offset=812
                                    local.get 6
                                    i32.const 117
                                    local.get 11
                                    local.get 26
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 117
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.store offset=860
                                    local.get 6
                                    i32.const 127
                                    local.get 11
                                    local.get 11
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 11
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.store offset=848
                                    local.get 6
                                    i32.const 127
                                    local.get 11
                                    local.get 24
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.store offset=844
                                    local.get 6
                                    i32.const 127
                                    local.get 9
                                    local.get 9
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 9
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.store offset=832
                                    local.get 6
                                    i32.const 127
                                    local.get 15
                                    local.get 18
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.const 1
                                    i32.shl
                                    i32.store offset=820
                                    local.get 6
                                    i32.const 127
                                    local.get 8
                                    local.get 8
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 8
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.store offset=864
                                    local.get 6
                                    i32.const 127
                                    local.get 11
                                    local.get 18
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.const 1
                                    i32.shl
                                    i32.store offset=852
                                    local.get 6
                                    i32.const 8
                                    i32.const 127
                                    local.get 15
                                    local.get 34
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    local.tee 1
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.const 101581
                                    i32.mul
                                    i32.const 16
                                    i32.shr_u
                                    local.get 1
                                    i32.const 2
                                    i32.lt_u
                                    select
                                    i32.store offset=824
                                    local.get 6
                                    i32.const 8
                                    i32.const 127
                                    local.get 11
                                    local.get 34
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    local.tee 1
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.const 101581
                                    i32.mul
                                    i32.const 16
                                    i32.shr_u
                                    local.get 1
                                    i32.const 2
                                    i32.lt_u
                                    select
                                    i32.store offset=856
                                    local.get 6
                                    local.get 6
                                    i32.load8_s offset=123
                                    i32.const 0
                                    local.get 7
                                    local.get 6
                                    i32.load offset=116
                                    select
                                    i32.add
                                    local.tee 8
                                    local.get 13
                                    i32.add
                                    local.tee 7
                                    i32.store offset=900
                                    local.get 6
                                    i32.const 127
                                    local.get 8
                                    local.get 24
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.store offset=876
                                    local.get 6
                                    i32.const 127
                                    local.get 8
                                    local.get 8
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 8
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.store offset=880
                                    local.get 6
                                    i32.const 117
                                    local.get 8
                                    local.get 26
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 117
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.store offset=892
                                    local.get 6
                                    i32.const 127
                                    local.get 8
                                    local.get 18
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 841440
                                    i32.add
                                    i32.load8_u
                                    i32.const 1
                                    i32.shl
                                    i32.store offset=884
                                    local.get 6
                                    i32.const 127
                                    local.get 7
                                    local.get 7
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 7
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.store offset=896
                                    local.get 6
                                    i32.const 8
                                    i32.const 127
                                    local.get 8
                                    local.get 34
                                    i32.add
                                    local.tee 1
                                    local.get 1
                                    i32.const 127
                                    i32.ge_u
                                    select
                                    i32.const 0
                                    local.get 1
                                    i32.const 0
                                    i32.ge_s
                                    select
                                    local.tee 1
                                    i32.const 1
                                    i32.shl
                                    i32.const 841568
                                    i32.add
                                    i32.load16_u
                                    i32.const 101581
                                    i32.mul
                                    i32.const 16
                                    i32.shr_u
                                    local.get 1
                                    i32.const 2
                                    i32.lt_u
                                    select
                                    i32.store offset=888
                                  end
                                  local.get 6
                                  i32.load8_u offset=44
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    br_if 2 (;@14;)
                                    local.get 6
                                    i32.const 4
                                    i32.store
                                    local.get 6
                                    i32.const 107686
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  local.get 16
                                  i32.const 1
                                  call $fn_385
                                  drop
                                  i32.const 0
                                  local.set 24
                                  local.get 6
                                  i32.const 2032
                                  i32.add
                                  local.set 44
                                  local.get 6
                                  i32.const 2028
                                  i32.add
                                  local.set 45
                                  local.get 6
                                  i32.const 1142
                                  i32.add
                                  local.set 46
                                  local.get 6
                                  i32.const 2024
                                  i32.add
                                  local.set 47
                                  local.get 6
                                  i32.const 2020
                                  i32.add
                                  local.set 49
                                  local.get 6
                                  i32.const 2016
                                  i32.add
                                  local.set 51
                                  local.get 6
                                  i32.const 2012
                                  i32.add
                                  local.set 52
                                  local.get 6
                                  i32.const 2008
                                  i32.add
                                  local.set 53
                                  local.get 6
                                  i32.const 2004
                                  i32.add
                                  local.set 55
                                  local.get 6
                                  i32.const 2000
                                  i32.add
                                  local.set 23
                                  local.get 6
                                  i32.const 1996
                                  i32.add
                                  local.set 26
                                  local.get 6
                                  i32.const 1992
                                  i32.add
                                  local.set 35
                                  local.get 6
                                  i32.const 1076
                                  i32.add
                                  local.set 39
                                  local.get 6
                                  i32.const 1988
                                  i32.add
                                  local.set 42
                                  local.get 6
                                  i32.const 1043
                                  i32.add
                                  local.set 27
                                  local.get 6
                                  i32.const 1984
                                  i32.add
                                  local.set 56
                                  local.get 6
                                  i32.const 1109
                                  i32.add
                                  local.set 50
                                  local.get 6
                                  i32.const 1980
                                  i32.add
                                  local.set 30
                                  local.get 6
                                  i32.const 1010
                                  i32.add
                                  local.set 32
                                  local.get 6
                                  i32.const 1976
                                  i32.add
                                  local.set 21
                                  local.get 6
                                  i32.const 977
                                  i32.add
                                  local.set 19
                                  local.get 6
                                  i32.const 1972
                                  i32.add
                                  local.set 18
                                  local.get 6
                                  i32.const 944
                                  i32.add
                                  local.set 15
                                  local.get 6
                                  i32.const 1968
                                  i32.add
                                  local.set 13
                                  local.get 6
                                  i32.const 911
                                  i32.add
                                  local.set 11
                                  loop  ;; label = @16
                                    local.get 11
                                    local.get 24
                                    i32.const 264
                                    i32.mul
                                    local.tee 37
                                    i32.add
                                    local.set 12
                                    i32.const 0
                                    local.set 34
                                    loop  ;; label = @17
                                      local.get 12
                                      local.get 34
                                      i32.const 33
                                      i32.mul
                                      local.tee 54
                                      i32.add
                                      local.set 17
                                      i32.const 0
                                      local.set 7
                                      loop  ;; label = @18
                                        local.get 37
                                        i32.const 838384
                                        i32.add
                                        local.get 54
                                        i32.add
                                        local.get 7
                                        i32.add
                                        i32.load8_u
                                        local.set 8
                                        local.get 16
                                        i32.load offset=4
                                        local.set 29
                                        block  ;; label = @19
                                          local.get 16
                                          i32.load offset=8
                                          local.tee 1
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                          local.get 16
                                          i32.load offset=12
                                          local.tee 9
                                          local.get 16
                                          i32.load offset=20
                                          i32.lt_u
                                          if  ;; label = @20
                                            local.get 9
                                            i32.load align=1
                                            local.set 20
                                            local.get 16
                                            local.get 9
                                            i32.const 3
                                            i32.add
                                            i32.store offset=12
                                            local.get 16
                                            local.get 16
                                            i32.load
                                            i32.const 24
                                            i32.shl
                                            local.get 20
                                            i32.const 8
                                            i32.shr_u
                                            i32.const 65280
                                            i32.and
                                            local.get 20
                                            i32.const 24
                                            i32.shl
                                            local.get 20
                                            i32.const 65280
                                            i32.and
                                            i32.const 8
                                            i32.shl
                                            i32.or
                                            i32.or
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.store
                                            local.get 1
                                            i32.const 24
                                            i32.add
                                            local.set 1
                                            br 1 (;@19;)
                                          end
                                          local.get 16
                                          call $fn_457
                                          local.get 16
                                          i32.load offset=8
                                          local.set 1
                                        end
                                        local.get 16
                                        local.get 1
                                        block (result i32)  ;; label = @19
                                          local.get 8
                                          local.get 29
                                          i32.mul
                                          i32.const 8
                                          i32.shr_u
                                          local.tee 20
                                          local.get 16
                                          i32.load
                                          local.tee 8
                                          local.get 1
                                          i32.shr_u
                                          i32.ge_u
                                          local.tee 9
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 16
                                            local.get 20
                                            i32.const -1
                                            i32.xor
                                            local.get 1
                                            i32.shl
                                            local.get 8
                                            i32.add
                                            i32.store
                                            local.get 29
                                            local.get 20
                                            i32.sub
                                            br 1 (;@19;)
                                          end
                                          local.get 20
                                          i32.const 1
                                          i32.add
                                        end
                                        local.tee 8
                                        i32.clz
                                        i32.const 24
                                        i32.xor
                                        local.tee 1
                                        i32.sub
                                        i32.store offset=8
                                        local.get 16
                                        local.get 8
                                        local.get 1
                                        i32.shl
                                        i32.const 1
                                        i32.sub
                                        i32.store offset=4
                                        local.get 7
                                        local.get 17
                                        i32.add
                                        block (result i32)  ;; label = @19
                                          local.get 9
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 16
                                            i32.const 8
                                            call $fn_385
                                            br 1 (;@19;)
                                          end
                                          local.get 37
                                          i32.const 839440
                                          i32.add
                                          local.get 54
                                          i32.add
                                          local.get 7
                                          i32.add
                                          i32.load8_u
                                        end
                                        i32.store8
                                        local.get 7
                                        i32.const 1
                                        i32.add
                                        local.tee 7
                                        i32.const 11
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      i32.const 0
                                      local.set 7
                                      loop  ;; label = @18
                                        local.get 37
                                        i32.const 838384
                                        i32.add
                                        local.get 54
                                        i32.add
                                        local.get 7
                                        i32.add
                                        i32.load8_u offset=11
                                        local.set 8
                                        local.get 16
                                        i32.load offset=4
                                        local.set 29
                                        block  ;; label = @19
                                          local.get 16
                                          i32.load offset=8
                                          local.tee 1
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                          local.get 16
                                          i32.load offset=12
                                          local.tee 9
                                          local.get 16
                                          i32.load offset=20
                                          i32.ge_u
                                          if  ;; label = @20
                                            local.get 16
                                            call $fn_457
                                            local.get 16
                                            i32.load offset=8
                                            local.set 1
                                            br 1 (;@19;)
                                          end
                                          local.get 9
                                          i32.load align=1
                                          local.set 20
                                          local.get 16
                                          local.get 9
                                          i32.const 3
                                          i32.add
                                          i32.store offset=12
                                          local.get 16
                                          local.get 16
                                          i32.load
                                          i32.const 24
                                          i32.shl
                                          local.get 20
                                          i32.const 8
                                          i32.shr_u
                                          i32.const 65280
                                          i32.and
                                          local.get 20
                                          i32.const 24
                                          i32.shl
                                          local.get 20
                                          i32.const 65280
                                          i32.and
                                          i32.const 8
                                          i32.shl
                                          i32.or
                                          i32.or
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.store
                                          local.get 1
                                          i32.const 24
                                          i32.add
                                          local.set 1
                                        end
                                        local.get 16
                                        local.get 1
                                        block (result i32)  ;; label = @19
                                          local.get 8
                                          local.get 29
                                          i32.mul
                                          i32.const 8
                                          i32.shr_u
                                          local.tee 20
                                          local.get 16
                                          i32.load
                                          local.tee 8
                                          local.get 1
                                          i32.shr_u
                                          i32.lt_u
                                          local.tee 9
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 20
                                            i32.const 1
                                            i32.add
                                            br 1 (;@19;)
                                          end
                                          local.get 16
                                          local.get 20
                                          i32.const -1
                                          i32.xor
                                          local.get 1
                                          i32.shl
                                          local.get 8
                                          i32.add
                                          i32.store
                                          local.get 29
                                          local.get 20
                                          i32.sub
                                        end
                                        local.tee 8
                                        i32.clz
                                        i32.const 24
                                        i32.xor
                                        local.tee 1
                                        i32.sub
                                        i32.store offset=8
                                        local.get 16
                                        local.get 8
                                        local.get 1
                                        i32.shl
                                        i32.const 1
                                        i32.sub
                                        i32.store offset=4
                                        local.get 7
                                        local.get 17
                                        i32.add
                                        block (result i32)  ;; label = @19
                                          local.get 9
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 37
                                            i32.const 839440
                                            i32.add
                                            local.get 54
                                            i32.add
                                            local.get 7
                                            i32.add
                                            i32.load8_u offset=11
                                            br 1 (;@19;)
                                          end
                                          local.get 16
                                          i32.const 8
                                          call $fn_385
                                        end
                                        i32.store8 offset=11
                                        local.get 7
                                        i32.const 1
                                        i32.add
                                        local.tee 7
                                        i32.const 11
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      i32.const 0
                                      local.set 7
                                      loop  ;; label = @18
                                        local.get 37
                                        i32.const 838384
                                        i32.add
                                        local.get 54
                                        i32.add
                                        local.get 7
                                        i32.add
                                        i32.load8_u offset=22
                                        local.set 8
                                        local.get 16
                                        i32.load offset=4
                                        local.set 29
                                        block  ;; label = @19
                                          local.get 16
                                          i32.load offset=8
                                          local.tee 1
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                          local.get 16
                                          i32.load offset=12
                                          local.tee 9
                                          local.get 16
                                          i32.load offset=20
                                          i32.ge_u
                                          if  ;; label = @20
                                            local.get 16
                                            call $fn_457
                                            local.get 16
                                            i32.load offset=8
                                            local.set 1
                                            br 1 (;@19;)
                                          end
                                          local.get 9
                                          i32.load align=1
                                          local.set 20
                                          local.get 16
                                          local.get 9
                                          i32.const 3
                                          i32.add
                                          i32.store offset=12
                                          local.get 16
                                          local.get 16
                                          i32.load
                                          i32.const 24
                                          i32.shl
                                          local.get 20
                                          i32.const 8
                                          i32.shr_u
                                          i32.const 65280
                                          i32.and
                                          local.get 20
                                          i32.const 24
                                          i32.shl
                                          local.get 20
                                          i32.const 65280
                                          i32.and
                                          i32.const 8
                                          i32.shl
                                          i32.or
                                          i32.or
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.store
                                          local.get 1
                                          i32.const 24
                                          i32.add
                                          local.set 1
                                        end
                                        local.get 16
                                        local.get 1
                                        block (result i32)  ;; label = @19
                                          local.get 8
                                          local.get 29
                                          i32.mul
                                          i32.const 8
                                          i32.shr_u
                                          local.tee 20
                                          local.get 16
                                          i32.load
                                          local.tee 8
                                          local.get 1
                                          i32.shr_u
                                          i32.lt_u
                                          local.tee 9
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 20
                                            i32.const 1
                                            i32.add
                                            br 1 (;@19;)
                                          end
                                          local.get 16
                                          local.get 20
                                          i32.const -1
                                          i32.xor
                                          local.get 1
                                          i32.shl
                                          local.get 8
                                          i32.add
                                          i32.store
                                          local.get 29
                                          local.get 20
                                          i32.sub
                                        end
                                        local.tee 8
                                        i32.clz
                                        i32.const 24
                                        i32.xor
                                        local.tee 1
                                        i32.sub
                                        i32.store offset=8
                                        local.get 16
                                        local.get 8
                                        local.get 1
                                        i32.shl
                                        i32.const 1
                                        i32.sub
                                        i32.store offset=4
                                        local.get 7
                                        local.get 17
                                        i32.add
                                        block (result i32)  ;; label = @19
                                          local.get 9
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 37
                                            i32.const 839440
                                            i32.add
                                            local.get 54
                                            i32.add
                                            local.get 7
                                            i32.add
                                            i32.load8_u offset=22
                                            br 1 (;@19;)
                                          end
                                          local.get 16
                                          i32.const 8
                                          call $fn_385
                                        end
                                        i32.store8 offset=22
                                        local.get 7
                                        i32.const 1
                                        i32.add
                                        local.tee 7
                                        i32.const 11
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                      local.get 34
                                      i32.const 1
                                      i32.add
                                      local.tee 34
                                      i32.const 8
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    local.get 13
                                    local.get 24
                                    i32.const 68
                                    i32.mul
                                    local.tee 7
                                    i32.add
                                    local.get 12
                                    i32.store
                                    local.get 7
                                    local.get 18
                                    i32.add
                                    local.get 15
                                    local.get 37
                                    i32.add
                                    i32.store
                                    local.get 7
                                    local.get 21
                                    i32.add
                                    local.get 19
                                    local.get 37
                                    i32.add
                                    i32.store
                                    local.get 7
                                    local.get 30
                                    i32.add
                                    local.get 32
                                    local.get 37
                                    i32.add
                                    i32.store
                                    local.get 7
                                    local.get 56
                                    i32.add
                                    local.get 37
                                    local.get 50
                                    i32.add
                                    local.tee 1
                                    i32.store
                                    local.get 7
                                    local.get 42
                                    i32.add
                                    local.get 27
                                    local.get 37
                                    i32.add
                                    i32.store
                                    local.get 7
                                    local.get 35
                                    i32.add
                                    local.get 37
                                    local.get 39
                                    i32.add
                                    i32.store
                                    local.get 7
                                    local.get 26
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 23
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 55
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 53
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 52
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 51
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 49
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 47
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 45
                                    i32.add
                                    local.get 37
                                    local.get 46
                                    i32.add
                                    i32.store
                                    local.get 7
                                    local.get 44
                                    i32.add
                                    local.get 12
                                    i32.store
                                    local.get 24
                                    i32.const 1
                                    i32.add
                                    local.tee 24
                                    i32.const 4
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 6
                                  local.get 16
                                  i32.const 1
                                  call $fn_385
                                  local.tee 1
                                  i32.store offset=2240
                                  local.get 1
                                  if  ;; label = @16
                                    local.get 6
                                    local.get 16
                                    i32.const 8
                                    call $fn_385
                                    i32.store8 offset=2244
                                  end
                                  local.get 6
                                  i32.const 1
                                  i32.store offset=4
                                  i32.const 1
                                  br 2 (;@13;)
                                end
                                local.get 6
                                i32.const 0
                                i32.store offset=4
                              end
                              i32.const 0
                            end
                            i32.eqz
                            if  ;; label = @13
                              local.get 10
                              i32.load
                              local.set 9
                              local.get 6
                              i32.load
                              local.tee 7
                              i32.const -3
                              i32.and
                              i32.const 5
                              i32.eq
                              if  ;; label = @14
                                i32.const 5
                                local.set 7
                                br 4 (;@10;)
                              end
                              local.get 9
                              i32.const 3
                              i32.eq
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                            local.get 6
                            local.get 10
                            i32.load offset=68
                            local.get 10
                            i32.load offset=72
                            local.get 10
                            i32.load offset=24
                            local.get 41
                            call $fn_4471
                            local.tee 7
                            i32.store
                            local.get 7
                            if  ;; label = @13
                              local.get 10
                              i32.load
                              i32.const 3
                              i32.eq
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                            local.get 10
                            i32.load offset=24
                            drop
                            local.get 10
                            i32.load offset=68
                            drop
                            local.get 10
                            i32.load offset=72
                            drop
                            local.get 6
                            i32.const 0
                            i32.store offset=152
                            block  ;; label = @13
                              local.get 10
                              i32.load offset=24
                              local.tee 11
                              i32.eqz
                              br_if 0 (;@13;)
                              block  ;; label = @14
                                local.get 11
                                i32.load offset=44
                                local.tee 1
                                i32.const 0
                                i32.lt_s
                                br_if 0 (;@14;)
                                i32.const 255
                                local.set 7
                                local.get 1
                                i32.const 100
                                i32.le_u
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 255
                                  i32.mul
                                  i32.const 65535
                                  i32.and
                                  i32.const 100
                                  i32.div_u
                                  local.set 7
                                  local.get 1
                                  i32.eqz
                                  br_if 1 (;@14;)
                                end
                                block  ;; label = @15
                                  local.get 6
                                  i32.load offset=804
                                  local.tee 1
                                  i32.const 12
                                  i32.ge_s
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load offset=808
                                    local.set 1
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  local.get 7
                                  local.get 1
                                  i32.const 0
                                  local.get 1
                                  i32.const 0
                                  i32.gt_s
                                  select
                                  i32.const 841824
                                  i32.add
                                  i32.load8_u
                                  i32.mul
                                  i32.const 3
                                  i32.shr_u
                                  local.tee 1
                                  i32.store offset=808
                                end
                                block  ;; label = @15
                                  local.get 6
                                  i32.load offset=836
                                  local.tee 8
                                  i32.const 12
                                  i32.ge_s
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load offset=840
                                    local.set 9
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  local.get 7
                                  local.get 8
                                  i32.const 0
                                  local.get 8
                                  i32.const 0
                                  i32.gt_s
                                  select
                                  i32.const 841824
                                  i32.add
                                  i32.load8_u
                                  i32.mul
                                  i32.const 3
                                  i32.shr_u
                                  local.tee 9
                                  i32.store offset=840
                                end
                                local.get 1
                                local.get 9
                                i32.or
                                block  ;; label = @15
                                  local.get 6
                                  i32.load offset=868
                                  local.tee 8
                                  i32.const 12
                                  i32.ge_s
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load offset=872
                                    local.set 9
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  local.get 7
                                  local.get 8
                                  i32.const 0
                                  local.get 8
                                  i32.const 0
                                  i32.gt_s
                                  select
                                  i32.const 841824
                                  i32.add
                                  i32.load8_u
                                  i32.mul
                                  i32.const 3
                                  i32.shr_u
                                  local.tee 9
                                  i32.store offset=872
                                end
                                local.get 9
                                i32.or
                                block  ;; label = @15
                                  local.get 6
                                  i32.load offset=900
                                  local.tee 8
                                  i32.const 12
                                  i32.ge_s
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load offset=904
                                    local.set 7
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  local.get 7
                                  local.get 8
                                  i32.const 0
                                  local.get 8
                                  i32.const 0
                                  i32.gt_s
                                  select
                                  i32.const 841824
                                  i32.add
                                  i32.load8_u
                                  i32.mul
                                  i32.const 3
                                  i32.shr_u
                                  local.tee 7
                                  i32.store offset=904
                                end
                                local.get 7
                                i32.or
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 6
                                i32.const 548
                                i32.add
                                f32.const 0x1p+0 (;=1;)
                                call $via_image_encode_to_bytes_4524
                                local.get 6
                                i32.const 1
                                i32.store offset=544
                              end
                              local.get 6
                              local.get 11
                              i32.load offset=52
                              local.tee 1
                              i32.store offset=2376
                              local.get 6
                              local.get 1
                              i32.const 100
                              i32.le_s
                              if (result i32)  ;; label = @14
                                local.get 1
                                i32.const 0
                                i32.ge_s
                                br_if 1 (;@13;)
                                i32.const 0
                              else
                                i32.const 100
                              end
                              i32.store offset=2376
                            end
                            i32.const 3
                            local.set 7
                            block  ;; label = @13
                              local.get 10
                              i32.load offset=64
                              local.tee 9
                              i32.load offset=28
                              local.tee 8
                              local.get 9
                              i32.load offset=24
                              local.tee 1
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 8
                              local.get 1
                              i32.sub
                              local.set 11
                              i32.const 1
                              local.set 7
                              local.get 10
                              i32.load offset=176
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                i64.const 1
                                local.get 11
                                call $via_image_encode_to_bytes_282
                                local.tee 8
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 11
                                if  ;; label = @15
                                  local.get 8
                                  local.get 9
                                  i32.load offset=24
                                  local.get 11
                                  memory.copy
                                end
                                local.get 10
                                local.get 8
                                i32.store offset=200
                                local.get 9
                                local.get 8
                                i32.store offset=24
                                local.get 9
                                local.get 8
                                local.get 11
                                i32.add
                                local.tee 1
                                i32.store offset=28
                                local.get 9
                                local.get 1
                                i32.const 3
                                i32.sub
                                local.get 8
                                local.get 11
                                i32.const 3
                                i32.gt_u
                                select
                                i32.store offset=32
                              end
                              local.get 10
                              local.get 10
                              i32.load offset=180
                              local.get 11
                              i32.add
                              i32.store offset=180
                              i32.const 0
                              local.set 7
                              local.get 6
                              i32.const 0
                              i32.store
                              block (result i32)  ;; label = @14
                                i32.const 0
                                local.set 1
                                block  ;; label = @15
                                  local.get 31
                                  i32.load offset=48
                                  local.tee 8
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 31
                                  local.get 8
                                  call_indirect (type 1)
                                  br_if 0 (;@15;)
                                  local.get 6
                                  i32.load
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 65830
                                    i32.store offset=8
                                    local.get 6
                                    i32.const 6
                                    i32.store
                                    local.get 6
                                    i32.const 0
                                    i32.store offset=4
                                  end
                                  local.get 6
                                  i32.load
                                  br 1 (;@14;)
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block (result i32)  ;; label = @17
                                      local.get 31
                                      i32.load offset=68
                                      if  ;; label = @18
                                        local.get 6
                                        i32.const 0
                                        i32.store offset=2312
                                        i32.const 0
                                        br 1 (;@17;)
                                      end
                                      i32.const 2
                                      local.set 9
                                      local.get 6
                                      i32.load offset=2312
                                      local.tee 8
                                      i32.const 841836
                                      i32.add
                                      i32.load8_u
                                      local.set 1
                                      local.get 8
                                      i32.const 2
                                      i32.eq
                                      br_if 1 (;@16;)
                                      local.get 8
                                    end
                                    local.set 9
                                    local.get 6
                                    local.get 31
                                    i32.load offset=76
                                    local.get 1
                                    i32.sub
                                    i32.const 4
                                    i32.shr_s
                                    local.tee 11
                                    i32.store offset=300
                                    local.get 6
                                    local.get 31
                                    i32.load offset=84
                                    local.get 1
                                    i32.sub
                                    i32.const 4
                                    i32.shr_s
                                    local.tee 8
                                    i32.store offset=304
                                    local.get 11
                                    i32.const 0
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 0
                                      i32.store offset=300
                                    end
                                    local.get 8
                                    i32.const 0
                                    i32.ge_s
                                    br_if 1 (;@15;)
                                    local.get 6
                                    i32.const 0
                                    i32.store offset=304
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  i64.const 0
                                  i64.store offset=300 align=4
                                end
                                local.get 6
                                local.get 1
                                i32.const 15
                                i32.add
                                local.tee 1
                                local.get 31
                                i32.load offset=88
                                i32.add
                                i32.const 4
                                i32.shr_s
                                local.tee 11
                                i32.store offset=312
                                local.get 6
                                local.get 1
                                local.get 31
                                i32.load offset=80
                                i32.add
                                i32.const 4
                                i32.shr_s
                                local.tee 8
                                local.get 6
                                i32.load offset=292
                                local.tee 1
                                local.get 1
                                local.get 8
                                i32.gt_s
                                select
                                i32.store offset=308
                                local.get 6
                                i32.load offset=296
                                local.tee 1
                                local.get 11
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 6
                                  local.get 1
                                  i32.store offset=312
                                end
                                local.get 9
                                i32.const 0
                                i32.gt_s
                                if  ;; label = @15
                                  local.get 6
                                  i32.load offset=108
                                  local.set 15
                                  block  ;; label = @16
                                    block (result i32)  ;; label = @17
                                      block  ;; label = @18
                                        local.get 6
                                        i32.load offset=72
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 9
                                          block (result i32)  ;; label = @20
                                            local.get 15
                                            if  ;; label = @21
                                              local.get 6
                                              i32.load8_s offset=124
                                              local.tee 1
                                              local.get 6
                                              i32.load offset=116
                                              br_if 1 (;@20;)
                                              drop
                                              local.get 6
                                              i32.load offset=64
                                              local.get 1
                                              i32.add
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.load offset=64
                                          end
                                          local.tee 1
                                          i32.const 0
                                          i32.le_s
                                          if  ;; label = @20
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2318
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2316
                                            i32.const 2320
                                            br 3 (;@17;)
                                          end
                                          i32.const 2
                                          local.get 1
                                          i32.const 14
                                          i32.gt_u
                                          local.get 1
                                          i32.const 39
                                          i32.gt_u
                                          select
                                          local.set 9
                                          i32.const 63
                                          local.get 1
                                          local.get 1
                                          i32.const 63
                                          i32.ge_s
                                          select
                                          local.tee 8
                                          i32.const 0
                                          local.get 8
                                          i32.const 0
                                          i32.gt_s
                                          select
                                          local.tee 1
                                          i32.const 1
                                          i32.shl
                                          local.set 11
                                          local.get 6
                                          i32.load offset=68
                                          local.tee 13
                                          i32.const 0
                                          i32.le_s
                                          if  ;; label = @20
                                            local.get 6
                                            local.get 9
                                            i32.store8 offset=2319
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2318
                                            local.get 6
                                            i32.const 1
                                            local.get 8
                                            local.get 8
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2317
                                            br 2 (;@18;)
                                          end
                                          local.get 6
                                          local.get 9
                                          i32.store8 offset=2319
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2318
                                          local.get 6
                                          i32.const 1
                                          local.get 1
                                          i32.const 2
                                          i32.const 1
                                          local.get 13
                                          i32.const 4
                                          i32.gt_u
                                          select
                                          i32.shr_u
                                          local.tee 8
                                          i32.const 9
                                          local.get 13
                                          i32.sub
                                          local.tee 1
                                          local.get 1
                                          local.get 8
                                          i32.gt_s
                                          select
                                          local.tee 1
                                          local.get 1
                                          i32.const 1
                                          i32.le_s
                                          select
                                          local.tee 1
                                          i32.store8 offset=2317
                                          br 1 (;@18;)
                                        end
                                        local.get 6
                                        i32.load offset=76
                                        local.set 18
                                        local.get 15
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const 63
                                          local.get 6
                                          i32.load offset=64
                                          local.get 18
                                          i32.add
                                          local.tee 18
                                          local.get 18
                                          i32.const 63
                                          i32.ge_s
                                          select
                                          local.tee 1
                                          i32.const 0
                                          local.get 1
                                          i32.const 0
                                          i32.gt_s
                                          select
                                          local.set 9
                                          block  ;; label = @20
                                            local.get 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 9
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 11
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 2
                                                i32.const 1
                                                local.get 11
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 8
                                                i32.const 9
                                                local.get 11
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 8
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2319
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2317
                                              local.get 6
                                              local.get 1
                                              local.get 9
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2316
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2316
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2318
                                          i32.const 63
                                          local.get 6
                                          i32.load offset=92
                                          local.get 18
                                          i32.add
                                          local.tee 15
                                          local.get 15
                                          i32.const 63
                                          i32.ge_s
                                          select
                                          local.tee 1
                                          i32.const 0
                                          local.get 1
                                          i32.const 0
                                          i32.gt_s
                                          select
                                          local.set 8
                                          block  ;; label = @20
                                            local.get 15
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 8
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 13
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 2
                                                i32.const 1
                                                local.get 13
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 11
                                                i32.const 9
                                                local.get 13
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 11
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 15
                                              i32.const 14
                                              i32.gt_u
                                              local.get 15
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2323
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2321
                                              local.get 6
                                              local.get 1
                                              local.get 8
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2320
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2320
                                          end
                                          local.get 6
                                          i32.const 1
                                          i32.store8 offset=2322
                                          block  ;; label = @20
                                            local.get 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 9
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 13
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 2
                                                i32.const 1
                                                local.get 13
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 11
                                                i32.const 9
                                                local.get 13
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 11
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2327
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2325
                                              local.get 6
                                              local.get 1
                                              local.get 9
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2324
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2324
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2326
                                          block  ;; label = @20
                                            local.get 15
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 8
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 13
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 2
                                                i32.const 1
                                                local.get 13
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 11
                                                i32.const 9
                                                local.get 13
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 11
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 15
                                              i32.const 14
                                              i32.gt_u
                                              local.get 15
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2331
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2329
                                              local.get 6
                                              local.get 1
                                              local.get 8
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2328
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2328
                                          end
                                          local.get 6
                                          i32.const 1
                                          i32.store8 offset=2330
                                          block  ;; label = @20
                                            local.get 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 9
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 13
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 2
                                                i32.const 1
                                                local.get 13
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 11
                                                i32.const 9
                                                local.get 13
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 11
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2335
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2333
                                              local.get 6
                                              local.get 1
                                              local.get 9
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2332
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2332
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2334
                                          block  ;; label = @20
                                            local.get 15
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 8
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 13
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 2
                                                i32.const 1
                                                local.get 13
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 11
                                                i32.const 9
                                                local.get 13
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 11
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 15
                                              i32.const 14
                                              i32.gt_u
                                              local.get 15
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2339
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2337
                                              local.get 6
                                              local.get 1
                                              local.get 8
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2336
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2336
                                          end
                                          local.get 6
                                          i32.const 1
                                          i32.store8 offset=2338
                                          block  ;; label = @20
                                            local.get 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 9
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 13
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 2
                                                i32.const 1
                                                local.get 13
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 11
                                                i32.const 9
                                                local.get 13
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 11
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2343
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2341
                                              local.get 6
                                              local.get 1
                                              local.get 9
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2340
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2340
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2342
                                          local.get 15
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 8
                                            local.set 1
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 11
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 1
                                              i32.const 2
                                              i32.const 1
                                              local.get 11
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 9
                                              i32.const 9
                                              local.get 11
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 9
                                              i32.gt_s
                                              select
                                              local.set 1
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 15
                                            i32.const 14
                                            i32.gt_u
                                            local.get 15
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2347
                                            local.get 6
                                            i32.const 1
                                            local.get 1
                                            local.get 1
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2345
                                            local.get 6
                                            local.get 1
                                            local.get 8
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2344
                                            br 4 (;@16;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2344
                                          br 3 (;@16;)
                                        end
                                        local.get 6
                                        i32.load offset=116
                                        i32.eqz
                                        if  ;; label = @19
                                          block  ;; label = @20
                                            local.get 6
                                            i32.load offset=64
                                            local.get 18
                                            i32.add
                                            local.tee 15
                                            local.get 6
                                            i32.load8_s offset=124
                                            i32.add
                                            local.tee 13
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              i32.const 63
                                              local.get 13
                                              local.get 13
                                              i32.const 63
                                              i32.ge_s
                                              select
                                              local.tee 1
                                              i32.const 0
                                              local.get 1
                                              i32.const 0
                                              i32.gt_s
                                              select
                                              local.tee 11
                                              local.set 9
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 1
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 11
                                                i32.const 2
                                                i32.const 1
                                                local.get 1
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 8
                                                i32.const 9
                                                local.get 1
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 8
                                                i32.gt_s
                                                select
                                                local.set 9
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 13
                                              i32.const 14
                                              i32.gt_u
                                              local.get 13
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2319
                                              local.get 6
                                              i32.const 1
                                              local.get 9
                                              local.get 9
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2317
                                              local.get 6
                                              local.get 1
                                              local.get 11
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2316
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2316
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2318
                                          block  ;; label = @20
                                            local.get 13
                                            local.get 6
                                            i32.load offset=92
                                            local.tee 13
                                            i32.add
                                            local.tee 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              i32.const 63
                                              local.get 18
                                              local.get 18
                                              i32.const 63
                                              i32.ge_s
                                              select
                                              local.tee 1
                                              i32.const 0
                                              local.get 1
                                              i32.const 0
                                              i32.gt_s
                                              select
                                              local.tee 11
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 9
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 11
                                                i32.const 2
                                                i32.const 1
                                                local.get 9
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 8
                                                i32.const 9
                                                local.get 9
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 8
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2323
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2321
                                              local.get 6
                                              local.get 1
                                              local.get 11
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2320
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2320
                                          end
                                          local.get 6
                                          i32.const 1
                                          i32.store8 offset=2322
                                          block  ;; label = @20
                                            local.get 15
                                            local.get 6
                                            i32.load8_s offset=125
                                            i32.add
                                            local.tee 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              i32.const 63
                                              local.get 18
                                              local.get 18
                                              i32.const 63
                                              i32.ge_s
                                              select
                                              local.tee 1
                                              i32.const 0
                                              local.get 1
                                              i32.const 0
                                              i32.gt_s
                                              select
                                              local.tee 11
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 9
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 11
                                                i32.const 2
                                                i32.const 1
                                                local.get 9
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 8
                                                i32.const 9
                                                local.get 9
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 8
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2327
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2325
                                              local.get 6
                                              local.get 1
                                              local.get 11
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2324
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2324
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2326
                                          block  ;; label = @20
                                            local.get 13
                                            local.get 18
                                            i32.add
                                            local.tee 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              i32.const 63
                                              local.get 18
                                              local.get 18
                                              i32.const 63
                                              i32.ge_s
                                              select
                                              local.tee 1
                                              i32.const 0
                                              local.get 1
                                              i32.const 0
                                              i32.gt_s
                                              select
                                              local.tee 11
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 9
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 11
                                                i32.const 2
                                                i32.const 1
                                                local.get 9
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 8
                                                i32.const 9
                                                local.get 9
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 8
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2331
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2329
                                              local.get 6
                                              local.get 1
                                              local.get 11
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2328
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2328
                                          end
                                          local.get 6
                                          i32.const 1
                                          i32.store8 offset=2330
                                          block  ;; label = @20
                                            local.get 15
                                            local.get 6
                                            i32.load8_s offset=126
                                            i32.add
                                            local.tee 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              i32.const 63
                                              local.get 18
                                              local.get 18
                                              i32.const 63
                                              i32.ge_s
                                              select
                                              local.tee 1
                                              i32.const 0
                                              local.get 1
                                              i32.const 0
                                              i32.gt_s
                                              select
                                              local.tee 11
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 9
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 11
                                                i32.const 2
                                                i32.const 1
                                                local.get 9
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 8
                                                i32.const 9
                                                local.get 9
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 8
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2335
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2333
                                              local.get 6
                                              local.get 1
                                              local.get 11
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2332
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2332
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2334
                                          block  ;; label = @20
                                            local.get 13
                                            local.get 18
                                            i32.add
                                            local.tee 18
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              i32.const 63
                                              local.get 18
                                              local.get 18
                                              i32.const 63
                                              i32.ge_s
                                              select
                                              local.tee 1
                                              i32.const 0
                                              local.get 1
                                              i32.const 0
                                              i32.gt_s
                                              select
                                              local.tee 11
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 9
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 11
                                                i32.const 2
                                                i32.const 1
                                                local.get 9
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 8
                                                i32.const 9
                                                local.get 9
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 8
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 18
                                              i32.const 14
                                              i32.gt_u
                                              local.get 18
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2339
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2337
                                              local.get 6
                                              local.get 1
                                              local.get 11
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2336
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2336
                                          end
                                          local.get 6
                                          i32.const 1
                                          i32.store8 offset=2338
                                          block  ;; label = @20
                                            local.get 15
                                            local.get 6
                                            i32.load8_s offset=127
                                            i32.add
                                            local.tee 15
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              i32.const 63
                                              local.get 15
                                              local.get 15
                                              i32.const 63
                                              i32.ge_s
                                              select
                                              local.tee 1
                                              i32.const 0
                                              local.get 1
                                              i32.const 0
                                              i32.gt_s
                                              select
                                              local.tee 11
                                              local.set 1
                                              local.get 6
                                              i32.load offset=68
                                              local.tee 9
                                              i32.const 0
                                              i32.gt_s
                                              if  ;; label = @22
                                                local.get 11
                                                i32.const 2
                                                i32.const 1
                                                local.get 9
                                                i32.const 4
                                                i32.gt_u
                                                select
                                                i32.shr_u
                                                local.tee 8
                                                i32.const 9
                                                local.get 9
                                                i32.sub
                                                local.tee 1
                                                local.get 1
                                                local.get 8
                                                i32.gt_s
                                                select
                                                local.set 1
                                              end
                                              local.get 6
                                              i32.const 2
                                              local.get 15
                                              i32.const 14
                                              i32.gt_u
                                              local.get 15
                                              i32.const 39
                                              i32.gt_u
                                              select
                                              i32.store8 offset=2343
                                              local.get 6
                                              i32.const 1
                                              local.get 1
                                              local.get 1
                                              i32.const 1
                                              i32.le_s
                                              select
                                              local.tee 1
                                              i32.store8 offset=2341
                                              local.get 6
                                              local.get 1
                                              local.get 11
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.store8 offset=2340
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            i32.const 0
                                            i32.store8 offset=2340
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2342
                                          local.get 13
                                          local.get 15
                                          i32.add
                                          local.tee 13
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            i32.const 63
                                            local.get 13
                                            local.get 13
                                            i32.const 63
                                            i32.ge_s
                                            select
                                            local.tee 1
                                            i32.const 0
                                            local.get 1
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.tee 11
                                            local.set 1
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 9
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 11
                                              i32.const 2
                                              i32.const 1
                                              local.get 9
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 8
                                              i32.const 9
                                              local.get 9
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 8
                                              i32.gt_s
                                              select
                                              local.set 1
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 13
                                            i32.const 14
                                            i32.gt_u
                                            local.get 13
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2347
                                            local.get 6
                                            i32.const 1
                                            local.get 1
                                            local.get 1
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2345
                                            local.get 6
                                            local.get 1
                                            local.get 11
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2344
                                            br 4 (;@16;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2344
                                          br 3 (;@16;)
                                        end
                                        block  ;; label = @19
                                          local.get 18
                                          local.get 6
                                          i32.load8_s offset=124
                                          i32.add
                                          local.tee 13
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            i32.const 63
                                            local.get 13
                                            local.get 13
                                            i32.const 63
                                            i32.ge_s
                                            select
                                            local.tee 1
                                            i32.const 0
                                            local.get 1
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.tee 11
                                            local.set 9
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 1
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 11
                                              i32.const 2
                                              i32.const 1
                                              local.get 1
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 8
                                              i32.const 9
                                              local.get 1
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 8
                                              i32.gt_s
                                              select
                                              local.set 9
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 13
                                            i32.const 14
                                            i32.gt_u
                                            local.get 13
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2319
                                            local.get 6
                                            i32.const 1
                                            local.get 9
                                            local.get 9
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2317
                                            local.get 6
                                            local.get 1
                                            local.get 11
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2316
                                            br 1 (;@19;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2316
                                        end
                                        local.get 6
                                        i32.const 0
                                        i32.store8 offset=2318
                                        block  ;; label = @19
                                          local.get 13
                                          local.get 6
                                          i32.load offset=92
                                          local.tee 13
                                          i32.add
                                          local.tee 15
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            i32.const 63
                                            local.get 15
                                            local.get 15
                                            i32.const 63
                                            i32.ge_s
                                            select
                                            local.tee 1
                                            i32.const 0
                                            local.get 1
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.tee 11
                                            local.set 1
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 9
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 11
                                              i32.const 2
                                              i32.const 1
                                              local.get 9
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 8
                                              i32.const 9
                                              local.get 9
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 8
                                              i32.gt_s
                                              select
                                              local.set 1
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 15
                                            i32.const 14
                                            i32.gt_u
                                            local.get 15
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2323
                                            local.get 6
                                            i32.const 1
                                            local.get 1
                                            local.get 1
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2321
                                            local.get 6
                                            local.get 1
                                            local.get 11
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2320
                                            br 1 (;@19;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2320
                                        end
                                        local.get 6
                                        i32.const 1
                                        i32.store8 offset=2322
                                        block  ;; label = @19
                                          local.get 18
                                          local.get 6
                                          i32.load8_s offset=125
                                          i32.add
                                          local.tee 15
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            i32.const 63
                                            local.get 15
                                            local.get 15
                                            i32.const 63
                                            i32.ge_s
                                            select
                                            local.tee 1
                                            i32.const 0
                                            local.get 1
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.tee 11
                                            local.set 1
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 9
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 11
                                              i32.const 2
                                              i32.const 1
                                              local.get 9
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 8
                                              i32.const 9
                                              local.get 9
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 8
                                              i32.gt_s
                                              select
                                              local.set 1
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 15
                                            i32.const 14
                                            i32.gt_u
                                            local.get 15
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2327
                                            local.get 6
                                            i32.const 1
                                            local.get 1
                                            local.get 1
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2325
                                            local.get 6
                                            local.get 1
                                            local.get 11
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2324
                                            br 1 (;@19;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2324
                                        end
                                        local.get 6
                                        i32.const 0
                                        i32.store8 offset=2326
                                        block  ;; label = @19
                                          local.get 13
                                          local.get 15
                                          i32.add
                                          local.tee 15
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            i32.const 63
                                            local.get 15
                                            local.get 15
                                            i32.const 63
                                            i32.ge_s
                                            select
                                            local.tee 1
                                            i32.const 0
                                            local.get 1
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.tee 11
                                            local.set 1
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 9
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 11
                                              i32.const 2
                                              i32.const 1
                                              local.get 9
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 8
                                              i32.const 9
                                              local.get 9
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 8
                                              i32.gt_s
                                              select
                                              local.set 1
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 15
                                            i32.const 14
                                            i32.gt_u
                                            local.get 15
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2331
                                            local.get 6
                                            i32.const 1
                                            local.get 1
                                            local.get 1
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2329
                                            local.get 6
                                            local.get 1
                                            local.get 11
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2328
                                            br 1 (;@19;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2328
                                        end
                                        local.get 6
                                        i32.const 1
                                        i32.store8 offset=2330
                                        block  ;; label = @19
                                          local.get 18
                                          local.get 6
                                          i32.load8_s offset=126
                                          i32.add
                                          local.tee 15
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            i32.const 63
                                            local.get 15
                                            local.get 15
                                            i32.const 63
                                            i32.ge_s
                                            select
                                            local.tee 1
                                            i32.const 0
                                            local.get 1
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.tee 11
                                            local.set 1
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 9
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 11
                                              i32.const 2
                                              i32.const 1
                                              local.get 9
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 8
                                              i32.const 9
                                              local.get 9
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 8
                                              i32.gt_s
                                              select
                                              local.set 1
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 15
                                            i32.const 14
                                            i32.gt_u
                                            local.get 15
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2335
                                            local.get 6
                                            i32.const 1
                                            local.get 1
                                            local.get 1
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2333
                                            local.get 6
                                            local.get 1
                                            local.get 11
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2332
                                            br 1 (;@19;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2332
                                        end
                                        local.get 6
                                        i32.const 0
                                        i32.store8 offset=2334
                                        block  ;; label = @19
                                          local.get 13
                                          local.get 15
                                          i32.add
                                          local.tee 15
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            i32.const 63
                                            local.get 15
                                            local.get 15
                                            i32.const 63
                                            i32.ge_s
                                            select
                                            local.tee 1
                                            i32.const 0
                                            local.get 1
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.tee 11
                                            local.set 1
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 9
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 11
                                              i32.const 2
                                              i32.const 1
                                              local.get 9
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 8
                                              i32.const 9
                                              local.get 9
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 8
                                              i32.gt_s
                                              select
                                              local.set 1
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 15
                                            i32.const 14
                                            i32.gt_u
                                            local.get 15
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2339
                                            local.get 6
                                            i32.const 1
                                            local.get 1
                                            local.get 1
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2337
                                            local.get 6
                                            local.get 1
                                            local.get 11
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2336
                                            br 1 (;@19;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2336
                                        end
                                        local.get 6
                                        i32.const 1
                                        i32.store8 offset=2338
                                        block  ;; label = @19
                                          local.get 18
                                          local.get 6
                                          i32.load8_s offset=127
                                          i32.add
                                          local.tee 15
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            i32.const 63
                                            local.get 15
                                            local.get 15
                                            i32.const 63
                                            i32.ge_s
                                            select
                                            local.tee 1
                                            i32.const 0
                                            local.get 1
                                            i32.const 0
                                            i32.gt_s
                                            select
                                            local.tee 11
                                            local.set 1
                                            local.get 6
                                            i32.load offset=68
                                            local.tee 9
                                            i32.const 0
                                            i32.gt_s
                                            if  ;; label = @21
                                              local.get 11
                                              i32.const 2
                                              i32.const 1
                                              local.get 9
                                              i32.const 4
                                              i32.gt_u
                                              select
                                              i32.shr_u
                                              local.tee 8
                                              i32.const 9
                                              local.get 9
                                              i32.sub
                                              local.tee 1
                                              local.get 1
                                              local.get 8
                                              i32.gt_s
                                              select
                                              local.set 1
                                            end
                                            local.get 6
                                            i32.const 2
                                            local.get 15
                                            i32.const 14
                                            i32.gt_u
                                            local.get 15
                                            i32.const 39
                                            i32.gt_u
                                            select
                                            i32.store8 offset=2343
                                            local.get 6
                                            i32.const 1
                                            local.get 1
                                            local.get 1
                                            i32.const 1
                                            i32.le_s
                                            select
                                            local.tee 1
                                            i32.store8 offset=2341
                                            local.get 6
                                            local.get 1
                                            local.get 11
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.store8 offset=2340
                                            br 1 (;@19;)
                                          end
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2340
                                        end
                                        local.get 6
                                        i32.const 0
                                        i32.store8 offset=2342
                                        local.get 13
                                        local.get 15
                                        i32.add
                                        local.tee 13
                                        i32.const 0
                                        i32.gt_s
                                        if  ;; label = @19
                                          i32.const 63
                                          local.get 13
                                          local.get 13
                                          i32.const 63
                                          i32.ge_s
                                          select
                                          local.tee 1
                                          i32.const 0
                                          local.get 1
                                          i32.const 0
                                          i32.gt_s
                                          select
                                          local.tee 11
                                          local.set 1
                                          local.get 6
                                          i32.load offset=68
                                          local.tee 9
                                          i32.const 0
                                          i32.gt_s
                                          if  ;; label = @20
                                            local.get 11
                                            i32.const 2
                                            i32.const 1
                                            local.get 9
                                            i32.const 4
                                            i32.gt_u
                                            select
                                            i32.shr_u
                                            local.tee 8
                                            i32.const 9
                                            local.get 9
                                            i32.sub
                                            local.tee 1
                                            local.get 1
                                            local.get 8
                                            i32.gt_s
                                            select
                                            local.set 1
                                          end
                                          local.get 6
                                          i32.const 2
                                          local.get 13
                                          i32.const 14
                                          i32.gt_u
                                          local.get 13
                                          i32.const 39
                                          i32.gt_u
                                          select
                                          i32.store8 offset=2347
                                          local.get 6
                                          i32.const 1
                                          local.get 1
                                          local.get 1
                                          i32.const 1
                                          i32.le_s
                                          select
                                          local.tee 1
                                          i32.store8 offset=2345
                                          local.get 6
                                          local.get 1
                                          local.get 11
                                          i32.const 1
                                          i32.shl
                                          i32.add
                                          i32.store8 offset=2344
                                          br 3 (;@16;)
                                        end
                                        local.get 6
                                        i32.const 0
                                        i32.store8 offset=2344
                                        br 2 (;@16;)
                                      end
                                      local.get 6
                                      local.get 1
                                      i32.store8 offset=2321
                                      local.get 6
                                      local.get 1
                                      local.get 11
                                      i32.add
                                      local.tee 1
                                      i32.store8 offset=2316
                                      local.get 6
                                      local.get 1
                                      i32.store8 offset=2320
                                      i32.const 2323
                                    end
                                    local.get 6
                                    i32.add
                                    local.get 9
                                    i32.store8
                                    local.get 6
                                    i32.const 1
                                    i32.store8 offset=2322
                                    block (result i32)  ;; label = @17
                                      block (result i32)  ;; label = @18
                                        local.get 15
                                        if  ;; label = @19
                                          local.get 6
                                          i32.load8_s offset=125
                                          local.tee 1
                                          local.get 6
                                          i32.load offset=116
                                          br_if 1 (;@18;)
                                          drop
                                          local.get 6
                                          i32.load offset=64
                                          local.get 1
                                          i32.add
                                          br 1 (;@18;)
                                        end
                                        local.get 6
                                        i32.load offset=64
                                      end
                                      local.tee 1
                                      i32.const 0
                                      i32.gt_s
                                      if  ;; label = @18
                                        i32.const 2
                                        local.get 1
                                        i32.const 14
                                        i32.gt_u
                                        local.get 1
                                        i32.const 39
                                        i32.gt_u
                                        select
                                        local.set 9
                                        i32.const 63
                                        local.get 1
                                        local.get 1
                                        i32.const 63
                                        i32.ge_s
                                        select
                                        local.tee 8
                                        i32.const 0
                                        local.get 8
                                        i32.const 0
                                        i32.gt_s
                                        select
                                        local.tee 1
                                        i32.const 1
                                        i32.shl
                                        local.set 13
                                        local.get 6
                                        i32.load offset=68
                                        local.tee 11
                                        i32.const 0
                                        i32.le_s
                                        if  ;; label = @19
                                          local.get 6
                                          local.get 9
                                          i32.store8 offset=2327
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2326
                                          local.get 6
                                          i32.const 1
                                          local.get 8
                                          local.get 8
                                          i32.const 1
                                          i32.le_s
                                          select
                                          local.tee 1
                                          i32.store8 offset=2325
                                          local.get 6
                                          local.get 1
                                          i32.store8 offset=2329
                                          local.get 6
                                          local.get 1
                                          local.get 13
                                          i32.add
                                          local.tee 1
                                          i32.store8 offset=2324
                                          local.get 6
                                          local.get 1
                                          i32.store8 offset=2328
                                          i32.const 2331
                                          br 2 (;@17;)
                                        end
                                        local.get 6
                                        local.get 9
                                        i32.store8 offset=2327
                                        local.get 6
                                        i32.const 0
                                        i32.store8 offset=2326
                                        local.get 6
                                        i32.const 1
                                        local.get 1
                                        i32.const 2
                                        i32.const 1
                                        local.get 11
                                        i32.const 4
                                        i32.gt_u
                                        select
                                        i32.shr_u
                                        local.tee 8
                                        i32.const 9
                                        local.get 11
                                        i32.sub
                                        local.tee 1
                                        local.get 1
                                        local.get 8
                                        i32.gt_s
                                        select
                                        local.tee 1
                                        local.get 1
                                        i32.const 1
                                        i32.le_s
                                        select
                                        local.tee 1
                                        i32.store8 offset=2325
                                        local.get 6
                                        local.get 1
                                        i32.store8 offset=2329
                                        local.get 6
                                        local.get 1
                                        local.get 13
                                        i32.add
                                        local.tee 1
                                        i32.store8 offset=2324
                                        local.get 6
                                        local.get 1
                                        i32.store8 offset=2328
                                        i32.const 2331
                                        br 1 (;@17;)
                                      end
                                      local.get 6
                                      i32.const 0
                                      i32.store8 offset=2326
                                      local.get 6
                                      i32.const 0
                                      i32.store8 offset=2324
                                      i32.const 0
                                      local.set 9
                                      i32.const 2328
                                    end
                                    local.get 6
                                    i32.add
                                    local.get 9
                                    i32.store8
                                    local.get 6
                                    i32.const 1
                                    i32.store8 offset=2330
                                    block (result i32)  ;; label = @17
                                      block (result i32)  ;; label = @18
                                        local.get 15
                                        if  ;; label = @19
                                          local.get 6
                                          i32.load8_s offset=126
                                          local.tee 1
                                          local.get 6
                                          i32.load offset=116
                                          br_if 1 (;@18;)
                                          drop
                                          local.get 6
                                          i32.load offset=64
                                          local.get 1
                                          i32.add
                                          br 1 (;@18;)
                                        end
                                        local.get 6
                                        i32.load offset=64
                                      end
                                      local.tee 1
                                      i32.const 0
                                      i32.gt_s
                                      if  ;; label = @18
                                        i32.const 2
                                        local.get 1
                                        i32.const 14
                                        i32.gt_u
                                        local.get 1
                                        i32.const 39
                                        i32.gt_u
                                        select
                                        local.set 9
                                        i32.const 63
                                        local.get 1
                                        local.get 1
                                        i32.const 63
                                        i32.ge_s
                                        select
                                        local.tee 8
                                        i32.const 0
                                        local.get 8
                                        i32.const 0
                                        i32.gt_s
                                        select
                                        local.tee 1
                                        i32.const 1
                                        i32.shl
                                        local.set 13
                                        local.get 6
                                        i32.load offset=68
                                        local.tee 11
                                        i32.const 0
                                        i32.le_s
                                        if  ;; label = @19
                                          local.get 6
                                          local.get 9
                                          i32.store8 offset=2335
                                          local.get 6
                                          i32.const 0
                                          i32.store8 offset=2334
                                          local.get 6
                                          i32.const 1
                                          local.get 8
                                          local.get 8
                                          i32.const 1
                                          i32.le_s
                                          select
                                          local.tee 1
                                          i32.store8 offset=2333
                                          local.get 6
                                          local.get 1
                                          i32.store8 offset=2337
                                          local.get 6
                                          local.get 1
                                          local.get 13
                                          i32.add
                                          local.tee 1
                                          i32.store8 offset=2332
                                          local.get 6
                                          local.get 1
                                          i32.store8 offset=2336
                                          i32.const 2339
                                          br 2 (;@17;)
                                        end
                                        local.get 6
                                        local.get 9
                                        i32.store8 offset=2335
                                        local.get 6
                                        i32.const 0
                                        i32.store8 offset=2334
                                        local.get 6
                                        i32.const 1
                                        local.get 1
                                        i32.const 2
                                        i32.const 1
                                        local.get 11
                                        i32.const 4
                                        i32.gt_u
                                        select
                                        i32.shr_u
                                        local.tee 8
                                        i32.const 9
                                        local.get 11
                                        i32.sub
                                        local.tee 1
                                        local.get 1
                                        local.get 8
                                        i32.gt_s
                                        select
                                        local.tee 1
                                        local.get 1
                                        i32.const 1
                                        i32.le_s
                                        select
                                        local.tee 1
                                        i32.store8 offset=2333
                                        local.get 6
                                        local.get 1
                                        i32.store8 offset=2337
                                        local.get 6
                                        local.get 1
                                        local.get 13
                                        i32.add
                                        local.tee 1
                                        i32.store8 offset=2332
                                        local.get 6
                                        local.get 1
                                        i32.store8 offset=2336
                                        i32.const 2339
                                        br 1 (;@17;)
                                      end
                                      local.get 6
                                      i32.const 0
                                      i32.store8 offset=2334
                                      local.get 6
                                      i32.const 0
                                      i32.store8 offset=2332
                                      i32.const 0
                                      local.set 9
                                      i32.const 2336
                                    end
                                    local.get 6
                                    i32.add
                                    local.get 9
                                    i32.store8
                                    local.get 6
                                    i32.const 1
                                    i32.store8 offset=2338
                                    block (result i32)  ;; label = @17
                                      local.get 15
                                      if  ;; label = @18
                                        local.get 6
                                        i32.load8_s offset=127
                                        local.tee 1
                                        local.get 6
                                        i32.load offset=116
                                        br_if 1 (;@17;)
                                        drop
                                        local.get 6
                                        i32.load offset=64
                                        local.get 1
                                        i32.add
                                        br 1 (;@17;)
                                      end
                                      local.get 6
                                      i32.load offset=64
                                    end
                                    local.tee 1
                                    i32.const 0
                                    i32.gt_s
                                    if  ;; label = @17
                                      i32.const 2
                                      local.get 1
                                      i32.const 14
                                      i32.gt_u
                                      local.get 1
                                      i32.const 39
                                      i32.gt_u
                                      select
                                      local.set 13
                                      i32.const 63
                                      local.get 1
                                      local.get 1
                                      i32.const 63
                                      i32.ge_s
                                      select
                                      local.tee 8
                                      i32.const 0
                                      local.get 8
                                      i32.const 0
                                      i32.gt_s
                                      select
                                      local.tee 1
                                      i32.const 1
                                      i32.shl
                                      local.set 11
                                      local.get 6
                                      i32.load offset=68
                                      local.tee 9
                                      i32.const 0
                                      i32.le_s
                                      if  ;; label = @18
                                        local.get 6
                                        local.get 13
                                        i32.store8 offset=2343
                                        local.get 6
                                        i32.const 0
                                        i32.store8 offset=2342
                                        local.get 6
                                        local.get 13
                                        i32.store8 offset=2347
                                        local.get 6
                                        i32.const 1
                                        local.get 8
                                        local.get 8
                                        i32.const 1
                                        i32.le_s
                                        select
                                        local.tee 1
                                        i32.store8 offset=2341
                                        local.get 6
                                        local.get 1
                                        i32.store8 offset=2345
                                        local.get 6
                                        local.get 1
                                        local.get 11
                                        i32.add
                                        local.tee 1
                                        i32.store8 offset=2340
                                        local.get 6
                                        local.get 1
                                        i32.store8 offset=2344
                                        br 2 (;@16;)
                                      end
                                      local.get 6
                                      local.get 13
                                      i32.store8 offset=2343
                                      local.get 6
                                      i32.const 0
                                      i32.store8 offset=2342
                                      local.get 6
                                      local.get 13
                                      i32.store8 offset=2347
                                      local.get 6
                                      i32.const 1
                                      local.get 1
                                      i32.const 2
                                      i32.const 1
                                      local.get 9
                                      i32.const 4
                                      i32.gt_u
                                      select
                                      i32.shr_u
                                      local.tee 8
                                      i32.const 9
                                      local.get 9
                                      i32.sub
                                      local.tee 1
                                      local.get 1
                                      local.get 8
                                      i32.gt_s
                                      select
                                      local.tee 1
                                      local.get 1
                                      i32.const 1
                                      i32.le_s
                                      select
                                      local.tee 1
                                      i32.store8 offset=2341
                                      local.get 6
                                      local.get 1
                                      i32.store8 offset=2345
                                      local.get 6
                                      local.get 1
                                      local.get 11
                                      i32.add
                                      local.tee 1
                                      i32.store8 offset=2340
                                      local.get 6
                                      local.get 1
                                      i32.store8 offset=2344
                                      br 1 (;@16;)
                                    end
                                    local.get 6
                                    i32.const 0
                                    i32.store8 offset=2344
                                    local.get 6
                                    i32.const 0
                                    i32.store8 offset=2342
                                    local.get 6
                                    i32.const 0
                                    i32.store8 offset=2340
                                  end
                                  local.get 6
                                  i32.const 1
                                  i32.store8 offset=2346
                                end
                                i32.const 0
                              end
                              if  ;; label = @14
                                local.get 6
                                i32.load
                                local.set 7
                                local.get 10
                                i32.load
                                i32.const 3
                                i32.eq
                                br_if 2 (;@12;)
                                br 3 (;@11;)
                              end
                              local.get 10
                              i32.const 3
                              i32.store
                              block (result i32)  ;; label = @14
                                i32.const 0
                                local.set 39
                                local.get 6
                                i32.const 0
                                i32.store offset=156
                                i32.const 1
                                local.set 34
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 6
                                    i32.load offset=152
                                    i32.const 0
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 128
                                      i32.add
                                      i32.const 1827952
                                      i32.load
                                      call_indirect (type 1)
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 6
                                      local.get 6
                                      i32.const 184
                                      i32.add
                                      i32.store offset=144
                                      local.get 6
                                      i32.const 5341
                                      i32.store offset=136
                                      local.get 6
                                      i32.const 3
                                      i32.const 2
                                      local.get 6
                                      i32.load offset=2312
                                      i32.const 0
                                      i32.gt_s
                                      select
                                      local.tee 34
                                      i32.store offset=160
                                      local.get 6
                                      local.get 6
                                      i32.store offset=140
                                      br 2 (;@15;)
                                    end
                                    local.get 6
                                    i32.const 1
                                    i32.store offset=160
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  i32.load
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 108190
                                    i32.store offset=8
                                    local.get 6
                                    i32.const 1
                                    i32.store
                                    local.get 6
                                    i32.const 0
                                    i32.store offset=4
                                  end
                                  i32.const 0
                                  br 1 (;@14;)
                                end
                                local.get 6
                                i32.load offset=292
                                local.tee 30
                                local.get 6
                                i32.load offset=152
                                local.tee 8
                                i32.const 0
                                i32.gt_s
                                i32.shl
                                i32.const 2
                                i32.shl
                                i32.const 0
                                local.get 6
                                i32.load offset=2312
                                local.tee 24
                                i32.const 0
                                i32.gt_s
                                select
                                local.set 13
                                local.get 30
                                i32.const 5
                                i32.shl
                                local.tee 9
                                local.get 34
                                i32.const 4
                                i32.shl
                                local.tee 11
                                local.get 24
                                i32.const 841836
                                i32.add
                                i32.load8_u
                                i32.add
                                i32.const 3
                                i32.mul
                                i32.const 2
                                i32.div_s
                                i32.mul
                                local.set 19
                                local.get 30
                                i32.const 2
                                i32.shl
                                local.set 32
                                local.get 30
                                i32.const 1
                                i32.shl
                                i32.const 2
                                i32.add
                                local.set 21
                                local.get 30
                                local.get 8
                                i32.const 2
                                i32.eq
                                i32.shl
                                i32.const 800
                                i32.mul
                                local.set 18
                                block  ;; label = @15
                                  local.get 6
                                  i32.load offset=2352
                                  if (result i64)  ;; label = @16
                                    local.get 6
                                    i64.load16_u offset=54
                                    local.get 6
                                    i64.load16_u offset=52
                                    i64.mul
                                  else
                                    i64.const 0
                                  end
                                  local.tee 59
                                  local.get 19
                                  i64.extend_i32_u
                                  local.get 13
                                  i64.extend_i32_u
                                  local.get 18
                                  i64.extend_i32_u
                                  local.get 21
                                  i64.extend_i32_u
                                  local.get 9
                                  i64.extend_i32_u
                                  local.get 32
                                  i64.extend_i32_u
                                  i64.add
                                  i64.add
                                  i64.add
                                  i64.add
                                  i64.add
                                  i64.add
                                  local.tee 58
                                  i64.const 4294966432
                                  i64.gt_u
                                  br_if 0 (;@15;)
                                  local.get 6
                                  i32.load offset=2292
                                  local.set 1
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 58
                                      i64.const 863
                                      i64.add
                                      local.tee 58
                                      local.get 6
                                      i64.load32_u offset=2296
                                      i64.gt_u
                                      if  ;; label = @18
                                        local.get 1
                                        call $free
                                        local.get 6
                                        i32.const 0
                                        i32.store offset=2296
                                        local.get 6
                                        local.get 58
                                        i32.const 1
                                        call $via_image_encode_to_bytes_282
                                        local.tee 1
                                        i32.store offset=2292
                                        local.get 1
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 6
                                        local.get 58
                                        i64.store32 offset=2296
                                        local.get 6
                                        i32.load offset=2312
                                        local.set 24
                                        local.get 6
                                        i32.load offset=152
                                        local.set 8
                                      end
                                      local.get 6
                                      local.get 1
                                      i32.store offset=2248
                                      local.get 6
                                      i32.const 0
                                      i32.store offset=164
                                      local.get 6
                                      local.get 1
                                      local.get 32
                                      i32.add
                                      local.tee 1
                                      i32.store offset=2256
                                      local.get 6
                                      local.get 1
                                      local.get 9
                                      i32.add
                                      local.tee 15
                                      i32.const 2
                                      i32.add
                                      i32.store offset=2260
                                      local.get 6
                                      local.get 15
                                      local.get 21
                                      i32.add
                                      local.tee 1
                                      i32.const 0
                                      local.get 13
                                      select
                                      local.tee 9
                                      i32.store offset=2264
                                      local.get 6
                                      local.get 9
                                      i32.store offset=176
                                      local.get 1
                                      local.get 13
                                      i32.add
                                      local.set 1
                                      block  ;; label = @18
                                        local.get 24
                                        i32.const 0
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 8
                                          i32.const 0
                                          i32.le_s
                                          if  ;; label = @20
                                            local.get 6
                                            local.get 1
                                            i32.const 31
                                            i32.add
                                            i32.const -32
                                            i32.and
                                            local.tee 1
                                            i32.store offset=2268
                                            local.get 6
                                            local.get 1
                                            i32.const 832
                                            i32.add
                                            local.tee 8
                                            i32.store offset=2308
                                            br 2 (;@18;)
                                          end
                                          local.get 6
                                          local.get 9
                                          local.get 30
                                          i32.const 2
                                          i32.shl
                                          i32.add
                                          i32.store offset=176
                                        end
                                        local.get 6
                                        local.get 1
                                        i32.const 31
                                        i32.add
                                        i32.const -32
                                        i32.and
                                        local.tee 1
                                        i32.store offset=2268
                                        local.get 6
                                        local.get 1
                                        i32.const 832
                                        i32.add
                                        local.tee 9
                                        i32.store offset=2308
                                        local.get 9
                                        local.get 30
                                        i32.const 0
                                        local.get 8
                                        i32.const 2
                                        i32.eq
                                        select
                                        i32.const 800
                                        i32.mul
                                        i32.add
                                        local.set 8
                                      end
                                      local.get 6
                                      local.get 8
                                      i32.store offset=180
                                      local.get 6
                                      i32.const 0
                                      i32.store offset=156
                                      local.get 6
                                      local.get 30
                                      i32.const 3
                                      i32.shl
                                      local.tee 13
                                      i32.store offset=2288
                                      local.get 6
                                      local.get 30
                                      i32.const 4
                                      i32.shl
                                      local.tee 9
                                      i32.store offset=2284
                                      local.get 6
                                      i32.const 0
                                      local.get 1
                                      local.get 18
                                      i32.add
                                      i32.const 832
                                      i32.add
                                      local.tee 1
                                      local.get 19
                                      i32.add
                                      local.get 59
                                      i64.eqz
                                      select
                                      i32.store offset=2368
                                      local.get 6
                                      local.get 1
                                      local.get 9
                                      local.get 24
                                      i32.const 841836
                                      i32.add
                                      i32.load8_u
                                      local.tee 8
                                      i32.mul
                                      i32.add
                                      local.tee 1
                                      i32.store offset=2272
                                      local.get 6
                                      local.get 8
                                      i32.const 1
                                      i32.shr_u
                                      local.get 13
                                      i32.mul
                                      local.tee 8
                                      local.get 1
                                      local.get 9
                                      local.get 11
                                      i32.mul
                                      i32.add
                                      i32.add
                                      local.tee 1
                                      i32.store offset=2276
                                      local.get 6
                                      local.get 1
                                      local.get 13
                                      local.get 34
                                      i32.mul
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.get 8
                                      i32.add
                                      i32.store offset=2280
                                      local.get 21
                                      if  ;; label = @18
                                        local.get 15
                                        i32.const 0
                                        local.get 21
                                        memory.fill
                                      end
                                      local.get 6
                                      i32.load offset=2260
                                      i32.const 2
                                      i32.sub
                                      i32.const 0
                                      i32.store16 align=1
                                      local.get 6
                                      i32.const 0
                                      i32.store offset=2300
                                      local.get 6
                                      i32.const 0
                                      i32.store offset=2252
                                      local.get 32
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 6
                                      i32.load offset=2248
                                      i32.const 0
                                      local.get 32
                                      memory.fill
                                      br 1 (;@16;)
                                    end
                                    local.get 6
                                    i32.load
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 6
                                      i32.const 107468
                                      i32.store offset=8
                                      local.get 6
                                      i32.const 1
                                      i32.store
                                      local.get 6
                                      i32.const 0
                                      i32.store offset=4
                                    end
                                    br 1 (;@15;)
                                  end
                                  local.get 31
                                  i32.const 0
                                  i32.store offset=8
                                  local.get 31
                                  local.get 6
                                  i32.load offset=2272
                                  i32.store offset=20
                                  local.get 31
                                  local.get 6
                                  i32.load offset=2276
                                  i32.store offset=24
                                  local.get 31
                                  local.get 6
                                  i32.load offset=2280
                                  i32.store offset=28
                                  local.get 31
                                  local.get 6
                                  i32.load offset=2284
                                  i32.store offset=32
                                  local.get 6
                                  i32.load offset=2288
                                  local.set 1
                                  local.get 31
                                  i32.const 0
                                  i32.store offset=104
                                  local.get 31
                                  local.get 1
                                  i32.store offset=36
                                  call $via_image_encode_to_bytes_4517
                                  i32.const 1
                                  local.set 39
                                end
                                local.get 39
                              end
                              local.get 10
                              i32.load
                              local.set 9
                              br_if 3 (;@10;)
                              local.get 6
                              i32.load
                              local.set 7
                              local.get 9
                              i32.const 3
                              i32.ne
                              br_if 2 (;@11;)
                              br 1 (;@12;)
                            end
                            local.get 6
                            local.get 7
                            i32.store
                            local.get 10
                            i32.load
                            i32.const 3
                            i32.ne
                            br_if 1 (;@11;)
                          end
                          local.get 10
                          i32.load offset=64
                          local.get 31
                          call $fn_893
                          drop
                        end
                        local.get 10
                        i32.const 7
                        i32.store
                        br 3 (;@7;)
                      end
                      local.get 9
                      i32.const 3
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 10
                        i32.load offset=64
                        local.tee 17
                        i32.eqz
                        if  ;; label = @11
                          i32.const 5
                          local.set 7
                          br 4 (;@7;)
                        end
                        local.get 10
                        i32.const 68
                        i32.add
                        local.set 29
                        block  ;; label = @11
                          local.get 17
                          i32.load offset=4
                          if  ;; label = @12
                            local.get 17
                            i32.load offset=2304
                            local.tee 9
                            local.get 17
                            i32.load offset=296
                            i32.lt_s
                            if  ;; label = @13
                              local.get 17
                              i32.const 320
                              i32.add
                              local.set 56
                              local.get 17
                              i32.const 12
                              i32.add
                              local.set 12
                              loop  ;; label = @14
                                local.get 9
                                local.get 10
                                i32.load offset=296
                                i32.ne
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 23
                                  local.get 17
                                  i32.load offset=292
                                  i32.const 0
                                  i32.gt_s
                                  if  ;; label = @16
                                    local.get 17
                                    i32.const 2252
                                    i32.add
                                    local.set 32
                                    loop  ;; label = @17
                                      local.get 17
                                      i32.load offset=2248
                                      local.get 17
                                      i32.load offset=2308
                                      local.get 23
                                      i32.const 800
                                      i32.mul
                                      i32.add
                                      local.tee 42
                                      block (result i32)  ;; label = @18
                                        i32.const 0
                                        local.get 17
                                        i32.load offset=112
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 12
                                        i32.load offset=4
                                        local.set 15
                                        local.get 17
                                        i32.load8_u offset=908
                                        local.set 1
                                        block  ;; label = @19
                                          local.get 12
                                          i32.load offset=8
                                          local.tee 7
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                          local.get 12
                                          i32.load offset=12
                                          local.tee 8
                                          local.get 12
                                          i32.load offset=20
                                          i32.lt_u
                                          if  ;; label = @20
                                            local.get 8
                                            i32.load align=1
                                            local.set 9
                                            local.get 12
                                            local.get 8
                                            i32.const 3
                                            i32.add
                                            i32.store offset=12
                                            local.get 12
                                            local.get 12
                                            i32.load
                                            i32.const 24
                                            i32.shl
                                            local.get 9
                                            i32.const 8
                                            i32.shr_u
                                            i32.const 65280
                                            i32.and
                                            local.get 9
                                            i32.const 24
                                            i32.shl
                                            local.get 9
                                            i32.const 65280
                                            i32.and
                                            i32.const 8
                                            i32.shl
                                            i32.or
                                            i32.or
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.store
                                            local.get 7
                                            i32.const 24
                                            i32.add
                                            local.set 7
                                            br 1 (;@19;)
                                          end
                                          local.get 12
                                          call $fn_457
                                          local.get 12
                                          i32.load offset=8
                                          local.set 7
                                        end
                                        local.get 12
                                        local.get 7
                                        block (result i32)  ;; label = @19
                                          local.get 12
                                          i32.load
                                          local.tee 9
                                          local.get 7
                                          i32.shr_u
                                          local.tee 11
                                          local.get 1
                                          local.get 15
                                          i32.mul
                                          i32.const 8
                                          i32.shr_u
                                          local.tee 18
                                          i32.gt_u
                                          if  ;; label = @20
                                            local.get 12
                                            local.get 18
                                            i32.const -1
                                            i32.xor
                                            local.get 7
                                            i32.shl
                                            local.get 9
                                            i32.add
                                            local.tee 9
                                            i32.store
                                            local.get 15
                                            local.get 18
                                            i32.sub
                                            br 1 (;@19;)
                                          end
                                          local.get 18
                                          i32.const 1
                                          i32.add
                                        end
                                        local.tee 8
                                        i32.clz
                                        i32.const 24
                                        i32.xor
                                        local.tee 1
                                        i32.sub
                                        local.tee 7
                                        i32.store offset=8
                                        local.get 12
                                        local.get 8
                                        local.get 1
                                        i32.shl
                                        i32.const 1
                                        i32.sub
                                        local.tee 15
                                        i32.store offset=4
                                        local.get 11
                                        local.get 18
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 17
                                          i32.load8_u offset=909
                                          local.set 1
                                          block  ;; label = @20
                                            local.get 7
                                            i32.const 0
                                            i32.ge_s
                                            br_if 0 (;@20;)
                                            local.get 12
                                            i32.load offset=12
                                            local.tee 8
                                            local.get 12
                                            i32.load offset=20
                                            i32.lt_u
                                            if  ;; label = @21
                                              local.get 8
                                              i32.load align=1
                                              local.set 11
                                              local.get 12
                                              local.get 8
                                              i32.const 3
                                              i32.add
                                              i32.store offset=12
                                              local.get 12
                                              local.get 9
                                              i32.const 24
                                              i32.shl
                                              local.get 11
                                              i32.const 8
                                              i32.shr_u
                                              i32.const 65280
                                              i32.and
                                              local.get 11
                                              i32.const 24
                                              i32.shl
                                              local.get 11
                                              i32.const 65280
                                              i32.and
                                              i32.const 8
                                              i32.shl
                                              i32.or
                                              i32.or
                                              i32.const 8
                                              i32.shr_u
                                              i32.or
                                              local.tee 9
                                              i32.store
                                              local.get 7
                                              i32.const 24
                                              i32.add
                                              local.set 7
                                              br 1 (;@20;)
                                            end
                                            local.get 12
                                            call $fn_457
                                            local.get 12
                                            i32.load
                                            local.set 9
                                            local.get 12
                                            i32.load offset=8
                                            local.set 7
                                          end
                                          local.get 12
                                          local.get 7
                                          block (result i32)  ;; label = @20
                                            local.get 9
                                            local.get 7
                                            i32.shr_u
                                            local.tee 8
                                            local.get 1
                                            local.get 15
                                            i32.mul
                                            i32.const 8
                                            i32.shr_u
                                            local.tee 11
                                            i32.gt_u
                                            if  ;; label = @21
                                              local.get 12
                                              local.get 11
                                              i32.const -1
                                              i32.xor
                                              local.get 7
                                              i32.shl
                                              local.get 9
                                              i32.add
                                              i32.store
                                              local.get 15
                                              local.get 11
                                              i32.sub
                                              br 1 (;@20;)
                                            end
                                            local.get 11
                                            i32.const 1
                                            i32.add
                                          end
                                          local.tee 7
                                          i32.clz
                                          i32.const 24
                                          i32.xor
                                          local.tee 1
                                          i32.sub
                                          i32.store offset=8
                                          local.get 12
                                          local.get 7
                                          local.get 1
                                          i32.shl
                                          i32.const 1
                                          i32.sub
                                          i32.store offset=4
                                          local.get 8
                                          local.get 11
                                          i32.gt_u
                                          br 1 (;@18;)
                                        end
                                        local.get 17
                                        i32.load8_u offset=910
                                        local.set 1
                                        block  ;; label = @19
                                          local.get 7
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                          local.get 12
                                          i32.load offset=12
                                          local.tee 8
                                          local.get 12
                                          i32.load offset=20
                                          i32.lt_u
                                          if  ;; label = @20
                                            local.get 8
                                            i32.load align=1
                                            local.set 11
                                            local.get 12
                                            local.get 8
                                            i32.const 3
                                            i32.add
                                            i32.store offset=12
                                            local.get 12
                                            local.get 9
                                            i32.const 24
                                            i32.shl
                                            local.get 11
                                            i32.const 8
                                            i32.shr_u
                                            i32.const 65280
                                            i32.and
                                            local.get 11
                                            i32.const 24
                                            i32.shl
                                            local.get 11
                                            i32.const 65280
                                            i32.and
                                            i32.const 8
                                            i32.shl
                                            i32.or
                                            i32.or
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            local.tee 9
                                            i32.store
                                            local.get 7
                                            i32.const 24
                                            i32.add
                                            local.set 7
                                            br 1 (;@19;)
                                          end
                                          local.get 12
                                          call $fn_457
                                          local.get 12
                                          i32.load
                                          local.set 9
                                          local.get 12
                                          i32.load offset=8
                                          local.set 7
                                        end
                                        local.get 12
                                        local.get 7
                                        block (result i32)  ;; label = @19
                                          local.get 9
                                          local.get 7
                                          i32.shr_u
                                          local.tee 8
                                          local.get 1
                                          local.get 15
                                          i32.mul
                                          i32.const 8
                                          i32.shr_u
                                          local.tee 11
                                          i32.gt_u
                                          if  ;; label = @20
                                            local.get 12
                                            local.get 11
                                            i32.const -1
                                            i32.xor
                                            local.get 7
                                            i32.shl
                                            local.get 9
                                            i32.add
                                            i32.store
                                            local.get 15
                                            local.get 11
                                            i32.sub
                                            br 1 (;@19;)
                                          end
                                          local.get 11
                                          i32.const 1
                                          i32.add
                                        end
                                        local.tee 7
                                        i32.clz
                                        i32.const 24
                                        i32.xor
                                        local.tee 1
                                        i32.sub
                                        i32.store offset=8
                                        local.get 12
                                        local.get 7
                                        local.get 1
                                        i32.shl
                                        i32.const 1
                                        i32.sub
                                        i32.store offset=4
                                        local.get 8
                                        local.get 11
                                        i32.gt_u
                                        i32.const 2
                                        i32.or
                                      end
                                      i32.store8 offset=798
                                      block  ;; label = @18
                                        local.get 17
                                        i32.load offset=2240
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 12
                                          i32.load offset=8
                                          local.set 7
                                          local.get 12
                                          i32.load offset=4
                                          local.set 8
                                          br 1 (;@18;)
                                        end
                                        local.get 12
                                        i32.load offset=4
                                        local.set 11
                                        local.get 17
                                        i32.load8_u offset=2244
                                        local.set 8
                                        block  ;; label = @19
                                          local.get 12
                                          i32.load offset=8
                                          local.tee 7
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                          local.get 12
                                          i32.load offset=12
                                          local.tee 1
                                          local.get 12
                                          i32.load offset=20
                                          i32.lt_u
                                          if  ;; label = @20
                                            local.get 1
                                            i32.load align=1
                                            local.set 9
                                            local.get 12
                                            local.get 1
                                            i32.const 3
                                            i32.add
                                            i32.store offset=12
                                            local.get 12
                                            local.get 12
                                            i32.load
                                            i32.const 24
                                            i32.shl
                                            local.get 9
                                            i32.const 8
                                            i32.shr_u
                                            i32.const 65280
                                            i32.and
                                            local.get 9
                                            i32.const 24
                                            i32.shl
                                            local.get 9
                                            i32.const 65280
                                            i32.and
                                            i32.const 8
                                            i32.shl
                                            i32.or
                                            i32.or
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            i32.store
                                            local.get 7
                                            i32.const 24
                                            i32.add
                                            local.set 7
                                            br 1 (;@19;)
                                          end
                                          local.get 12
                                          call $fn_457
                                          local.get 12
                                          i32.load offset=8
                                          local.set 7
                                        end
                                        local.get 12
                                        local.get 7
                                        block (result i32)  ;; label = @19
                                          local.get 12
                                          i32.load
                                          local.tee 1
                                          local.get 7
                                          i32.shr_u
                                          local.tee 9
                                          local.get 8
                                          local.get 11
                                          i32.mul
                                          i32.const 8
                                          i32.shr_u
                                          local.tee 15
                                          i32.gt_u
                                          if  ;; label = @20
                                            local.get 12
                                            local.get 15
                                            i32.const -1
                                            i32.xor
                                            local.get 7
                                            i32.shl
                                            local.get 1
                                            i32.add
                                            i32.store
                                            local.get 11
                                            local.get 15
                                            i32.sub
                                            br 1 (;@19;)
                                          end
                                          local.get 15
                                          i32.const 1
                                          i32.add
                                        end
                                        local.tee 8
                                        i32.clz
                                        i32.const 24
                                        i32.xor
                                        local.tee 1
                                        i32.sub
                                        local.tee 7
                                        i32.store offset=8
                                        local.get 12
                                        local.get 8
                                        local.get 1
                                        i32.shl
                                        i32.const 1
                                        i32.sub
                                        local.tee 8
                                        i32.store offset=4
                                        local.get 42
                                        local.get 9
                                        local.get 15
                                        i32.gt_u
                                        i32.store8 offset=797
                                      end
                                      block  ;; label = @18
                                        local.get 7
                                        i32.const 0
                                        i32.ge_s
                                        br_if 0 (;@18;)
                                        local.get 12
                                        i32.load offset=12
                                        local.tee 1
                                        local.get 12
                                        i32.load offset=20
                                        i32.lt_u
                                        if  ;; label = @19
                                          local.get 1
                                          i32.load align=1
                                          local.set 9
                                          local.get 12
                                          local.get 1
                                          i32.const 3
                                          i32.add
                                          i32.store offset=12
                                          local.get 12
                                          local.get 12
                                          i32.load
                                          i32.const 24
                                          i32.shl
                                          local.get 9
                                          i32.const 8
                                          i32.shr_u
                                          i32.const 65280
                                          i32.and
                                          local.get 9
                                          i32.const 24
                                          i32.shl
                                          local.get 9
                                          i32.const 65280
                                          i32.and
                                          i32.const 8
                                          i32.shl
                                          i32.or
                                          i32.or
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.store
                                          local.get 7
                                          i32.const 24
                                          i32.add
                                          local.set 7
                                          br 1 (;@18;)
                                        end
                                        local.get 12
                                        call $fn_457
                                        local.get 12
                                        i32.load offset=8
                                        local.set 7
                                      end
                                      local.get 23
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.set 50
                                      local.get 12
                                      local.get 7
                                      block (result i32)  ;; label = @18
                                        local.get 8
                                        i32.const 145
                                        i32.mul
                                        i32.const 8
                                        i32.shr_u
                                        local.tee 11
                                        local.get 12
                                        i32.load
                                        local.tee 1
                                        local.get 7
                                        i32.shr_u
                                        i32.ge_u
                                        local.tee 9
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 12
                                          local.get 11
                                          i32.const -1
                                          i32.xor
                                          local.get 7
                                          i32.shl
                                          local.get 1
                                          i32.add
                                          i32.store
                                          local.get 8
                                          local.get 11
                                          i32.sub
                                          br 1 (;@18;)
                                        end
                                        local.get 11
                                        i32.const 1
                                        i32.add
                                      end
                                      local.tee 8
                                      i32.clz
                                      i32.const 24
                                      i32.xor
                                      local.tee 1
                                      i32.sub
                                      local.tee 7
                                      i32.store offset=8
                                      local.get 12
                                      local.get 8
                                      local.get 1
                                      i32.shl
                                      i32.const 1
                                      i32.sub
                                      local.tee 8
                                      i32.store offset=4
                                      local.get 42
                                      local.get 9
                                      i32.store8 offset=768
                                      block  ;; label = @18
                                        local.get 9
                                        i32.eqz
                                        if  ;; label = @19
                                          block  ;; label = @20
                                            local.get 7
                                            i32.const 0
                                            i32.ge_s
                                            br_if 0 (;@20;)
                                            local.get 12
                                            i32.load offset=12
                                            local.tee 1
                                            local.get 12
                                            i32.load offset=20
                                            i32.lt_u
                                            if  ;; label = @21
                                              local.get 1
                                              i32.load align=1
                                              local.set 9
                                              local.get 12
                                              local.get 1
                                              i32.const 3
                                              i32.add
                                              i32.store offset=12
                                              local.get 12
                                              local.get 12
                                              i32.load
                                              i32.const 24
                                              i32.shl
                                              local.get 9
                                              i32.const 8
                                              i32.shr_u
                                              i32.const 65280
                                              i32.and
                                              local.get 9
                                              i32.const 24
                                              i32.shl
                                              local.get 9
                                              i32.const 65280
                                              i32.and
                                              i32.const 8
                                              i32.shl
                                              i32.or
                                              i32.or
                                              i32.const 8
                                              i32.shr_u
                                              i32.or
                                              i32.store
                                              local.get 7
                                              i32.const 24
                                              i32.add
                                              local.set 7
                                              br 1 (;@20;)
                                            end
                                            local.get 12
                                            call $fn_457
                                            local.get 12
                                            i32.load offset=8
                                            local.set 7
                                          end
                                          local.get 12
                                          local.get 7
                                          block (result i32)  ;; label = @20
                                            local.get 8
                                            i32.const 156
                                            i32.mul
                                            i32.const 8
                                            i32.shr_u
                                            local.tee 1
                                            local.get 12
                                            i32.load
                                            local.tee 9
                                            local.get 7
                                            i32.shr_u
                                            i32.ge_u
                                            local.tee 11
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 12
                                              local.get 1
                                              i32.const -1
                                              i32.xor
                                              local.get 7
                                              i32.shl
                                              local.get 9
                                              i32.add
                                              local.tee 9
                                              i32.store
                                              local.get 8
                                              local.get 1
                                              i32.sub
                                              br 1 (;@20;)
                                            end
                                            local.get 1
                                            i32.const 1
                                            i32.add
                                          end
                                          local.tee 8
                                          i32.clz
                                          i32.const 24
                                          i32.xor
                                          local.tee 1
                                          i32.sub
                                          local.tee 7
                                          i32.store offset=8
                                          local.get 12
                                          local.get 8
                                          local.get 1
                                          i32.shl
                                          i32.const 1
                                          i32.sub
                                          local.tee 13
                                          i32.store offset=4
                                          block (result i32)  ;; label = @20
                                            local.get 11
                                            i32.eqz
                                            if  ;; label = @21
                                              block  ;; label = @22
                                                local.get 7
                                                i32.const 0
                                                i32.ge_s
                                                br_if 0 (;@22;)
                                                local.get 12
                                                i32.load offset=12
                                                local.tee 1
                                                local.get 12
                                                i32.load offset=20
                                                i32.lt_u
                                                if  ;; label = @23
                                                  local.get 1
                                                  i32.load align=1
                                                  local.set 8
                                                  local.get 12
                                                  local.get 1
                                                  i32.const 3
                                                  i32.add
                                                  i32.store offset=12
                                                  local.get 12
                                                  local.get 9
                                                  i32.const 24
                                                  i32.shl
                                                  local.get 8
                                                  i32.const 8
                                                  i32.shr_u
                                                  i32.const 65280
                                                  i32.and
                                                  local.get 8
                                                  i32.const 24
                                                  i32.shl
                                                  local.get 8
                                                  i32.const 65280
                                                  i32.and
                                                  i32.const 8
                                                  i32.shl
                                                  i32.or
                                                  i32.or
                                                  i32.const 8
                                                  i32.shr_u
                                                  i32.or
                                                  local.tee 9
                                                  i32.store
                                                  local.get 7
                                                  i32.const 24
                                                  i32.add
                                                  local.set 7
                                                  br 1 (;@22;)
                                                end
                                                local.get 12
                                                call $fn_457
                                                local.get 12
                                                i32.load
                                                local.set 9
                                                local.get 12
                                                i32.load offset=8
                                                local.set 7
                                              end
                                              local.get 13
                                              i32.const 1
                                              i32.shr_u
                                              i32.const 16777215
                                              i32.and
                                              local.tee 1
                                              local.get 9
                                              local.get 7
                                              i32.shr_u
                                              i32.lt_u
                                              if  ;; label = @22
                                                local.get 12
                                                local.get 1
                                                i32.const -1
                                                i32.xor
                                                local.get 7
                                                i32.shl
                                                local.get 9
                                                i32.add
                                                i32.store
                                                local.get 13
                                                local.get 1
                                                i32.sub
                                                local.set 9
                                                i32.const 1
                                                br 2 (;@20;)
                                              end
                                              local.get 1
                                              i32.const 1
                                              i32.add
                                              local.set 9
                                              i32.const 3
                                              br 1 (;@20;)
                                            end
                                            block  ;; label = @21
                                              local.get 7
                                              i32.const 0
                                              i32.ge_s
                                              br_if 0 (;@21;)
                                              local.get 12
                                              i32.load offset=12
                                              local.tee 1
                                              local.get 12
                                              i32.load offset=20
                                              i32.lt_u
                                              if  ;; label = @22
                                                local.get 1
                                                i32.load align=1
                                                local.set 8
                                                local.get 12
                                                local.get 1
                                                i32.const 3
                                                i32.add
                                                i32.store offset=12
                                                local.get 12
                                                local.get 9
                                                i32.const 24
                                                i32.shl
                                                local.get 8
                                                i32.const 8
                                                i32.shr_u
                                                i32.const 65280
                                                i32.and
                                                local.get 8
                                                i32.const 24
                                                i32.shl
                                                local.get 8
                                                i32.const 65280
                                                i32.and
                                                i32.const 8
                                                i32.shl
                                                i32.or
                                                i32.or
                                                i32.const 8
                                                i32.shr_u
                                                i32.or
                                                local.tee 9
                                                i32.store
                                                local.get 7
                                                i32.const 24
                                                i32.add
                                                local.set 7
                                                br 1 (;@21;)
                                              end
                                              local.get 12
                                              call $fn_457
                                              local.get 12
                                              i32.load
                                              local.set 9
                                              local.get 12
                                              i32.load offset=8
                                              local.set 7
                                            end
                                            local.get 13
                                            i32.const 163
                                            i32.mul
                                            i32.const 8
                                            i32.shr_u
                                            local.tee 1
                                            local.get 9
                                            local.get 7
                                            i32.shr_u
                                            i32.lt_u
                                            if  ;; label = @21
                                              local.get 12
                                              local.get 1
                                              i32.const -1
                                              i32.xor
                                              local.get 7
                                              i32.shl
                                              local.get 9
                                              i32.add
                                              i32.store
                                              local.get 13
                                              local.get 1
                                              i32.sub
                                              local.set 9
                                              i32.const 2
                                              br 1 (;@20;)
                                            end
                                            local.get 1
                                            i32.const 1
                                            i32.add
                                            local.set 9
                                            i32.const 0
                                          end
                                          local.set 8
                                          local.get 12
                                          local.get 7
                                          local.get 9
                                          i32.clz
                                          i32.const 24
                                          i32.xor
                                          local.tee 1
                                          i32.sub
                                          i32.store offset=8
                                          local.get 12
                                          local.get 9
                                          local.get 1
                                          i32.shl
                                          i32.const 1
                                          i32.sub
                                          i32.store offset=4
                                          local.get 42
                                          local.get 8
                                          i32.store8 offset=769
                                          local.get 50
                                          local.get 8
                                          i32.const 16843009
                                          i32.mul
                                          local.tee 1
                                          i32.store align=1
                                          local.get 32
                                          local.get 1
                                          i32.store align=1
                                          br 1 (;@18;)
                                        end
                                        local.get 42
                                        i32.const 769
                                        i32.add
                                        local.set 39
                                        i32.const 0
                                        local.set 30
                                        loop  ;; label = @19
                                          local.get 30
                                          local.get 32
                                          i32.add
                                          local.tee 19
                                          i32.load8_u
                                          local.set 7
                                          i32.const 0
                                          local.set 26
                                          loop  ;; label = @20
                                            local.get 26
                                            local.get 50
                                            i32.add
                                            local.tee 18
                                            i32.load8_u
                                            i32.const 90
                                            i32.mul
                                            i32.const 840496
                                            i32.add
                                            local.get 7
                                            i32.const 9
                                            i32.mul
                                            i32.add
                                            local.tee 15
                                            i32.load8_u
                                            local.set 1
                                            local.get 12
                                            i32.load offset=4
                                            local.set 21
                                            block  ;; label = @21
                                              local.get 12
                                              i32.load offset=8
                                              local.tee 7
                                              i32.const 0
                                              i32.ge_s
                                              br_if 0 (;@21;)
                                              local.get 12
                                              i32.load offset=12
                                              local.tee 8
                                              local.get 12
                                              i32.load offset=20
                                              i32.lt_u
                                              if  ;; label = @22
                                                local.get 8
                                                i32.load align=1
                                                local.set 9
                                                local.get 12
                                                local.get 8
                                                i32.const 3
                                                i32.add
                                                i32.store offset=12
                                                local.get 12
                                                local.get 12
                                                i32.load
                                                i32.const 24
                                                i32.shl
                                                local.get 9
                                                i32.const 8
                                                i32.shr_u
                                                i32.const 65280
                                                i32.and
                                                local.get 9
                                                i32.const 24
                                                i32.shl
                                                local.get 9
                                                i32.const 65280
                                                i32.and
                                                i32.const 8
                                                i32.shl
                                                i32.or
                                                i32.or
                                                i32.const 8
                                                i32.shr_u
                                                i32.or
                                                i32.store
                                                local.get 7
                                                i32.const 24
                                                i32.add
                                                local.set 7
                                                br 1 (;@21;)
                                              end
                                              local.get 12
                                              call $fn_457
                                              local.get 12
                                              i32.load offset=8
                                              local.set 7
                                            end
                                            local.get 12
                                            local.get 7
                                            block (result i32)  ;; label = @21
                                              local.get 12
                                              i32.load
                                              local.tee 9
                                              local.get 7
                                              i32.shr_u
                                              local.tee 13
                                              local.get 1
                                              local.get 21
                                              i32.mul
                                              i32.const 8
                                              i32.shr_u
                                              local.tee 27
                                              i32.le_u
                                              local.tee 11
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 12
                                                local.get 27
                                                i32.const -1
                                                i32.xor
                                                local.get 7
                                                i32.shl
                                                local.get 9
                                                i32.add
                                                local.tee 9
                                                i32.store
                                                local.get 21
                                                local.get 27
                                                i32.sub
                                                br 1 (;@21;)
                                              end
                                              local.get 27
                                              i32.const 1
                                              i32.add
                                            end
                                            local.tee 8
                                            i32.clz
                                            i32.const 24
                                            i32.xor
                                            local.tee 1
                                            i32.sub
                                            local.tee 7
                                            i32.store offset=8
                                            local.get 12
                                            local.get 8
                                            local.get 1
                                            i32.shl
                                            i32.const 1
                                            i32.sub
                                            local.tee 35
                                            i32.store offset=4
                                            local.get 13
                                            local.get 27
                                            i32.gt_u
                                            i32.const 841408
                                            i32.add
                                            i32.load8_s
                                            local.set 8
                                            local.get 11
                                            i32.eqz
                                            if  ;; label = @21
                                              loop  ;; label = @22
                                                local.get 8
                                                local.get 15
                                                i32.add
                                                i32.load8_u
                                                local.set 1
                                                block  ;; label = @23
                                                  local.get 7
                                                  i32.const 0
                                                  i32.ge_s
                                                  br_if 0 (;@23;)
                                                  local.get 12
                                                  i32.load offset=12
                                                  local.tee 11
                                                  local.get 12
                                                  i32.load offset=20
                                                  i32.lt_u
                                                  if  ;; label = @24
                                                    local.get 11
                                                    i32.load align=1
                                                    local.set 13
                                                    local.get 12
                                                    local.get 11
                                                    i32.const 3
                                                    i32.add
                                                    i32.store offset=12
                                                    local.get 12
                                                    local.get 9
                                                    i32.const 24
                                                    i32.shl
                                                    local.get 13
                                                    i32.const 8
                                                    i32.shr_u
                                                    i32.const 65280
                                                    i32.and
                                                    local.get 13
                                                    i32.const 24
                                                    i32.shl
                                                    local.get 13
                                                    i32.const 65280
                                                    i32.and
                                                    i32.const 8
                                                    i32.shl
                                                    i32.or
                                                    i32.or
                                                    i32.const 8
                                                    i32.shr_u
                                                    i32.or
                                                    local.tee 9
                                                    i32.store
                                                    local.get 7
                                                    i32.const 24
                                                    i32.add
                                                    local.set 7
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 12
                                                  call $fn_457
                                                  local.get 12
                                                  i32.load
                                                  local.set 9
                                                  local.get 12
                                                  i32.load offset=8
                                                  local.set 7
                                                end
                                                local.get 12
                                                local.get 7
                                                block (result i32)  ;; label = @23
                                                  local.get 9
                                                  local.get 7
                                                  i32.shr_u
                                                  local.tee 13
                                                  local.get 1
                                                  local.get 35
                                                  i32.mul
                                                  i32.const 8
                                                  i32.shr_u
                                                  local.tee 21
                                                  i32.gt_u
                                                  if  ;; label = @24
                                                    local.get 12
                                                    local.get 21
                                                    i32.const -1
                                                    i32.xor
                                                    local.get 7
                                                    i32.shl
                                                    local.get 9
                                                    i32.add
                                                    local.tee 9
                                                    i32.store
                                                    local.get 35
                                                    local.get 21
                                                    i32.sub
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 21
                                                  i32.const 1
                                                  i32.add
                                                end
                                                local.tee 11
                                                i32.clz
                                                i32.const 24
                                                i32.xor
                                                local.tee 1
                                                i32.sub
                                                local.tee 7
                                                i32.store offset=8
                                                local.get 12
                                                local.get 11
                                                local.get 1
                                                i32.shl
                                                i32.const 1
                                                i32.sub
                                                local.tee 35
                                                i32.store offset=4
                                                local.get 8
                                                i32.const 1
                                                i32.shl
                                                local.get 13
                                                local.get 21
                                                i32.gt_u
                                                i32.or
                                                local.tee 1
                                                i32.const 841408
                                                i32.add
                                                i32.load8_s
                                                local.set 8
                                                i32.const 1
                                                local.get 1
                                                i32.shl
                                                i32.const 41706
                                                i32.and
                                                br_if 0 (;@22;)
                                              end
                                            end
                                            local.get 18
                                            i32.const 0
                                            local.get 8
                                            i32.sub
                                            local.tee 7
                                            i32.store8
                                            local.get 26
                                            i32.const 1
                                            i32.add
                                            local.tee 26
                                            i32.const 4
                                            i32.ne
                                            br_if 0 (;@20;)
                                          end
                                          local.get 39
                                          local.get 50
                                          i32.load align=1
                                          i32.store align=1
                                          local.get 19
                                          local.get 7
                                          i32.store8
                                          local.get 39
                                          i32.const 4
                                          i32.add
                                          local.set 39
                                          local.get 30
                                          i32.const 1
                                          i32.add
                                          local.tee 30
                                          i32.const 4
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 12
                                      i32.load offset=4
                                      local.set 8
                                      block  ;; label = @18
                                        local.get 12
                                        i32.load offset=8
                                        local.tee 7
                                        i32.const 0
                                        i32.ge_s
                                        br_if 0 (;@18;)
                                        local.get 12
                                        i32.load offset=12
                                        local.tee 1
                                        local.get 12
                                        i32.load offset=20
                                        i32.lt_u
                                        if  ;; label = @19
                                          local.get 1
                                          i32.load align=1
                                          local.set 9
                                          local.get 12
                                          local.get 1
                                          i32.const 3
                                          i32.add
                                          i32.store offset=12
                                          local.get 12
                                          local.get 12
                                          i32.load
                                          i32.const 24
                                          i32.shl
                                          local.get 9
                                          i32.const 8
                                          i32.shr_u
                                          i32.const 65280
                                          i32.and
                                          local.get 9
                                          i32.const 24
                                          i32.shl
                                          local.get 9
                                          i32.const 65280
                                          i32.and
                                          i32.const 8
                                          i32.shl
                                          i32.or
                                          i32.or
                                          i32.const 8
                                          i32.shr_u
                                          i32.or
                                          i32.store
                                          local.get 7
                                          i32.const 24
                                          i32.add
                                          local.set 7
                                          br 1 (;@18;)
                                        end
                                        local.get 12
                                        call $fn_457
                                        local.get 12
                                        i32.load offset=8
                                        local.set 7
                                      end
                                      local.get 12
                                      local.get 7
                                      block (result i32)  ;; label = @18
                                        local.get 8
                                        i32.const 142
                                        i32.mul
                                        i32.const 8
                                        i32.shr_u
                                        local.tee 1
                                        local.get 12
                                        i32.load
                                        local.tee 9
                                        local.get 7
                                        i32.shr_u
                                        i32.ge_u
                                        local.tee 11
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 12
                                          local.get 1
                                          i32.const -1
                                          i32.xor
                                          local.get 7
                                          i32.shl
                                          local.get 9
                                          i32.add
                                          local.tee 9
                                          i32.store
                                          local.get 8
                                          local.get 1
                                          i32.sub
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        i32.const 1
                                        i32.add
                                      end
                                      local.tee 8
                                      i32.clz
                                      i32.const 24
                                      i32.xor
                                      local.tee 1
                                      i32.sub
                                      local.tee 7
                                      i32.store offset=8
                                      local.get 12
                                      local.get 8
                                      local.get 1
                                      i32.shl
                                      i32.const 1
                                      i32.sub
                                      local.tee 8
                                      i32.store offset=4
                                      block  ;; label = @18
                                        local.get 11
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 7
                                          br 1 (;@18;)
                                        end
                                        block  ;; label = @19
                                          local.get 7
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                          local.get 12
                                          i32.load offset=12
                                          local.tee 1
                                          local.get 12
                                          i32.load offset=20
                                          i32.lt_u
                                          if  ;; label = @20
                                            local.get 1
                                            i32.load align=1
                                            local.set 11
                                            local.get 12
                                            local.get 1
                                            i32.const 3
                                            i32.add
                                            i32.store offset=12
                                            local.get 12
                                            local.get 9
                                            i32.const 24
                                            i32.shl
                                            local.get 11
                                            i32.const 8
                                            i32.shr_u
                                            i32.const 65280
                                            i32.and
                                            local.get 11
                                            i32.const 24
                                            i32.shl
                                            local.get 11
                                            i32.const 65280
                                            i32.and
                                            i32.const 8
                                            i32.shl
                                            i32.or
                                            i32.or
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            local.tee 9
                                            i32.store
                                            local.get 7
                                            i32.const 24
                                            i32.add
                                            local.set 7
                                            br 1 (;@19;)
                                          end
                                          local.get 12
                                          call $fn_457
                                          local.get 12
                                          i32.load
                                          local.set 9
                                          local.get 12
                                          i32.load offset=8
                                          local.set 7
                                        end
                                        local.get 12
                                        local.get 7
                                        block (result i32)  ;; label = @19
                                          local.get 8
                                          i32.const 114
                                          i32.mul
                                          i32.const 8
                                          i32.shr_u
                                          local.tee 1
                                          local.get 9
                                          local.get 7
                                          i32.shr_u
                                          i32.ge_u
                                          local.tee 11
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 12
                                            local.get 1
                                            i32.const -1
                                            i32.xor
                                            local.get 7
                                            i32.shl
                                            local.get 9
                                            i32.add
                                            local.tee 9
                                            i32.store
                                            local.get 8
                                            local.get 1
                                            i32.sub
                                            br 1 (;@19;)
                                          end
                                          local.get 1
                                          i32.const 1
                                          i32.add
                                        end
                                        local.tee 7
                                        i32.clz
                                        i32.const 24
                                        i32.xor
                                        local.tee 1
                                        i32.sub
                                        local.tee 8
                                        i32.store offset=8
                                        local.get 12
                                        local.get 7
                                        local.get 1
                                        i32.shl
                                        i32.const 1
                                        i32.sub
                                        local.tee 7
                                        i32.store offset=4
                                        local.get 11
                                        if  ;; label = @19
                                          i32.const 2
                                          local.set 7
                                          br 1 (;@18;)
                                        end
                                        block  ;; label = @19
                                          local.get 8
                                          i32.const 0
                                          i32.ge_s
                                          br_if 0 (;@19;)
                                          local.get 12
                                          i32.load offset=12
                                          local.tee 1
                                          local.get 12
                                          i32.load offset=20
                                          i32.lt_u
                                          if  ;; label = @20
                                            local.get 1
                                            i32.load align=1
                                            local.set 11
                                            local.get 12
                                            local.get 1
                                            i32.const 3
                                            i32.add
                                            i32.store offset=12
                                            local.get 12
                                            local.get 9
                                            i32.const 24
                                            i32.shl
                                            local.get 11
                                            i32.const 8
                                            i32.shr_u
                                            i32.const 65280
                                            i32.and
                                            local.get 11
                                            i32.const 24
                                            i32.shl
                                            local.get 11
                                            i32.const 65280
                                            i32.and
                                            i32.const 8
                                            i32.shl
                                            i32.or
                                            i32.or
                                            i32.const 8
                                            i32.shr_u
                                            i32.or
                                            local.tee 9
                                            i32.store
                                            local.get 8
                                            i32.const 24
                                            i32.add
                                            local.set 8
                                            br 1 (;@19;)
                                          end
                                          local.get 12
                                          call $fn_457
                                          local.get 12
                                          i32.load
                                          local.set 9
                                          local.get 12
                                          i32.load offset=8
                                          local.set 8
                                        end
                                        block (result i32)  ;; label = @19
                                          local.get 7
                                          i32.const 183
                                          i32.mul
                                          i32.const 8
                                          i32.shr_u
                                          local.tee 1
                                          local.get 9
                                          local.get 8
                                          i32.shr_u
                                          i32.lt_u
                                          if  ;; label = @20
                                            local.get 12
                                            local.get 1
                                            i32.const -1
                                            i32.xor
                                            local.get 8
                                            i32.shl
                                            local.get 9
                                            i32.add
                                            i32.store
                                            local.get 7
                                            local.get 1
                                            i32.sub
                                            local.set 9
                                            i32.const 1
                                            br 1 (;@19;)
                                          end
                                          local.get 1
                                          i32.const 1
                                          i32.add
                                          local.set 9
                                          i32.const 3
                                        end
                                        local.set 7
                                        local.get 12
                                        local.get 8
                                        local.get 9
                                        i32.clz
                                        i32.const 24
                                        i32.xor
                                        local.tee 1
                                        i32.sub
                                        i32.store offset=8
                                        local.get 12
                                        local.get 9
                                        local.get 1
                                        i32.shl
                                        i32.const 1
                                        i32.sub
                                        i32.store offset=4
                                      end
                                      local.get 42
                                      local.get 7
                                      i32.store8 offset=785
                                      local.get 23
                                      i32.const 1
                                      i32.add
                                      local.tee 23
                                      local.get 17
                                      i32.load offset=292
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 17
                                  i32.load offset=36
                                  if  ;; label = @16
                                    i32.const 3
                                    local.set 7
                                    local.get 10
                                    i32.load
                                    i32.const 3
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 10
                                      i32.load offset=64
                                      local.get 29
                                      call $fn_893
                                      drop
                                    end
                                    local.get 10
                                    i32.const 7
                                    i32.store
                                    br 5 (;@11;)
                                  end
                                  local.get 10
                                  local.get 17
                                  i32.load offset=2304
                                  i32.store offset=296
                                end
                                local.get 17
                                i32.load offset=2300
                                local.tee 9
                                local.get 17
                                i32.load offset=292
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 17
                                  i32.load offset=316
                                  local.set 8
                                  loop  ;; label = @16
                                    local.get 17
                                    i32.load offset=2260
                                    local.tee 1
                                    local.get 9
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    i32.load16_u align=1
                                    local.set 50
                                    local.get 1
                                    i32.const 2
                                    i32.sub
                                    i32.load16_u align=1
                                    local.set 30
                                    local.get 25
                                    local.get 56
                                    local.get 17
                                    i32.load offset=2304
                                    local.get 8
                                    i32.and
                                    i32.const 28
                                    i32.mul
                                    i32.add
                                    local.tee 20
                                    i32.load offset=24
                                    i32.store offset=32
                                    local.get 25
                                    local.get 20
                                    i64.load offset=16 align=4
                                    i64.store offset=24
                                    local.get 25
                                    local.get 20
                                    v128.load align=4
                                    v128.store offset=8 align=8
                                    i32.const 0
                                    local.set 7
                                    i32.const 0
                                    local.set 26
                                    i32.const 0
                                    local.set 51
                                    global.get 0
                                    i32.const 32
                                    i32.sub
                                    local.tee 47
                                    global.set 0
                                    local.get 17
                                    i32.load offset=2260
                                    local.tee 9
                                    i32.const 2
                                    i32.sub
                                    local.set 49
                                    local.get 17
                                    i32.load offset=2308
                                    local.get 17
                                    i32.load offset=2300
                                    local.tee 1
                                    i32.const 800
                                    i32.mul
                                    i32.add
                                    local.set 8
                                    local.get 9
                                    local.get 1
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    local.set 41
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 17
                                        i32.load offset=2240
                                        if  ;; label = @19
                                          local.get 8
                                          i32.load8_u offset=797
                                          br_if 1 (;@18;)
                                        end
                                        local.get 8
                                        i32.load8_u offset=798
                                        local.set 1
                                        local.get 8
                                        i32.const 0
                                        i32.const 768
                                        memory.fill
                                        local.get 17
                                        local.get 1
                                        i32.const 5
                                        i32.shl
                                        i32.add
                                        i32.const 780
                                        i32.add
                                        local.set 44
                                        block (result i32)  ;; label = @19
                                          local.get 8
                                          i32.load8_u offset=768
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 17
                                            i32.const 1968
                                            i32.add
                                            local.set 35
                                            local.get 47
                                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                            v128.store offset=16
                                            local.get 47
                                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                            v128.store
                                            local.get 9
                                            i32.const 1
                                            i32.sub
                                            local.tee 1
                                            local.get 20
                                            local.get 17
                                            i32.const 2036
                                            i32.add
                                            local.get 1
                                            i32.load8_u
                                            local.get 41
                                            i32.load8_u offset=1
                                            i32.add
                                            local.get 44
                                            i32.const 8
                                            i32.add
                                            i32.const 0
                                            local.get 47
                                            i32.const 1868272
                                            i32.load
                                            call_indirect (type 12)
                                            local.tee 7
                                            i32.const 0
                                            i32.gt_s
                                            local.tee 1
                                            i32.store8
                                            local.get 41
                                            local.get 1
                                            i32.store8 offset=1
                                            local.get 7
                                            i32.const 2
                                            i32.ge_s
                                            if  ;; label = @21
                                              local.get 47
                                              local.get 8
                                              i32.const 1866960
                                              i32.load
                                              call_indirect (type 2)
                                              i32.const 1
                                              br 2 (;@19;)
                                            end
                                            local.get 8
                                            local.get 47
                                            i32.load16_s
                                            i32.const 3
                                            i32.add
                                            i32.const 3
                                            i32.shr_u
                                            local.tee 1
                                            i32.store16 offset=480
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=448
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=416
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=384
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=352
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=320
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=288
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=256
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=224
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=192
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=160
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=128
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=96
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=64
                                            local.get 8
                                            local.get 1
                                            i32.store16 offset=32
                                            local.get 8
                                            local.get 1
                                            i32.store16
                                            i32.const 1
                                            br 1 (;@19;)
                                          end
                                          local.get 17
                                          i32.const 2172
                                          i32.add
                                          local.set 35
                                          i32.const 0
                                        end
                                        local.set 27
                                        local.get 49
                                        i32.load8_u
                                        i32.const 15
                                        i32.and
                                        local.set 52
                                        local.get 41
                                        i32.load8_u
                                        local.set 53
                                        local.get 8
                                        local.set 7
                                        loop  ;; label = @19
                                          local.get 20
                                          local.get 35
                                          local.get 52
                                          i32.const 1
                                          i32.and
                                          local.get 53
                                          i32.const 1
                                          i32.and
                                          i32.add
                                          local.get 44
                                          local.get 27
                                          local.get 7
                                          local.tee 1
                                          i32.const 1868272
                                          i32.load
                                          call_indirect (type 12)
                                          local.set 32
                                          local.get 1
                                          i32.load16_u
                                          local.set 18
                                          local.get 20
                                          local.get 35
                                          local.get 27
                                          local.get 32
                                          i32.lt_s
                                          local.tee 9
                                          local.get 53
                                          i32.const 1
                                          i32.shr_u
                                          local.tee 7
                                          i32.const 1
                                          i32.and
                                          i32.add
                                          local.get 44
                                          local.get 27
                                          local.get 1
                                          i32.const 32
                                          i32.add
                                          i32.const 1868272
                                          i32.load
                                          call_indirect (type 12)
                                          local.set 21
                                          local.get 1
                                          i32.load16_u offset=32
                                          local.set 15
                                          local.get 20
                                          local.get 35
                                          local.get 21
                                          local.get 27
                                          i32.gt_s
                                          local.tee 13
                                          local.get 7
                                          i32.const 126
                                          i32.and
                                          i32.const -128
                                          i32.const 0
                                          local.get 9
                                          select
                                          i32.or
                                          i32.const 254
                                          i32.and
                                          i32.const 1
                                          i32.shr_u
                                          local.tee 9
                                          i32.const 1
                                          i32.and
                                          i32.add
                                          local.get 44
                                          local.get 27
                                          local.get 1
                                          i32.const -64
                                          i32.sub
                                          i32.const 1868272
                                          i32.load
                                          call_indirect (type 12)
                                          local.set 19
                                          local.get 1
                                          i32.load16_u offset=64
                                          local.set 7
                                          local.get 20
                                          local.get 35
                                          local.get 19
                                          local.get 27
                                          i32.gt_s
                                          local.tee 11
                                          i32.const -128
                                          i32.const 0
                                          local.get 13
                                          select
                                          local.get 9
                                          i32.or
                                          i32.const 254
                                          i32.and
                                          i32.const 1
                                          i32.shr_u
                                          local.tee 9
                                          i32.const 1
                                          i32.and
                                          i32.add
                                          local.get 44
                                          local.get 27
                                          local.get 1
                                          i32.const 96
                                          i32.add
                                          i32.const 1868272
                                          i32.load
                                          call_indirect (type 12)
                                          local.set 13
                                          i32.const 3
                                          i32.const 2
                                          local.get 15
                                          i32.const 0
                                          i32.ne
                                          local.get 21
                                          i32.const 2
                                          i32.ge_s
                                          select
                                          local.get 21
                                          i32.const 3
                                          i32.gt_s
                                          select
                                          i32.const 12
                                          i32.const 8
                                          i32.const 4
                                          i32.const 0
                                          local.get 18
                                          select
                                          local.get 32
                                          i32.const 2
                                          i32.ge_s
                                          select
                                          local.get 32
                                          i32.const 3
                                          i32.gt_s
                                          select
                                          i32.or
                                          i32.const 4
                                          i32.shl
                                          i32.const 12
                                          i32.const 8
                                          i32.const 4
                                          i32.const 0
                                          local.get 7
                                          select
                                          local.get 19
                                          i32.const 2
                                          i32.ge_s
                                          select
                                          local.get 19
                                          i32.const 3
                                          i32.gt_s
                                          select
                                          i32.or
                                          i32.const 3
                                          i32.const 2
                                          local.get 1
                                          i32.load16_u offset=96
                                          i32.const 0
                                          i32.ne
                                          local.get 13
                                          i32.const 2
                                          i32.ge_s
                                          select
                                          local.get 13
                                          i32.const 3
                                          i32.gt_s
                                          select
                                          i32.or
                                          local.get 51
                                          i32.const 8
                                          i32.shl
                                          i32.or
                                          local.set 51
                                          i32.const -128
                                          i32.const 0
                                          local.get 13
                                          local.get 27
                                          i32.gt_s
                                          select
                                          local.tee 7
                                          i32.const 128
                                          i32.and
                                          i32.const 4
                                          i32.shr_u
                                          i32.const -128
                                          i32.const 0
                                          local.get 11
                                          select
                                          local.get 9
                                          i32.or
                                          i32.const 224
                                          i32.and
                                          i32.const 5
                                          i32.shr_u
                                          i32.or
                                          local.set 53
                                          local.get 7
                                          local.get 52
                                          i32.const 254
                                          i32.and
                                          i32.const 1
                                          i32.shr_u
                                          i32.or
                                          local.set 52
                                          local.get 1
                                          i32.const 128
                                          i32.add
                                          local.set 7
                                          local.get 26
                                          i32.const 1
                                          i32.add
                                          local.tee 26
                                          i32.const 4
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                        local.get 20
                                        local.get 17
                                        i32.const 2104
                                        i32.add
                                        local.tee 45
                                        local.get 49
                                        i32.load8_u
                                        local.tee 11
                                        i32.const 4
                                        i32.shr_u
                                        i32.const 1
                                        i32.and
                                        local.get 41
                                        i32.load8_u
                                        local.tee 9
                                        i32.const 4
                                        i32.shr_u
                                        i32.const 1
                                        i32.and
                                        i32.add
                                        local.get 44
                                        i32.const 16
                                        i32.add
                                        local.tee 46
                                        i32.const 0
                                        local.get 7
                                        i32.const 1868272
                                        i32.load
                                        call_indirect (type 12)
                                        local.set 55
                                        local.get 1
                                        i32.load16_u offset=128
                                        local.set 32
                                        local.get 20
                                        local.get 45
                                        local.get 55
                                        i32.const 0
                                        i32.gt_s
                                        local.tee 7
                                        local.get 9
                                        i32.const 5
                                        i32.shr_u
                                        i32.const 1
                                        i32.and
                                        i32.add
                                        local.get 46
                                        i32.const 0
                                        local.get 1
                                        i32.const 160
                                        i32.add
                                        i32.const 1868272
                                        i32.load
                                        call_indirect (type 12)
                                        local.set 23
                                        local.get 1
                                        i32.load16_u offset=160
                                        local.set 21
                                        local.get 20
                                        local.get 45
                                        local.get 11
                                        i32.const 5
                                        i32.shr_u
                                        i32.const 1
                                        i32.and
                                        local.get 7
                                        i32.add
                                        local.get 46
                                        i32.const 0
                                        local.get 1
                                        i32.const 192
                                        i32.add
                                        i32.const 1868272
                                        i32.load
                                        call_indirect (type 12)
                                        local.set 26
                                        local.get 1
                                        i32.load16_u offset=192
                                        local.set 19
                                        local.get 20
                                        local.get 45
                                        local.get 26
                                        i32.const 0
                                        i32.gt_s
                                        local.tee 18
                                        local.get 23
                                        i32.const 0
                                        i32.gt_s
                                        local.tee 15
                                        i32.add
                                        local.get 46
                                        i32.const 0
                                        local.get 1
                                        i32.const 224
                                        i32.add
                                        i32.const 1868272
                                        i32.load
                                        call_indirect (type 12)
                                        local.set 35
                                        local.get 1
                                        i32.load16_u offset=224
                                        local.set 13
                                        local.get 20
                                        local.get 45
                                        local.get 49
                                        i32.load8_u
                                        local.tee 11
                                        i32.const 6
                                        i32.shr_u
                                        i32.const 1
                                        i32.and
                                        local.get 41
                                        i32.load8_u
                                        local.tee 9
                                        i32.const 6
                                        i32.shr_u
                                        i32.const 1
                                        i32.and
                                        i32.add
                                        local.get 46
                                        i32.const 0
                                        local.get 1
                                        i32.const 256
                                        i32.add
                                        i32.const 1868272
                                        i32.load
                                        call_indirect (type 12)
                                        local.set 39
                                        local.get 1
                                        v128.load16_splat offset=256
                                        local.set 62
                                        local.get 20
                                        local.get 45
                                        local.get 39
                                        i32.const 0
                                        i32.gt_s
                                        local.tee 7
                                        local.get 9
                                        i32.const 7
                                        i32.shr_u
                                        i32.add
                                        local.get 46
                                        i32.const 0
                                        local.get 1
                                        i32.const 288
                                        i32.add
                                        i32.const 1868272
                                        i32.load
                                        call_indirect (type 12)
                                        local.set 42
                                        local.get 1
                                        v128.load16_splat offset=288
                                        local.set 63
                                        local.get 20
                                        local.get 45
                                        local.get 11
                                        i32.const 7
                                        i32.shr_u
                                        local.get 7
                                        i32.add
                                        local.get 46
                                        i32.const 0
                                        local.get 1
                                        i32.const 320
                                        i32.add
                                        i32.const 1868272
                                        i32.load
                                        call_indirect (type 12)
                                        local.set 27
                                        local.get 1
                                        v128.load16_splat offset=320
                                        local.set 64
                                        local.get 20
                                        local.get 45
                                        local.get 27
                                        i32.const 0
                                        i32.gt_s
                                        local.tee 7
                                        local.get 42
                                        i32.const 0
                                        i32.gt_s
                                        local.tee 9
                                        i32.add
                                        local.get 46
                                        i32.const 0
                                        local.get 1
                                        i32.const 352
                                        i32.add
                                        i32.const 1868272
                                        i32.load
                                        call_indirect (type 12)
                                        local.set 11
                                        local.get 1
                                        v128.load16_splat offset=352
                                        local.set 61
                                        local.get 41
                                        local.get 7
                                        i32.const 2
                                        i32.const 0
                                        local.get 11
                                        i32.const 0
                                        i32.gt_s
                                        local.tee 7
                                        select
                                        i32.or
                                        i32.const 6
                                        i32.shl
                                        i32.const 2
                                        i32.const 0
                                        local.get 35
                                        i32.const 0
                                        i32.gt_s
                                        local.tee 1
                                        select
                                        local.get 18
                                        i32.or
                                        i32.const 4
                                        i32.shl
                                        i32.or
                                        local.get 53
                                        i32.or
                                        i32.store8
                                        local.get 49
                                        local.get 52
                                        i32.const 240
                                        i32.and
                                        i32.const 4
                                        i32.shr_u
                                        i32.const 16
                                        i32.const 0
                                        local.get 15
                                        select
                                        i32.or
                                        i32.const 32
                                        i32.const 0
                                        local.get 1
                                        select
                                        i32.or
                                        i32.const 64
                                        i32.const 0
                                        local.get 9
                                        select
                                        i32.or
                                        i32.const -128
                                        i32.const 0
                                        local.get 7
                                        select
                                        i32.or
                                        i32.store8
                                        local.get 8
                                        local.get 51
                                        i32.store offset=788
                                        local.get 8
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        local.get 61
                                        local.get 13
                                        i16x8.replace_lane 1
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i16x8.ne
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
                                        v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                                        v128.and
                                        v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                                        local.get 11
                                        i32x4.splat
                                        local.get 35
                                        i32x4.replace_lane 1
                                        local.tee 61
                                        v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                                        i32x4.lt_s
                                        v128.bitselect
                                        local.get 61
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        i32x4.gt_s
                                        v128.bitselect
                                        v128.const i32x4 0x0000000c 0x0000000c 0x0000000c 0x0000000c
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                                        local.get 64
                                        local.get 19
                                        i16x8.replace_lane 1
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i16x8.eq
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                                        local.get 27
                                        i32x4.splat
                                        local.get 26
                                        i32x4.replace_lane 1
                                        local.tee 61
                                        v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                                        i32x4.lt_s
                                        v128.bitselect
                                        local.get 61
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        i32x4.gt_s
                                        v128.bitselect
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        local.get 63
                                        local.get 21
                                        i16x8.replace_lane 1
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i16x8.ne
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
                                        v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                                        v128.and
                                        v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                                        local.get 42
                                        i32x4.splat
                                        local.get 23
                                        i32x4.replace_lane 1
                                        local.tee 61
                                        v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                                        i32x4.lt_s
                                        v128.bitselect
                                        local.get 61
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        i32x4.gt_s
                                        v128.bitselect
                                        v128.const i32x4 0x0000000c 0x0000000c 0x0000000c 0x0000000c
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                                        local.get 62
                                        local.get 32
                                        i16x8.replace_lane 1
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i16x8.eq
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                                        local.get 39
                                        i32x4.splat
                                        local.get 55
                                        i32x4.replace_lane 1
                                        local.tee 61
                                        v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                                        i32x4.lt_s
                                        v128.bitselect
                                        local.get 61
                                        v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
                                        i32x4.gt_s
                                        v128.bitselect
                                        v128.or
                                        i32.const 4
                                        i32x4.shl
                                        v128.or
                                        v128.or
                                        local.tee 61
                                        i32x4.extract_lane 0
                                        i32.const 8
                                        i32.shl
                                        local.get 61
                                        i32x4.extract_lane 1
                                        i32.or
                                        local.tee 1
                                        i32.store offset=792
                                        local.get 8
                                        local.get 1
                                        i32.const 43690
                                        i32.and
                                        if (result i32)  ;; label = @19
                                          i32.const 0
                                        else
                                          local.get 44
                                          i32.load offset=28
                                        end
                                        i32.store8 offset=796
                                        local.get 1
                                        local.get 51
                                        i32.or
                                        i32.const 0
                                        i32.ne
                                        local.set 7
                                        br 1 (;@17;)
                                      end
                                      local.get 41
                                      i32.const 0
                                      i32.store8
                                      local.get 49
                                      i32.const 0
                                      i32.store8
                                      local.get 8
                                      i32.load8_u offset=768
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 41
                                        i32.const 0
                                        i32.store8 offset=1
                                        local.get 9
                                        i32.const 1
                                        i32.sub
                                        i32.const 0
                                        i32.store8
                                      end
                                      local.get 8
                                      i64.const 0
                                      i64.store offset=788 align=4
                                      local.get 8
                                      i32.const 0
                                      i32.store8 offset=796
                                    end
                                    local.get 17
                                    i32.load offset=2312
                                    i32.const 0
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 17
                                      i32.load offset=2264
                                      local.get 17
                                      i32.load offset=2300
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.tee 9
                                      local.get 17
                                      local.get 8
                                      i32.load8_u offset=798
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.get 8
                                      i32.load8_u offset=768
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      i32.load offset=2316
                                      local.tee 1
                                      i32.store align=1
                                      local.get 9
                                      local.get 7
                                      local.get 1
                                      i32.const 16
                                      i32.shr_u
                                      i32.or
                                      i32.store8 offset=2
                                    end
                                    local.get 20
                                    i32.load offset=24
                                    local.get 47
                                    i32.const 32
                                    i32.add
                                    global.set 0
                                    local.get 17
                                    i32.load offset=316
                                    local.set 8
                                    if  ;; label = @17
                                      block  ;; label = @18
                                        local.get 8
                                        br_if 0 (;@18;)
                                        local.get 10
                                        i32.load offset=184
                                        local.get 10
                                        i32.load offset=180
                                        i32.sub
                                        i32.const 4097
                                        i32.lt_u
                                        br_if 0 (;@18;)
                                        i32.const 3
                                        local.set 7
                                        local.get 10
                                        i32.load
                                        i32.const 3
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 10
                                          i32.load offset=64
                                          local.get 29
                                          call $fn_893
                                          drop
                                        end
                                        local.get 10
                                        i32.const 7
                                        i32.store
                                        br 7 (;@11;)
                                      end
                                      block  ;; label = @18
                                        local.get 17
                                        i32.load offset=152
                                        i32.const 0
                                        i32.le_s
                                        br_if 0 (;@18;)
                                        local.get 17
                                        i32.const 128
                                        i32.add
                                        i32.const 1827956
                                        i32.load
                                        call_indirect (type 1)
                                        br_if 0 (;@18;)
                                        i32.const 3
                                        local.set 7
                                        local.get 10
                                        i32.load
                                        i32.const 3
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 10
                                          i32.load offset=64
                                          local.get 29
                                          call $fn_893
                                          drop
                                        end
                                        local.get 10
                                        i32.const 7
                                        i32.store
                                        br 7 (;@11;)
                                      end
                                      local.get 17
                                      i32.load offset=2260
                                      i32.const 2
                                      i32.sub
                                      local.get 30
                                      i32.store16 align=1
                                      local.get 17
                                      i32.load offset=2260
                                      local.get 17
                                      i32.load offset=2300
                                      i32.const 1
                                      i32.shl
                                      i32.add
                                      local.get 50
                                      i32.store16 align=1
                                      local.get 20
                                      local.get 25
                                      i32.load offset=32
                                      i32.store offset=24
                                      local.get 20
                                      local.get 25
                                      i64.load offset=24
                                      i64.store offset=16 align=4
                                      local.get 20
                                      local.get 25
                                      v128.load offset=8 align=8
                                      v128.store align=4
                                      i32.const 5
                                      local.set 7
                                      br 6 (;@11;)
                                    end
                                    local.get 8
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 10
                                      local.get 20
                                      i32.load offset=12
                                      local.get 10
                                      i32.load offset=192
                                      i32.sub
                                      i32.store offset=180
                                    end
                                    local.get 17
                                    local.get 17
                                    i32.load offset=2300
                                    i32.const 1
                                    i32.add
                                    local.tee 9
                                    i32.store offset=2300
                                    local.get 9
                                    local.get 17
                                    i32.load offset=292
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 17
                                i32.load offset=2260
                                i32.const 2
                                i32.sub
                                i32.const 0
                                i32.store16 align=1
                                local.get 17
                                i32.const 0
                                i32.store offset=2300
                                local.get 17
                                i32.const 0
                                i32.store offset=2252
                                block (result i32)  ;; label = @15
                                  i32.const 0
                                  local.set 7
                                  block  ;; label = @16
                                    local.get 17
                                    i32.load offset=2312
                                    i32.const 0
                                    i32.le_s
                                    br_if 0 (;@16;)
                                    local.get 17
                                    i32.load offset=2304
                                    local.tee 1
                                    local.get 17
                                    i32.load offset=304
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                    local.get 1
                                    local.get 17
                                    i32.load offset=312
                                    i32.le_s
                                    local.set 7
                                  end
                                  local.get 17
                                  i32.const 164
                                  i32.add
                                  local.set 1
                                  local.get 17
                                  i32.load offset=152
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 17
                                    local.get 7
                                    i32.store offset=172
                                    local.get 17
                                    local.get 17
                                    i32.load offset=2304
                                    i32.store offset=168
                                    local.get 17
                                    local.get 1
                                    call $fn_3043
                                    local.get 17
                                    local.get 29
                                    call $fn_4474
                                    br 1 (;@15;)
                                  end
                                  local.get 17
                                  i32.const 128
                                  i32.add
                                  local.tee 8
                                  i32.const 1827956
                                  i32.load
                                  call_indirect (type 1)
                                  i32.const 1
                                  i32.and
                                  if (result i32)  ;; label = @16
                                    local.get 17
                                    i32.const 184
                                    i32.add
                                    local.get 29
                                    i32.const 108
                                    memory.copy
                                    local.get 17
                                    local.get 7
                                    i32.store offset=172
                                    local.get 17
                                    local.get 17
                                    i32.load offset=156
                                    i32.store offset=164
                                    local.get 17
                                    local.get 17
                                    i32.load offset=2304
                                    i32.store offset=168
                                    block  ;; label = @17
                                      local.get 17
                                      i32.load offset=152
                                      i32.const 2
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 17
                                        i32.load offset=2308
                                        local.set 1
                                        local.get 17
                                        local.get 17
                                        i32.load offset=180
                                        i32.store offset=2308
                                        local.get 17
                                        local.get 1
                                        i32.store offset=180
                                        br 1 (;@17;)
                                      end
                                      local.get 17
                                      local.get 1
                                      call $fn_3043
                                    end
                                    local.get 7
                                    if  ;; label = @17
                                      local.get 17
                                      i32.load offset=2264
                                      local.set 1
                                      local.get 17
                                      local.get 17
                                      i32.load offset=176
                                      i32.store offset=2264
                                      local.get 17
                                      local.get 1
                                      i32.store offset=176
                                    end
                                    local.get 8
                                    i32.const 1827960
                                    i32.load
                                    call_indirect (type 0)
                                    local.get 17
                                    local.get 17
                                    i32.load offset=156
                                    i32.const 1
                                    i32.add
                                    local.tee 1
                                    i32.const 0
                                    local.get 1
                                    local.get 17
                                    i32.load offset=160
                                    i32.ne
                                    select
                                    i32.store offset=156
                                    i32.const 1
                                  else
                                    i32.const 0
                                  end
                                end
                                i32.eqz
                                if  ;; label = @15
                                  local.get 10
                                  i32.load
                                  i32.const 3
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 10
                                    i32.load offset=64
                                    local.get 29
                                    call $fn_893
                                    drop
                                  end
                                  local.get 10
                                  i32.const 7
                                  i32.store
                                  i32.const 6
                                  local.set 7
                                  br 4 (;@11;)
                                end
                                local.get 17
                                local.get 17
                                i32.load offset=2304
                                i32.const 1
                                i32.add
                                local.tee 9
                                i32.store offset=2304
                                local.get 9
                                local.get 17
                                i32.load offset=296
                                i32.lt_s
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 17
                            local.get 29
                            call $fn_893
                            i32.eqz
                            if  ;; label = @13
                              local.get 10
                              i32.const 7
                              i32.store
                              i32.const 6
                              local.set 7
                              br 2 (;@11;)
                            end
                            local.get 17
                            i32.const 0
                            i32.store offset=4
                            local.get 10
                            i32.const 6
                            i32.store
                            local.get 10
                            i32.load offset=4
                            local.set 8
                            block  ;; label = @13
                              local.get 10
                              i32.load offset=24
                              local.tee 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              i32.load offset=48
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 8
                              call $fn_4472
                              local.tee 7
                              br_if 2 (;@11;)
                            end
                            i32.const 0
                            local.set 7
                            local.get 10
                            i32.load offset=288
                            local.tee 1
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 8
                            local.get 1
                            call $fn_4469
                            local.set 7
                            local.get 10
                            i32.const 204
                            i32.add
                            call $fn_2339
                            local.get 7
                            br_if 1 (;@11;)
                            local.get 8
                            local.get 10
                            i32.load offset=288
                            i32.const 84
                            memory.copy
                            i32.const 0
                            local.set 7
                            local.get 10
                            i32.const 0
                            i32.store offset=288
                            br 1 (;@11;)
                          end
                          local.get 17
                          local.get 29
                          call $fn_893
                          drop
                          local.get 10
                          i32.const 7
                          i32.store
                          i32.const 3
                          local.set 7
                        end
                        local.get 10
                        i32.load
                      else
                        local.get 9
                      end
                      i32.const 4
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 10
                      i32.load offset=64
                      local.set 15
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 10
                            i32.load offset=184
                            local.get 10
                            i32.load offset=180
                            i32.sub
                            local.tee 11
                            local.get 10
                            i32.load offset=292
                            i32.const 3
                            i32.shr_u
                            i32.ge_u
                            if  ;; label = @13
                              local.get 10
                              i32.load offset=4
                              local.set 9
                              block (result i32)  ;; label = @14
                                local.get 10
                                i32.const 68
                                i32.add
                                local.set 13
                                i32.const 0
                                local.set 8
                                block  ;; label = @15
                                  local.get 15
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 13
                                  i32.eqz
                                  if  ;; label = @16
                                    block  ;; label = @17
                                      local.get 15
                                      i32.load
                                      br_table 0 (;@17;) 2 (;@15;) 2 (;@15;) 2 (;@15;) 2 (;@15;) 0 (;@17;) 2 (;@15;)
                                    end
                                    local.get 15
                                    i32.const 2
                                    i32.store
                                    i32.const 0
                                    br 2 (;@14;)
                                  end
                                  local.get 15
                                  i32.const 0
                                  i32.store
                                  local.get 15
                                  local.get 13
                                  i32.store offset=8
                                  local.get 15
                                  i32.const 24
                                  i32.add
                                  local.tee 7
                                  local.get 13
                                  i32.load offset=64
                                  local.get 13
                                  i32.load offset=60
                                  call $via_image_encode_to_bytes_3045
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 7
                                        i32.const 8
                                        call $via_image_encode_to_bytes_456
                                        i32.const 47
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 7
                                        i32.const 14
                                        call $via_image_encode_to_bytes_456
                                        local.set 8
                                        local.get 7
                                        i32.const 14
                                        call $via_image_encode_to_bytes_456
                                        local.set 1
                                        local.get 7
                                        i32.const 1
                                        call $via_image_encode_to_bytes_456
                                        drop
                                        local.get 7
                                        i32.const 3
                                        call $via_image_encode_to_bytes_456
                                        br_if 0 (;@18;)
                                        local.get 15
                                        i32.load offset=48
                                        i32.eqz
                                        br_if 1 (;@17;)
                                      end
                                      block  ;; label = @18
                                        local.get 15
                                        i32.load
                                        br_table 0 (;@18;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 2 (;@16;) 0 (;@18;) 2 (;@16;)
                                      end
                                      local.get 15
                                      i32.const 3
                                      i32.store
                                      br 1 (;@16;)
                                    end
                                    local.get 15
                                    i32.const 2
                                    i32.store offset=4
                                    local.get 13
                                    local.get 1
                                    i32.const 1
                                    i32.add
                                    local.tee 7
                                    i32.store offset=4
                                    local.get 13
                                    local.get 8
                                    i32.const 1
                                    i32.add
                                    local.tee 1
                                    i32.store
                                    i32.const 1
                                    local.set 8
                                    local.get 1
                                    local.get 7
                                    i32.const 1
                                    local.get 15
                                    i32.const 0
                                    call $fn_1920
                                    br_if 1 (;@15;)
                                  end
                                  local.get 15
                                  call $fn_2338
                                  i32.const 0
                                  local.set 8
                                end
                                local.get 8
                              end
                              br_if 3 (;@10;)
                              local.get 15
                              i32.load
                              local.tee 1
                              i32.const 3
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 11
                              local.get 10
                              i32.load offset=292
                              i32.ge_u
                              br_if 2 (;@11;)
                            end
                            i32.const 5
                            local.set 7
                            local.get 15
                            i32.const 5
                            i32.store
                            br 3 (;@9;)
                          end
                          i32.const 5
                          local.set 7
                          local.get 1
                          i32.const -3
                          i32.and
                          i32.const 5
                          i32.eq
                          br_if 2 (;@9;)
                        end
                        local.get 10
                        i32.load
                        i32.const 3
                        i32.eq
                        if  ;; label = @11
                          local.get 10
                          i32.load offset=64
                          local.get 13
                          call $fn_893
                          drop
                        end
                        local.get 10
                        i32.const 7
                        i32.store
                        local.get 1
                        local.set 7
                        br 3 (;@7;)
                      end
                      local.get 15
                      local.get 10
                      i32.load offset=68
                      local.get 10
                      i32.load offset=72
                      local.get 10
                      i32.load offset=24
                      local.get 9
                      call $fn_4471
                      local.tee 7
                      i32.store
                      local.get 7
                      if  ;; label = @10
                        local.get 10
                        i32.load
                        i32.const 3
                        i32.eq
                        if  ;; label = @11
                          local.get 10
                          i32.load offset=64
                          local.get 13
                          call $fn_893
                          drop
                        end
                        local.get 10
                        i32.const 7
                        i32.store
                        br 3 (;@7;)
                      end
                      local.get 10
                      i32.const 5
                      i32.store
                      br 1 (;@8;)
                    end
                    local.get 10
                    i32.load
                    i32.const 5
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 10
                  i32.load offset=64
                  local.tee 19
                  local.get 10
                  i32.load offset=292
                  local.get 10
                  i32.load offset=184
                  local.get 10
                  i32.load offset=180
                  i32.sub
                  i32.gt_u
                  i32.store offset=56
                  block (result i32)  ;; label = @8
                    local.get 19
                    if  ;; label = @9
                      local.get 19
                      i32.load offset=8
                      local.tee 18
                      i32.load offset=40
                      local.set 13
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 19
                          i32.load offset=4
                          if  ;; label = @12
                            local.get 19
                            local.get 13
                            i32.load
                            i32.store offset=12
                            local.get 13
                            i32.load offset=20
                            local.get 18
                            i32.const 3
                            call $fn_4467
                            i32.eqz
                            if  ;; label = @13
                              i32.const 2
                              local.set 9
                              local.get 19
                              i32.load
                              br_table 2 (;@11;) 3 (;@10;) 3 (;@10;) 3 (;@10;) 3 (;@10;) 2 (;@11;) 3 (;@10;)
                            end
                            local.get 19
                            local.get 19
                            i64.load32_s offset=104
                            local.get 19
                            i64.load32_s offset=100
                            i64.mul
                            local.tee 58
                            local.get 18
                            i32.load
                            local.tee 1
                            i64.extend_i32_s
                            i64.const 4
                            i64.shl
                            local.get 1
                            i32.const 65535
                            i32.and
                            local.tee 1
                            i64.extend_i32_u
                            i64.add
                            i64.add
                            i32.const 4
                            call $via_image_encode_to_bytes_282
                            local.tee 7
                            i32.store offset=16
                            local.get 7
                            i32.eqz
                            if  ;; label = @13
                              local.get 19
                              i32.const 0
                              i32.store offset=20
                              i32.const 1
                              local.set 9
                              local.get 19
                              i32.load
                              br_table 2 (;@11;) 3 (;@10;) 3 (;@10;) 3 (;@10;) 3 (;@10;) 2 (;@11;) 3 (;@10;)
                            end
                            local.get 19
                            local.get 7
                            local.get 58
                            i32.wrap_i64
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.store offset=20
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 18
                                i32.load offset=92
                                if  ;; label = @15
                                  local.get 18
                                  i32.load offset=100
                                  local.set 11
                                  local.get 18
                                  i32.load offset=16
                                  local.set 8
                                  local.get 18
                                  i32.load offset=12
                                  local.set 1
                                  i32.const 1
                                  local.set 9
                                  local.get 18
                                  i32.load offset=96
                                  local.tee 7
                                  i64.extend_i32_s
                                  local.tee 59
                                  i64.const 5
                                  i64.shl
                                  local.tee 58
                                  local.get 59
                                  i64.const 2
                                  i64.shl
                                  i64.add
                                  i64.const 84
                                  i64.add
                                  i32.const 1
                                  call $via_image_encode_to_bytes_282
                                  local.tee 15
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 19
                                    i32.load
                                    br_table 5 (;@11;) 6 (;@10;) 6 (;@10;) 6 (;@10;) 6 (;@10;) 5 (;@11;) 6 (;@10;)
                                  end
                                  local.get 19
                                  local.get 15
                                  i32.store offset=284
                                  local.get 19
                                  local.get 15
                                  i32.store offset=280
                                  local.get 15
                                  local.get 1
                                  local.get 8
                                  local.get 15
                                  i32.const 84
                                  i32.add
                                  local.tee 1
                                  local.get 58
                                  i32.wrap_i64
                                  i32.add
                                  local.get 7
                                  local.get 11
                                  i32.const 0
                                  i32.const 4
                                  local.get 1
                                  call $fn_1183
                                  i32.eqz
                                  br_if 5 (;@10;)
                                  local.get 18
                                  i32.load offset=92
                                  br_if 1 (;@14;)
                                end
                                local.get 19
                                i32.load offset=12
                                i32.load
                                local.tee 9
                                i32.const 11
                                i32.sub
                                i32.const -4
                                i32.lt_u
                                br_if 1 (;@13;)
                              end
                              call $via_image_encode_to_bytes_1009
                              local.get 19
                              i32.load offset=12
                              i32.load
                              local.set 9
                            end
                            block  ;; label = @13
                              local.get 9
                              i32.const 11
                              i32.lt_u
                              br_if 0 (;@13;)
                              call $via_image_encode_to_bytes_4523
                              local.get 19
                              i32.load offset=12
                              i32.load offset=28
                              i32.eqz
                              br_if 0 (;@13;)
                              call $via_image_encode_to_bytes_1009
                            end
                            block  ;; label = @13
                              local.get 19
                              i32.load offset=56
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 19
                              i32.load offset=120
                              i32.const 0
                              i32.le_s
                              br_if 0 (;@13;)
                              local.get 19
                              i32.load offset=136
                              br_if 0 (;@13;)
                              local.get 19
                              i32.const 136
                              i32.add
                              local.get 19
                              i32.load offset=132
                              call $fn_1449
                              br_if 0 (;@13;)
                              i32.const 1
                              local.set 9
                              local.get 19
                              i32.load
                              br_table 2 (;@11;) 3 (;@10;) 3 (;@10;) 3 (;@10;) 3 (;@10;) 2 (;@11;) 3 (;@10;)
                            end
                            local.get 19
                            i32.const 0
                            i32.store offset=4
                          end
                          local.get 19
                          local.get 19
                          i32.load offset=16
                          local.get 19
                          i32.load offset=100
                          local.get 19
                          i32.load offset=104
                          local.get 18
                          i32.load offset=88
                          i32.const 5345
                          call $fn_3040
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 13
                          local.get 19
                          i32.load offset=116
                          i32.store offset=16
                          i32.const 1
                          br 3 (;@8;)
                        end
                        local.get 19
                        local.get 9
                        i32.store
                      end
                      local.get 19
                      call $fn_2338
                    end
                    i32.const 0
                  end
                  local.get 19
                  i32.load
                  local.set 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 5
                    local.set 7
                    local.get 1
                    i32.const -3
                    i32.and
                    i32.const 5
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 10
                    i32.load
                    i32.const 3
                    i32.eq
                    if  ;; label = @9
                      local.get 10
                      i32.load offset=64
                      local.get 10
                      i32.const 68
                      i32.add
                      call $fn_893
                      drop
                    end
                    local.get 10
                    i32.const 7
                    i32.store
                    local.get 1
                    local.set 7
                    br 1 (;@7;)
                  end
                  i32.const 5
                  local.set 7
                  local.get 1
                  i32.const 5
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 10
                  i32.const 6
                  i32.store
                  local.get 10
                  i32.load offset=4
                  local.set 8
                  block  ;; label = @8
                    local.get 10
                    i32.load offset=24
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=48
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    call $fn_4472
                    local.tee 7
                    br_if 1 (;@7;)
                  end
                  local.get 10
                  i32.load offset=288
                  local.tee 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 1
                  call $fn_4469
                  local.set 7
                  local.get 10
                  i32.const 204
                  i32.add
                  call $fn_2339
                  local.get 7
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 10
                  i32.load offset=288
                  i32.const 84
                  memory.copy
                  i32.const 0
                  local.set 7
                  local.get 10
                  i32.const 0
                  i32.store offset=288
                end
                local.get 25
                i32.const 48
                i32.add
                global.set 0
                local.get 7
                local.set 1
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  br_table 0 (;@7;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 1 (;@6;) 3 (;@4;)
                end
                local.get 14
                local.get 4
                i32.store offset=380
                i32.const 0
                br 1 (;@5;)
              end
              local.get 14
              i32.const 380
              i32.add
              local.set 7
              i32.const 0
              local.set 4
              block  ;; label = @6
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.load offset=64
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.load
                i32.const 3
                i32.lt_u
                br_if 0 (;@6;)
                local.get 10
                i32.load offset=288
                br_if 0 (;@6;)
                local.get 10
                i32.load offset=4
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load
                i32.const 10
                i32.gt_u
                br_if 0 (;@6;)
                local.get 7
                if  ;; label = @7
                  local.get 7
                  local.get 10
                  i32.load offset=20
                  i32.store
                end
                local.get 1
                i32.load offset=16
                local.set 4
              end
              local.get 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 14
              i32.load offset=380
              local.tee 1
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 5
              local.get 1
              local.get 33
              i32.add
              i32.store
              i32.const 1
            end
            local.set 40
            local.get 43
            i32.load offset=4
            local.tee 1
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 2
            local.get 22
            local.get 1
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i32.load
            i32.mul
            i32.add
            local.get 3
            local.get 33
            i32.mul
            i32.add
            local.set 4
            local.get 43
            i32.load offset=4
            local.set 5
            local.get 14
            i32.load offset=580
            local.set 8
            block  ;; label = @5
              local.get 0
              i32.load offset=200
              if  ;; label = @6
                local.get 14
                i32.load offset=576
                local.set 22
                local.get 14
                i32.const 348
                i32.add
                local.tee 2
                i32.const 0
                i32.store offset=8
                local.get 2
                i64.const 0
                i64.store align=4
                local.get 2
                i64.const 0
                i64.store offset=16 align=4
                local.get 2
                i32.const 0
                i32.store offset=12
                local.get 2
                i64.const 0
                i64.store offset=24 align=4
                local.get 48
                if  ;; label = @7
                  local.get 43
                  i32.load
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 14
                  local.get 1
                  i32.store
                  local.get 14
                  local.get 43
                  i64.load offset=4 align=4
                  i64.store offset=4 align=4
                  local.get 14
                  local.get 36
                  i64.extend_i32_u
                  i64.const 4294967296
                  i64.or
                  i64.store offset=12 align=4
                  local.get 2
                  local.get 14
                  call $fn_1204
                  local.get 14
                  call $fn_211
                  drop
                  local.get 2
                  i32.load offset=4
                  local.set 7
                  local.get 14
                  i32.const 0
                  i32.store8 offset=344
                  local.get 14
                  i32.const 0
                  i32.store8
                  local.get 43
                  i32.load offset=8
                  local.set 1
                  local.get 14
                  i32.load8_u offset=344
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 14
                    i32.const 328
                    i32.add
                    call $fn_280
                    drop
                    local.get 14
                    i32.load8_u offset=68
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 14
                      i32.load offset=60
                      call $free_if_nonzero_208
                    end
                    local.get 14
                    i32.const 0
                    i32.store8 offset=344
                  end
                  local.get 14
                  local.get 5
                  local.get 5
                  local.get 1
                  local.get 14
                  i32.load offset=500
                  i32.const 0
                  i32.ne
                  call $fn_4409
                  local.set 9
                  local.get 14
                  i32.const 1
                  i32.store8 offset=344
                  local.get 14
                  i32.load offset=380
                  i32.const 0
                  i32.le_s
                  br_if 2 (;@5;)
                  local.get 9
                  i32.const 16
                  i32.add
                  local.set 1
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    local.get 0
                    local.get 7
                    local.get 22
                    local.get 36
                    call $fn_1086
                    local.get 9
                    i32.const 0
                    i32.store offset=12
                    local.get 9
                    local.get 7
                    i32.store offset=8
                    local.get 9
                    i32.const 0
                    i32.store offset=4
                    local.get 9
                    local.get 4
                    i32.store
                    local.get 1
                    local.get 36
                    i32.const 1
                    call $via_image_encode_to_bytes_1054
                    local.get 8
                    local.get 22
                    i32.add
                    local.set 22
                    local.get 3
                    local.get 4
                    i32.add
                    local.set 4
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 14
                    i32.load offset=380
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 1
                local.get 14
                i32.const 0
                i32.store8 offset=344
                local.get 14
                i32.const 0
                i32.store8
                local.get 14
                i32.load offset=380
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 0
                  local.get 4
                  local.get 22
                  local.get 36
                  call $fn_1086
                  local.get 8
                  local.get 22
                  i32.add
                  local.set 22
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 4
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 14
                  i32.load offset=380
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 48
              i32.eqz
              br_if 1 (;@4;)
              local.get 14
              local.get 5
              local.get 38
              i32.load offset=16
              local.get 43
              i32.load offset=8
              local.get 14
              i32.load offset=500
              i32.const 0
              i32.ne
              call $fn_4409
              local.set 2
              local.get 14
              i32.load offset=380
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 2
                i32.const 16
                i32.add
                local.set 0
                local.get 14
                i32.load offset=576
                local.set 22
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.store offset=12
                  local.get 2
                  local.get 22
                  i32.store offset=8
                  local.get 2
                  i32.const 0
                  i32.store offset=4
                  local.get 2
                  local.get 4
                  i32.store
                  local.get 0
                  local.get 36
                  i32.const 1
                  call $via_image_encode_to_bytes_1054
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 4
                  local.get 8
                  local.get 22
                  i32.add
                  local.set 22
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 14
                  i32.load offset=380
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              i32.const 328
              i32.add
              call $fn_280
              drop
              local.get 2
              i32.load8_u offset=68
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                i32.load offset=60
                call $free_if_nonzero_208
              end
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 14
              i32.load8_u offset=344
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 14
              i32.const 328
              i32.add
              call $fn_280
              drop
              local.get 14
              i32.load8_u offset=68
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              i32.load offset=60
              call $free_if_nonzero_208
            end
            local.get 2
            call $fn_246
          end
          local.get 10
          if  ;; label = @4
            block  ;; label = @5
              local.get 10
              i32.load offset=64
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              i32.load offset=60
              i32.eqz
              if  ;; label = @6
                local.get 10
                i32.load
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 10
                  i32.const 68
                  i32.add
                  call $fn_893
                  drop
                  local.get 10
                  i32.load offset=64
                  local.set 0
                end
                local.get 0
                if  ;; label = @7
                  local.get 0
                  i32.const 128
                  i32.add
                  i32.const 1827968
                  i32.load
                  call_indirect (type 0)
                  local.get 0
                  i32.load offset=2364
                  call $free
                  local.get 0
                  i64.const 0
                  i64.store offset=2364 align=4
                  local.get 0
                  i32.load offset=2348
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=20
                    call $fn_2337
                    local.get 1
                    i32.const 0
                    i32.store offset=20
                    local.get 1
                    call $free
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=2348
                  local.get 0
                  i32.load offset=2292
                  call $free
                  local.get 0
                  i64.const 0
                  i64.store offset=12 align=4
                  local.get 0
                  i64.const 0
                  i64.store offset=2292 align=4
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=20 align=4
                  local.get 0
                  i32.const 0
                  i32.store offset=36
                  local.get 0
                  i32.const 0
                  i32.store offset=4
                  local.get 0
                  call $free
                end
                br 1 (;@5;)
              end
              local.get 0
              call $fn_2337
            end
            local.get 10
            i32.load offset=176
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 10
              i32.load offset=192
              call $free
              local.get 10
              i32.load offset=200
              call $free
            end
            local.get 10
            i32.const 204
            i32.add
            call $fn_2339
            local.get 10
            call $free
          end
        end
        local.get 38
        call $fn_246
        local.get 28
        call $fn_211
        drop
      end
      call $fn_2339
    end
    local.get 14
    i32.const 720
    i32.add
    global.set 0
    local.get 40)
  ;; Function 7288
  ;; Public source: SkWebpCodec::onGetFrameInfo(int, SkCodec::FrameInfo*) const | src/codec/SkWebpCodec.cpp | match: exact
  ;; Initial table slot: 5842
  (func $fn_7288 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=1208
    local.get 0
    i32.load offset=1204
    local.tee 3
    i32.sub
    i32.const 48
    i32.div_s
    local.set 4
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 0
      i32.ne
      local.set 0
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 0
      local.get 3
      local.get 1
      i32.const 48
      i32.mul
      i32.add
      local.get 2
      i32.const 1
      call $fn_4381
    end
    local.get 0)
  ;; Function 7289
  ;; Public source: portable::matrix_4x5(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 383
  (func $fn_7289 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    local.get 6
    local.get 1
    v128.load32_splat offset=8
    f32x4.mul
    local.get 1
    v128.load32_splat offset=16
    local.get 7
    local.get 1
    v128.load32_splat offset=12
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=20
    f32x4.mul
    local.get 5
    local.get 1
    v128.load32_splat offset=24
    f32x4.mul
    local.get 6
    local.get 1
    v128.load32_splat offset=28
    f32x4.mul
    local.get 1
    v128.load32_splat offset=36
    local.get 7
    local.get 1
    v128.load32_splat offset=32
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=40
    f32x4.mul
    local.get 5
    local.get 1
    v128.load32_splat offset=44
    f32x4.mul
    local.get 6
    local.get 1
    v128.load32_splat offset=48
    f32x4.mul
    local.get 1
    v128.load32_splat offset=56
    local.get 7
    local.get 1
    v128.load32_splat offset=52
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=60
    f32x4.mul
    local.get 5
    local.get 1
    v128.load32_splat offset=64
    f32x4.mul
    local.get 6
    local.get 1
    v128.load32_splat offset=68
    f32x4.mul
    local.get 1
    v128.load32_splat offset=76
    local.get 7
    local.get 1
    v128.load32_splat offset=72
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7290
  ;; Public source: SkWebpCodec::FrameHolder::onGetFrame(int) const | src/codec/SkWebpCodec.cpp | match: exact
  ;; Initial table slot: 5849
  (func $fn_7290 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 0
    i32.ge_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      local.get 1
      i32.const 48
      i32.mul
      i32.add
      i32.const 0
      local.get 1
      local.get 0
      i32.load offset=16
      local.get 2
      i32.sub
      i32.const 48
      i32.div_s
      i32.lt_s
      select
    else
      i32.const 0
    end)
  ;; Function 7291
  ;; Initial table slot: 5841
  (func $fn_7291 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=1184
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=28
      else
        i32.const 0
      end
      i32.const 2
      i32.and
      i32.eqz
      if  ;; label = @2
        i32.const 1
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=1208
      local.get 0
      i32.load offset=1204
      i32.sub
      i32.const 48
      i32.div_s
      local.set 7
      local.get 0
      i32.load8_u offset=1216
      br_if 0 (;@1;)
      local.get 0
      call $fn_4410
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 7
        br 1 (;@1;)
      end
      local.get 7
      local.get 0
      i32.load offset=1184
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=48
      else
        i32.const 0
      end
      local.tee 9
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 9
        local.get 0
        i32.const 1204
        i32.add
        local.tee 6
        i32.load offset=8
        local.get 6
        i32.load
        local.tee 1
        i32.sub
        i32.const 48
        i32.div_s
        i32.le_u
        br_if 0 (;@2;)
        local.get 9
        i32.const 89478486
        i32.lt_u
        if  ;; label = @3
          local.get 6
          i32.load offset=4
          local.set 4
          local.get 9
          i32.const 48
          i32.mul
          local.tee 3
          call $allocate_or_abort_207
          local.tee 2
          local.get 3
          i32.add
          local.set 10
          local.get 2
          local.get 4
          local.get 1
          i32.sub
          local.tee 3
          i32.add
          local.tee 11
          local.get 3
          i32.const -48
          i32.div_s
          i32.const 48
          i32.mul
          i32.add
          local.set 8
          local.get 1
          local.get 4
          i32.ne
          if  ;; label = @4
            local.get 1
            local.set 3
            local.get 8
            local.set 2
            loop  ;; label = @5
              local.get 2
              local.get 3
              v128.load offset=4 align=4
              v128.store offset=4 align=4
              local.get 2
              local.get 3
              i64.load offset=36 align=4
              i64.store offset=36 align=4
              local.get 2
              local.get 3
              v128.load offset=20 align=4
              v128.store offset=20 align=4
              local.get 2
              i32.const 1829372
              i32.store
              local.get 2
              local.get 3
              i32.load offset=44
              i32.store offset=44
              local.get 2
              i32.const 48
              i32.add
              local.set 2
              local.get 3
              i32.const 48
              i32.add
              local.tee 3
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 1
              local.get 1
              i32.load
              i32.load
              call_indirect (type 1)
              drop
              local.get 1
              i32.const 48
              i32.add
              local.tee 1
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            i32.load offset=8
            drop
            local.get 6
            i32.load
            local.set 1
          end
          local.get 6
          local.get 10
          i32.store offset=8
          local.get 6
          local.get 11
          i32.store offset=4
          local.get 6
          local.get 8
          i32.store
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          call $free
          br 1 (;@2;)
        end
        call $fn_225
        unreachable
      end
      block  ;; label = @2
        local.get 7
        local.get 9
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.const 1192
        i32.add
        local.set 12
        loop  ;; label = @3
          local.get 0
          i32.load offset=1184
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 5
          i32.const 8
          i32.add
          call $fn_3015
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=1216
            br 2 (;@2;)
          end
          local.get 5
          i32.load offset=52
          local.set 2
          local.get 5
          local.get 0
          i32.load offset=1208
          local.tee 1
          local.get 0
          i32.load offset=1204
          i32.sub
          i32.const 48
          i32.div_s
          local.tee 3
          i32.store offset=76
          local.get 5
          local.get 2
          i32.const 0
          i32.ne
          local.tee 2
          i32.store offset=72
          block  ;; label = @4
            local.get 0
            i32.load offset=1212
            local.get 1
            i32.gt_u
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=40
              local.get 1
              i64.const 1
              i64.store offset=32 align=4
              local.get 1
              i32.const -2
              i32.store offset=12
              local.get 1
              i32.const 0
              i32.store8 offset=8
              local.get 1
              local.get 3
              i32.store offset=4
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 1
              local.get 2
              i32.store offset=44
              local.get 1
              i32.const 1829372
              i32.store
              local.get 1
              i32.const 48
              i32.add
              local.set 1
              br 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load offset=4
                local.tee 10
                local.get 6
                i32.load
                local.tee 1
                i32.sub
                local.tee 3
                i32.const 48
                i32.div_s
                i32.const 1
                i32.add
                local.tee 2
                i32.const 89478486
                i32.lt_u
                if  ;; label = @7
                  i32.const 89478485
                  local.get 6
                  i32.load offset=8
                  local.get 1
                  i32.sub
                  i32.const 48
                  i32.div_s
                  local.tee 8
                  i32.const 1
                  i32.shl
                  local.tee 4
                  local.get 2
                  local.get 2
                  local.get 4
                  i32.lt_u
                  select
                  local.get 8
                  i32.const 44739242
                  i32.ge_u
                  select
                  local.tee 2
                  i32.const 89478486
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 48
                  i32.mul
                  local.tee 13
                  call $allocate_or_abort_207
                  local.set 11
                  local.get 5
                  i32.load offset=72
                  local.set 2
                  local.get 5
                  i32.load offset=76
                  local.set 8
                  local.get 3
                  local.get 11
                  i32.add
                  local.tee 4
                  i32.const 0
                  i32.store offset=40
                  local.get 4
                  i64.const 1
                  i64.store offset=32 align=4
                  local.get 4
                  i32.const -2
                  i32.store offset=12
                  local.get 4
                  i32.const 0
                  i32.store8 offset=8
                  local.get 4
                  local.get 8
                  i32.store offset=4
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 4
                  local.get 2
                  i32.store offset=44
                  local.get 4
                  i32.const 1829372
                  i32.store
                  local.get 4
                  local.get 3
                  i32.const -48
                  i32.div_s
                  i32.const 48
                  i32.mul
                  i32.add
                  local.set 8
                  local.get 1
                  local.get 10
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    local.set 2
                    local.get 8
                    local.set 3
                    loop  ;; label = @9
                      local.get 3
                      local.get 2
                      v128.load offset=4 align=4
                      v128.store offset=4 align=4
                      local.get 3
                      local.get 2
                      i64.load offset=36 align=4
                      i64.store offset=36 align=4
                      local.get 3
                      local.get 2
                      v128.load offset=20 align=4
                      v128.store offset=20 align=4
                      local.get 3
                      i32.const 1829372
                      i32.store
                      local.get 3
                      local.get 2
                      i32.load offset=44
                      i32.store offset=44
                      local.get 3
                      i32.const 48
                      i32.add
                      local.set 3
                      local.get 2
                      i32.const 48
                      i32.add
                      local.tee 2
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    loop  ;; label = @9
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load
                      call_indirect (type 1)
                      drop
                      local.get 1
                      i32.const 48
                      i32.add
                      local.tee 1
                      local.get 10
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 6
                    i32.load offset=8
                    drop
                    local.get 6
                    i32.load
                    local.set 1
                  end
                  local.get 6
                  local.get 11
                  local.get 13
                  i32.add
                  i32.store offset=8
                  local.get 6
                  local.get 4
                  i32.const 48
                  i32.add
                  local.tee 3
                  i32.store offset=4
                  local.get 6
                  local.get 8
                  i32.store
                  local.get 1
                  if  ;; label = @8
                    local.get 1
                    call $free
                  end
                  local.get 3
                  br 2 (;@5;)
                end
                call $fn_225
                unreachable
              end
              call $fn_237
              unreachable
            end
            local.set 1
            local.get 5
            i32.load offset=76
            local.set 3
          end
          local.get 0
          local.get 1
          i32.store offset=1208
          local.get 5
          i64.load32_s offset=24
          local.set 14
          local.get 5
          i64.load32_s offset=28
          local.set 15
          local.get 5
          i32.load offset=16
          local.set 2
          local.get 0
          i32.load offset=1204
          local.get 3
          i32.const 48
          i32.mul
          i32.add
          local.tee 1
          local.get 5
          i32.load offset=20
          local.tee 3
          i32.store offset=20
          local.get 1
          local.get 2
          i32.store offset=16
          local.get 1
          i64.const -2147483647
          i64.const 2147483647
          local.get 15
          local.get 3
          i64.extend_i32_s
          i64.add
          local.tee 15
          local.get 15
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 15
          local.get 15
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=28
          local.get 1
          i64.const -2147483647
          i64.const 2147483647
          local.get 14
          local.get 2
          i64.extend_i32_s
          i64.add
          local.tee 14
          local.get 14
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 14
          local.get 14
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=24
          local.get 1
          i32.const 2
          i32.const 1
          local.get 5
          i32.load offset=36
          i32.const 1
          i32.eq
          select
          i32.store offset=32
          local.get 1
          local.get 5
          i32.load offset=32
          i32.store offset=36
          local.get 5
          i32.load offset=56
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.store offset=40
          end
          local.get 12
          local.get 1
          call $fn_4380
          local.get 7
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=1208
      local.get 0
      i32.load offset=1204
      i32.sub
      i32.const 48
      i32.div_s
      local.set 7
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0
    local.get 7)
  ;; Function 7292
  ;; Public source: SkWebpCodec::onIsAnimated() | src/codec/SkWebpCodec.cpp | match: exact
  ;; Initial table slot: 5844
  (func $fn_7292 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1184
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=28
    else
      i32.const 0
    end
    i32.const -1
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 7293
  ;; Public source: SkWebpCodec::onGetRepetitionCount() | src/codec/SkWebpCodec.cpp | match: exact
  ;; Initial table slot: 5843
  (func $fn_7293 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=1184
    local.tee 2
    if (result i32)  ;; label = @1
      local.get 2
      i32.load offset=28
    else
      i32.const 0
    end
    i32.const 2
    i32.and
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=1184
      local.tee 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=40
      else
        i32.const 0
      end
      i32.const 1
      i32.sub
    else
      i32.const 0
    end)
  ;; Function 7294
  ;; Public source: SkWebpCodec::onGetValidSubset(SkIRect*) const | src/codec/SkWebpCodec.cpp | match: exact
  ;; Initial table slot: 5839
  (func $fn_7294 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 6
      i64.extend_i32_s
      local.get 1
      i32.load
      local.tee 4
      i64.extend_i32_s
      i64.sub
      local.tee 7
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 2
      i64.extend_i32_s
      local.get 1
      i32.load offset=4
      local.tee 5
      i64.extend_i32_s
      i64.sub
      local.tee 8
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 7
      local.get 8
      i64.or
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 0
      local.get 6
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i32.or
      local.get 2
      i32.or
      local.get 0
      i32.or
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 5
      i32.const -2
      i32.and
      i32.store offset=4
      local.get 1
      local.get 4
      i32.const -2
      i32.and
      i32.store
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 7295
  ;; Public source: IsValidExtendedFormat | third_party/externals/libwebp/src/demux/demux.c | match: exact
  ;; Initial table slot: 5831
  (func $fn_7295 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=20
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=36
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=40
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.ne
        local.get 0
        i32.load offset=52
        local.tee 1
        i32.const 0
        i32.ne
        i32.or
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=28
        local.tee 0
        i32.const -63
        i32.and
        br_if 1 (;@1;)
        local.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 0
        i32.const 2
        i32.and
        local.set 6
        local.get 2
        i32.const 2
        i32.eq
        local.set 8
        loop  ;; label = @3
          local.get 6
          i32.eqz
          local.get 1
          i32.load offset=32
          local.tee 9
          i32.const 1
          i32.gt_s
          i32.and
          local.set 10
          loop  ;; label = @4
            local.get 1
            i32.load offset=32
            local.get 9
            i32.ne
            br_if 1 (;@3;)
            local.get 10
            br_if 3 (;@1;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=36
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=52
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=44
                      br_if 1 (;@8;)
                      br 8 (;@1;)
                    end
                    local.get 1
                    i32.load offset=48
                    local.get 1
                    i32.load offset=40
                    i32.le_u
                    br_if 0 (;@8;)
                    br 7 (;@1;)
                  end
                  local.get 1
                  i32.load offset=8
                  local.tee 0
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                  local.get 1
                  i32.load offset=12
                  i32.const 0
                  i32.gt_s
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                local.get 8
                br_if 5 (;@1;)
                block  ;; label = @7
                  local.get 1
                  i32.load offset=52
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=44
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=48
                  local.get 1
                  i32.load offset=40
                  i32.le_u
                  br_if 0 (;@7;)
                  br 6 (;@1;)
                end
                local.get 1
                i32.load offset=56
                br_if 5 (;@1;)
                local.get 1
                i32.load offset=8
                local.tee 0
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
              end
              local.get 1
              i32.load offset=12
              local.tee 7
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.set 2
              local.get 6
              i32.eqz
              if  ;; label = @6
                local.get 2
                br_if 5 (;@1;)
                local.get 5
                local.get 7
                i32.ne
                br_if 5 (;@1;)
                local.get 0
                local.get 4
                i32.ne
                br_if 5 (;@1;)
                local.get 1
                i32.load offset=4
                i32.eqz
                br_if 1 (;@5;)
                br 5 (;@1;)
              end
              i32.const 0
              local.set 3
              local.get 2
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 1
              i32.load offset=4
              local.tee 11
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 0
              local.get 2
              i32.add
              local.get 4
              i32.gt_s
              br_if 3 (;@2;)
              local.get 7
              local.get 11
              i32.add
              local.get 5
              i32.gt_s
              br_if 3 (;@2;)
            end
            i32.const 1
            local.set 3
            local.get 1
            i32.load offset=56
            local.tee 1
            br_if 0 (;@4;)
          end
        end
      end
      local.get 3
      return
    end
    i32.const 0)
  ;; Function 7296
  ;; Public source: IsValidSimpleFormat | third_party/externals/libwebp/src/demux/demux.c | match: exact
  ;; Initial table slot: 5830
  (func $fn_7296 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      local.tee 0
      i32.eqz
      local.get 2
      i32.const 2
      i32.eq
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.const 0
      i32.gt_s
      local.set 1
    end
    local.get 1)
  ;; Function 7297
  ;; Public source: portable::matrix_3x4(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 382
  (func $fn_7297 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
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
    local.get 5
    local.get 1
    v128.load32_splat offset=12
    f32x4.mul
    local.get 1
    v128.load32_splat offset=36
    local.get 6
    local.get 1
    v128.load32_splat offset=24
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    local.get 5
    local.get 1
    v128.load32_splat offset=16
    f32x4.mul
    local.get 1
    v128.load32_splat offset=40
    local.get 6
    local.get 1
    v128.load32_splat offset=28
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=8
    f32x4.mul
    local.get 5
    local.get 1
    v128.load32_splat offset=20
    f32x4.mul
    local.get 1
    v128.load32_splat offset=44
    local.get 6
    local.get 1
    v128.load32_splat offset=32
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.add
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7298
  ;; Public source: ParseVP8X | third_party/externals/libwebp/src/demux/demux.c | match: exact
  ;; Initial table slot: 5829
  (func $fn_7298 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 8
    local.get 0
    i32.load
    local.tee 2
    i32.sub
    i32.const 8
    i32.lt_u
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.const 1
    i32.store offset=24
    local.get 0
    local.get 2
    i32.const 4
    i32.add
    local.tee 1
    i32.store
    local.get 0
    i32.load offset=16
    local.tee 3
    local.get 1
    i32.add
    i32.load align=1
    local.set 5
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.tee 1
    i32.store
    i32.const 2
    local.set 4
    block  ;; label = @1
      local.get 5
      i32.const 9
      i32.add
      i32.const 19
      i32.lt_u
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.and
      local.get 5
      i32.add
      local.tee 5
      local.get 0
      i32.load offset=8
      local.tee 10
      local.get 1
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      local.get 8
      local.get 1
      i32.sub
      i32.gt_u
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 1
      local.get 3
      i32.add
      i32.load8_u
      local.set 9
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.tee 6
      i32.store
      local.get 0
      local.get 9
      i32.store offset=28
      local.get 3
      local.get 6
      i32.add
      local.tee 9
      i32.load16_u align=1
      local.set 6
      local.get 9
      i32.load8_u offset=2
      local.set 9
      local.get 0
      local.get 2
      i32.const 15
      i32.add
      local.tee 7
      i32.store
      local.get 0
      local.get 6
      local.get 9
      i32.const 16
      i32.shl
      i32.or
      i32.const 1
      i32.add
      local.tee 9
      i32.store offset=32
      local.get 3
      local.get 7
      i32.add
      local.tee 3
      i32.load16_u align=1
      local.set 6
      local.get 3
      i32.load8_u offset=2
      local.set 3
      local.get 0
      local.get 2
      i32.const 18
      i32.add
      i32.store
      local.get 0
      local.get 6
      local.get 3
      i32.const 16
      i32.shl
      i32.or
      i32.const 1
      i32.add
      local.tee 2
      i32.store offset=36
      local.get 9
      i64.extend_i32_u
      local.get 2
      i64.extend_i32_u
      i64.mul
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store offset=20
      local.get 0
      local.get 1
      local.get 5
      i32.add
      local.tee 2
      i32.store
      local.get 10
      local.get 2
      i32.sub
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      local.get 8
      local.get 2
      i32.sub
      i32.const 8
      i32.lt_u
      if  ;; label = @2
        i32.const 1
        return
      end
      block (result i32)  ;; label = @2
        i32.const 0
        local.set 8
        local.get 0
        local.tee 1
        i32.load offset=28
        i32.const 2
        i32.and
        local.set 9
        local.get 1
        i32.load
        local.set 3
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=16
            local.tee 10
            local.get 3
            i32.add
            i32.load align=1
            local.set 0
            local.get 1
            local.get 3
            i32.const 4
            i32.add
            local.tee 2
            i32.store
            local.get 2
            local.get 10
            i32.add
            i32.load align=1
            local.set 4
            local.get 1
            local.get 3
            i32.const 8
            i32.add
            local.tee 2
            i32.store
            local.get 4
            i32.const -10
            i32.gt_u
            br_if 1 (;@3;)
            local.get 4
            i32.const 1
            i32.and
            local.get 4
            i32.add
            local.tee 5
            local.get 1
            i32.load offset=8
            local.get 2
            i32.sub
            i32.gt_u
            br_if 1 (;@3;)
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block (result i32)  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 0
                                          i32.const 1213221952
                                          i32.le_s
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 1179211844
                                            i32.le_s
                                            if  ;; label = @21
                                              local.get 0
                                              i32.const 540561494
                                              i32.eq
                                              br_if 2 (;@19;)
                                              local.get 0
                                              i32.const 542133592
                                              i32.ne
                                              br_if 10 (;@11;)
                                              i32.const 2
                                              br 8 (;@13;)
                                            end
                                            local.get 0
                                            i32.const 1179211845
                                            i32.eq
                                            br_if 6 (;@14;)
                                            local.get 0
                                            i32.const 1179471425
                                            i32.ne
                                            br_if 9 (;@11;)
                                            local.get 8
                                            br_if 5 (;@15;)
                                            br 17 (;@3;)
                                          end
                                          local.get 0
                                          i32.const 1296649792
                                          i32.gt_s
                                          br_if 1 (;@18;)
                                          local.get 0
                                          i32.const 1213221953
                                          i32.eq
                                          br_if 0 (;@19;)
                                          local.get 0
                                          i32.const 1278758998
                                          i32.ne
                                          br_if 8 (;@11;)
                                        end
                                        local.get 8
                                        local.get 9
                                        i32.or
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        br 15 (;@3;)
                                      end
                                      local.get 0
                                      i32.const 1296649793
                                      i32.eq
                                      br_if 1 (;@16;)
                                      i32.const 5
                                      local.get 0
                                      i32.const 1346585417
                                      i32.eq
                                      br_if 4 (;@13;)
                                      drop
                                      local.get 0
                                      i32.const 1480085590
                                      i32.ne
                                      br_if 6 (;@11;)
                                      br 14 (;@3;)
                                    end
                                    local.get 1
                                    local.get 3
                                    i32.store
                                    i32.const 0
                                    local.set 8
                                    local.get 1
                                    call $fn_4414
                                    local.set 0
                                    br 11 (;@5;)
                                  end
                                  local.get 5
                                  i32.const 6
                                  i32.lt_u
                                  br_if 12 (;@3;)
                                  i32.const 1
                                  local.set 0
                                  local.get 1
                                  i32.load offset=4
                                  local.get 2
                                  i32.sub
                                  local.get 5
                                  i32.lt_u
                                  br_if 10 (;@5;)
                                  local.get 8
                                  br_if 3 (;@12;)
                                  local.get 1
                                  local.get 2
                                  local.get 10
                                  i32.add
                                  i32.load align=1
                                  i32.store offset=44
                                  local.get 1
                                  local.get 3
                                  i32.const 12
                                  i32.add
                                  local.tee 0
                                  i32.store
                                  local.get 0
                                  local.get 10
                                  i32.add
                                  i32.load16_u align=1
                                  local.set 0
                                  local.get 1
                                  local.get 2
                                  local.get 5
                                  i32.add
                                  i32.store
                                  local.get 1
                                  local.get 0
                                  i32.store offset=40
                                  i32.const 1
                                  local.set 8
                                  br 8 (;@7;)
                                end
                                local.get 5
                                i32.const 16
                                i32.lt_u
                                if  ;; label = @15
                                  i32.const 1
                                  local.set 8
                                  i32.const 2
                                  local.set 0
                                  br 10 (;@5;)
                                end
                                i32.const 1
                                local.set 8
                                local.get 1
                                i32.load offset=4
                                local.get 2
                                i32.sub
                                i32.const 16
                                i32.lt_u
                                if  ;; label = @15
                                  i32.const 1
                                  local.set 0
                                  br 10 (;@5;)
                                end
                                local.get 1
                                i32.load offset=28
                                i64.const 1
                                i32.const 60
                                call $via_image_encode_to_bytes_619
                                local.tee 3
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 2
                                  local.set 0
                                  br 10 (;@5;)
                                end
                                local.get 1
                                i32.load offset=16
                                local.tee 2
                                local.get 1
                                i32.load
                                local.tee 0
                                i32.add
                                local.tee 4
                                i32.load8_u offset=2
                                local.set 6
                                local.get 4
                                i32.load8_u offset=1
                                local.set 7
                                local.get 4
                                i32.load8_u
                                local.set 4
                                local.get 1
                                local.get 0
                                i32.const 3
                                i32.add
                                local.tee 11
                                i32.store
                                local.get 3
                                local.get 7
                                i32.const 9
                                i32.shl
                                local.get 4
                                i32.const 1
                                i32.shl
                                i32.or
                                local.get 6
                                i32.const 17
                                i32.shl
                                i32.or
                                i32.store
                                local.get 2
                                local.get 11
                                i32.add
                                local.tee 4
                                i32.load8_u offset=2
                                local.set 6
                                local.get 4
                                i32.load8_u offset=1
                                local.set 7
                                local.get 4
                                i32.load8_u
                                local.set 4
                                local.get 1
                                local.get 0
                                i32.const 6
                                i32.add
                                local.tee 11
                                i32.store
                                local.get 3
                                local.get 7
                                i32.const 9
                                i32.shl
                                local.get 4
                                i32.const 1
                                i32.shl
                                i32.or
                                local.get 6
                                i32.const 17
                                i32.shl
                                i32.or
                                i32.store offset=4
                                local.get 2
                                local.get 11
                                i32.add
                                local.tee 4
                                i32.load16_u align=1
                                local.set 6
                                local.get 4
                                i32.load8_u offset=2
                                local.set 4
                                local.get 1
                                local.get 0
                                i32.const 9
                                i32.add
                                local.tee 7
                                i32.store
                                local.get 3
                                local.get 6
                                local.get 4
                                i32.const 16
                                i32.shl
                                i32.or
                                i32.const 1
                                i32.add
                                local.tee 4
                                i32.store offset=8
                                local.get 2
                                local.get 7
                                i32.add
                                local.tee 6
                                i32.load16_u align=1
                                local.set 7
                                local.get 6
                                i32.load8_u offset=2
                                local.set 6
                                local.get 1
                                local.get 0
                                i32.const 12
                                i32.add
                                local.tee 11
                                i32.store
                                local.get 3
                                local.get 7
                                local.get 6
                                i32.const 16
                                i32.shl
                                i32.or
                                i32.const 1
                                i32.add
                                local.tee 6
                                i32.store offset=12
                                local.get 2
                                local.get 11
                                i32.add
                                local.tee 7
                                i32.load16_u align=1
                                local.set 11
                                local.get 7
                                i32.load8_u offset=2
                                local.set 7
                                local.get 1
                                local.get 0
                                i32.const 15
                                i32.add
                                local.tee 12
                                i32.store
                                local.get 3
                                local.get 11
                                local.get 7
                                i32.const 16
                                i32.shl
                                i32.or
                                i32.store offset=20
                                local.get 2
                                local.get 12
                                i32.add
                                i32.load8_u
                                local.set 2
                                local.get 1
                                local.get 0
                                i32.const 16
                                i32.add
                                local.tee 7
                                i32.store
                                local.get 3
                                local.get 2
                                i32.const 1
                                i32.and
                                i32.store offset=24
                                local.get 3
                                local.get 2
                                i32.const 1
                                i32.shr_u
                                i32.const 1
                                i32.and
                                i32.store offset=28
                                local.get 4
                                i64.extend_i32_u
                                local.get 6
                                i64.extend_i32_u
                                i64.mul
                                i64.const 32
                                i64.shr_u
                                i64.const 0
                                i64.ne
                                if  ;; label = @15
                                  local.get 3
                                  call $free
                                  i32.const 2
                                  local.set 0
                                  br 10 (;@5;)
                                end
                                i32.const 2
                                local.set 0
                                local.get 1
                                i32.load offset=48
                                i32.const 1
                                i32.add
                                local.get 5
                                i32.const 16
                                i32.sub
                                local.tee 5
                                local.get 1
                                local.get 3
                                call $fn_4412
                                local.tee 2
                                i32.const 2
                                i32.eq
                                br_if 8 (;@6;)
                                i32.const 2
                                local.get 2
                                local.get 1
                                i32.load
                                local.get 7
                                i32.sub
                                local.get 5
                                i32.gt_u
                                select
                                local.tee 0
                                i32.const 2
                                i32.eq
                                br_if 8 (;@6;)
                                i32.const 2
                                i32.and
                                i32.eqz
                                br_if 8 (;@6;)
                                local.get 3
                                i32.load offset=32
                                i32.const 0
                                i32.le_s
                                if  ;; label = @15
                                  local.get 2
                                  local.set 0
                                  br 9 (;@6;)
                                end
                                local.get 1
                                i32.load offset=56
                                local.tee 5
                                i32.load
                                local.tee 4
                                if  ;; label = @15
                                  i32.const 2
                                  local.set 0
                                  local.get 4
                                  i32.load offset=36
                                  i32.eqz
                                  br_if 9 (;@6;)
                                end
                                local.get 5
                                local.get 3
                                i32.store
                                local.get 3
                                i32.const 0
                                i32.store offset=56
                                local.get 1
                                local.get 3
                                i32.const 56
                                i32.add
                                i32.store offset=56
                                local.get 1
                                local.get 1
                                i32.load offset=48
                                i32.const 1
                                i32.add
                                i32.store offset=48
                                local.get 2
                                local.set 0
                                br 9 (;@5;)
                              end
                              i32.const 3
                            end
                            local.set 0
                            local.get 5
                            local.get 1
                            i32.load offset=4
                            local.get 2
                            i32.sub
                            i32.le_u
                            br_if 2 (;@10;)
                            i32.const 1
                            local.set 0
                            br 7 (;@5;)
                          end
                          local.get 5
                          local.get 1
                          i32.load offset=4
                          local.get 2
                          i32.sub
                          i32.le_u
                          br_if 3 (;@8;)
                          br 6 (;@5;)
                        end
                        local.get 5
                        local.get 1
                        i32.load offset=4
                        local.get 2
                        i32.sub
                        i32.le_u
                        br_if 1 (;@9;)
                        i32.const 1
                        local.set 0
                        br 5 (;@5;)
                      end
                      local.get 1
                      i32.load offset=28
                      local.get 0
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    i64.const 1
                    i32.const 12
                    call $via_image_encode_to_bytes_619
                    local.tee 0
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 3
                    i32.store
                    local.get 0
                    local.get 4
                    i32.const 8
                    i32.add
                    i32.store offset=4
                    local.get 1
                    i32.load offset=64
                    local.get 0
                    i32.store
                    local.get 0
                    i32.const 0
                    i32.store offset=8
                    local.get 1
                    local.get 0
                    i32.const 8
                    i32.add
                    i32.store offset=64
                    local.get 1
                    i32.load
                    local.set 2
                  end
                  local.get 1
                  local.get 2
                  local.get 5
                  i32.add
                  i32.store
                end
                i32.const 0
                local.set 0
                br 1 (;@5;)
              end
              local.get 3
              call $free
            end
            local.get 1
            i32.load
            local.tee 3
            local.get 1
            i32.load offset=8
            i32.ne
            if  ;; label = @5
              i32.const 1
              local.get 0
              local.get 1
              i32.load offset=4
              local.get 3
              i32.sub
              i32.const 8
              i32.lt_u
              select
              local.tee 0
              i32.eqz
              br_if 1 (;@4;)
            end
          end
          local.get 0
          br 1 (;@2;)
        end
        i32.const 2
      end
      local.set 4
    end
    local.get 4)
  ;; Function 7299
  ;; Public source: SkJpegDecoder::Decode(std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, SkCodec::Result*, void*) | src/codec/SkJpegCodec.cpp | match: exact
  ;; Initial table slot: 5989
  (func $fn_7299 (type 5) (param i32 i32 i32) (result i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    select
    call $fn_3016
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

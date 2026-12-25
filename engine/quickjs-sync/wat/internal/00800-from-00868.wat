  ;; Function 868
  ;; Initial table slot: 69
  (func $fn_868 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    i32.const 1073741823
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      local.get 1
      local.get 2
      local.get 0
      i32.load offset=8
      call_indirect (type 1)
    else
      i32.const 0
    end)
  ;; Function 869
  ;; Initial table slot: 176
  (func $fn_869 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i64.load
      call $fn_40
      local.tee 5
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.get 1
      i32.const 0
      call $fn_467
      local.set 7
      local.get 0
      local.get 1
      call $fn_19
      local.get 7
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 5
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.const 8
      i32.add
      local.get 5
      i32.const 0
      call $fn_467
      local.set 8
      local.get 0
      local.get 5
      call $fn_19
      local.get 2
      i32.load offset=12
      local.set 9
      local.get 8
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.get 9
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 7
      local.get 8
      local.get 7
      local.get 8
      i32.lt_u
      local.tee 11
      select
      local.set 12
      i32.const 0
      local.set 3
      local.get 2
      i32.load offset=8
      local.set 10
      block  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 12
          i32.ne
          if  ;; label = @4
            local.get 3
            i32.const 2
            i32.shl
            local.set 6
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 6
            local.get 9
            i32.add
            i32.load
            local.get 6
            local.get 10
            i32.add
            i32.load
            i32.sub
            local.tee 6
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 7
        local.get 8
        i32.gt_u
        local.get 11
        i32.sub
        local.set 6
      end
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.const 16
      i32.add
      local.get 9
      local.get 3
      i32.load offset=4
      call_indirect (type 0)
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 10
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
      local.get 6
      i64.extend_i32_u
      local.set 4
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 870
  ;; Initial table slot: 175
  (func $fn_870 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      call $via_QTS_Dump_85
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 4
          local.get 1
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            drop
            i32.const 0
            local.get 3
            i64.load
            local.tee 7
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              local.get 0
              local.get 4
              i32.const 4
              i32.add
              local.get 7
              call $fn_225
              local.tee 2
              if  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load8_u
                  i32.const 78
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load8_u offset=1
                  i32.const 70
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const 3
                  i32.const 2
                  local.get 2
                  i32.load8_u offset=2
                  i32.const 75
                  i32.eq
                  local.tee 3
                  select
                  i32.add
                  i32.load8_u
                  local.tee 5
                  i32.const 67
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 1
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=4
                  local.get 2
                  i32.const 3
                  i32.add
                  local.get 2
                  i32.const 2
                  i32.add
                  local.get 3
                  select
                  local.get 2
                  i32.sub
                  i32.const 1
                  i32.add
                  i32.eq
                  br_if 2 (;@5;)
                end
                local.get 0
                local.get 2
                call $fn_81
                local.get 0
                i32.const 11967
                i32.const 0
                call $fn_50
              end
              local.get 0
              local.get 1
              call $fn_19
              br 2 (;@3;)
            end
            local.get 0
            local.get 2
            call $fn_81
            local.get 5
            i32.const 2
            i32.const 0
            local.get 3
            select
            i32.add
            i32.const 67
            i32.sub
          end
          call $fn_467
          local.set 3
          local.get 0
          local.get 1
          call $fn_19
          local.get 3
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
        end
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      local.get 4
      i32.load
      local.set 5
      i64.const 25769803776
      local.set 1
      block  ;; label = @2
        local.get 0
        local.get 4
        i32.const 8
        i32.add
        local.get 3
        call $fn_67
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        block  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 3
            i32.eq
            br_if 1 (;@3;)
            local.get 2
            i32.const 2
            i32.shl
            local.set 6
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 4
            i32.const 8
            i32.add
            local.get 5
            local.get 6
            i32.add
            i32.load
            call $via_QTS_Dump_171
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 4
          i32.load offset=8
          i32.load offset=16
          local.tee 2
          i32.const 16
          i32.add
          local.get 4
          i32.load offset=12
          local.get 2
          i32.load offset=4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 4
        i32.const 8
        i32.add
        call $fn_60
        local.set 1
      end
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.const 16
      i32.add
      local.get 5
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 1)
  ;; Function 871
  ;; Initial table slot: 177
  (func $fn_871 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    block (result i64)  ;; label = @1
      local.get 3
      i64.load
      local.tee 1
      i64.const 32
      i64.shr_u
      i64.const 4294967291
      i64.sub
      i64.const -3
      i64.le_u
      if  ;; label = @2
        local.get 0
        i32.const 13321
        i32.const 0
        call $fn_22
        i64.const 25769803776
        br 1 (;@1;)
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
      br_if 0 (;@1;)
      drop
      local.get 0
      local.get 2
      i32.const 56
      i32.add
      i32.const 0
      local.get 1
      i32.wrap_i64
      local.tee 5
      i32.load offset=4
      i32.const 31
      i32.shr_u
      call $fn_283
      drop
      local.get 5
      i32.const 16
      i32.add
      local.set 6
      loop  ;; label = @2
        local.get 4
        local.get 5
        i32.load offset=4
        local.tee 3
        i32.const 2147483647
        i32.and
        i32.ge_u
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 6
                    local.get 4
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 6
                  i32.add
                  i32.load8_u
                end
                local.tee 3
                i32.const 32
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  i32.const 9
                  i32.sub
                  i32.const 4
                  i32.gt_u
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 56
                  i32.add
                  local.tee 7
                  i32.const 92
                  call $fn_53
                  drop
                  local.get 7
                  local.get 3
                  i32.const 9053
                  i32.add
                  i32.load8_s
                  call $fn_53
                  drop
                  br 3 (;@4;)
                end
                local.get 3
                i32.const 127
                i32.le_u
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const 48
                    i32.sub
                    i32.const 10
                    i32.lt_u
                    local.get 3
                    i32.const 65
                    i32.sub
                    i32.const 26
                    i32.lt_u
                    i32.or
                    i32.eqz
                    local.get 3
                    i32.const 97
                    i32.sub
                    i32.const 25
                    i32.gt_u
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                    i32.const 24023
                    local.get 3
                    i32.const 17
                    call $fn_238
                    br_if 2 (;@6;)
                    local.get 3
                    i32.const 95
                    i32.eq
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 56
                    i32.add
                    i32.const 92
                    call $fn_53
                    drop
                  end
                  local.get 2
                  i32.const 56
                  i32.add
                  local.get 3
                  call $fn_53
                  drop
                  br 3 (;@4;)
                end
                local.get 3
                i32.const 255
                i32.gt_u
                br_if 1 (;@5;)
              end
              local.get 2
              local.get 3
              i32.store
              local.get 2
              i32.const 32
              i32.add
              local.tee 3
              i32.const 16
              i32.const 4349
              local.get 2
              call $fn_102
              drop
              local.get 2
              i32.const 56
              i32.add
              local.get 3
              call $via_QTS_Dump_124
              drop
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 3
              i32.const 63488
              i32.and
              i32.const 55296
              i32.ne
              if  ;; label = @6
                local.get 3
                call $fn_214
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              local.get 3
              i32.store offset=16
              local.get 2
              i32.const 32
              i32.add
              local.tee 3
              i32.const 16
              i32.const 4342
              local.get 2
              i32.const 16
              i32.add
              call $fn_102
              drop
              local.get 2
              i32.const 56
              i32.add
              local.get 3
              call $via_QTS_Dump_124
              drop
              br 1 (;@4;)
            end
            local.get 2
            i32.const 56
            i32.add
            local.get 3
            call $fn_132
            drop
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 1
      call $fn_19
      local.get 2
      i32.const 56
      i32.add
      call $fn_60
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 872
  ;; Initial table slot: 187
  (func $fn_872 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 15
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i64.const 25769803776
        local.set 1
        br 1 (;@1;)
      end
      i64.const 12884901888
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 3
          i64.load
          call $fn_40
          local.tee 11
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 12884901888
            local.set 5
            i64.const 12884901888
            local.set 1
            i64.const 12884901888
            local.set 8
            i64.const 12884901888
            local.set 12
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          local.get 0
          i64.load offset=88
          call $via_QTS_Eval_275
          local.tee 12
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 12884901888
            local.set 5
            i64.const 12884901888
            local.set 1
            i64.const 12884901888
            local.set 8
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 0
              local.get 1
              i32.const 113
              local.get 1
              i32.const 0
              call $fn_24
              call $fn_64
              local.tee 8
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              if  ;; label = @6
                i64.const 12884901888
                local.set 5
                br 1 (;@5;)
              end
              i32.const 1
              local.set 18
              local.get 8
              i32.wrap_i64
              local.tee 2
              i32.const 117
              i32.const 0
              call $fn_109
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.const 118
                i32.const 0
                call $fn_109
                i32.const -1
                i32.xor
                i32.const 31
                i32.shr_u
                local.set 18
              end
              block  ;; label = @6
                local.get 2
                i32.const 121
                i32.const 0
                call $fn_109
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
                local.get 0
                i32.const 24671
                local.get 8
                i32.const 4158
                call $fn_198
                local.tee 8
                i64.const 25769803776
                i64.ne
                br_if 0 (;@6;)
                i64.const 12884901888
                local.set 5
                i64.const 12884901888
                local.set 1
                i64.const 25769803776
                local.set 8
                br 3 (;@3;)
              end
              local.get 15
              local.get 8
              i64.store offset=40
              local.get 15
              local.get 1
              i64.store offset=32
              local.get 0
              local.get 12
              i32.const 2
              local.get 15
              i32.const 32
              i32.add
              call $fn_175
              local.tee 5
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 1 (;@4;)
            end
            i64.const 12884901888
            local.set 1
            br 1 (;@3;)
          end
          local.get 0
          call $fn_66
          local.tee 1
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 25769803776
            local.set 1
            br 1 (;@3;)
          end
          i32.const -1
          local.set 2
          block  ;; label = @4
            local.get 3
            i64.load offset=8
            local.tee 4
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.eq
            br_if 0 (;@4;)
            local.get 0
            local.get 15
            i32.const 28
            i32.add
            local.get 4
            call $fn_128
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 15
            i32.load offset=28
            local.tee 2
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          block (result i64)  ;; label = @4
            local.get 11
            i32.wrap_i64
            local.tee 17
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.tee 16
            if  ;; label = @5
              local.get 2
              i64.extend_i32_u
              local.set 13
              local.get 16
              i64.extend_i32_u
              local.set 14
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                i64.extend_i32_u
                local.set 4
                local.get 2
                local.set 3
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 3
                    local.get 16
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 0
                    local.get 5
                    i32.const 89
                    local.get 3
                    i64.extend_i32_u
                    local.tee 10
                    call $fn_59
                    i32.const 0
                    i32.lt_s
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 7
                    call $fn_19
                    block  ;; label = @9
                      local.get 0
                      local.get 5
                      local.get 11
                      call $fn_211
                      local.tee 7
                      i64.const -4294967296
                      i64.and
                      local.tee 6
                      i64.const 8589934592
                      i64.ne
                      if  ;; label = @10
                        local.get 6
                        i64.const 25769803776
                        i64.eq
                        br_if 7 (;@3;)
                        local.get 0
                        local.get 15
                        i32.const 16
                        i32.add
                        local.get 0
                        local.get 5
                        i32.const 89
                        local.get 5
                        i32.const 0
                        call $fn_24
                        call $fn_174
                        br_if 7 (;@3;)
                        local.get 15
                        local.get 15
                        i64.load offset=16
                        local.tee 6
                        local.get 14
                        local.get 6
                        local.get 14
                        i64.lt_s
                        select
                        local.tee 6
                        i64.store offset=16
                        local.get 4
                        local.get 6
                        i64.ne
                        br_if 1 (;@9;)
                      end
                      local.get 17
                      local.get 10
                      local.get 18
                      call $fn_309
                      i32.wrap_i64
                      local.set 3
                      br 1 (;@8;)
                    end
                  end
                  local.get 0
                  local.get 17
                  local.get 2
                  local.get 3
                  call $via_QTS_Dump_145
                  local.tee 4
                  i64.const 25769803776
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 0
                  local.get 1
                  local.get 9
                  local.get 4
                  call $fn_100
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 9
                  i64.const 1
                  i64.add
                  local.tee 4
                  local.get 13
                  i64.eq
                  br_if 5 (;@2;)
                  local.get 0
                  local.get 15
                  i32.const 8
                  i32.add
                  local.get 7
                  call $fn_56
                  br_if 4 (;@3;)
                  local.get 6
                  i32.wrap_i64
                  local.set 2
                  i64.const 1
                  local.set 6
                  local.get 9
                  i64.const 1
                  local.get 15
                  i64.load offset=8
                  local.tee 10
                  local.get 10
                  i64.const 1
                  i64.le_s
                  select
                  i64.add
                  local.set 9
                  loop  ;; label = @8
                    local.get 4
                    local.get 9
                    i64.eq
                    br_if 2 (;@6;)
                    local.get 0
                    local.get 7
                    local.get 6
                    call $via_QTS_Dump_114
                    local.tee 10
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    local.get 0
                    local.get 1
                    local.get 4
                    local.get 10
                    call $fn_100
                    i32.const 0
                    i32.lt_s
                    br_if 5 (;@3;)
                    local.get 6
                    i64.const 1
                    i64.add
                    local.set 6
                    local.get 4
                    i64.const 1
                    i64.add
                    local.tee 4
                    local.get 13
                    i64.ne
                    br_if 0 (;@8;)
                  end
                  br 5 (;@2;)
                end
              end
              local.get 0
              local.get 17
              local.get 2
              local.get 16
              local.get 2
              local.get 16
              i32.lt_u
              select
              local.get 16
              call $via_QTS_Dump_145
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            local.get 11
            call $fn_211
            local.tee 7
            i64.const -4294967296
            i64.and
            local.tee 4
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 4
            i64.const 8589934592
            i64.ne
            br_if 2 (;@2;)
            local.get 0
            local.get 17
            i32.const 0
            i32.const 0
            call $via_QTS_Dump_145
          end
          local.tee 4
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 9
          local.get 4
          call $fn_100
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        call $fn_19
        i64.const 25769803776
        local.set 1
      end
      local.get 0
      local.get 11
      call $fn_19
      local.get 0
      local.get 12
      call $fn_19
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 8
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
    end
    local.get 15
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 873
  ;; Initial table slot: 186
  (func $fn_873 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i64 i64 i64)
    local.get 1
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i64.const 25769803776
      return
    end
    i64.const 25769803776
    local.set 8
    i64.const 12884901888
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 3
          i64.load
          call $fn_40
          local.tee 7
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          if  ;; label = @4
            i64.const 12884901888
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.const 89
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 4
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i64.const 0
          call $fn_69
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 89
            i64.const 0
            call $fn_59
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 1
          local.get 7
          call $fn_211
          local.tee 5
          i64.const -4294967296
          i64.and
          local.tee 9
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i32.const 89
          local.get 1
          i32.const 0
          call $fn_24
          local.tee 6
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 0
            local.get 6
            local.get 4
            call $fn_69
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_19
              br 1 (;@4;)
            end
            local.get 0
            local.get 1
            i32.const 89
            local.get 4
            call $fn_59
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            i64.const 12884901888
            local.set 4
            br 2 (;@2;)
          end
          local.get 0
          local.get 7
          call $fn_19
          local.get 0
          local.get 6
          call $fn_19
          i64.const 4294967295
          local.set 8
          local.get 9
          i64.const 8589934592
          i64.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 5
          i32.const 91
          local.get 5
          i32.const 0
          call $fn_24
          local.get 0
          local.get 5
          call $fn_19
          return
        end
        i64.const 12884901888
        local.set 5
      end
      local.get 0
      local.get 5
      call $fn_19
      local.get 0
      local.get 7
      call $fn_19
      local.get 0
      local.get 6
      call $fn_19
      local.get 0
      local.get 4
      call $fn_19
    end
    local.get 8)

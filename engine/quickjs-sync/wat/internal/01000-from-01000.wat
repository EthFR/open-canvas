  ;; Function 1000
  ;; Initial table slot: 70
  (func $fn_1000 (type 22) (param i32 i32 i32) (result i64)
    (local i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.const 3
    i32.eq
    if  ;; label = @1
      local.get 2
      i64.load offset=16
      local.set 4
      local.get 2
      i64.load offset=8
      local.set 5
      block  ;; label = @2
        local.get 0
        local.get 3
        i32.const 16
        i32.add
        local.get 2
        i64.load
        call $fn_686
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i64.const 25769803776
          local.set 4
          br 1 (;@2;)
        end
        local.get 0
        local.get 4
        local.get 5
        i32.const 2
        local.get 3
        i32.const 16
        i32.add
        call $fn_28
        local.tee 4
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 1
          i64.load offset=136
          local.set 4
          local.get 1
          i64.const 17179869184
          i64.store offset=136
          local.get 3
          local.get 4
          i64.store offset=8
          local.get 0
          local.get 3
          i64.load offset=24
          i64.const 12884901888
          i32.const 1
          local.get 3
          i32.const 8
          i32.add
          call $fn_28
          local.set 4
          local.get 0
          local.get 3
          i64.load offset=8
          call $fn_19
        end
        local.get 0
        local.get 3
        i64.load offset=16
        call $fn_19
        local.get 0
        local.get 3
        i64.load offset=24
        call $fn_19
      end
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      local.get 4
      return
    end
    i32.const 21647
    i32.const 18527
    i32.const 52462
    i32.const 18713
    call $host_b
    unreachable)
  ;; Function 1001
  ;; Initial table slot: 169
  (func $fn_1001 (type 10) (param i32 i64)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.const 60
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i64.load offset=16
      call $fn_155
      local.get 2
      i32.load
      local.tee 3
      local.get 2
      i32.load offset=4
      local.tee 4
      i32.store offset=4
      local.get 4
      local.get 3
      i32.store
      local.get 2
      i64.const 0
      i64.store
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1002
  ;; Initial table slot: 439
  (func $fn_1002 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64)
    local.get 0
    local.get 1
    i32.const 60
    call $via_QTS_Eval_44
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i64.const 25769803776
      return
    end
    i64.const 12884901888
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i64.load offset=16
        local.tee 4
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        local.get 4
        i32.wrap_i64
        local.tee 0
        i32.load
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i64.const -38654705664
        i64.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store
      end
      local.get 4
      local.set 1
    end
    local.get 1)
  ;; Function 1003
  ;; Initial table slot: 171
  (func $fn_1003 (type 18) (param i32 i64 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 3
      i32.load16_u offset=6
      i32.const 61
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=32
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 16
      i32.add
      local.set 4
      local.get 3
      i32.const 12
      i32.add
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.get 4
        i32.load
        local.tee 4
        i32.ne
        if  ;; label = @3
          local.get 4
          i64.load offset=16
          local.tee 1
          i64.const -12884901888
          i64.ge_u
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.wrap_i64
            local.get 2
            call_indirect (type 0)
          end
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          br 1 (;@2;)
        end
      end
      local.get 3
      i64.load offset=24
      local.tee 1
      i64.const -12884901888
      i64.ge_u
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.wrap_i64
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 3
      i32.load offset=20
      local.get 2
      call_indirect (type 0)
    end)
  ;; Function 1004
  ;; Initial table slot: 170
  (func $fn_1004 (type 10) (param i32 i64)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      local.tee 2
      i32.load16_u offset=6
      i32.const 61
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.set 5
      local.get 3
      i32.const 12
      i32.add
      local.set 6
      local.get 3
      i32.load offset=16
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 6
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.get 0
          local.get 2
          i64.load offset=8
          call $fn_155
          local.get 0
          local.get 2
          i64.load offset=24
          call $fn_155
          local.get 0
          local.get 2
          i64.load offset=16
          call $fn_34
          local.get 5
          local.get 2
          local.get 0
          i32.load offset=4
          call_indirect (type 0)
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 3
      i64.load offset=24
      call $fn_34
      local.get 3
      i32.load offset=20
      call $fn_191
      local.get 3
      i32.load
      local.tee 2
      local.get 3
      i32.load offset=4
      local.tee 4
      i32.store offset=4
      local.get 4
      local.get 2
      i32.store
      local.get 3
      i64.const 0
      i64.store
      local.get 5
      local.get 3
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1005
  ;; Initial table slot: 441
  (func $fn_1005 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i32 i32 i32)
    i64.const 25769803776
    local.set 4
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 61
      call $via_QTS_Eval_44
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load
      local.tee 5
      call $fn_267
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 11846
        i32.const 0
        call $fn_22
        br 1 (;@1;)
      end
      local.get 2
      i32.const 12
      i32.add
      local.set 7
      local.get 2
      i32.load offset=16
      local.set 3
      i64.const 4294967296
      local.set 4
      loop  ;; label = @2
        local.get 3
        local.tee 2
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=4
        local.set 3
        local.get 2
        i64.load offset=24
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.ne
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          i32.load
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 5
        call $fn_69
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.get 2
        i64.load offset=8
        call $fn_155
        local.get 0
        i32.load offset=16
        local.get 2
        i64.load offset=24
        call $fn_155
        local.get 0
        local.get 2
        i64.load offset=16
        call $fn_19
        local.get 2
        i32.load
        local.tee 6
        local.get 2
        i32.load offset=4
        local.tee 8
        i32.store offset=4
        local.get 8
        local.get 6
        i32.store
        local.get 2
        i64.const 0
        i64.store
        local.get 0
        i32.load offset=16
        local.tee 6
        i32.const 16
        i32.add
        local.get 2
        local.get 6
        i32.load offset=4
        call_indirect (type 0)
        i64.const 4294967297
        local.set 4
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 4)
  ;; Function 1006
  ;; Initial table slot: 440
  (func $fn_1006 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i64 i64 i32)
    i64.const 25769803776
    local.set 6
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 61
      call $via_QTS_Eval_44
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.load
      local.set 5
      i64.const 12884901888
      local.set 1
      local.get 2
      i32.const 3
      i32.ge_s
      if  ;; label = @2
        local.get 3
        i64.load offset=16
        local.set 1
      end
      local.get 3
      i64.load offset=8
      local.set 4
      local.get 5
      call $fn_267
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 6440
        i32.const 0
        call $fn_22
        i64.const 25769803776
        return
      end
      local.get 0
      local.get 5
      local.get 4
      call $fn_69
      if  ;; label = @2
        local.get 0
        i32.const 6408
        i32.const 0
        call $fn_22
        i64.const 25769803776
        return
      end
      block  ;; label = @2
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 12884901888
        i64.eq
        br_if 0 (;@2;)
        local.get 1
        call $fn_267
        br_if 0 (;@2;)
        local.get 0
        i32.const 11846
        i32.const 0
        call $fn_22
        i64.const 25769803776
        return
      end
      local.get 0
      i32.const 32
      call $fn_39
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      call $fn_384
      i64.store offset=8
      local.get 4
      i64.const -38654705664
      i64.ge_u
      if  ;; label = @2
        local.get 4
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
      i64.store offset=16
      local.get 0
      local.get 1
      call $fn_384
      i64.store offset=24
      local.get 7
      i32.load offset=12
      local.tee 2
      local.get 0
      i32.store offset=4
      local.get 0
      local.get 7
      i32.const 12
      i32.add
      i32.store offset=4
      local.get 0
      local.get 2
      i32.store
      local.get 7
      local.get 0
      i32.store offset=12
      i64.const 12884901888
      local.set 6
    end
    local.get 6)
  ;; Function 1007
  ;; Initial table slot: 39
  (func $fn_1007 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 7
      i32.load offset=32
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=8
      local.tee 8
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 8
      i32.const 1
      i32.store offset=4
      local.get 7
      i32.load16_u offset=6
      i32.const 52
      i32.sub
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.le_s
          if  ;; label = @4
            i64.const 12884901888
            local.set 1
            br 1 (;@3;)
          end
          local.get 7
          local.get 4
          i64.load
          local.tee 1
          i64.const -4294967296
          i64.lt_u
          i32.or
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 1
              local.get 6
              i64.load
              call $fn_69
              if  ;; label = @6
                local.get 0
                i32.const 10687
                i32.const 0
                call $fn_22
                br 1 (;@5;)
              end
              local.get 0
              local.get 1
              i32.const 131
              local.get 1
              i32.const 0
              call $fn_24
              local.tee 2
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=16
            local.tee 3
            i64.load offset=136
            local.set 1
            local.get 3
            i64.const 17179869184
            i64.store offset=136
            local.get 0
            local.get 6
            i64.load
            local.get 1
            i32.const 1
            call $fn_649
            local.get 0
            local.get 1
            call $fn_19
            br 3 (;@1;)
          end
          local.get 0
          local.get 2
          call $fn_48
          br_if 1 (;@2;)
          local.get 0
          local.get 2
          call $fn_19
        end
        local.get 0
        local.get 6
        i64.load
        local.get 1
        local.get 7
        call $fn_649
        br 1 (;@1;)
      end
      local.get 6
      i64.load
      local.set 9
      local.get 5
      local.get 2
      i64.store offset=16
      local.get 5
      local.get 1
      i64.store offset=8
      local.get 5
      local.get 9
      i64.store
      local.get 0
      i32.const 70
      i32.const 3
      local.get 5
      call $fn_335
      local.get 0
      local.get 2
      call $fn_19
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    i64.const 12884901888)
  ;; Function 1008
  ;; Initial table slot: 37
  (func $fn_1008 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32)
    local.get 1
    i32.wrap_i64
    local.tee 6
    i32.load16_u offset=6
    i32.const 55
    i32.sub
    local.set 5
    local.get 6
    i32.load offset=32
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 4
            i64.load
            local.set 1
            local.get 6
            local.get 5
            i32.store offset=28
            local.get 5
            if  ;; label = @5
              local.get 1
              i64.const -38654705664
              i64.lt_u
              br_if 3 (;@2;)
              local.get 1
              i32.wrap_i64
              local.tee 3
              local.get 3
              i32.load
              i32.const 1
              i32.add
              i32.store
              br 3 (;@2;)
            end
            local.get 1
            i64.const -38654705664
            i64.lt_u
            br_if 1 (;@3;)
            local.get 1
            i32.wrap_i64
            local.tee 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
            br 1 (;@3;)
          end
          local.get 6
          local.get 5
          i32.store offset=28
          i64.const 12884901888
          local.set 1
          local.get 5
          br_if 1 (;@2;)
        end
        local.get 6
        i32.load offset=96
        i32.const 8
        i32.sub
        local.get 1
        i64.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_138
    end
    local.get 0
    local.get 6
    call $via_QTS_Eval_679
    i64.const 12884901888)
  ;; Function 1009
  ;; Initial table slot: 36
  (func $fn_1009 (type 23) (param i32 i64 i64 i32 i32 i32) (result i64)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.const 20
      call $fn_63
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.store offset=4
        local.get 5
        local.get 5
        i32.const 12
        i32.add
        local.tee 6
        i32.store offset=16
        local.get 5
        local.get 6
        i32.store offset=12
        local.get 5
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        call $via_QTS_Eval_505
        local.tee 3
        i32.store offset=8
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          call $via_QTS_Eval_321
          local.tee 2
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          call $fn_19
          local.get 0
          local.get 1
          i32.const 59
          call $fn_86
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 1
          i32.wrap_i64
          local.tee 0
          i32.store
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 2 (;@1;)
          local.get 0
          local.get 5
          i32.store offset=32
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=16
        local.get 5
        call $fn_648
      end
      i64.const 25769803776
      return
    end
    local.get 1)
  ;; Function 1010
  ;; Initial table slot: 35
  (func $fn_1010 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    i64.const 25769803776
    local.set 10
    block  ;; label = @1
      local.get 0
      local.get 3
      i64.load
      local.tee 12
      call $fn_485
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i64.const 0
      i64.store offset=8
      local.get 2
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.const 8
        i32.add
        local.get 3
        i64.load offset=8
        call $via_QTS_bjson_decode_172
        br_if 1 (;@1;)
      end
      local.get 4
      i32.load8_u offset=8
      if  ;; label = @2
        local.get 0
        call $fn_131
        br 1 (;@1;)
      end
      local.get 6
      i64.load offset=8
      local.tee 11
      local.get 4
      i32.load
      local.tee 5
      i64.extend_i32_s
      i64.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 6253
        i32.const 0
        call $fn_50
        br 1 (;@1;)
      end
      local.get 5
      local.get 11
      i32.wrap_i64
      local.tee 8
      i32.sub
      local.set 5
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 3
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          i64.load offset=16
          local.tee 9
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 6
          local.get 9
          call $via_QTS_bjson_decode_172
          br_if 2 (;@1;)
          local.get 6
          i64.load
          local.tee 9
          local.get 5
          i64.extend_i32_u
          i64.gt_u
          if  ;; label = @4
            local.get 0
            i32.const 13014
            i32.const 0
            call $fn_50
            br 3 (;@1;)
          end
          local.get 9
          i32.wrap_i64
          local.set 5
          i32.const 1
          local.set 3
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 0
        local.set 3
        local.get 4
        i32.load offset=4
        i32.const -1
        i32.xor
        i32.const 31
        i32.shr_u
      end
      local.set 2
      local.get 0
      local.get 1
      i32.const 33
      call $fn_86
      local.tee 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=8
        if  ;; label = @3
          local.get 0
          call $fn_131
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 4
          i32.load
          local.tee 7
          i64.extend_i32_s
          local.tee 9
          local.get 11
          i64.ge_u
          if  ;; label = @4
            local.get 3
            i32.eqz
            if  ;; label = @5
              local.get 7
              local.get 8
              i32.sub
              local.set 5
              br 2 (;@3;)
            end
            local.get 11
            local.get 5
            i64.extend_i32_u
            i64.add
            local.get 9
            i64.le_u
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 12981
          i32.const 0
          call $fn_50
          br 1 (;@2;)
        end
        local.get 0
        i32.const 28
        call $fn_39
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.wrap_i64
        local.tee 7
        i32.store offset=8
        local.get 12
        i32.wrap_i64
        local.set 0
        local.get 12
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 3
        local.get 2
        i32.store offset=24
        local.get 3
        local.get 5
        i32.store offset=20
        local.get 3
        local.get 8
        i32.store offset=16
        local.get 3
        local.get 0
        i32.store offset=12
        local.get 4
        i32.load offset=16
        local.tee 0
        local.get 3
        i32.store offset=4
        local.get 3
        local.get 4
        i32.const 16
        i32.add
        i32.store offset=4
        local.get 3
        local.get 0
        i32.store
        local.get 4
        local.get 3
        i32.store offset=16
        local.get 7
        local.get 3
        i32.store offset=32
        local.get 1
        local.set 10
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 10)
  ;; Function 1011
  ;; Initial table slot: 33
  (func $fn_1011 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    i32.const 18304
    i32.const 0
    call $fn_22
    i64.const 25769803776)

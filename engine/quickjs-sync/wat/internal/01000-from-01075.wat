  ;; Function 1075
  ;; Initial table slot: 117
  (func $fn_1075 (type 10) (param i32 i64)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 2
        i32.load
        local.tee 4
        local.get 3
        i32.store offset=4
        local.get 3
        local.get 4
        i32.store
        local.get 2
        i64.const 0
        i64.store align=4
      end
      local.get 0
      local.get 2
      i64.load32_u offset=12
      i64.const -4294967296
      i64.or
      call $fn_34
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1076
  ;; Initial table slot: 116
  (func $fn_1076 (type 10) (param i32 i64)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 16
      i32.add
      local.set 5
      local.get 3
      i32.load offset=20
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.get 2
          i64.const 0
          i64.store align=4
          local.get 2
          i32.load offset=8
          local.set 4
          local.set 2
          local.get 4
          i32.load16_u offset=6
          i32.const 33
          i32.eq
          br_if 1 (;@2;)
          local.get 4
          i64.const 0
          i64.store offset=36 align=4
          br 1 (;@2;)
        end
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=9
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=216
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=224
          local.get 3
          i32.load offset=12
          local.get 2
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 3
        i32.load offset=28
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.load offset=24
        local.get 3
        i32.load offset=12
        local.get 2
        call_indirect (type 6)
      end
      local.get 0
      i32.const 16
      i32.add
      local.get 3
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1077
  ;; Initial table slot: 115
  (func $fn_1077 (type 10) (param i32 i64)
    (local i32 i32)
    local.get 1
    i32.wrap_i64
    local.tee 2
    i32.load offset=36
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 3
      i64.extend_i32_u
      i64.const -30064771072
      i64.or
      call $fn_34
    end
    local.get 2
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      i64.extend_i32_u
      i64.const -30064771072
      i64.or
      call $fn_34
    end)
  ;; Function 1078
  ;; Initial table slot: 114
  (func $fn_1078 (type 18) (param i32 i64 i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    i64.load
    local.tee 1
    i64.const -12884901888
    i64.ge_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.wrap_i64
      local.get 2
      call_indirect (type 0)
    end)
  ;; Function 1079
  ;; Initial table slot: 113
  (func $fn_1079 (type 10) (param i32 i64)
    (local i32 i32 i32)
    local.get 0
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    i64.load
    call $fn_34
    local.get 2
    i32.load8_u offset=17
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.load offset=20
        local.set 4
        local.get 3
        local.get 2
        i32.load offset=12
        i32.ge_u
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          i32.load offset=4
          call $fn_123
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.const 16
      i32.add
      local.get 4
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 2
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 1080
  ;; Initial table slot: 112
  (func $fn_1080 (type 18) (param i32 i64 i32)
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
      i32.const 15
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=32
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 8
      i32.add
      local.set 5
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.load8_u offset=5
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 1
        i64.const -12884901888
        i64.ge_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.wrap_i64
          local.get 2
          call_indirect (type 0)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 0 (;@2;)
      end
      unreachable
    end)
  ;; Function 1081
  ;; Initial table slot: 111
  (func $fn_1081 (type 10) (param i32 i64)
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
      i32.const 15
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=32
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 8
      i32.add
      local.set 4
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 3
        i32.load8_u offset=5
        i32.ge_u
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i64.load
          call $fn_34
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 0
      i32.const 16
      i32.add
      local.get 3
      local.get 0
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 1082
  ;; Initial table slot: 110
  (func $fn_1082 (type 18) (param i32 i64 i32)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 4
    i64.load
    local.tee 1
    i64.const -12884901888
    i64.ge_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.wrap_i64
      local.get 2
      call_indirect (type 0)
    end
    local.get 4
    i64.load offset=8
    local.tee 1
    i64.const -12884901888
    i64.ge_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.wrap_i64
      local.get 2
      call_indirect (type 0)
    end
    local.get 4
    i32.const 24
    i32.add
    local.set 5
    loop  ;; label = @1
      local.get 4
      i32.load offset=16
      local.get 3
      i32.gt_s
      if  ;; label = @2
        local.get 5
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 1
        i64.const -12884901888
        i64.ge_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.wrap_i64
          local.get 2
          call_indirect (type 0)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end)
  ;; Function 1083
  ;; Initial table slot: 109
  (func $fn_1083 (type 10) (param i32 i64)
    (local i32 i32 i32)
    local.get 0
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 2
    i64.load
    call $fn_34
    local.get 0
    local.get 2
    i64.load offset=8
    call $fn_34
    local.get 2
    i32.const 24
    i32.add
    local.set 4
    loop  ;; label = @1
      local.get 3
      local.get 2
      i32.load offset=16
      i32.ge_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i64.load
        call $fn_34
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 2
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 1084
  ;; Initial table slot: 108
  (func $fn_1084 (type 18) (param i32 i64 i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.tee 3
    i32.load offset=32
    local.set 4
    local.get 3
    i32.load offset=36
    local.set 5
    local.get 3
    i32.load offset=40
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 3
      local.get 2
      call_indirect (type 0)
    end
    local.get 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.load offset=64
          i32.ge_s
          br_if 1 (;@2;)
          local.get 5
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 6
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 2
            call_indirect (type 0)
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      local.get 4
      local.get 2
      call_indirect (type 0)
    end)
  ;; Function 1085
  ;; Initial table slot: 107
  (func $fn_1085 (type 10) (param i32 i64)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.tee 2
    i32.load offset=40
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 3
      i64.extend_i32_u
      i64.const -4294967296
      i64.or
      call $fn_34
    end
    local.get 2
    i32.load offset=32
    local.tee 3
    if  ;; label = @1
      local.get 2
      i32.load offset=36
      local.tee 4
      if  ;; label = @2
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.load offset=64
          i32.ge_s
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 4
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            call $fn_141
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 0
        i32.const 16
        i32.add
        local.get 4
        local.get 0
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      local.get 3
      i64.extend_i32_u
      i64.const -8589934592
      i64.or
      call $fn_34
    end)
  ;; Function 1086
  ;; Initial table slot: 105
  (func $fn_1086 (type 10) (param i32 i64)
    local.get 1
    i32.wrap_i64
    i32.load offset=32
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_191
    end)
  ;; Function 1087
  ;; Initial table slot: 104
  (func $fn_1087 (type 18) (param i32 i64 i32)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.tee 4
    i32.load offset=36
    local.set 5
    loop  ;; label = @1
      local.get 3
      local.get 4
      i32.load offset=40
      i32.ge_u
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 2
        call_indirect (type 0)
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end)
  ;; Function 1088
  ;; Initial table slot: 103
  (func $fn_1088 (type 10) (param i32 i64)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.tee 4
    i32.load offset=36
    local.set 3
    loop  ;; label = @1
      local.get 2
      local.get 4
      i32.load offset=40
      i32.ge_u
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call $fn_141
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 3
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 1089
  ;; Initial table slot: 101
  (func $fn_1089 (type 10) (param i32 i64)
    local.get 0
    local.get 1
    i32.wrap_i64
    local.tee 0
    i64.load offset=32
    call $fn_34
    local.get 0
    i64.const 12884901888
    i64.store offset=32)
  ;; Function 1090
  ;; Initial table slot: 100
  (func $fn_1090 (type 18) (param i32 i64 i32)
    (local i32 i32)
    local.get 1
    i32.wrap_i64
    local.set 4
    loop  ;; label = @1
      local.get 4
      i32.load offset=40
      local.get 3
      i32.gt_u
      if  ;; label = @2
        local.get 4
        i32.load offset=36
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        i64.load
        local.tee 1
        i64.const -12884901888
        i64.ge_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.wrap_i64
          local.get 2
          call_indirect (type 0)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        br 1 (;@1;)
      end
    end)
  ;; Function 1091
  ;; Initial table slot: 99
  (func $fn_1091 (type 10) (param i32 i64)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.set 3
    loop  ;; label = @1
      local.get 3
      i32.load offset=36
      local.set 4
      local.get 2
      local.get 3
      i32.load offset=40
      i32.ge_u
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i64.load
        call $fn_34
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 4
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 1092
  ;; Initial table slot: 137
  (func $fn_1092 (type 35) (param i32 i64 i32 i64 i64 i64 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.wrap_i64
        local.tee 8
        i32.load8_u offset=5
        i32.const 8
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 7
        i32.const 12
        i32.add
        local.get 2
        call $fn_177
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=12
        local.get 8
        i32.load offset=40
        i32.ge_u
        br_if 0 (;@2;)
        i32.const -1
        local.get 0
        local.get 8
        call $fn_413
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      i32.const 65536
      i32.or
      call $fn_120
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1093
  ;; Initial table slot: 140
  (func $fn_1093 (type 35) (param i32 i64 i32 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 1
        i32.wrap_i64
        i64.load offset=32
        local.tee 11
        i64.const -4294967296
        i64.and
        i64.const -30064771072
        i64.ne
        br_if 0 (;@2;)
        local.get 2
        i32.const 2147483647
        i32.and
        local.tee 7
        local.get 11
        i32.wrap_i64
        local.tee 8
        i32.load offset=4
        local.tee 9
        i32.const 2147483647
        i32.and
        i32.ge_u
        br_if 0 (;@2;)
        block  ;; label = @3
          i32.const 4
          local.get 6
          call $fn_415
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 8192
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i64.const -4294967296
          i64.and
          i64.const -30064771072
          i64.ne
          br_if 0 (;@3;)
          local.get 3
          i32.wrap_i64
          local.tee 2
          i32.load offset=4
          local.tee 10
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.const 16
          i32.add
          local.set 8
          block (result i32)  ;; label = @4
            local.get 9
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 8
              local.get 7
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              br 1 (;@4;)
            end
            local.get 7
            local.get 8
            i32.add
            i32.load8_u
          end
          local.set 7
          block (result i32)  ;; label = @4
            local.get 10
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load16_u offset=16
              br 1 (;@4;)
            end
            local.get 2
            i32.load8_u offset=16
          end
          local.get 7
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 0
        local.get 6
        i32.const 15666
        call $fn_135
        return
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      i32.const 65536
      i32.or
      call $fn_120
      return
    end
    i32.const 1)
  ;; Function 1094
  ;; Initial table slot: 139
  (func $fn_1094 (type 20) (param i32 i64 i32) (result i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 1
        i32.wrap_i64
        i64.load offset=32
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const -30064771072
        i64.ne
        br_if 0 (;@2;)
        i32.const 0
        local.get 2
        i32.const 2147483647
        i32.and
        local.get 1
        i32.wrap_i64
        i32.load offset=4
        i32.const 2147483647
        i32.and
        i32.lt_u
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
    end)
  ;; Function 1095
  ;; Initial table slot: 138
  (func $fn_1095 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 2
      i32.wrap_i64
      i64.load offset=32
      local.tee 2
      i64.const -4294967296
      i64.and
      i64.const -30064771072
      i64.ne
      br_if 0 (;@1;)
      local.get 3
      i32.const 2147483647
      i32.and
      local.tee 3
      local.get 2
      i32.wrap_i64
      local.tee 4
      i32.load offset=4
      local.tee 6
      i32.const 2147483647
      i32.and
      i32.ge_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 5
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 16
      i32.add
      local.set 4
      block (result i32)  ;; label = @2
        local.get 6
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 4
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          br 1 (;@2;)
        end
        local.get 3
        local.get 4
        i32.add
        i32.load8_u
      end
      local.set 3
      local.get 1
      i32.const 4
      i32.store
      local.get 0
      local.get 3
      i32.const 65535
      i32.and
      call $fn_341
      local.set 2
      local.get 1
      i64.const 12884901888
      i64.store offset=24
      local.get 1
      i64.const 12884901888
      i64.store offset=16
      local.get 1
      local.get 2
      i64.store offset=8
    end
    local.get 5)
  ;; Function 1096
  ;; Initial table slot: 141
  (func $fn_1096 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.wrap_i64
    i32.load offset=20
    local.tee 0
    i32.const 48
    i32.add
    local.set 3
    local.get 0
    local.get 0
    i32.load offset=24
    local.get 2
    i32.and
    i32.const -1
    i32.xor
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.set 0
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 0
          br 1 (;@2;)
        end
        local.get 3
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.tee 4
        i32.const 8
        i32.sub
        local.set 0
        local.get 4
        i32.const 4
        i32.sub
        i32.load
        local.get 2
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load
        i32.const 67108863
        i32.and
        local.set 0
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.const 0
    i32.ne)
  ;; Function 1097
  ;; Initial table slot: 62
  (func $fn_1097 (type 0) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.tee 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=4
        i32.const 16
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.tee 2
        local.get 1
        i32.load offset=12
        local.tee 3
        i32.store offset=4
        local.get 3
        local.get 2
        i32.store
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.load offset=96
        local.tee 2
        local.get 1
        i32.const 8
        i32.add
        local.tee 3
        i32.store offset=4
        local.get 1
        local.get 0
        i32.const 96
        i32.add
        i32.store offset=12
        local.get 1
        local.get 2
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store offset=96
      end
      return
    end
    i32.const 22086
    i32.const 18527
    i32.const 6273
    i32.const 17258
    call $host_b
    unreachable)

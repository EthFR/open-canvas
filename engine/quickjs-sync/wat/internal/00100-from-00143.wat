  ;; Function 143
  (func $fn_143 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 7
    local.get 4
    i32.add
    local.set 8
    local.get 7
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 5
          i32.add
          i32.load8_u
          local.tee 9
          i32.const 48
          i32.sub
          i32.const 255
          i32.and
          i32.const 9
          i32.gt_u
          br_if 1 (;@2;)
          local.get 6
          i32.const 99999999
          i32.gt_s
          br_if 2 (;@1;)
          local.get 6
          i32.const 10
          i32.mul
          local.get 9
          i32.add
          i32.const 48
          i32.sub
          local.set 6
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 7
          i32.sub
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 8
        local.set 5
      end
      local.get 5
      local.get 7
      i32.sub
      local.get 3
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.store
      local.get 1
      local.get 5
      i32.store
      i32.const 1
      return
    end
    i32.const 0)
  ;; Function 144
  ;; Direct callers in the API: QTS_NewObjectProto
  (func $fn_144 (type 7) (param i32 i64) (result i64)
    local.get 0
    local.get 1
    i32.const 1
    call $fn_105)
  ;; Function 145
  ;; Direct call path from QTS_Dump
  (func $via_QTS_Dump_145 (type 28) (param i32 i32 i32 i32) (result i64)
    (local i32 i32 i32)
    local.get 2
    local.get 3
    local.get 1
    i32.load offset=4
    local.tee 6
    i32.const 2147483647
    i32.and
    i32.ne
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.const 1
      i32.add
      i32.store
      local.get 1
      i64.extend_i32_u
      i64.const -30064771072
      i64.or
      return
    end
    local.get 1
    i32.const 16
    i32.add
    local.set 5
    local.get 3
    local.get 2
    i32.sub
    local.tee 4
    i32.const 0
    i32.le_s
    local.get 6
    i32.const 0
    i32.ge_s
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 2
      local.get 2
      local.get 3
      i32.lt_s
      select
      local.set 6
      i32.const 0
      local.set 3
      local.get 2
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.get 6
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.get 3
          i32.or
          local.set 3
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 3
      i32.const 65535
      i32.and
      i32.const 256
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.get 4
        call $fn_396
        return
      end
      i32.const 0
      local.set 1
      local.get 0
      local.get 4
      i32.const 0
      call $fn_224
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        return
      end
      local.get 0
      i32.const 16
      i32.add
      local.set 3
      local.get 5
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 4
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.add
          local.get 2
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          i32.load8_u
          i32.store8
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br 1 (;@2;)
        end
      end
      local.get 3
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      i64.extend_i32_u
      i64.const -30064771072
      i64.or
      return
    end
    local.get 0
    local.get 2
    local.get 5
    i32.add
    local.get 4
    call $fn_117)
  ;; Function 146
  ;; Direct call path from QTS_NewContext
  (func $via_QTS_NewContext_146 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 1
    i32.const 1
    local.get 3
    call $via_QTS_NewContext_242
    local.tee 1
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call $via_QTS_NewContext_193
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      local.get 0
      local.get 1
      call $fn_19
    end
    i64.const 25769803776)
  ;; Function 147
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_147 (type 9) (param i32)
    local.get 0
    i32.const 17370
    i32.const 0
    call $fn_22)
  ;; Function 148
  (func $fn_148 (type 6) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 0
    i32.load offset=16
    local.get 3
    i32.const 16
    i32.add
    local.get 1
    call $fn_133
    i32.store
    local.get 0
    local.get 2
    local.get 3
    call $fn_22
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 149
  ;; Direct callers in the API: QTS_bjson_decode
  (func $fn_149 (type 6) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 3
    call $fn_351)

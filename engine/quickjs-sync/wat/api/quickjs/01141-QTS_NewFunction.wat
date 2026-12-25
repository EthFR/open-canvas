  ;; Function 1141
  ;; Exports: Da = QTS_NewFunction
  (func $QTS_NewFunction (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    local.get 4
    call $fn_674
    local.tee 6
    i64.store offset=8
    i64.const 25769803776
    local.set 7
    block  ;; label = @1
      local.get 6
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 48
      i32.const 0
      i32.const 0
      i32.const 1
      local.get 2
      i32.const 8
      i32.add
      call $fn_111
      local.set 5
      local.get 0
      local.get 6
      call $fn_19
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i64.const 25769803776
          i64.eq
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            call $fn_297
            local.tee 6
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 0
            local.get 5
            i32.const 15358
            local.get 6
            i32.const 1
            call $fn_552
            drop
          end
          local.get 3
          i32.eqz
          local.get 5
          i64.const -4294967296
          i64.lt_u
          i32.or
          br_if 0 (;@3;)
          local.get 5
          i32.wrap_i64
          local.tee 0
          local.get 0
          i32.load16_u offset=4
          i32.const 4096
          i32.or
          i32.store16 offset=4
        end
        local.get 5
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      call $fn_19
    end
    local.get 7
    call $fn_47
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

  ;; Function 11234
  ;; Exports: Zj = pencil_typeface_make_from_data
  (func $pencil_typeface_make_from_data (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 12
    i32.add
    local.get 0
    local.get 1
    call $fn_395
    block  ;; label = @1
      local.get 2
      i32.load offset=12
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      i32.const 0
      local.set 0
      i32.const 1871240
      i32.load8_u
      i32.eqz
      if  ;; label = @2
        i32.const 1871236
        call $fn_3084
        i32.const 1871240
        i32.const 1
        i32.store8
        local.get 2
        i32.load offset=12
        local.set 1
      end
      i32.const 1871236
      i32.load
      local.tee 3
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 2
        local.get 1
        i32.store offset=4
        local.get 2
        i32.const 8
        i32.add
        local.get 3
        local.get 2
        i32.const 4
        i32.add
        call $fn_5726
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          local.tee 1
          i32.const 1
          i32.sub
          i32.store
          local.get 1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store
          local.get 0
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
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
        i32.load offset=12
        local.set 1
        local.get 2
        i32.load offset=8
        local.set 0
      end
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.sub
      i32.store
      local.get 3
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.store
      local.get 1
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 3
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0)

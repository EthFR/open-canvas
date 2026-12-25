  ;; Function 11582
  ;; Exports: Yd = pencil_color_filter_make_luma
  (func $pencil_color_filter_make_luma (type 19) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    i32.const 527
    call $fn_755
    local.set 0
    local.get 1
    i32.const 8
    i32.add
    call $fn_717
    local.get 1
    local.get 1
    i32.load offset=8
    i32.store offset=12
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 2
    i32.const 12
    i32.add
    local.get 0
    local.get 1
    i32.const 12
    i32.add
    call $fn_5296
    block  ;; label = @1
      local.get 1
      i32.load offset=12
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
      local.tee 3
      if  ;; label = @2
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
    block  ;; label = @1
      local.get 1
      i32.load offset=8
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
      local.tee 3
      if  ;; label = @2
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
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

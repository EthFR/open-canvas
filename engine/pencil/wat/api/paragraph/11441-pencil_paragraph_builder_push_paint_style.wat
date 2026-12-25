  ;; Function 11441
  ;; Exports: Ag = pencil_paragraph_builder_push_paint_style
  (func $pencil_paragraph_builder_push_paint_style (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 400
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 112
    i32.add
    local.get 1
    call $fn_476
    local.set 1
    local.get 2
    if  ;; label = @1
      local.get 4
      i32.const 60
      i32.add
      local.get 2
      call $fn_286
      local.set 2
      local.get 1
      i32.const 1
      i32.store8 offset=148
      local.get 1
      i32.const 152
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=204
        local.tee 6
        i32.const 255
        i32.ne
        if  ;; label = @3
          local.get 6
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 2
            call $fn_911
            br 2 (;@2;)
          end
          local.get 4
          i32.const 893608
          i64.load
          i64.store offset=392
          local.get 4
          i32.const 391
          i32.add
          local.get 5
          local.get 4
          i32.const 392
          i32.add
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          call_indirect (type 2)
        end
        local.get 1
        i32.const 255
        i32.store8 offset=204
        local.get 5
        local.get 2
        call $fn_643
        drop
        local.get 1
        i32.const 0
        i32.store8 offset=204
      end
      local.get 2
      call $fn_249
      drop
    end
    local.get 3
    if  ;; label = @1
      local.get 4
      i32.const 8
      i32.add
      local.get 3
      call $fn_286
      local.set 2
      local.get 1
      i32.const 1
      i32.store8 offset=88
      local.get 1
      i32.const 92
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=144
        local.tee 5
        i32.const 255
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 2
            call $fn_911
            br 2 (;@2;)
          end
          local.get 4
          i32.const 893608
          i64.load
          i64.store offset=392
          local.get 4
          i32.const 391
          i32.add
          local.get 3
          local.get 4
          i32.const 392
          i32.add
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          call_indirect (type 2)
        end
        local.get 1
        i32.const 255
        i32.store8 offset=144
        local.get 3
        local.get 2
        call $fn_643
        drop
        local.get 1
        i32.const 0
        i32.store8 offset=144
      end
      local.get 2
      call $fn_249
      drop
    end
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 2)
    local.get 1
    call $fn_394
    drop
    local.get 4
    i32.const 400
    i32.add
    global.set 0)

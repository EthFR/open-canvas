  ;; Function 11460
  ;; Exports: pg = pencil_paragraph_get_path
  (func $pencil_paragraph_get_path (type 1) (param $paragraph i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 1
    i32.const 24
    i32.add
    call $fn_399
    local.tee 2
    i32.store offset=4
    local.get 1
    i32.const 893228
    i32.store
    local.get 1
    local.get 1
    i32.store offset=16
    local.get $paragraph
    local.get 1
    local.get $paragraph
    i32.load
    i32.load offset=72
    call_indirect (type 2)
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=16
      local.tee $paragraph
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get $paragraph
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 3
      local.get $paragraph
      local.get $paragraph
      i32.load
      local.get 3
      i32.add
      i32.load
      call_indirect (type 0)
    end
    i32.const 8
    call $allocate_or_abort_207
    local.tee $paragraph
    local.get 2
    i32.const 0
    call $fn_391
    local.get 2
    call $fn_345
    drop
    local.get 1
    i32.const 432
    i32.add
    global.set 0
    local.get $paragraph)

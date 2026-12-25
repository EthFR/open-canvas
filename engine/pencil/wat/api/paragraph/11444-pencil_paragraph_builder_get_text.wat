  ;; Function 11444
  ;; Exports: zg = pencil_paragraph_builder_get_text
  (func $pencil_paragraph_builder_get_text (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 2)
    local.get 2
    i32.load offset=12
    local.tee 0
    call $malloc
    local.set 3
    local.get 0
    if  ;; label = @1
      local.get 3
      local.get 2
      i32.load offset=8
      local.get 0
      memory.copy
    end
    local.get 1
    local.get 0
    i32.store
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)

  ;; Function 11242
  ;; Exports: fk = pencil_font_mgr_get_family_name
  (func $pencil_font_mgr_get_family_name (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    local.get 3
    i32.const 12
    i32.add
    local.tee 1
    i32.const 1853300
    i32.store
    local.get 1
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 4)
    local.get 1
    i32.load
    i32.load
    local.tee 0
    call $malloc
    local.set 4
    local.get 1
    call $fn_364
    local.set 5
    local.get 0
    if  ;; label = @1
      local.get 4
      local.get 5
      local.get 0
      memory.copy
    end
    local.get 2
    local.get 0
    i32.store
    local.get 1
    call $fn_209
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)

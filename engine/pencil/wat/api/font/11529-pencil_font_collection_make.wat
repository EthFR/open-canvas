  ;; Function 11529
  ;; Exports: Se = pencil_font_collection_make
  (func $pencil_font_collection_make (type 19) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    i32.const 112
    call $allocate_or_abort_207
    local.set 1
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 1826708
    i32.store
    i32.const 24
    call $allocate_or_abort_207
    local.tee 0
    i64.const 1
    i64.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 1
    local.get 0
    i32.store offset=8
    i32.const 24
    call $allocate_or_abort_207
    local.tee 0
    i64.const 1
    i64.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 1
    local.get 0
    i32.store offset=12
    i32.const 40
    call $allocate_or_abort_207
    local.tee 0
    i64.const 0
    i64.store offset=16 align=4
    local.get 0
    i64.const 17592186044416
    i64.store offset=8 align=4
    local.get 0
    i64.const 1
    i64.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 1
    i32.const 1
    i32.store8 offset=20
    local.get 1
    local.get 0
    i32.store offset=16
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8
    local.get 3
    i32.const 12
    i32.add
    i32.const 57706
    call $fn_236
    local.set 4
    local.get 1
    i32.const 4
    call $allocate_or_abort_207
    local.tee 0
    i32.store offset=44
    local.get 1
    local.get 0
    i32.store offset=40
    local.get 1
    local.get 0
    i32.const 4
    i32.add
    local.tee 5
    i32.store offset=48
    block  ;; label = @1
      local.get 4
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store
    local.get 1
    local.get 5
    i32.store offset=44
    local.get 4
    call $fn_209
    drop
    local.get 1
    i32.const 56
    i32.add
    local.tee 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    i32.const 1
    i32.store
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store offset=32
    local.get 0
    i32.const 943464
    i32.store offset=16
    i32.const 48
    call $allocate_or_abort_207
    local.tee 2
    i64.const 0
    i64.store offset=4 align=4
    local.get 2
    i32.const 128
    i32.store
    local.get 2
    i32.const 1
    i32.store8 offset=28
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=12 align=4
    local.get 0
    local.get 2
    i32.store offset=40
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 1)

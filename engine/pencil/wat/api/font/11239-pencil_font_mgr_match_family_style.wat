  ;; Function 11239
  ;; Exports: gk = pencil_font_mgr_match_family_style
  (func $pencil_font_mgr_match_family_style (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 12
    i32.add
    local.get 1
    local.get 2
    call $fn_592
    local.set 1
    local.get 6
    i32.const 9
    i32.const 1
    local.get 4
    local.get 4
    i32.const 1
    i32.le_s
    select
    local.tee 2
    local.get 2
    i32.const 9
    i32.ge_s
    select
    i32.const 16
    i32.shl
    i32.const 1000
    local.get 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 1000
    i32.ge_s
    select
    i32.or
    i32.const 2
    local.get 5
    i32.const 255
    i32.and
    local.tee 2
    local.get 2
    i32.const 2
    i32.ge_u
    select
    i32.const 24
    i32.shl
    i32.or
    i32.store offset=8
    local.get 6
    i32.const 4
    i32.add
    local.get 0
    local.get 1
    i32.load
    i32.const 8
    i32.add
    local.get 6
    i32.const 8
    i32.add
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 6)
    local.get 6
    i32.load offset=4
    local.get 1
    call $fn_209
    drop
    local.get 6
    i32.const 16
    i32.add
    global.set 0)

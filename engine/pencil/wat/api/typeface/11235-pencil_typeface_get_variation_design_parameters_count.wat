  ;; Function 11235
  ;; Exports: bk = pencil_typeface_get_variation_design_parameters_count
  (func $pencil_typeface_get_variation_design_parameters_count (type 1) (param $typeface i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i64.const 0
    i64.store
    local.get 1
    i64.const 0
    i64.store offset=8 align=4
    local.get $typeface
    local.get 1
    call $fn_5497
    local.get 1
    i32.const 16
    i32.add
    global.set 0)

  ;; Function 11406
  ;; Exports: ah = pencil_path_builder_dispose
  (func $pencil_path_builder_dispose (type 0) (param $path_builder i32)
    local.get $path_builder
    if  ;; label = @1
      local.get $path_builder
      call $fn_345
      call $free
    end)

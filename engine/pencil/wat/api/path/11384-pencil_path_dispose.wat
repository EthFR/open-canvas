  ;; Function 11384
  ;; Exports: ih = pencil_path_dispose
  (func $pencil_path_dispose (type 0) (param $path i32)
    local.get $path
    if  ;; label = @1
      local.get $path
      call $fn_217
      call $free
    end)

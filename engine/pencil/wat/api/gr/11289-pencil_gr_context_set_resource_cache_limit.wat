  ;; Function 11289
  ;; Exports: Si = pencil_gr_context_set_resource_cache_limit
  (func $pencil_gr_context_set_resource_cache_limit (type 2) (param $gr_context i32) (param $resource_cache_limit i32)
    local.get $gr_context
    i32.load offset=64
    local.tee $gr_context
    local.get $resource_cache_limit
    i32.store offset=72
    local.get $gr_context
    call $fn_1587)

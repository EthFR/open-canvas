  ;; Function 11299
  ;; Exports: Ti = pencil_gr_context_get_resource_cache_limit
  (func $pencil_gr_context_get_resource_cache_limit (type 1) (param $gr_context i32) (result i32)
    local.get $gr_context
    i32.load offset=64
    i32.load offset=72)

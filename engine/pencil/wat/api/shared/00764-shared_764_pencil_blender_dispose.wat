  ;; Function 764
  ;; Exports: Yc = pencil_blender_dispose, Zd = pencil_color_filter_dispose, Ce = pencil_contour_measure_dispose, Qe = pencil_image_filter_dispose, Xe = pencil_font_collection_dispose, Ze = pencil_font_mgr_dispose, $e = pencil_unicode_dispose, jf = pencil_image_dispose, uf = pencil_mask_filter_dispose, hi = pencil_path_effect_dispose, ri = pencil_picture_dispose, Gi = pencil_runtime_effect_dispose, Qi = pencil_shader_dispose, fj = pencil_gr_context_dispose, qj = pencil_surface_dispose, _j = pencil_typeface_dispose, jk = pencil_typeface_provider_dispose
  (func $shared_764_pencil_blender_dispose (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 1
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      return
    end
    call $fn_407
    unreachable)

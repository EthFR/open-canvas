  ;; Function 11437
  ;; Exports: Cg = pencil_paragraph_style_dispose
  (func $pencil_paragraph_style_dispose (type 0) (param $paragraph_style i32)
    (local i32 i32 i32)
    local.get $paragraph_style
    if  ;; label = @1
      local.get $paragraph_style
      i32.const 352
      i32.add
      call $fn_209
      drop
      local.get $paragraph_style
      i32.const 332
      i32.add
      call $fn_209
      drop
      local.get $paragraph_style
      i32.load8_s offset=331
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get $paragraph_style
        i32.load offset=328
        drop
        local.get $paragraph_style
        i32.load offset=320
        call $free
      end
      local.get $paragraph_style
      i32.const 32
      i32.add
      call $fn_394
      drop
      local.get $paragraph_style
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.set 2
        local.get $paragraph_style
        i32.load offset=4
        local.tee 3
        local.get 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 1
            local.get 3
            i32.const 4
            i32.sub
            call $fn_209
            local.tee 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get $paragraph_style
          i32.load
          local.set 2
        end
        local.get $paragraph_style
        local.get 1
        i32.store offset=4
        local.get $paragraph_style
        i32.load offset=8
        drop
        local.get 2
        call $free
      end
      local.get $paragraph_style
      call $free
    end)

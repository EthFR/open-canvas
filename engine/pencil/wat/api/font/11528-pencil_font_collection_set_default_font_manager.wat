  ;; Function 11528
  ;; Exports: Te = pencil_font_collection_set_default_font_manager
  (func $pencil_font_collection_set_default_font_manager (type 2) (param $font_collection i32) (param $default_font_manager i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get $default_font_manager
        if  ;; label = @3
          local.get $default_font_manager
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get $default_font_manager
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 2
        local.get $default_font_manager
        i32.store offset=12
        local.get 2
        i32.load offset=12
        local.tee 3
        local.get $font_collection
        i32.load offset=24
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=12
          local.get $font_collection
          i32.load offset=24
          local.set $default_font_manager
          local.get $font_collection
          local.get 3
          i32.store offset=24
          block  ;; label = @4
            local.get $default_font_manager
            i32.eqz
            br_if 0 (;@4;)
            local.get $default_font_manager
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get $default_font_manager
            local.get $default_font_manager
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get $font_collection
          call $fn_3089
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee $font_collection
          i32.eqz
          br_if 0 (;@3;)
          local.get $font_collection
          i32.load offset=4
          local.tee $default_font_manager
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get $font_collection
          local.get $default_font_manager
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get $default_font_manager
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get $font_collection
          local.get $font_collection
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)

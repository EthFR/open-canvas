  ;; Function 11585
  ;; Exports: Ud = pencil_color_filter_make_compose
  (func $pencil_color_filter_make_compose (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 0
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.store offset=12
          local.get 2
          i32.const 8
          i32.add
          local.get 0
          local.get 2
          i32.const 12
          i32.add
          call $fn_1386
          block  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 3
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 1
            local.get 3
            i32.const 1
            i32.sub
            i32.store offset=4
            local.get 3
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 1
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 2
          i32.load offset=8
          local.set 1
        end
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)

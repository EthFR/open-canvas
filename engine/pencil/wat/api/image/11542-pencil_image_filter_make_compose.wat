  ;; Function 11542
  ;; Exports: He = pencil_image_filter_make_compose
  (func $pencil_image_filter_make_compose (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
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
        local.get 2
        local.get 0
        i32.store offset=8
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 0
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 1
          local.get 0
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 2
        local.get 1
        i32.store offset=4
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 2
        i32.load offset=4
        local.set 1
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 3
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=4
            local.get 2
            local.get 1
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 2
            local.get 3
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 2
          i32.const 0
          i32.store offset=8
          local.get 0
          local.get 3
          i32.store offset=4
          local.get 2
          i32.load offset=4
          local.set 1
          local.get 2
          i32.const 0
          i32.store offset=4
          local.get 0
          local.get 1
          i32.store offset=8
          i32.const 40
          call $allocate_or_abort_207
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=28
            local.set 4
          end
          local.get 0
          i32.const 1
          i32.store8 offset=15
          local.get 0
          local.get 4
          i32.const 1
          i32.and
          i32.store8 offset=14
          local.get 0
          local.get 0
          i32.load16_u offset=14 align=1
          i32.store16 offset=2
          local.get 0
          i32.const 4
          i32.add
          i32.const 2
          local.get 0
          i32.const 2
          i32.add
          call $fn_582
          local.tee 1
          i32.const 941500
          i32.store
          local.get 2
          local.get 1
          i32.store offset=12
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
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
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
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
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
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
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.load offset=12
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

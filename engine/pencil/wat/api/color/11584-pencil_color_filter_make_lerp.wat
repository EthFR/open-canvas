  ;; Function 11584
  ;; Exports: Vd = pencil_color_filter_make_lerp
  (func $pencil_color_filter_make_lerp (type 137) (param f32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 3
        local.get 1
        i32.store offset=8
        local.get 2
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 3
        local.get 2
        i32.store offset=4
        local.get 3
        i32.const 12
        i32.add
        local.set 2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        local.get 0
        f32.store offset=44
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 4
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            br_if 0 (;@4;)
            local.get 2
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 0
          local.get 0
          f32.ne
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=4
          local.tee 5
          local.get 4
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 2
            local.get 4
            i32.store
            br 1 (;@3;)
          end
          local.get 0
          f32.const 0x0p+0 (;=0;)
          f32.le
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 2
            local.get 4
            i32.store
            br 1 (;@3;)
          end
          local.get 0
          f32.const 0x1p+0 (;=1;)
          f32.ge
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.store offset=4
            local.get 2
            local.get 5
            i32.store
            br 1 (;@3;)
          end
          i32.const 526
          call $fn_755
          local.set 5
          local.get 3
          i32.load offset=8
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 1
          local.get 4
          i32.store offset=36
          local.get 3
          i32.load offset=4
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 1
          local.get 4
          i32.store offset=40
          local.get 1
          i32.const 28
          i32.add
          local.get 1
          i32.const 44
          i32.add
          i32.const 4
          call $fn_395
          local.get 1
          i32.const 2
          i32.store offset=24
          local.get 1
          local.get 1
          i32.load offset=28
          i32.store offset=32
          local.get 1
          i32.const 0
          i32.store offset=28
          local.get 1
          local.get 1
          i32.const 36
          i32.add
          i32.store offset=20
          local.get 1
          local.get 1
          i64.load offset=20 align=4
          i64.store offset=8
          local.get 2
          local.get 5
          local.get 1
          i32.const 32
          i32.add
          local.get 1
          i32.const 8
          i32.add
          call $fn_3365
          block  ;; label = @4
            local.get 1
            i32.load offset=32
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=28
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 4
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          block  ;; label = @4
            local.get 1
            i32.load offset=40
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 1
          i32.load offset=36
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.const 48
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 2
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 3
          i32.load offset=8
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 2
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 3
        i32.load offset=12
        local.get 3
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

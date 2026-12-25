  ;; Function 11232
  ;; Exports: ik = pencil_typeface_provider_register_font
  (func $pencil_typeface_provider_register_font (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    i32.const 1871248
    i32.load8_u
    i32.eqz
    if  ;; label = @1
      i32.const 1871244
      call $fn_3084
      i32.const 1871248
      i32.const 1
      i32.store8
    end
    block  ;; label = @1
      block  ;; label = @2
        i32.const 1871244
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 28
        i32.add
        local.get 1
        local.get 2
        call $fn_395
        local.get 5
        i32.load offset=28
        local.set 1
        local.get 5
        i32.const 0
        i32.store offset=28
        local.get 5
        local.get 1
        i32.store offset=20
        local.get 5
        i32.const 24
        i32.add
        i32.const 1871244
        i32.load
        local.get 5
        i32.const 20
        i32.add
        call $fn_5726
        block  ;; label = @3
          local.get 5
          i32.load offset=20
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          local.tee 2
          i32.const 1
          i32.sub
          i32.store
          local.get 2
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.store
          local.get 1
          i32.load offset=4
          local.tee 2
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 2
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        block  ;; label = @3
          local.get 5
          i32.load offset=24
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 0
          i32.store offset=24
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 5
                local.get 1
                i32.store offset=16
                local.get 0
                local.get 5
                i32.const 16
                i32.add
                local.get 5
                i32.const 12
                i32.add
                local.get 3
                local.get 4
                call $fn_592
                local.tee 0
                call $via_typeface_provider_register_font_6040
                local.get 0
                call $fn_209
                drop
                local.get 5
                i32.load offset=16
                local.tee 6
                i32.eqz
                br_if 2 (;@4;)
                local.get 6
                i32.load offset=4
                local.tee 0
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                local.get 6
                local.get 0
                i32.const 1
                i32.sub
                i32.store offset=4
                local.get 0
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 5
              local.get 1
              i32.store offset=8
              global.get 0
              i32.const 16
              i32.sub
              local.tee 1
              global.set 0
              local.get 5
              i32.load offset=8
              if  ;; label = @6
                local.get 1
                i32.const 12
                i32.add
                local.tee 2
                i32.const 1853300
                i32.store
                local.get 5
                i32.load offset=8
                local.tee 3
                local.get 2
                local.get 3
                i32.load
                i32.load offset=100
                call_indirect (type 2)
                local.get 5
                i32.load offset=8
                local.set 3
                local.get 5
                i32.const 0
                i32.store offset=8
                local.get 1
                local.get 3
                i32.store offset=8
                local.get 0
                local.get 1
                i32.const 8
                i32.add
                local.get 2
                call $via_typeface_provider_register_font_6040
                block  ;; label = @7
                  local.get 1
                  i32.load offset=8
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 2
                call $fn_209
                drop
              end
              local.get 1
              i32.const 16
              i32.add
              global.set 0
              local.get 5
              i32.load offset=8
              local.tee 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              i32.load offset=4
              local.tee 0
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 6
              local.get 0
              i32.const 1
              i32.sub
              i32.store offset=4
              local.get 0
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 6
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 5
          i32.load offset=24
          local.tee 0
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 6
            br 1 (;@3;)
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
          i32.const 1
          local.set 6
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
        local.get 5
        i32.load offset=28
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        i32.store
        local.get 1
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store
        local.get 0
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.get 1
          call_indirect (type 2)
        end
        local.get 0
        call $free
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      local.get 6
      return
    end
    call $fn_407
    unreachable)

  ;; Function 11511
  ;; Exports: sf = pencil_image_reinterpret_color_space
  (func $pencil_image_reinterpret_color_space (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 4 (;@3;) 5 (;@2;)
                end
                local.get 2
                i32.const 8
                i32.add
                call $fn_414
                br 5 (;@1;)
              end
              local.get 2
              i32.const 8
              i32.add
              call $fn_909
              br 4 (;@1;)
            end
            local.get 2
            i32.const 8
            i32.add
            i32.const 893120
            i32.const 893148
            call $fn_509
            br 3 (;@1;)
          end
          local.get 2
          i32.const 8
          i32.add
          i32.const 893120
          i32.const 893184
          call $fn_509
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 2
      i32.const 8
      i32.add
      call $fn_414
    end
    local.get 2
    i32.const 12
    i32.add
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=8
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 4
            if (result i32)  ;; label = @5
              local.get 4
            else
              call $fn_508
            end
            local.get 2
            i32.load offset=8
            call $via_image_reinterpret_color_space_1028
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.tee 4
              i32.const 29
              i32.gt_u
              br_if 3 (;@2;)
              i32.const 1
              local.get 4
              i32.shl
              i32.const 1064304637
              i32.and
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 3
            local.get 0
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
          local.set 4
          local.get 2
          i32.const 0
          i32.store offset=8
          local.get 1
          local.get 4
          i32.store offset=12
          local.get 3
          local.get 0
          local.get 1
          i32.const 12
          i32.add
          local.get 0
          i32.load
          i32.load offset=116
          call_indirect (type 4)
          local.get 1
          i32.load offset=12
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          call $free
        end
        local.get 1
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 3
      i32.const 1
      i32.sub
      i32.store
      local.get 3
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      call $free
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

  ;; Function 11300
  ;; Exports: Wi = pencil_gr_context_free_gpu_resources
  (func $pencil_gr_context_free_gpu_resources (type 0) (param $gr_context i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get $gr_context
      local.get $gr_context
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 7
      i32.const 14
      i32.add
      local.get $gr_context
      call $via_gr_context_free_gpu_resources_6208
      local.get $gr_context
      local.get $gr_context
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get $gr_context
      i32.load offset=92
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_1419
      end
      local.get $gr_context
      i32.load offset=88
      call $fn_2795
      local.get $gr_context
      i32.load offset=56
      call $via_gr_context_free_gpu_resources_6418
      block  ;; label = @2
        block  ;; label = @3
          local.get $gr_context
          i32.load offset=36
          local.tee 3
          i32.load offset=80
          local.tee 1
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 3
              i32.load offset=80
              i32.gt_s
              br_if 2 (;@3;)
              local.get 1
              i32.const 1
              i32.sub
              local.tee 4
              i32.const 2
              i32.shl
              local.tee 5
              local.get 3
              i32.load offset=76
              i32.add
              i32.load
              local.tee 2
              local.get 2
              i32.load
              i32.load offset=20
              call_indirect (type 1)
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load offset=80
                local.tee 6
                i32.const 1
                i32.sub
                local.set 2
                local.get 1
                local.get 6
                i32.ne
                if  ;; label = @7
                  local.get 5
                  local.get 3
                  i32.load offset=76
                  local.tee 6
                  i32.add
                  local.get 6
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load align=1
                  i32.store align=1
                end
                local.get 3
                local.get 2
                i32.store offset=80
              end
              local.get 1
              i32.const 1
              i32.gt_u
              local.get 4
              local.set 1
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.load offset=44
          local.set 4
          local.get 3
          i32.const 0
          i32.store offset=44
          local.get 4
          if  ;; label = @4
            local.get 4
            i32.load offset=36
            local.tee 2
            if  ;; label = @5
              local.get 4
              i32.load offset=32
              local.tee 1
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.set 5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 1
                i32.const 4
                i32.add
                local.tee 1
                local.get 5
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.load8_u offset=40
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.load offset=32
              call $free_if_nonzero_208
            end
            local.get 4
            call $free
          end
          local.get 3
          i32.load offset=48
          local.set 1
          local.get 3
          i32.const 0
          i32.store offset=48
          block  ;; label = @4
            local.get 1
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
          br 1 (;@2;)
        end
        unreachable
      end
      local.get $gr_context
      i32.load offset=64
      i32.const 0
      i32.const 0
      call $fn_3705
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)

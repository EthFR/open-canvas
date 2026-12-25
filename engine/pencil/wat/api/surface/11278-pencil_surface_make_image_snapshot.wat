  ;; Function 11278
  ;; Exports: vj = pencil_surface_make_image_snapshot
  (func $pencil_surface_make_image_snapshot (type 3) (param $surface i32) (param $bounds i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      local.get $bounds
      if  ;; label = @2
        local.get 3
        local.get $bounds
        v128.load align=4
        v128.store
        local.get 3
        i32.const 28
        i32.add
        local.set 5
        global.get 0
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i64.const 0
        i64.store offset=28 align=4
        local.get 2
        local.get $surface
        i32.load offset=24
        i32.store offset=36
        local.get 2
        local.get $surface
        i32.load offset=28
        i32.store offset=40
        local.get 2
        local.get 3
        v128.load align=4
        v128.store offset=8 align=8
        block  ;; label = @3
          local.get 2
          i32.const 8
          i32.add
          local.tee $bounds
          local.get $bounds
          local.get 2
          i32.const 28
          i32.add
          call $fn_248
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=8
            local.get 2
            i32.load offset=28
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=12
            local.get 2
            i32.load offset=32
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=16
            local.get 2
            i32.load offset=36
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=20
            local.get 2
            i32.load offset=40
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get $surface
              i32.load offset=44
              local.tee $bounds
              i32.eqz
              if  ;; label = @6
                local.get $surface
                local.get $surface
                i32.load
                i32.load offset=32
                call_indirect (type 1)
                if  ;; label = @7
                  local.get $surface
                  local.get $surface
                  i32.load
                  i32.load offset=32
                  call_indirect (type 1)
                  local.tee $bounds
                  local.get $surface
                  local.get $bounds
                  i32.load
                  i32.load offset=20
                  call_indirect (type 2)
                end
                local.get 2
                i32.const 44
                i32.add
                local.get $surface
                i32.const 0
                local.get $surface
                i32.load
                i32.load offset=44
                call_indirect (type 4)
                local.get 2
                i32.load offset=44
                local.set $bounds
                local.get 2
                i32.const 0
                i32.store offset=44
                local.get $surface
                i32.load offset=44
                local.set 4
                local.get $surface
                local.get $bounds
                i32.store offset=44
                local.get 4
                if  ;; label = @7
                  local.get 4
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=44
                    local.tee $bounds
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get $bounds
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get $bounds
                    local.get $bounds
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get $surface
                  i32.load offset=44
                  local.set $bounds
                end
                local.get $bounds
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get $bounds
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get $bounds
              local.set 6
            end
            local.get 5
            local.get 6
            i32.store
            br 1 (;@3;)
          end
          local.get 5
          local.get $surface
          local.get 2
          i32.const 8
          i32.add
          local.get $surface
          i32.load
          i32.load offset=44
          call_indirect (type 4)
        end
        local.get 2
        i32.const 48
        i32.add
        global.set 0
        local.get 3
        i32.load offset=28
        br 1 (;@1;)
      end
      local.get 3
      local.get $surface
      call $via_surface_make_image_snapshot_1116
      local.get 3
      i32.load
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)

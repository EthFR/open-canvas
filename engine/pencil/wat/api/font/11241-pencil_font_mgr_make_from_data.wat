  ;; Function 11241
  ;; Exports: dk = pencil_font_mgr_make_from_data
  (func $pencil_font_mgr_make_from_data (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    i32.const -1
    i32.const -1
    local.get 2
    i32.const 2
    i32.shl
    local.tee 3
    i32.const 4
    i32.add
    local.tee 6
    local.get 3
    local.get 6
    i32.gt_u
    select
    local.get 2
    i32.const 1073741823
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 6
    local.get 2
    i32.store
    local.get 6
    i32.const 4
    i32.add
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.store offset=24
            local.get 4
            local.get 7
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 3
          if  ;; label = @4
            local.get 7
            i32.const 0
            local.get 3
            memory.fill
          end
          local.get 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 4
            i32.const 28
            i32.add
            local.get 0
            local.get 8
            i32.const 2
            i32.shl
            local.tee 3
            i32.add
            i32.load
            local.get 1
            local.get 3
            i32.add
            i32.load
            call $fn_395
            local.get 4
            i32.load offset=28
            local.set 5
            local.get 4
            i32.const 0
            i32.store offset=28
            local.get 3
            local.get 7
            i32.add
            local.tee 9
            i32.load
            local.set 3
            local.get 9
            local.get 5
            i32.store
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 3
              i32.load
              local.tee 5
              i32.const 1
              i32.sub
              i32.store
              local.get 5
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.store
                local.get 3
                i32.load offset=4
                local.tee 5
                if  ;; label = @7
                  local.get 3
                  i32.load offset=12
                  local.get 3
                  i32.load offset=8
                  local.get 5
                  call_indirect (type 2)
                end
                local.get 3
                call $free
              end
              local.get 4
              i32.load offset=28
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 3
              i32.load
              local.tee 5
              i32.const 1
              i32.sub
              i32.store
              local.get 5
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.store
              local.get 3
              i32.load offset=4
              local.tee 5
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                local.get 3
                i32.load offset=8
                local.get 5
                call_indirect (type 2)
              end
              local.get 3
              call $free
            end
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 7
          i32.store offset=20
          local.get 4
          local.get 2
          i32.store offset=24
          local.get 2
          i32.const 1073741823
          i32.ge_u
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 4
        i64.load offset=20 align=4
        i64.store offset=8
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 0
        local.get 4
        i64.load offset=8 align=4
        i64.store offset=8 align=4
        local.get 0
        i32.const 1852872
        i32.store offset=4
        local.get 4
        i32.const 28
        call $allocate_or_abort_207
        local.get 0
        i32.const 4
        i32.add
        call $fn_4571
        i32.store offset=28
        local.get 0
        i32.const 16
        i32.add
        global.set 0
        local.get 6
        i32.load
        local.tee 1
        i32.const 2
        i32.shl
        i32.const 4
        i32.add
        local.set 0
        local.get 1
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 0
              i32.const 4
              i32.sub
              local.tee 0
              i32.add
              i32.load
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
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
              br_if 0 (;@5;)
              local.get 1
              i32.const 1
              i32.store
              local.get 1
              i32.load offset=4
              local.tee 2
              if  ;; label = @6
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
            local.get 0
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $free
        local.get 4
        i32.load offset=28
        local.get 4
        i32.const 32
        i32.add
        global.set 0
        return
      end
      call $fn_613
      unreachable
    end
    call $fn_1062
    unreachable)

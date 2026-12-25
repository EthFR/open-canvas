  ;; Function 11330
  ;; Exports: vi = pencil_picture_make_shader
  (func $pencil_picture_make_shader (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 v128 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i64.const 69784829952
    i64.store offset=64
    local.get 6
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 6
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 4
    if  ;; label = @1
      local.get 4
      f32.load offset=32
      local.set 11
      local.get 6
      local.get 4
      v128.load align=4
      v128.store offset=32
      local.get 4
      v128.load offset=16 align=4
      local.set 10
      local.get 6
      i32.const 128
      i32.store offset=68
      local.get 6
      local.get 11
      f32.store offset=64
      local.get 6
      local.get 10
      v128.store offset=48
      local.get 6
      i32.const 32
      i32.add
      local.set 9
    end
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 6
    i32.const 12
    i32.add
    local.set 4
    local.get 5
    if (result i32)  ;; label = @1
      local.get 6
      local.get 5
      v128.load align=4
      v128.store offset=16
      local.get 6
      i32.const 16
      i32.add
    else
      i32.const 0
    end
    local.set 7
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            if  ;; label = @5
              local.get 8
              i32.const 4
              i32.add
              local.get 9
              call $fn_303
              local.get 8
              i32.load8_u offset=44
              br_if 1 (;@4;)
              local.get 4
              i32.const 0
              i32.store
              br 4 (;@1;)
            end
            local.get 0
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 8
            local.get 0
            i32.store
            block  ;; label = @5
              local.get 0
              f32.load offset=12
              local.get 0
              f32.load offset=20
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              f32.load offset=16
              local.get 0
              f32.load offset=24
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 12
                i32.add
                local.set 7
                br 4 (;@2;)
              end
              local.get 7
              f32.load
              local.get 7
              f32.load offset=8
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              f32.load offset=4
              local.get 7
              f32.load offset=12
              f32.lt
              br_if 3 (;@2;)
            end
            local.get 4
            call $fn_1807
            br 1 (;@3;)
          end
          local.get 0
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 8
          local.get 0
          i32.store
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                f32.load offset=12
                local.get 0
                f32.load offset=20
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                f32.load offset=16
                local.get 0
                f32.load offset=24
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.const 12
                  i32.add
                  local.set 7
                  br 2 (;@5;)
                end
                local.get 7
                f32.load
                local.get 7
                f32.load offset=8
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                f32.load offset=4
                local.get 7
                f32.load offset=12
                f32.lt
                br_if 1 (;@5;)
              end
              local.get 4
              call $fn_1807
              br 1 (;@4;)
            end
            i32.const 40
            call $allocate_or_abort_207
            local.set 5
            local.get 8
            i32.const 0
            i32.store
            local.get 5
            i32.const 1
            i32.store offset=4
            local.get 5
            i32.const 939912
            i32.store
            local.get 5
            local.get 0
            i32.store offset=8
            local.get 5
            i32.const 940128
            i32.store
            local.get 7
            v128.load align=4
            local.set 10
            local.get 5
            local.get 3
            i32.store offset=36
            local.get 5
            local.get 2
            i32.store offset=32
            local.get 5
            local.get 1
            i32.store offset=28
            local.get 5
            local.get 10
            v128.store offset=12 align=4
            local.get 9
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 5
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            local.get 5
            local.get 9
            call $fn_701
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
          end
          local.get 8
          i32.load
          local.tee 0
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        br 1 (;@1;)
      end
      i32.const 40
      call $allocate_or_abort_207
      local.tee 5
      i32.const 1
      i32.store offset=4
      local.get 5
      i32.const 939912
      i32.store
      local.get 5
      local.get 0
      i32.store offset=8
      local.get 5
      i32.const 940128
      i32.store
      local.get 7
      v128.load align=4
      local.set 10
      local.get 5
      local.get 3
      i32.store offset=36
      local.get 5
      local.get 2
      i32.store offset=32
      local.get 5
      local.get 1
      i32.store offset=28
      local.get 5
      local.get 10
      v128.store offset=12 align=4
      local.get 4
      local.get 5
      i32.store
    end
    local.get 8
    i32.const 48
    i32.add
    global.set 0
    local.get 6
    i32.load offset=12
    local.get 6
    i32.const 80
    i32.add
    global.set 0)

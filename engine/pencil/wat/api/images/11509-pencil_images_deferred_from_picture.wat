  ;; Function 11509
  ;; Exports: rf = pencil_images_deferred_from_picture
  (func $pencil_images_deferred_from_picture (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 f32 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i64.const 69784829952
    i64.store offset=64
    local.get 7
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 7
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 3
    if (result i32)  ;; label = @1
      local.get 3
      f32.load offset=32
      local.set 9
      local.get 7
      local.get 3
      v128.load align=4
      v128.store offset=32
      local.get 3
      v128.load offset=16 align=4
      local.set 10
      local.get 7
      i32.const 128
      i32.store offset=68
      local.get 7
      local.get 9
      f32.store offset=64
      local.get 7
      local.get 10
      v128.store offset=48
      local.get 7
      i32.const 32
      i32.add
    else
      i32.const 0
    end
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 8
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          local.get 8
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 7
        local.get 0
        i32.store offset=24
        local.get 7
        local.get 2
        i32.store offset=20
        local.get 7
        local.get 1
        i32.store offset=16
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 5 (;@4;)
                    end
                    local.get 7
                    i32.const 12
                    i32.add
                    call $fn_414
                    br 5 (;@3;)
                  end
                  local.get 7
                  i32.const 12
                  i32.add
                  call $fn_909
                  br 4 (;@3;)
                end
                local.get 7
                i32.const 12
                i32.add
                i32.const 893120
                i32.const 893148
                call $fn_509
                br 3 (;@3;)
              end
              local.get 7
              i32.const 12
              i32.add
              i32.const 893120
              i32.const 893184
              call $fn_509
              br 2 (;@3;)
            end
            local.get 7
            i32.const 0
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 7
          i32.const 12
          i32.add
          call $fn_414
        end
        global.get 0
        i32.const 48
        i32.sub
        local.tee 0
        global.set 0
        local.get 7
        i32.load offset=24
        local.set 1
        local.get 7
        i32.const 0
        i32.store offset=24
        local.get 0
        local.get 1
        i32.store offset=44
        local.get 7
        i32.load offset=12
        local.set 1
        local.get 7
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 1
        i32.store offset=40
        local.get 0
        i64.const 1056964608
        i64.store offset=32 align=4
        local.get 0
        i64.const 0
        i64.store offset=24 align=4
        local.get 0
        local.get 0
        v128.load offset=24 align=4
        v128.store offset=8 align=8
        local.get 7
        i32.const 28
        i32.add
        local.get 0
        i32.const 44
        i32.add
        local.get 7
        i32.const 16
        i32.add
        local.get 3
        local.get 4
        local.get 5
        local.get 0
        i32.const 40
        i32.add
        local.get 0
        i32.const 8
        i32.add
        call $via_images_deferred_from_picture_4378
        block  ;; label = @3
          local.get 0
          i32.load offset=40
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $free
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=44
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
        i32.const 48
        i32.add
        global.set 0
        local.get 7
        i32.load offset=28
        local.get 7
        i32.const 0
        i32.store offset=28
        block  ;; label = @3
          local.get 7
          i32.load offset=12
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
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
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store
          local.get 0
          call $free
        end
        block  ;; label = @3
          local.get 7
          i32.load offset=24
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
        local.get 7
        i32.const 80
        i32.add
        global.set 0
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)

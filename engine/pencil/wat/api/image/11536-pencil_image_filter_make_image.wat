  ;; Function 11536
  ;; Exports: Oe = pencil_image_filter_make_image
  (func $pencil_image_filter_make_image (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        if (result i32)  ;; label = @3
          local.get 5
          local.get 2
          i32.store offset=76
          local.get 5
          local.get 1
          i32.store offset=72
          local.get 5
          i64.const 0
          i64.store offset=64 align=4
          local.get 5
          i32.const 0
          i32.store8 offset=60
          local.get 5
          i32.const 0
          i32.store offset=56
          local.get 0
          i32.load offset=24
          f32.convert_i32_s
          local.set 6
          local.get 0
          i32.load offset=20
          f32.convert_i32_s
          local.set 7
          block (result f32)  ;; label = @4
            local.get 3
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.set 10
              local.get 7
              br 1 (;@4;)
            end
            local.get 3
            f32.load offset=12
            local.set 10
            local.get 3
            f32.load offset=4
            local.set 9
            local.get 3
            f32.load
            local.set 8
            local.get 3
            f32.load offset=8
          end
          local.set 11
          local.get 5
          local.get 10
          f32.store offset=52
          local.get 5
          local.get 11
          f32.store offset=48
          local.get 5
          local.get 9
          f32.store offset=44
          local.get 5
          local.get 8
          f32.store offset=40
          local.get 5
          local.get 4
          if (result v128)  ;; label = @4
            local.get 4
            v128.load align=4
          else
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 7
            f32x4.replace_lane 2
            local.get 6
            f32x4.replace_lane 3
          end
          v128.store offset=16
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 5
          local.get 0
          i32.store offset=8
          local.get 5
          i32.const 12
          i32.add
          local.get 5
          i32.const 8
          i32.add
          local.get 5
          i32.const 40
          i32.add
          local.get 5
          i32.const 16
          i32.add
          local.get 5
          i32.const 56
          i32.add
          call $via_image_filter_make_image_5164
          block  ;; label = @4
            local.get 5
            i32.load offset=8
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            local.get 0
            i32.load offset=4
            local.tee 1
            i32.const 1
            i32.sub
            i32.store offset=4
            local.get 1
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 5
          i32.load offset=12
        else
          i32.const 0
        end
        local.get 5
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

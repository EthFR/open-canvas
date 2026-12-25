  ;; Function 11269
  ;; Exports: Wj = pencil_text_style_add_font_feature
  (func $pencil_text_style_add_font_feature (type 6) (param $textStyle i32) (param $nameUtf8 i32) (param $byteLength i32) (param $value i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 4
    i32.add
    local.get $nameUtf8
    local.get $byteLength
    call $fn_592
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get $textStyle
          i32.load offset=232
          local.tee $nameUtf8
          local.get $textStyle
          i32.load offset=236
          local.tee $byteLength
          i32.lt_u
          if  ;; label = @4
            local.get $nameUtf8
            local.get 6
            i32.const 8
            i32.add
            local.set $nameUtf8
            block  ;; label = @5
              local.get 7
              i32.load
              local.tee $byteLength
              i32.eqz
              br_if 0 (;@5;)
              local.get $byteLength
              i32.const 1853300
              i32.eq
              br_if 0 (;@5;)
              local.get $byteLength
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get $nameUtf8
            local.get $byteLength
            i32.store
            local.get $nameUtf8
            call $fn_234
            local.tee $byteLength
            local.get $value
            i32.store offset=4
            local.get $nameUtf8
            call $fn_209
            drop
            local.get $byteLength
            i32.const 8
            i32.add
            local.set 5
            br 1 (;@3;)
          end
          local.get $nameUtf8
          local.get $textStyle
          i32.load offset=228
          local.tee 4
          i32.sub
          local.tee 5
          i32.const 3
          i32.shr_s
          i32.const 1
          i32.add
          local.tee $nameUtf8
          i32.const 536870912
          i32.ge_u
          br_if 1 (;@2;)
          local.get 5
          i32.const 536870911
          local.get $byteLength
          local.get 4
          i32.sub
          local.tee $byteLength
          i32.const 2
          i32.shr_s
          local.tee 4
          local.get $nameUtf8
          local.get $nameUtf8
          local.get 4
          i32.lt_u
          select
          local.get $byteLength
          i32.const 2147483640
          i32.ge_u
          select
          local.tee 8
          if (result i32)  ;; label = @4
            local.get 8
            i32.const 536870912
            i32.ge_u
            br_if 3 (;@1;)
            local.get 8
            i32.const 3
            i32.shl
            call $allocate_or_abort_207
          else
            i32.const 0
          end
          local.tee 10
          i32.add
          local.get 6
          i32.const 12
          i32.add
          local.set $nameUtf8
          block  ;; label = @4
            local.get 7
            i32.load
            local.tee $byteLength
            i32.eqz
            br_if 0 (;@4;)
            local.get $byteLength
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get $byteLength
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get $nameUtf8
          local.get $byteLength
          i32.store
          local.get $nameUtf8
          call $fn_234
          local.tee $byteLength
          local.get $value
          i32.store offset=4
          local.get $nameUtf8
          call $fn_209
          drop
          local.get $byteLength
          local.get $textStyle
          i32.load offset=228
          local.tee $nameUtf8
          local.get $textStyle
          i32.load offset=232
          local.tee 9
          i32.sub
          i32.add
          local.set $value
          local.get $byteLength
          i32.const 8
          i32.add
          local.set 5
          local.get $nameUtf8
          local.get 9
          i32.ne
          if  ;; label = @4
            local.get $nameUtf8
            local.set $byteLength
            local.get $value
            local.set 4
            loop  ;; label = @5
              local.get 4
              local.get $byteLength
              call $fn_234
              local.tee 4
              local.get $byteLength
              i32.load offset=4
              i32.store offset=4
              local.get 4
              i32.const 8
              i32.add
              local.set 4
              local.get $byteLength
              i32.const 8
              i32.add
              local.tee $byteLength
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get $nameUtf8
              call $fn_209
              i32.const 8
              i32.add
              local.tee $nameUtf8
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
            local.get $textStyle
            i32.load offset=228
            local.set $nameUtf8
          end
          local.get $textStyle
          local.get 5
          i32.store offset=232
          local.get $textStyle
          local.get $value
          i32.store offset=228
          local.get $textStyle
          i32.load offset=236
          drop
          local.get $textStyle
          local.get 10
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          i32.store offset=236
          local.get $nameUtf8
          i32.eqz
          br_if 0 (;@3;)
          local.get $nameUtf8
          call $free
        end
        local.get $textStyle
        local.get 5
        i32.store offset=232
        local.get 7
        call $fn_209
        drop
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $fn_1823
      unreachable
    end
    call $fn_1822
    unreachable)

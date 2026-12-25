  ;; Function 11612
  ;; Exports: Ld = pencil_canvas_draw_simple_text
  (func $pencil_canvas_draw_simple_text (type 110) (param $canvas i32) (param $text i32) (param $byteLength i32) (param $encoding i32) (param $originX f32) (param $originY f32) (param $font i32) (param $paint i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f32 v128)
    block  ;; label = @1
      local.get $canvas
      local.set 12
      global.get 0
      i32.const 32
      i32.sub
      local.tee 13
      global.set 0
      block  ;; label = @2
        local.get $byteLength
        if  ;; label = @3
          local.get $canvas
          i32.load offset=2688
          local.tee $canvas
          local.get 12
          i32.load offset=2680
          local.tee 14
          i32.ge_s
          if  ;; label = @4
            i32.const 84
            call $allocate_or_abort_207
            local.tee $canvas
            i32.const 0
            i32.const 84
            memory.fill
            local.get 13
            local.get $canvas
            i32.store offset=28
            local.get 12
            i32.const 2676
            i32.add
            local.get 13
            i32.const 28
            i32.add
            call $fn_311
            drop
            local.get 13
            i32.load offset=28
            local.set $canvas
            local.get 13
            i32.const 0
            i32.store offset=28
            local.get $canvas
            if  ;; label = @5
              local.get $canvas
              call $fn_2022
            end
            local.get 12
            i32.load offset=2680
            local.set 14
            local.get 12
            i32.load offset=2688
            local.set $canvas
          end
          local.get $canvas
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          local.get $canvas
          local.get 14
          i32.ge_s
          br_if 1 (;@2;)
          local.get 12
          i32.load offset=2676
          local.get $canvas
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 9
          local.get 12
          local.get $canvas
          i32.const 1
          i32.add
          i32.store offset=2688
          local.get 13
          local.get $originY
          f32.store offset=24
          local.get 13
          local.get $originX
          f32.store offset=20
          local.get 13
          local.get 13
          i64.load offset=20 align=4
          i64.store offset=8
          local.get $text
          local.set 14
          f32.const 0x0p+0 (;=0;)
          local.set $originX
          f32.const 0x0p+0 (;=0;)
          local.set $originY
          global.get 0
          i32.const 320
          i32.sub
          local.tee 8
          global.set 0
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get $encoding
                    i32.const 3
                    i32.ne
                    if  ;; label = @9
                      local.get 8
                      i64.const 0
                      i64.store offset=40
                      local.get 8
                      i64.const 0
                      i64.store offset=160 align=4
                      local.get $font
                      local.get $text
                      local.get $byteLength
                      local.get $encoding
                      local.get 8
                      i32.const 40
                      i32.add
                      call $fn_1128
                      local.tee $canvas
                      i32.const 0
                      i32.le_s
                      br_if 2 (;@7;)
                      block  ;; label = @10
                        local.get 9
                        i32.load offset=76
                        local.tee $text
                        local.get 9
                        i32.load offset=72
                        local.tee 10
                        i32.sub
                        i32.const 1
                        i32.shr_s
                        local.tee 11
                        local.get $canvas
                        i32.lt_u
                        if  ;; label = @11
                          local.get 9
                          i32.const 72
                          i32.add
                          local.get $canvas
                          local.get 11
                          i32.sub
                          call $fn_3434
                          local.get 9
                          i32.load offset=72
                          local.set 10
                          local.get 9
                          i32.load offset=76
                          local.set $text
                          br 1 (;@10;)
                        end
                        local.get $canvas
                        local.get 11
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 9
                        local.get 10
                        local.get $canvas
                        i32.const 1
                        i32.shl
                        i32.add
                        local.tee $text
                        i32.store offset=76
                      end
                      local.get 8
                      local.get 10
                      i32.store offset=64
                      local.get 8
                      local.get $text
                      local.get 10
                      i32.sub
                      i32.const 1
                      i32.shr_s
                      i32.store offset=68
                      local.get 8
                      local.get 8
                      i64.load offset=64 align=4
                      i64.store offset=32
                      local.get $font
                      local.get 14
                      local.get $byteLength
                      local.get $encoding
                      local.get 8
                      i32.const 32
                      i32.add
                      call $fn_1128
                      drop
                      local.get 9
                      i32.load offset=76
                      local.get 9
                      i32.load offset=72
                      local.tee 14
                      i32.sub
                      i32.const 1
                      i32.shr_s
                      br 1 (;@8;)
                    end
                    local.get $byteLength
                    i32.const 1
                    i32.shr_u
                  end
                  local.set 11
                  local.get 8
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=48 align=8
                  local.get 11
                  local.get 9
                  i32.load
                  i32.le_s
                  br_if 3 (;@4;)
                  local.get 9
                  local.get 11
                  i32.store
                  local.get 11
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 11
                  i32.const 8
                  call $fn_277
                  br 2 (;@5;)
                end
                local.get 8
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=48 align=8
                i32.const 0
                local.set 14
                local.get 9
                i32.load
                i32.const 0
                i32.ge_s
                br_if 2 (;@4;)
                local.get 9
                i32.const 0
                i32.store
              end
              i32.const 0
              local.set 11
              i32.const 0
            end
            local.set $text
            local.get 9
            i32.load offset=4
            local.set $canvas
            local.get 9
            local.get $text
            i32.store offset=4
            local.get $canvas
            i32.eqz
            br_if 0 (;@4;)
            local.get $canvas
            call $free_if_nonzero_208
          end
          block  ;; label = @4
            local.get 9
            i32.load offset=8
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=12
            local.set $canvas
            local.get 9
            i64.const 0
            i64.store offset=8 align=4
            local.get $canvas
            i32.eqz
            br_if 0 (;@4;)
            local.get $canvas
            call $free_if_nonzero_208
          end
          local.get 9
          i32.load offset=16
          local.tee $text
          local.get 9
          i32.load offset=20
          local.tee $canvas
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get $canvas
                i32.const 20
                i32.sub
                i32.load
                local.tee $byteLength
                i32.eqz
                br_if 0 (;@6;)
                local.get $byteLength
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get $byteLength
                local.get $byteLength
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get $text
              local.get $canvas
              i32.const 56
              i32.sub
              local.tee $canvas
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 9
          local.get $text
          i32.store offset=20
          local.get 11
          if  ;; label = @4
            local.get 9
            i32.load offset=4
            local.set $byteLength
            i32.const 0
            local.set 10
            local.get 8
            i32.const 160
            i32.add
            local.tee $canvas
            local.get $font
            i32.const 0
            i32.const 3
            call $via_canvas_draw_simple_text_1796
            local.get 8
            i32.const -64
            i32.sub
            local.get $canvas
            call $fn_980
            local.set 16
            local.get 8
            local.get 11
            i64.extend_i32_u
            i64.const 32
            i64.shl
            local.tee 21
            local.get 14
            i64.extend_i32_u
            i64.or
            local.tee 20
            i64.store offset=304
            local.get 8
            local.get 20
            i64.store offset=24
            local.get 8
            i32.const 312
            i32.add
            local.get 16
            local.get 8
            i32.const 24
            i32.add
            call $fn_1384
            block  ;; label = @5
              local.get 8
              i32.load offset=316
              local.tee 15
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.load offset=312
              local.set $encoding
              local.get 15
              i32.const 1
              i32.sub
              i32.const 1073741823
              i32.and
              block  ;; label = @6
                local.get 15
                i32.const 3
                i32.and
                local.tee 19
                i32.eqz
                if  ;; label = @7
                  local.get $byteLength
                  local.set $canvas
                  local.get $encoding
                  local.set $text
                  br 1 (;@6;)
                end
                local.get $byteLength
                local.set $canvas
                local.get $encoding
                local.set $text
                loop  ;; label = @7
                  local.get $text
                  i32.load
                  local.set 17
                  local.get $canvas
                  local.get $originY
                  f32.store offset=4
                  local.get $canvas
                  local.get $originX
                  f32.store
                  local.get $text
                  i32.const 4
                  i32.add
                  local.set $text
                  local.get $canvas
                  i32.const 8
                  i32.add
                  local.set $canvas
                  local.get $originY
                  local.get 17
                  f32.load offset=24
                  f32.add
                  local.set $originY
                  local.get $originX
                  local.get 17
                  f32.load offset=20
                  f32.add
                  local.set $originX
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 19
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              i32.const 3
              i32.lt_u
              br_if 0 (;@5;)
              local.get $encoding
              local.get 15
              i32.const 2
              i32.shl
              i32.add
              local.set 15
              loop  ;; label = @6
                local.get $text
                i32.load
                local.set $encoding
                local.get $canvas
                local.get $originY
                f32.store offset=4
                local.get $canvas
                local.get $originX
                f32.store
                local.get $text
                i32.load offset=4
                local.set 10
                local.get $encoding
                f32.load offset=20
                local.set 22
                local.get $canvas
                local.get $originY
                local.get $encoding
                f32.load offset=24
                f32.add
                local.tee $originY
                f32.store offset=12
                local.get $canvas
                local.get $originX
                local.get 22
                f32.add
                local.tee $originX
                f32.store offset=8
                local.get $text
                i32.load offset=8
                local.set $encoding
                local.get 10
                f32.load offset=20
                local.set 22
                local.get $canvas
                local.get $originY
                local.get 10
                f32.load offset=24
                f32.add
                local.tee $originY
                f32.store offset=20
                local.get $canvas
                local.get $originX
                local.get 22
                f32.add
                local.tee $originX
                f32.store offset=16
                local.get $text
                i32.load offset=12
                local.set 10
                local.get $encoding
                f32.load offset=20
                local.set 22
                local.get $canvas
                local.get $originY
                local.get $encoding
                f32.load offset=24
                f32.add
                local.tee $originY
                f32.store offset=28
                local.get $canvas
                local.get $originX
                local.get 22
                f32.add
                local.tee $originX
                f32.store offset=24
                local.get $canvas
                i32.const 32
                i32.add
                local.set $canvas
                local.get $originY
                local.get 10
                f32.load offset=24
                f32.add
                local.set $originY
                local.get $originX
                local.get 10
                f32.load offset=20
                f32.add
                local.set $originX
                local.get $text
                i32.const 16
                i32.add
                local.tee $text
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 16
            call $fn_871
            local.get 8
            i32.const 160
            i32.add
            call $fn_422
            drop
            local.get 8
            local.get 20
            i64.store offset=296
            local.get 8
            local.get 21
            local.get $byteLength
            i64.extend_i32_u
            i64.or
            i64.store offset=304
            local.get 8
            i64.const 0
            i64.store offset=312
            local.get 8
            i64.const 0
            i64.store offset=64
            local.get 8
            i64.const 0
            i64.store offset=160
            local.get 9
            block (result i32)  ;; label = @5
              local.get 9
              i32.load offset=20
              local.tee $canvas
              local.get 9
              i32.load offset=24
              i32.lt_u
              if  ;; label = @6
                local.get 8
                i64.load offset=312
                local.set 20
                local.get 8
                i64.load offset=64
                local.set 21
                local.get $canvas
                local.get 8
                i64.load offset=160
                i64.store offset=28 align=4
                local.get $canvas
                local.get 21
                i64.store offset=20 align=4
                local.get $canvas
                local.get 20
                i64.store offset=12 align=4
                local.get $canvas
                local.get 11
                i32.store offset=8
                local.get $canvas
                local.get $byteLength
                i32.store offset=4
                local.get $canvas
                local.get 14
                i32.store
                local.get $font
                i32.load
                local.tee $text
                if  ;; label = @7
                  local.get $text
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get $canvas
                local.get $text
                i32.store offset=36
                local.get $canvas
                local.get $font
                i64.load offset=4 align=4
                i64.store offset=40 align=4
                local.get $canvas
                local.get $font
                i64.load offset=11 align=1
                i64.store offset=47 align=1
                local.get $canvas
                i32.const 56
                i32.add
                br 1 (;@5;)
              end
              local.get 9
              i32.const 16
              i32.add
              local.get $font
              local.get 8
              i32.const 304
              i32.add
              local.get 8
              i32.const 296
              i32.add
              local.get 8
              i32.const 312
              i32.add
              local.get 8
              i32.const -64
              i32.sub
              local.get 8
              i32.const 160
              i32.add
              call $via_canvas_draw_simple_text_5487
            end
            i32.store offset=20
            local.get 8
            local.get 9
            i32.load offset=16
            local.tee $canvas
            i32.load offset=32
            i32.store offset=192
            local.get 8
            local.get $canvas
            v128.load offset=16 align=4
            v128.store offset=176 align=8
            local.get 8
            local.get $canvas
            v128.load align=4
            v128.store offset=160 align=8
            local.get $canvas
            i32.load offset=36
            local.tee $text
            if  ;; label = @5
              local.get $text
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 8
            local.get $text
            i32.store offset=196
            local.get 8
            local.get $canvas
            i64.load offset=47 align=1
            i64.store offset=207 align=1
            local.get $canvas
            i64.load offset=40 align=4
            local.set 20
            local.get 8
            local.get 8
            i32.load offset=168
            i32.store offset=16
            local.get 8
            local.get 20
            i64.store offset=200
            local.get 8
            local.get 8
            i64.load offset=160
            i64.store offset=8
            local.get 8
            i32.const 48
            i32.add
            local.get 8
            i32.const 196
            i32.add
            local.get $paint
            local.get 8
            i32.const 8
            i32.add
            local.get 8
            i32.load offset=188
            local.get 8
            i32.load offset=192
            call $fn_5488
            block  ;; label = @5
              local.get 8
              i32.load offset=196
              local.tee $canvas
              i32.eqz
              br_if 0 (;@5;)
              local.get $canvas
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get $canvas
              local.get $canvas
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 9
            i32.load offset=20
            local.set $text
          end
          local.get 13
          i64.load offset=8 align=4
          local.set 20
          local.get 9
          i32.const 0
          i32.store offset=36
          local.get 9
          local.get 9
          i32.load offset=16
          local.tee $canvas
          i32.store offset=28
          local.get 9
          local.get $text
          local.get $canvas
          i32.sub
          i32.const 56
          i32.div_s
          i32.store offset=32
          local.get 8
          v128.load offset=48 align=8
          local.set 23
          local.get 9
          local.get 20
          i64.store offset=56 align=4
          local.get 9
          i32.const 1
          i32.store8 offset=68
          local.get 9
          local.get 23
          v128.store offset=40 align=4
          local.get 9
          local.get 9
          i32.store offset=64
          local.get 8
          i32.const 320
          i32.add
          global.set 0
          local.get 9
          i32.const 28
          i32.add
          local.tee $canvas
          i32.load offset=4
          if  ;; label = @4
            local.get 12
            local.get $canvas
            local.get $paint
            local.get 12
            i32.load
            i32.load offset=128
            call_indirect (type 4)
          end
          local.get 12
          local.get 12
          i32.load offset=2688
          i32.const 1
          i32.sub
          i32.store offset=2688
        end
        local.get 13
        i32.const 32
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end)

  ;; Function 11624
  ;; Exports: Md = pencil_canvas_draw_glyphs
  (func $pencil_canvas_draw_glyphs (type 110) (param $canvas i32) (param $glyphs i32) (param $count i32) (param $positions i32) (param $originX f32) (param $originY f32) (param $font i32) (param $paint i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get $count
    i32.store offset=44
    local.get 8
    local.get $glyphs
    i32.store offset=40
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get $glyphs
          i32.eqz
          if  ;; label = @4
            local.get $count
            i32.eqz
            br_if 1 (;@3;)
            call $fn_631
            unreachable
          end
          local.get $count
          i32.const 2147483647
          i32.ge_u
          br_if 2 (;@1;)
          local.get 8
          local.get $count
          i32.store offset=36
          local.get 8
          local.get $positions
          i32.store offset=32
          local.get $positions
          i32.eqz
          if  ;; label = @4
            local.get $count
            i32.eqz
            br_if 2 (;@2;)
            call $fn_631
            unreachable
          end
          local.get $count
          i32.const 536870911
          i32.lt_u
          br_if 1 (;@2;)
          call $fn_613
          unreachable
        end
        local.get 8
        i32.const 0
        i32.store offset=36
        local.get 8
        local.get $positions
        i32.store offset=32
      end
      local.get 8
      local.get $originY
      f32.store offset=28
      local.get 8
      local.get $originX
      f32.store offset=24
      local.get 8
      local.get 8
      i64.load offset=40 align=4
      i64.store offset=16
      local.get 8
      local.get 8
      i64.load offset=32 align=4
      i64.store offset=8
      local.get 8
      local.get 8
      i64.load offset=24 align=4
      i64.store
      global.get 0
      i32.const 192
      i32.sub
      local.tee $glyphs
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.load offset=20
          if  ;; label = @4
            local.get $canvas
            i32.load offset=2688
            local.tee $count
            local.get $canvas
            i32.load offset=2680
            local.tee $positions
            i32.ge_s
            if  ;; label = @5
              i32.const 84
              call $allocate_or_abort_207
              local.tee $count
              i32.const 0
              i32.const 84
              memory.fill
              local.get $glyphs
              local.get $count
              i32.store offset=136
              local.get $canvas
              i32.const 2676
              i32.add
              local.get $glyphs
              i32.const 136
              i32.add
              call $fn_311
              drop
              local.get $glyphs
              i32.load offset=136
              local.set $count
              local.get $glyphs
              i32.const 0
              i32.store offset=136
              local.get $count
              if  ;; label = @6
                local.get $count
                call $fn_2022
              end
              local.get $canvas
              i32.load offset=2680
              local.set $positions
              local.get $canvas
              i32.load offset=2688
              local.set $count
            end
            local.get $count
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get $count
            local.get $positions
            i32.ge_s
            br_if 1 (;@3;)
            local.get $canvas
            i32.load offset=2676
            local.get $count
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set $positions
            local.get $canvas
            local.get $count
            i32.const 1
            i32.add
            i32.store offset=2688
            local.get $glyphs
            local.get 8
            i64.load offset=8 align=4
            local.tee 9
            i64.store offset=128
            local.get $glyphs
            local.get 8
            i64.load offset=16 align=4
            local.tee 10
            i64.store offset=120
            local.get $glyphs
            i64.const 0
            i64.store offset=112 align=4
            local.get $glyphs
            i64.const 0
            i64.store offset=104 align=4
            local.get $glyphs
            i64.const 0
            i64.store offset=96 align=4
            local.get $glyphs
            local.get 9
            i64.store offset=40
            local.get $glyphs
            local.get 10
            i64.store offset=32
            local.get $glyphs
            i64.const 0
            i64.store offset=24
            local.get $glyphs
            i64.const 0
            i64.store offset=16
            local.get $glyphs
            i64.const 0
            i64.store offset=8
            local.get $glyphs
            i32.const 136
            i32.add
            local.get $font
            local.get $glyphs
            i32.const 40
            i32.add
            local.get $glyphs
            i32.const 32
            i32.add
            local.get $glyphs
            i32.const 24
            i32.add
            local.get $glyphs
            i32.const 16
            i32.add
            local.get $glyphs
            i32.const 8
            i32.add
            call $via_canvas_draw_glyphs_5490
            local.set $count
            local.get $glyphs
            local.get 8
            i64.load align=4
            local.tee 9
            i64.store
            local.get $glyphs
            local.get 9
            i64.store offset=48
            local.get $glyphs
            i32.const 56
            i32.add
            local.tee $font
            local.get $positions
            local.get $count
            local.get $paint
            local.get $glyphs
            call $via_canvas_draw_glyphs_3435
            local.get $canvas
            local.get $font
            local.get $paint
            local.get $canvas
            i32.load
            i32.load offset=128
            call_indirect (type 4)
            block  ;; label = @5
              local.get $count
              i32.load offset=36
              local.tee $count
              i32.eqz
              br_if 0 (;@5;)
              local.get $count
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get $count
              local.get $count
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get $canvas
            local.get $canvas
            i32.load offset=2688
            i32.const 1
            i32.sub
            i32.store offset=2688
          end
          local.get $glyphs
          i32.const 192
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 8
      i32.const 48
      i32.add
      global.set 0
      return
    end
    call $fn_613
    unreachable)

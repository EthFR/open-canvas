  ;; Function 11252
  ;; Exports: Yj = pencil_text_style_set_font_variations
  (func $pencil_text_style_set_font_variations (type 6) (param $textStyle i32) (param $axisTags i32) (param $values i32) (param $count i32)
    (local i32 i32 i32 i32 i32 i32 i64 f32)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 68719476736
    i64.store offset=144 align=4
    local.get 4
    local.get 4
    i32.const 76
    i32.add
    local.tee 6
    i32.store offset=140
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get $count
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 6
          local.get $count
          i32.eqz
          br_if 2 (;@1;)
          drop
          local.get 4
          i32.const 140
          i32.add
          local.set 7
          local.get $count
          i32.const 9
          i32.ge_s
          if  ;; label = @4
            local.get $count
            i32.const 536870912
            i32.ge_s
            if  ;; label = @5
              call $fn_230
              local.get 4
              i32.load offset=144
              local.set 5
            end
            local.get 4
            i64.const 536870911
            i64.store offset=48
            local.get 4
            i32.const 8
            i32.store offset=40
            local.get 4
            i32.const 152
            i32.add
            local.get 4
            i32.const 40
            i32.add
            local.get $count
            local.get 5
            i32.add
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 4
            local.get 4
            i64.load offset=152 align=4
            i64.store offset=32
            local.get 7
            local.get 4
            i32.const 32
            i32.add
            call $via_text_style_set_font_variations_6022
            local.get 4
            i32.load offset=144
            local.set 5
          end
          loop  ;; label = @4
            local.get $axisTags
            local.get 8
            i32.const 2
            i32.shl
            local.tee 9
            i32.add
            local.tee 6
            i32.load8_s offset=1
            i32.const 16
            i32.shl
            local.get 6
            i32.load8_u
            i32.const 24
            i32.shl
            i32.or
            local.get 6
            i32.load8_s offset=2
            i32.const 8
            i32.shl
            i32.or
            local.get 6
            i32.load8_s offset=3
            i32.or
            local.set 6
            local.get $values
            local.get 9
            i32.add
            f32.load
            local.set 11
            block  ;; label = @5
              local.get 5
              local.get 4
              i32.load offset=148
              i32.const 1
              i32.shr_u
              i32.lt_s
              if  ;; label = @6
                local.get 4
                i32.load offset=140
                local.get 5
                i32.const 3
                i32.shl
                i32.add
                local.tee 5
                local.get 11
                f32.store offset=4
                local.get 5
                local.get 6
                i32.store
                br 1 (;@5;)
              end
              local.get 5
              i32.const 536870911
              i32.ge_u
              if  ;; label = @6
                call $fn_230
                local.get 4
                i32.load offset=144
                local.set 5
              end
              local.get 4
              i64.const 536870911
              i64.store offset=48
              local.get 4
              i32.const 8
              i32.store offset=40
              local.get 4
              i32.const 152
              i32.add
              local.get 4
              i32.const 40
              i32.add
              local.get 5
              i32.const 1
              i32.add
              f64.const 0x1.8p+0 (;=1.5;)
              call $fn_220
              local.get 4
              i32.load offset=152
              local.get 4
              i32.load offset=144
              i32.const 3
              i32.shl
              i32.add
              local.tee 5
              local.get 11
              f32.store offset=4
              local.get 5
              local.get 6
              i32.store
              local.get 4
              local.get 4
              i64.load offset=152
              local.tee 10
              i64.store offset=40
              local.get 4
              local.get 10
              i64.store offset=24
              local.get 7
              local.get 4
              i32.const 24
              i32.add
              call $via_text_style_set_font_variations_6022
            end
            local.get 4
            local.get 4
            i32.load offset=144
            i32.const 1
            i32.add
            local.tee 5
            i32.store offset=144
            local.get $count
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        call $fn_6025
        unreachable
      end
      local.get 4
      i32.load offset=140
    end
    local.set $axisTags
    local.get 4
    local.get 5
    i32.store offset=48
    local.get 4
    local.get $axisTags
    i32.store offset=44
    local.get 4
    i32.const 0
    i32.store offset=40
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 4
    i32.const 1
    i32.store8 offset=68
    block  ;; label = @1
      local.get 4
      i32.load8_u offset=68
      i32.eqz
      if  ;; label = @2
        local.get $textStyle
        i32.load8_u offset=272
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get $textStyle
        i32.load offset=260
        local.tee $axisTags
        if  ;; label = @3
          local.get $textStyle
          local.get $axisTags
          i32.store offset=264
          local.get $textStyle
          i32.load offset=268
          drop
          local.get $axisTags
          call $free
        end
        local.get $textStyle
        i32.load offset=244
        local.tee $axisTags
        if  ;; label = @3
          local.get $textStyle
          local.get $axisTags
          i32.store offset=248
          local.get $textStyle
          i32.load offset=252
          drop
          local.get $axisTags
          call $free
        end
        local.get $textStyle
        i32.const 0
        i32.store8 offset=272
        br 1 (;@1;)
      end
      local.get $textStyle
      i32.load8_u offset=272
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get $textStyle
        i32.load offset=260
        local.tee $axisTags
        if  ;; label = @3
          local.get $textStyle
          local.get $axisTags
          i32.store offset=264
          local.get $textStyle
          i32.load offset=268
          drop
          local.get $axisTags
          call $free
        end
        local.get $textStyle
        i32.load offset=244
        local.tee $axisTags
        if  ;; label = @3
          local.get $textStyle
          local.get $axisTags
          i32.store offset=248
          local.get $textStyle
          i32.load offset=252
          drop
          local.get $axisTags
          call $free
        end
        local.get $textStyle
        i32.const 0
        i32.store8 offset=272
      end
      local.get $textStyle
      local.get 4
      i32.load offset=40
      i32.store offset=240
      local.get 4
      i32.load offset=44
      local.set $count
      local.get 4
      i64.load offset=44 align=4
      local.set 10
      local.get $textStyle
      i32.const 0
      i32.store offset=252
      local.get $textStyle
      i64.const 0
      i64.store offset=244 align=4
      block  ;; label = @2
        block  ;; label = @3
          local.get 10
          i64.const 4294967296
          i64.ge_u
          if  ;; label = @4
            local.get 10
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.const 3
            i32.shl
            local.tee $axisTags
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get $textStyle
            local.get $axisTags
            call $allocate_or_abort_207
            local.tee $values
            i32.store offset=248
            local.get $textStyle
            local.get $values
            i32.store offset=244
            local.get $textStyle
            local.get $axisTags
            local.get $values
            i32.add
            local.tee 5
            i32.store offset=252
            local.get $axisTags
            if  ;; label = @5
              local.get $values
              local.get $count
              local.get $axisTags
              memory.copy
            end
            local.get $textStyle
            local.get 5
            i32.store offset=248
          end
          local.get $textStyle
          local.get 4
          i32.load offset=52
          i32.store offset=256
          local.get 4
          i32.load offset=56
          local.set $count
          local.get 4
          i32.load offset=60
          local.set $axisTags
          local.get $textStyle
          i32.const 0
          i32.store offset=268
          local.get $textStyle
          i64.const 0
          i64.store offset=260 align=4
          local.get $axisTags
          if  ;; label = @4
            local.get $axisTags
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get $textStyle
            local.get $axisTags
            i32.const 3
            i32.shl
            local.tee $axisTags
            call $allocate_or_abort_207
            local.tee $values
            i32.store offset=264
            local.get $textStyle
            local.get $values
            i32.store offset=260
            local.get $textStyle
            local.get $axisTags
            local.get $values
            i32.add
            local.tee 5
            i32.store offset=268
            local.get $axisTags
            if  ;; label = @5
              local.get $values
              local.get $count
              local.get $axisTags
              memory.copy
            end
            local.get $textStyle
            local.get 5
            i32.store offset=264
          end
          br 1 (;@2;)
        end
        call $fn_225
        unreachable
      end
      local.get $textStyle
      i32.const 1
      i32.store8 offset=272
    end
    i32.const 0
    local.get 4
    i32.load offset=144
    local.get 4
    i32.load offset=140
    local.tee $textStyle
    select
    i32.eqz
    if  ;; label = @1
      local.get 4
      i32.load8_u offset=148
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get $textStyle
        call $free_if_nonzero_208
      end
      local.get 4
      i32.const 160
      i32.add
      global.set 0
      return
    end
    local.get 4
    i32.const 106830
    i32.store offset=8
    local.get 4
    i32.const 407
    i32.store offset=4
    local.get 4
    i32.const 55937
    i32.store
    i32.const 125774
    local.get 4
    call $fn_231
    unreachable)

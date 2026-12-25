  ;; Function 11268
  ;; Exports: Uj = pencil_text_style_add_shadow
  (func $pencil_text_style_add_shadow (type 260) (param $textStyle i32) (param $red f32) (param $green f32) (param $blue f32) (param $alpha f32) (param $offsetX f32) (param $offsetY f32) (param $blurRadius f32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    local.get 8
    local.get $alpha
    f32.store offset=36
    local.get 8
    local.get $blue
    f32.store offset=32
    local.get 8
    local.get $green
    f32.store offset=28
    local.get 8
    local.get $red
    f32.store offset=24
    local.get 8
    i32.const 24
    i32.add
    call $fn_853
    local.set 9
    local.get 8
    local.get $offsetY
    f32.store offset=20
    local.get 8
    local.get $offsetX
    f32.store offset=16
    local.get 8
    local.get 8
    i64.load offset=16 align=4
    i64.store offset=8
    local.get 8
    local.get 9
    i32.store offset=40
    local.get 8
    i64.load offset=8 align=4
    local.set 15
    local.get 8
    local.get $blurRadius
    f64.promote_f32
    f64.store offset=56
    local.get 8
    local.get 15
    i64.store offset=44 align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get $textStyle
          i32.load offset=212
          local.tee 9
          local.get $textStyle
          i32.load offset=216
          local.tee 10
          i32.lt_u
          if  ;; label = @4
            local.get 8
            v128.load offset=40 align=8
            local.set 16
            local.get 9
            local.get 8
            i64.load offset=56
            i64.store offset=16
            local.get 9
            local.get 16
            v128.store align=8
            local.get 9
            i32.const 24
            i32.add
            local.set 11
            br 1 (;@3;)
          end
          local.get 9
          local.get $textStyle
          i32.load offset=208
          local.tee 9
          i32.sub
          local.tee 11
          i32.const 24
          i32.div_s
          i32.const 1
          i32.add
          local.tee 12
          i32.const 178956971
          i32.ge_u
          br_if 1 (;@2;)
          local.get 11
          i32.const 178956970
          local.get 10
          local.get 9
          i32.sub
          i32.const 24
          i32.div_s
          local.tee 10
          i32.const 1
          i32.shl
          local.tee 13
          local.get 12
          local.get 12
          local.get 13
          i32.lt_u
          select
          local.get 10
          i32.const 89478485
          i32.ge_u
          select
          local.tee 12
          if (result i32)  ;; label = @4
            local.get 12
            i32.const 178956971
            i32.ge_u
            br_if 3 (;@1;)
            local.get 12
            i32.const 24
            i32.mul
            call $allocate_or_abort_207
          else
            i32.const 0
          end
          local.tee 14
          i32.add
          local.tee 10
          local.get 8
          i64.load offset=56
          i64.store offset=16
          local.get 10
          local.get 8
          v128.load offset=40 align=8
          v128.store align=8
          local.get 10
          local.get 11
          i32.const -24
          i32.div_s
          i32.const 24
          i32.mul
          i32.add
          local.set 13
          local.get 11
          if  ;; label = @4
            local.get 13
            local.get 9
            local.get 11
            memory.copy
          end
          local.get $textStyle
          local.get 14
          local.get 12
          i32.const 24
          i32.mul
          i32.add
          i32.store offset=216
          local.get $textStyle
          local.get 10
          i32.const 24
          i32.add
          local.tee 11
          i32.store offset=212
          local.get $textStyle
          local.get 13
          i32.store offset=208
          local.get 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          call $free
        end
        local.get $textStyle
        local.get 11
        i32.store offset=212
        local.get 8
        i32.const -64
        i32.sub
        global.set 0
        return
      end
      call $fn_1823
      unreachable
    end
    call $fn_1822
    unreachable)

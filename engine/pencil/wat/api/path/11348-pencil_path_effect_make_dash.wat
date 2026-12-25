  ;; Function 11348
  ;; Exports: $h = pencil_path_effect_make_dash
  (func $pencil_path_effect_make_dash (type 84) (param i32 i32 f32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.store offset=24
        local.get 3
        local.get 0
        i32.store offset=20
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
            call $fn_631
            unreachable
          end
          local.get 1
          i32.const 1073741823
          i32.ge_u
          br_if 2 (;@1;)
        end
        local.get 3
        local.get 3
        i64.load offset=20 align=4
        i64.store offset=8
        local.get 3
        i32.const 28
        i32.add
        local.get 3
        i32.const 8
        i32.add
        local.get 2
        call $fn_2025
        local.get 3
        i32.load offset=28
        local.get 3
        i32.const 32
        i32.add
        global.set 0
        return
      end
      call $fn_1062
      unreachable
    end
    call $fn_613
    unreachable)

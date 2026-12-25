  ;; Function 11569
  ;; Exports: ue = pencil_font_get_widths
  (func $pencil_font_get_widths (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 2
    i32.store offset=44
    local.get 4
    local.get 1
    i32.store offset=40
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            call $fn_631
            unreachable
          end
          local.get 2
          i32.const 2147483647
          i32.ge_u
          br_if 2 (;@1;)
          local.get 4
          local.get 2
          i32.store offset=36
          local.get 4
          local.get 3
          i32.store offset=32
          local.get 3
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.eqz
            br_if 2 (;@2;)
            call $fn_631
            unreachable
          end
          local.get 2
          i32.const 1073741823
          i32.lt_u
          br_if 1 (;@2;)
          call $fn_613
          unreachable
        end
        local.get 4
        i32.const 0
        i32.store offset=36
        local.get 4
        local.get 3
        i32.store offset=32
      end
      local.get 4
      local.get 4
      i64.load offset=40 align=4
      i64.store offset=16
      local.get 4
      local.get 4
      i64.load offset=32 align=4
      i64.store offset=8
      local.get 4
      i64.const 0
      i64.store offset=24 align=4
      local.get 4
      i64.const 0
      i64.store
      local.get 0
      local.get 4
      i32.const 16
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 0
      call $fn_924
      local.get 4
      i32.const 48
      i32.add
      global.set 0
      return
    end
    call $fn_613
    unreachable)

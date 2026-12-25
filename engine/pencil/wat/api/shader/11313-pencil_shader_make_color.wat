  ;; Function 11313
  ;; Exports: Ki = pencil_shader_make_color
  (func $pencil_shader_make_color (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    v128.load align=4
    v128.store offset=16
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 4 (;@3;) 5 (;@2;)
                end
                local.get 2
                i32.const 12
                i32.add
                call $fn_414
                br 5 (;@1;)
              end
              local.get 2
              i32.const 12
              i32.add
              call $fn_909
              br 4 (;@1;)
            end
            local.get 2
            i32.const 12
            i32.add
            i32.const 893404
            i32.const 893432
            call $fn_509
            br 3 (;@1;)
          end
          local.get 2
          i32.const 12
          i32.add
          i32.const 893404
          i32.const 893468
          call $fn_509
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 2
      i32.const 12
      i32.add
      call $fn_414
    end
    local.get 2
    i32.const 44
    i32.add
    local.get 2
    i32.const 16
    i32.add
    local.get 2
    i32.const 12
    i32.add
    call $fn_971
    block  ;; label = @1
      local.get 2
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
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
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      call $free
    end
    local.get 2
    i32.load offset=44
    local.get 2
    i32.const 48
    i32.add
    global.set 0)

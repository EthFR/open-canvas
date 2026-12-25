  ;; Function 11303
  ;; Exports: mj = pencil_gr_context_adopt_texture
  (func $pencil_gr_context_adopt_texture (type 37) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 10
      local.get 2
      i32.store offset=264
      local.get 10
      local.get 1
      i32.store offset=260
      local.get 10
      i32.const 3553
      i32.store offset=256
      local.get 10
      i64.const 0
      i64.store offset=24 align=4
      local.get 10
      i64.const 0
      i64.store offset=8
      local.get 10
      i32.const 0
      i32.store8 offset=268
      local.get 10
      i32.const 32
      i32.add
      local.get 3
      local.get 4
      local.get 5
      i32.const 0
      i32.ne
      local.get 10
      i32.const 256
      i32.add
      local.get 10
      i32.const 8
      i32.add
      call $fn_6092
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 10
                  i32.const 16
                  i32.add
                  call $fn_414
                  br 5 (;@2;)
                end
                local.get 10
                i32.const 16
                i32.add
                call $fn_909
                br 4 (;@2;)
              end
              local.get 10
              i32.const 16
              i32.add
              i32.const 893504
              i32.const 893532
              call $fn_509
              br 3 (;@2;)
            end
            local.get 10
            i32.const 16
            i32.add
            i32.const 893504
            i32.const 893568
            call $fn_509
            br 2 (;@2;)
          end
          local.get 10
          i32.const 0
          i32.store offset=16
          br 1 (;@2;)
        end
        local.get 10
        i32.const 16
        i32.add
        call $fn_414
      end
      local.get 10
      i32.const 20
      i32.add
      local.get 0
      local.get 10
      i32.const 32
      i32.add
      local.get 9
      local.get 6
      local.get 7
      local.get 10
      i32.const 16
      i32.add
      call $fn_6227
      block  ;; label = @2
        local.get 10
        i32.load offset=16
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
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
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store
        local.get 0
        call $free
      end
      local.get 10
      i32.load offset=20
      local.set 0
      local.get 10
      i32.const 32
      i32.add
      call $fn_1869
    end
    local.get 10
    i32.const 272
    i32.add
    global.set 0
    local.get 0)

  ;; Function 11457
  ;; Exports: ng = pencil_paragraph_get_rects_for_range
  (func $pencil_paragraph_get_rects_for_range (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 4
    i32.add
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 11)
    local.get 5
    local.get 6
    i32.load offset=8
    local.tee 0
    local.get 6
    i32.load offset=4
    local.tee 1
    i32.sub
    local.tee 2
    i32.const 20
    i32.div_s
    local.tee 4
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 1
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          call $malloc
          local.set 3
          local.get 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 0
          local.get 2
          i32.const 20
          i32.ne
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.and
            local.get 4
            i32.const 134217726
            i32.and
            local.set 4
            loop  ;; label = @5
              local.get 3
              local.get 0
              i32.const 20
              i32.mul
              local.tee 5
              i32.add
              local.tee 7
              local.get 1
              local.get 5
              i32.add
              local.tee 5
              v128.load align=4
              v128.store align=4
              local.get 7
              local.get 5
              i32.load offset=16
              f32.convert_i32_s
              f32.store offset=16
              local.get 3
              local.get 0
              i32.const 1
              i32.or
              i32.const 20
              i32.mul
              local.tee 5
              i32.add
              local.tee 7
              local.get 1
              local.get 5
              i32.add
              local.tee 5
              v128.load align=4
              v128.store align=4
              local.get 7
              local.get 5
              i32.load offset=16
              f32.convert_i32_s
              f32.store offset=16
              local.get 0
              i32.const 2
              i32.add
              local.tee 0
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 3
          local.get 0
          i32.const 20
          i32.mul
          local.tee 0
          i32.add
          local.tee 2
          local.get 0
          local.get 1
          i32.add
          local.tee 0
          v128.load align=4
          v128.store align=4
          local.get 2
          local.get 0
          i32.load offset=16
          f32.convert_i32_s
          f32.store offset=16
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 6
      local.get 1
      i32.store offset=8
      local.get 6
      i32.load offset=12
      drop
      local.get 1
      call $free
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 3)

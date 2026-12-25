  ;; Function 11456
  ;; Exports: qg = pencil_paragraph_get_unresolved_codepoints
  (func $pencil_paragraph_get_unresolved_codepoints (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 12
    i32.add
    local.get 0
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=24
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.const 2
            i32.shl
            call $malloc
            local.set 3
            local.get 2
            i32.load offset=20
            local.tee 0
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            local.set 4
            loop  ;; label = @5
              local.get 3
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              local.get 4
              i32.load offset=8
              i32.store
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 4
              i32.load
              local.tee 4
              br_if 0 (;@5;)
            end
            local.get 1
            local.get 3
            i32.store
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=20
          local.set 0
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          i32.eqz
          br_if 2 (;@1;)
        end
        loop  ;; label = @3
          local.get 0
          i32.load
          local.get 0
          call $free
          local.tee 0
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.store
    end
    local.get 2
    i32.load offset=12
    local.set 0
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 0
    if  ;; label = @1
      local.get 2
      i32.load offset=16
      drop
      local.get 0
      call $free
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 5)

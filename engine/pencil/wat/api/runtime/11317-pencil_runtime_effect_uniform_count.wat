  ;; Function 11317
  ;; Exports: Bi = pencil_runtime_effect_uniform_count
  (func $pencil_runtime_effect_uniform_count (type 1) (param $runtime_effect i32) (result i32)
    (local i32 i32)
    local.get $runtime_effect
    i32.load offset=40
    local.tee 1
    local.get $runtime_effect
    i32.load offset=36
    local.tee 2
    i32.sub
    i32.const 24
    i32.div_s
    local.set $runtime_effect
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        call $fn_631
        unreachable
      end
      local.get $runtime_effect
      i32.const 178956970
      i32.lt_u
      br_if 0 (;@1;)
      call $fn_613
      unreachable
    end
    local.get $runtime_effect)

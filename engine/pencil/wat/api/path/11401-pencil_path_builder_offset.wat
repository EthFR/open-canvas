  ;; Function 11401
  ;; Exports: eh = pencil_path_builder_offset
  (func $pencil_path_builder_offset (type 31) (param $builder i32) (param $deltaX f32) (param $deltaY f32)
    (local i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get $builder
      i32.load offset=260
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get $builder
      i32.load offset=256
      local.tee 3
      local.set $builder
      local.get 6
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      local.tee 4
      i32.const 3
      i32.ge_u
      if  ;; label = @2
        local.get $deltaX
        f32x4.splat
        local.get $deltaY
        f32x4.splat
        i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 16 17 18 19
        local.set 9
        local.get 3
        local.get 4
        i32.const 1
        i32.add
        local.tee 8
        i32.const 1073741820
        i32.and
        local.tee 7
        i32.const 3
        i32.shl
        i32.add
        local.set $builder
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 5
          local.get 9
          local.get 5
          v128.load align=4
          f32x4.add
          v128.store align=4
          local.get 5
          local.get 9
          local.get 5
          v128.load offset=16 align=4
          f32x4.add
          v128.store offset=16 align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 8
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 3
      local.get 6
      i32.const 3
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get $builder
        local.get $deltaX
        local.get $builder
        f32.load
        f32.add
        f32.store
        local.get $builder
        local.get $deltaY
        local.get $builder
        f32.load offset=4
        f32.add
        f32.store offset=4
        local.get $builder
        i32.const 8
        i32.add
        local.tee $builder
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)

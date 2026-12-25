  ;; Function 11531
  ;; Exports: We = pencil_font_collection_clear_caches
  (func $pencil_font_collection_clear_caches (type 0) (param $font_collection i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get $font_collection
    i32.const 56
    i32.add
    call $fn_5080
    local.get $font_collection
    i32.load offset=8
    local.tee 3
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 3
      call $fn_253
    end
    local.get $font_collection
    i32.load offset=8
    local.tee 2
    i64.const 0
    i64.store offset=12 align=4
    local.get 2
    i32.load offset=20
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=20
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.sub
      local.tee 5
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 68
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 68
          i32.sub
          local.tee 4
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const -64
            i32.add
            call $fn_1943
            local.get 4
            i32.const 0
            i32.store
          end
          local.get 4
          local.tee 2
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    local.get 3
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      i32.const 1
      call $fn_255
    end
    local.get $font_collection
    i32.load offset=12
    local.tee 2
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 2
      call $fn_253
    end
    local.get $font_collection
    i32.load offset=12
    local.tee 4
    i64.const 0
    i64.store offset=12 align=4
    local.get 4
    i32.load offset=20
    local.set 1
    local.get 4
    i32.const 0
    i32.store offset=20
    local.get 1
    if  ;; label = @1
      local.get 1
      call $via_font_collection_clear_caches_3090
    end
    local.get 2
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 2
      i32.const 1
      call $fn_255
    end
    local.get $font_collection
    i32.load offset=16
    local.tee $font_collection
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get $font_collection
      call $fn_253
    end
    local.get $font_collection
    i32.const 12
    i32.add
    call $fn_4586
    local.get $font_collection
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get $font_collection
      i32.const 1
      call $fn_255
    end
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 8
    i32.add
    call $via_font_collection_clear_caches_4592
    local.get 4
    i32.load offset=8
    local.tee 2
    i64.const 0
    i64.store offset=4 align=4
    local.get 2
    i32.load offset=12
    local.set 1
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 4
        i32.sub
        local.tee 7
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.set $font_collection
        local.get 3
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 3
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get $font_collection
          i32.const 32
          i32.sub
          local.set 8
          local.get $font_collection
          i32.const 24
          i32.sub
          local.set 9
          local.get $font_collection
          i32.const 16
          i32.sub
          local.set 10
          local.get $font_collection
          i32.const 8
          i32.sub
          local.set 11
          local.get $font_collection
          local.get 3
          i32.const 1
          i32.add
          local.tee 12
          i32.const 1073741820
          i32.and
          local.tee 6
          i32.const 3
          i32.shl
          i32.sub
          local.set $font_collection
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 8
            local.get 3
            i32.const 3
            i32.shl
            local.tee 5
            i32.sub
            local.tee 13
            local.get 9
            local.get 5
            i32.sub
            local.tee 14
            local.get 10
            local.get 5
            i32.sub
            local.tee 15
            local.get 11
            local.get 5
            i32.sub
            local.tee 5
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 16
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 15
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 12
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get $font_collection
          i32.const 8
          i32.sub
          local.tee $font_collection
          i32.load
          if  ;; label = @4
            local.get $font_collection
            i32.const 0
            i32.store
          end
          local.get $font_collection
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      call $free
    end
    local.get 2
    i32.load offset=16
    local.tee $font_collection
    if  ;; label = @1
      loop  ;; label = @2
        local.get $font_collection
        i32.load offset=12
        local.set 1
        block  ;; label = @3
          local.get $font_collection
          i32.load offset=8
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.store offset=20
        end
        local.get $font_collection
        i32.const 0
        i32.store offset=12
        local.get $font_collection
        i32.load offset=4
        local.set 1
        local.get $font_collection
        i64.const 0
        i64.store offset=4 align=4
        local.get 1
        if  ;; label = @3
          local.get 1
          call $via_font_collection_clear_caches_951
        end
        local.get $font_collection
        call $free
        local.get 2
        i32.load offset=16
        local.tee $font_collection
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.load offset=12
    local.tee $font_collection
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get $font_collection
      i32.const 1
      call $fn_255
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)

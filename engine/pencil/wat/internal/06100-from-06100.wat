  ;; Function 6100
  ;; Initial table slot: 8664, 8665
  (func $fn_6100 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 85
    i32.sub
    local.tee 2
    call $fn_1828
    local.get 0
    i32.const 69
    i32.sub
    block  ;; label = @1
      local.get 0
      i32.const 33
      i32.sub
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 4
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 4
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    i32.load
    local.tee 1
    local.get 0
    i32.const 65
    i32.sub
    i32.ne
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 2)
  ;; Function 6101
  ;; Public source: GrGpuResource::makeBudgeted() | src/gpu/ganesh/GrGpuResource.cpp | match: exact
  (func $fn_6101 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=112
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=120
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8 offset=120
      local.get 1
      i32.load offset=16
      i32.load offset=64
      local.get 0
      call $fn_6109
    end)
  ;; Function 6102
  ;; Public source: GrGpuResource::getResourceName() const | src/gpu/ganesh/GrGpuResource.cpp | match: likely
  (func $fn_6102 (type 2) (param i32 i32)
    local.get 0
    i32.const 70166
    call $fn_236
    local.get 1
    i32.load offset=124
    call $fn_1765)
  ;; Function 6103
  ;; Public source: GrGpuResource::abandon() | src/gpu/ganesh/GrGpuResource.cpp | match: exact
  (func $fn_6103 (type 0) (param i32)
    local.get 0
    i32.load offset=112
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 0)
      local.get 0
      i32.load offset=112
      i32.load offset=16
      i32.load offset=64
      local.get 0
      call $fn_6112
      local.get 0
      i64.const 0
      i64.store offset=112
    end)
  ;; Function 6104
  ;; Public source: GrGpuResource::CreateUniqueID() | src/gpu/ganesh/GrGpuResource.cpp | match: likely
  (func $fn_6104 (type 19) (result i32)
    (local i32)
    loop  ;; label = @1
      i32.const 1849376
      i32.const 1
      i32.atomic.rmw.add
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 0)
  ;; Function 6105
  ;; Public source: skia_private::TArray<GrResourceCache::UnrefResourceMessage, false>::operator=(skia_private::TArray<GrResourceCache::UnrefResourceMessage, false>&&) | src/gpu/ganesh/GrResourceCache.cpp | match: close
  (func $fn_6105 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 5
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $fn_241
          end
          local.get 5
          i32.const 8
          i32.add
          local.tee 5
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 5
      local.get 0
      i32.const 0
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 1
          i32.load
          local.set 5
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          local.get 5
          i32.store
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.and
          local.get 1
          i32.load offset=8
          i32.const -2
          i32.and
          i32.or
          i32.store offset=8
          local.get 1
          local.get 1
          i32.load offset=8
          i32.const 1
          i32.and
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.set 4
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 4
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.sub
        i32.gt_s
        if  ;; label = @3
          i32.const 536870911
          local.get 3
          i32.sub
          local.get 4
          i32.lt_s
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=4
            local.set 3
          end
          local.get 2
          i64.const 536870911
          i64.store offset=24
          local.get 2
          i32.const 8
          i32.store offset=16
          local.get 2
          i32.const 8
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 3
          local.get 4
          i32.add
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 2
          i32.load offset=12
          local.set 8
          local.get 2
          i32.load offset=8
          local.set 7
          local.get 0
          i32.load offset=4
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 3
              i32.const 3
              i32.shl
              local.tee 6
              local.get 0
              i32.load
              i32.add
              local.tee 4
              i32.load
              local.set 9
              local.get 4
              i32.const 0
              i32.store
              local.get 6
              local.get 7
              i32.add
              local.tee 6
              local.get 9
              i32.store
              local.get 6
              local.get 4
              i32.load offset=4
              i32.store offset=4
              block  ;; label = @6
                local.get 4
                i32.load
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                call $fn_241
              end
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 0
              i32.load offset=4
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 7
          i32.store
          local.get 0
          local.get 8
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=8
        end
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.set 2
        loop  ;; label = @3
          local.get 5
          i32.const 3
          i32.shl
          local.tee 3
          local.get 1
          i32.load
          i32.add
          local.tee 0
          i32.load
          local.set 4
          local.get 0
          i32.const 0
          i32.store
          local.get 2
          local.get 3
          i32.add
          local.tee 3
          local.get 4
          i32.store
          local.get 3
          local.get 0
          i32.load offset=4
          i32.store offset=4
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            call $fn_241
          end
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 1
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 0
      i32.store offset=4
    end)
  ;; Function 6106
  ;; Public source: skia_private::TArray<skgpu::UniqueKeyInvalidatedMessage, false>::installDataAndUpdateCapacity(SkSpan<std::byte, 4294967295ul>) | src/gpu/ganesh/GrResourceCache.cpp (shared by several files) | match: close
  (func $fn_6106 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 6
      loop  ;; label = @2
        local.get 0
        i32.load
        local.set 3
        local.get 6
        local.get 5
        i32.const 52
        i32.mul
        local.tee 4
        i32.add
        local.tee 2
        i32.const 0
        i32.store offset=36
        local.get 2
        i64.const 0
        i64.store offset=4 align=4
        local.get 2
        local.get 2
        i32.const 4
        i32.add
        i32.store
        local.get 2
        local.get 3
        local.get 4
        i32.add
        local.tee 3
        call $fn_655
        local.get 2
        local.get 3
        i32.load8_u offset=48
        i32.store8 offset=48
        local.get 2
        local.get 3
        i32.load offset=44
        i32.store offset=44
        block  ;; label = @3
          local.get 0
          i32.load
          local.get 4
          i32.add
          local.tee 4
          i32.load offset=36
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 3
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.get 2
            i32.load offset=8
            local.get 3
            call_indirect (type 2)
          end
          local.get 2
          call $free
        end
        local.get 4
        i32.load
        local.tee 2
        local.get 4
        i32.const 4
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 2
          call $free_if_nonzero_208
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 0
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load
      call $free_if_nonzero_208
    end
    local.get 0
    local.get 1
    i64.load align=4
    local.tee 7
    i64.store32
    local.get 0
    local.get 7
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 52
    i32.div_u
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    i32.store offset=8)
  ;; Function 6107
  ;; Public source: skia_private::TArray<skgpu::UniqueKeyInvalidatedMessage, false>::operator=(skia_private::TArray<skgpu::UniqueKeyInvalidatedMessage, false>&&) | src/gpu/ganesh/GrResourceCache.cpp | match: close
  (func $fn_6107 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        local.get 2
        i32.const 52
        i32.mul
        i32.add
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=36
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 6
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 6
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          local.get 3
          i32.load
          local.tee 2
          local.get 3
          i32.const 4
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 2
            call $free_if_nonzero_208
          end
          local.get 3
          i32.const 52
          i32.add
          local.tee 3
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 1
          i32.load
          local.set 3
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          local.get 3
          i32.store
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.and
          local.get 1
          i32.load offset=8
          i32.const -2
          i32.and
          i32.or
          i32.store offset=8
          local.get 1
          local.get 1
          i32.load offset=8
          i32.const 1
          i32.and
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.gt_s
        if (result i32)  ;; label = @3
          i32.const 0
          local.set 3
          local.get 2
          i32.const 82595525
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=4
            local.set 3
          end
          local.get 4
          i64.const 82595524
          i64.store offset=24
          local.get 4
          i32.const 52
          i32.store offset=16
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 16
          i32.add
          local.get 2
          local.get 3
          i32.add
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 4
          local.get 4
          i64.load offset=8 align=4
          i64.store
          local.get 0
          local.get 4
          call $fn_6106
          local.get 1
          i32.load offset=4
        else
          local.get 2
        end
        i32.store offset=4
        local.get 1
        i32.load offset=4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.set 6
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.load
          local.set 5
          local.get 6
          local.get 3
          i32.const 52
          i32.mul
          local.tee 2
          i32.add
          local.tee 0
          i32.const 0
          i32.store offset=36
          local.get 0
          i64.const 0
          i64.store offset=4 align=4
          local.get 0
          local.get 0
          i32.const 4
          i32.add
          i32.store
          local.get 0
          local.get 2
          local.get 5
          i32.add
          local.tee 5
          call $fn_655
          local.get 0
          local.get 5
          i32.load8_u offset=48
          i32.store8 offset=48
          local.get 0
          local.get 5
          i32.load offset=44
          i32.store offset=44
          block  ;; label = @4
            local.get 1
            i32.load
            local.get 2
            i32.add
            local.tee 2
            i32.load offset=36
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 5
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.get 0
              i32.load offset=8
              local.get 5
              call_indirect (type 2)
            end
            local.get 0
            call $free
          end
          local.get 2
          i32.load
          local.tee 0
          local.get 2
          i32.const 4
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 0
            call $free_if_nonzero_208
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 0
      i32.store offset=4
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6108
  ;; Public source: skia_private::THashTable<GrGpuResource*, skgpu::UniqueKey, SkTDynamicHash<GrGpuResource, skgpu::UniqueKey, GrResourceCache::UniqueHashTraits>::AdaptedTraits>::resize(int) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_6108 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 10
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 7
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 8
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 3
        local.set 2
        local.get 1
        i32.const 7
        i32.and
        local.tee 4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        i32.const 7
        i32.ge_u
        if  ;; label = @3
          local.get 3
          local.get 8
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=56
            local.get 2
            i32.const 0
            i32.store offset=48
            local.get 2
            i32.const 0
            i32.store offset=40
            local.get 2
            i32.const 0
            i32.store offset=32
            local.get 2
            i32.const 0
            i32.store offset=24
            local.get 2
            i32.const 0
            i32.store offset=16
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.const 0
            i32.store
            local.get 2
            i32.const -64
            i32.sub
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 3
        i32.store offset=8
        local.get 10
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 1
        i32.sub
        local.set 13
        loop  ;; label = @3
          block  ;; label = @4
            local.get 7
            local.get 11
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 12
            i32.load offset=68
            local.tee 14
            i32.const 8
            i32.add
            local.set 8
            local.get 13
            i32.const 1
            local.get 14
            i32.load
            local.tee 2
            local.get 2
            i32.const 1
            i32.le_u
            select
            local.tee 6
            i32.and
            local.set 2
            i32.const 0
            local.set 5
            block  ;; label = @5
              loop  ;; label = @6
                local.get 3
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.tee 9
                i32.load
                local.tee 4
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 14
                    i64.load align=1
                    local.get 9
                    i32.load offset=4
                    i32.load offset=68
                    local.tee 4
                    i64.load align=1
                    i64.ne
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 14
                    i32.load16_u offset=6
                    i32.const 2
                    i32.shl
                    call $fn_219
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  local.get 1
                  i32.const 0
                  local.get 2
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 2
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 1
                  i32.ne
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
              end
              local.get 9
              local.get 6
              i32.store
              local.get 9
              local.get 12
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 9
            local.get 6
            i32.store
            local.get 9
            local.get 12
            i32.store offset=4
            local.get 0
            local.get 15
            i32.const 1
            i32.add
            local.tee 15
            i32.store
          end
          local.get 11
          i32.const 1
          i32.add
          local.tee 11
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=8
    end
    local.get 7
    if  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.sub
        local.tee 10
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.sub
          local.set 11
          local.get 2
          i32.const 24
          i32.sub
          local.set 12
          local.get 2
          i32.const 16
          i32.sub
          local.set 13
          local.get 2
          i32.const 8
          i32.sub
          local.set 8
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 4
          i32.const 1073741820
          i32.and
          local.tee 6
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 11
            local.get 5
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 15
            local.get 12
            local.get 0
            i32.sub
            local.tee 3
            local.get 13
            local.get 0
            i32.sub
            local.tee 1
            local.get 8
            local.get 0
            i32.sub
            local.tee 0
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
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 16
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 15
              i32.const 0
              i32.store
            end
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 6
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 10
      call $free
    end)
  ;; Function 6109
  ;; Public source: GrResourceCache::didChangeBudgetStatus(GrGpuResource*) | src/gpu/ganesh/GrResourceCache.cpp | match: close
  (func $fn_6109 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load offset=116
    local.tee 2
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.tee 2
      i32.store offset=116
    end
    local.get 0
    i32.load offset=80
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=120
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=80
        local.get 0
        local.get 0
        i32.load offset=84
        local.get 2
        i32.add
        i32.store offset=84
        block  ;; label = @3
          local.get 1
          i32.load offset=68
          i32.load16_u offset=4
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=32
          i32.load16_u offset=4
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.atomic.load offset=4
          br_if 0 (;@3;)
          local.get 0
          i32.const 44
          i32.add
          local.get 1
          i32.const 32
          i32.add
          local.get 1
          call $fn_2164
        end
        local.get 0
        call $fn_1587
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.sub
      i32.store offset=80
      local.get 0
      local.get 0
      i32.load offset=84
      local.get 2
      i32.sub
      i32.store offset=84
      local.get 1
      i32.atomic.load offset=4
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=68
      i32.load16_u offset=4
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=32
      i32.load16_u offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 44
      i32.add
      local.get 1
      i32.const 32
      i32.add
      local.get 1
      call $fn_2167
    end
    local.get 1
    i32.load8_u offset=121
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      drop
    end)
  ;; Function 6110
  ;; Public source: skia_private::THashTable<SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::ValueList*, skgpu::ScratchKey, SkTDynamicHash<SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::ValueList, skgpu::ScratchKey, SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::ValueList>::AdaptedTraits>::uncheckedSet(SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::ValueList*&&) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_6110 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    local.get 1
    i32.load
    local.tee 7
    i32.load
    i32.load offset=32
    local.tee 4
    i32.const 8
    i32.add
    local.set 8
    i32.const 1
    local.get 4
    i32.load
    local.tee 1
    local.get 1
    i32.const 1
    i32.le_u
    select
    local.tee 5
    local.get 3
    i32.const 1
    i32.sub
    i32.and
    local.set 1
    local.get 0
    i32.load offset=8
    local.set 9
    loop  ;; label = @1
      local.get 9
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 2
      i32.load
      local.tee 6
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 5
        i32.store
        local.get 2
        local.get 7
        i32.store offset=4
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        return
      end
      block  ;; label = @2
        local.get 5
        local.get 6
        i32.ne
        br_if 0 (;@2;)
        local.get 4
        i64.load align=1
        local.get 2
        i32.load offset=4
        i32.load
        i32.load offset=32
        local.tee 6
        i64.load align=1
        i64.ne
        br_if 0 (;@2;)
        local.get 8
        local.get 6
        i32.const 8
        i32.add
        local.get 4
        i32.load16_u offset=6
        i32.const 2
        i32.shl
        call $fn_219
        br_if 0 (;@2;)
        local.get 2
        local.get 5
        i32.store
        local.get 2
        local.get 7
        i32.store offset=4
        return
      end
      local.get 1
      local.get 3
      i32.const 0
      local.get 1
      i32.const 0
      i32.le_s
      select
      i32.add
      i32.const 1
      i32.sub
      local.set 1
      local.get 10
      i32.const 1
      i32.add
      local.tee 10
      local.get 3
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 6111
  ;; Public source: skia_private::THashTable<SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::ValueList*, skgpu::ScratchKey, SkTDynamicHash<SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::ValueList, skgpu::ScratchKey, SkTMultiMap<GrGpuResource, skgpu::ScratchKey, GrResourceCache::ScratchMapTraits>::ValueList>::AdaptedTraits>::resize(int) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_6111 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 4
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 6
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 7
      i32.and
      local.tee 7
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 6
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=56
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const -64
        i32.sub
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    i32.const 0
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            i32.load
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 4
              i32.add
              call $fn_6110
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 11
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.sub
          local.set 12
          local.get 2
          i32.const 24
          i32.sub
          local.set 13
          local.get 2
          i32.const 16
          i32.sub
          local.set 5
          local.get 2
          i32.const 8
          i32.sub
          local.set 6
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 7
          i32.const 1073741820
          i32.and
          local.tee 9
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 12
            local.get 10
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 8
            local.get 13
            local.get 0
            i32.sub
            local.tee 3
            local.get 5
            local.get 0
            i32.sub
            local.tee 1
            local.get 6
            local.get 0
            i32.sub
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 14
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 9
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 11
      call $free
    end)
  ;; Function 6112
  ;; Public source: GrResourceCache::removeResource(GrGpuResource*) | src/gpu/ganesh/GrResourceCache.cpp | match: close
  (func $fn_6112 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load offset=116
    local.tee 5
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.tee 5
      i32.store offset=116
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        call $fn_2733
        if  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            local.tee 2
            local.get 0
            i32.load offset=24
            local.tee 4
            i32.const 1
            i32.sub
            local.tee 3
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.store offset=24
              br 1 (;@4;)
            end
            local.get 4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 2
            local.get 4
            i32.ge_u
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=16
            local.tee 4
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            i32.store
            local.get 0
            local.get 3
            i32.store offset=24
            local.get 2
            local.get 3
            i32.ge_u
            br_if 3 (;@1;)
            local.get 4
            local.get 2
            i32.store offset=12
            local.get 0
            i32.const 12
            i32.add
            local.tee 3
            local.get 2
            call $fn_2736
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            call $fn_3706
          end
          local.get 0
          local.get 0
          i32.load offset=88
          local.get 5
          i32.sub
          i32.store offset=88
          local.get 1
          i32.load8_u offset=121
          br_if 1 (;@2;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          drop
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=12
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=40
        local.tee 3
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=32
        local.tee 4
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.const 4
        i32.sub
        i32.load
        local.tee 3
        i32.store
        local.get 3
        local.get 2
        i32.store offset=12
        local.get 0
        local.get 0
        i32.load offset=40
        i32.const 1
        i32.sub
        i32.store offset=40
      end
      local.get 0
      local.get 0
      i32.load offset=76
      local.get 5
      i32.sub
      i32.store offset=76
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=120
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=80
            i32.const 1
            i32.sub
            i32.store offset=80
            local.get 0
            local.get 0
            i32.load offset=84
            local.get 5
            i32.sub
            i32.store offset=84
            local.get 1
            i32.load8_u offset=121
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i32.load8_u offset=121
          br_if 1 (;@2;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 1)
          drop
          local.get 1
          i32.load offset=116
          i32.const -1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          local.get 1
          i32.load
          i32.load offset=36
          call_indirect (type 1)
          i32.store offset=116
        end
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        drop
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=68
        i32.load16_u offset=4
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=32
          i32.load16_u offset=4
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load8_u offset=120
          br_if 1 (;@2;)
          local.get 1
          i32.atomic.load offset=4
          br_if 1 (;@2;)
          local.get 0
          i32.const 44
          i32.add
          local.get 1
          i32.const 32
          i32.add
          local.get 1
          call $fn_2167
          local.get 1
          i32.load offset=68
          i32.load16_u offset=4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 60
        i32.add
        local.get 1
        i32.const 68
        i32.add
        call $fn_2166
      end
      return
    end
    unreachable)
  ;; Function 6113
  ;; Public source: void SkTIntroSort<GrGpuResource*, bool (GrGpuResource* const&, GrGpuResource* const&)>(int, GrGpuResource**, int, bool  const(&)(GrGpuResource* const&, GrGpuResource* const&)) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_6113 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 32
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.set 5
            global.get 0
            i32.const 16
            i32.sub
            local.tee 8
            global.set 0
            local.get 1
            local.tee 4
            i32.const 4
            i32.sub
            local.set 7
            local.get 2
            local.tee 6
            i32.const 2
            i32.ge_u
            if  ;; label = @5
              local.get 6
              i32.const 1
              i32.shr_u
              local.set 3
              loop  ;; label = @6
                local.get 8
                local.get 7
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 10
                i32.store offset=8
                local.get 6
                local.get 3
                local.tee 2
                local.tee 0
                i32.const 1
                i32.shl
                local.tee 1
                i32.ge_u
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      i32.const 8
                      i32.add
                      local.get 7
                      local.get 1
                      local.get 6
                      i32.ge_u
                      if (result i32)  ;; label = @10
                        local.get 1
                      else
                        local.get 4
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 0
                        i32.const 4
                        i32.sub
                        local.get 0
                        local.get 5
                        call_indirect (type 3)
                        local.get 1
                        i32.or
                      end
                      local.tee 0
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 1
                      local.get 5
                      call_indirect (type 3)
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 1
                      i32.load
                      i32.store
                      local.get 0
                      local.set 2
                      local.get 0
                      i32.const 1
                      i32.shl
                      local.tee 1
                      local.get 6
                      i32.le_u
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 8
                  i32.load offset=8
                  local.set 10
                end
                local.get 7
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                local.get 10
                i32.store
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 4
                i32.load
                local.set 0
                local.get 4
                local.get 4
                local.get 6
                i32.const 2
                i32.shl
                i32.add
                local.tee 1
                i32.load
                local.tee 3
                i32.store
                local.get 1
                local.get 0
                i32.store
                local.get 8
                local.get 3
                i32.store offset=12
                i32.const 2
                local.set 1
                i32.const 1
                local.set 2
                local.get 6
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 4
                  local.get 3
                  i32.store
                  br 2 (;@5;)
                end
                loop  ;; label = @7
                  local.get 7
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 7
                  local.get 1
                  local.get 6
                  i32.ge_u
                  if (result i32)  ;; label = @8
                    local.get 1
                  else
                    local.get 4
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 0
                    i32.const 4
                    i32.sub
                    local.get 0
                    local.get 5
                    call_indirect (type 3)
                    local.get 1
                    i32.or
                  end
                  local.tee 0
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.store
                  local.get 0
                  local.set 2
                  local.get 0
                  i32.const 1
                  i32.shl
                  local.tee 1
                  local.get 6
                  i32.le_u
                  br_if 0 (;@7;)
                end
                local.get 7
                local.get 0
                i32.const 2
                i32.ge_u
                if (result i32)  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      local.get 0
                      i32.const 1
                      i32.shr_u
                      local.tee 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 2
                      local.get 8
                      i32.const 12
                      i32.add
                      local.get 5
                      call_indirect (type 3)
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 0
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 2
                      i32.load
                      i32.store
                      local.get 0
                      i32.const 3
                      i32.gt_u
                      local.get 1
                      local.set 0
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 8
                  i32.load offset=12
                  local.set 3
                  local.get 1
                else
                  local.get 0
                end
                i32.const 2
                i32.shl
                i32.add
                local.get 3
                i32.store
                local.get 6
                i32.const 1
                i32.sub
                local.tee 6
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.const 16
            i32.add
            global.set 0
            br 3 (;@1;)
          end
          local.get 9
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.const 2
          i32.sub
          i32.const -4
          i32.and
          i32.add
          local.tee 4
          i32.load
          local.tee 5
          i32.store offset=12
          local.get 4
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.tee 6
          i32.load
          i32.store
          local.get 6
          local.get 5
          i32.store
          local.get 1
          local.tee 5
          local.set 4
          loop  ;; label = @4
            local.get 4
            local.get 9
            i32.const 12
            i32.add
            local.get 3
            call_indirect (type 3)
            if  ;; label = @5
              local.get 4
              i32.load
              local.set 7
              local.get 4
              local.get 5
              i32.load
              i32.store
              local.get 5
              local.get 7
              i32.store
              local.get 5
              i32.const 4
              i32.add
              local.set 5
            end
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 5
          i32.load
          local.set 4
          local.get 5
          local.get 6
          i32.load
          i32.store
          local.get 6
          local.get 4
          i32.store
          local.get 0
          i32.const 1
          i32.sub
          local.tee 0
          local.get 1
          local.get 5
          local.get 1
          i32.sub
          i32.const 2
          i32.shr_s
          local.tee 4
          local.get 3
          call $fn_6113
          local.get 1
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          i32.const 2
          i32.shl
          i32.add
          local.set 1
          local.get 2
          local.get 4
          i32.sub
          local.tee 2
          i32.const 33
          i32.ge_s
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      local.set 2
      local.get 1
      i32.const 4
      i32.add
      local.set 5
      local.get 1
      local.set 4
      loop  ;; label = @2
        local.get 5
        local.get 4
        local.get 3
        call_indirect (type 3)
        if  ;; label = @3
          local.get 9
          local.get 4
          i32.load offset=4
          i32.store offset=8
          local.get 5
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 4
              i32.const 4
              i32.sub
              local.tee 0
              i32.load
              i32.store
              local.get 0
              local.get 1
              i32.le_u
              br_if 0 (;@5;)
              local.get 4
              i32.const 8
              i32.sub
              local.set 6
              local.get 0
              local.set 4
              local.get 9
              i32.const 8
              i32.add
              local.get 6
              local.get 3
              call_indirect (type 3)
              br_if 1 (;@4;)
            end
          end
          local.get 0
          local.get 9
          i32.load offset=8
          i32.store
        end
        local.get 5
        local.tee 4
        i32.const 4
        i32.add
        local.tee 5
        local.get 2
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6114
  ;; Public source: GrResourceCache::insertResource(GrGpuResource*) | src/gpu/ganesh/GrResourceCache.cpp | match: exact
  (func $fn_6114 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    local.get 0
    call $fn_3707
    i32.store offset=16
    local.get 0
    i32.load offset=40
    local.set 2
    local.get 0
    i32.const 28
    i32.add
    call $fn_238
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load offset=40
    i32.const 2
    i32.shl
    i32.add
    i32.const 4
    i32.sub
    local.get 1
    i32.store
    local.get 1
    local.get 2
    i32.store offset=12
    local.get 1
    i32.load offset=116
    local.tee 2
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.tee 2
      i32.store offset=116
    end
    local.get 0
    local.get 0
    i32.load offset=76
    local.get 2
    i32.add
    i32.store offset=76
    local.get 1
    i32.load8_u offset=120
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=80
      i32.const 1
      i32.add
      i32.store offset=80
      local.get 0
      local.get 0
      i32.load offset=84
      local.get 2
      i32.add
      i32.store offset=84
    end
    local.get 1
    i32.load8_u offset=121
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      drop
    end
    local.get 0
    call $fn_1587)
  ;; Function 6115
  (func $fn_6115 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    call $fn_3708
    block  ;; label = @1
      i32.const 1870684
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1870684
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 28
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i64.const 0
      i64.store offset=4 align=4
      local.get 1
      i32.const 4
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=24
      local.get 1
      i32.const 0
      i32.store8 offset=20
      local.get 1
      i32.const 1
      i32.store offset=16
      i32.const 1870680
      local.get 1
      i32.store
      i32.const 1870684
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1870680
    i32.load
    local.tee 3
    i32.const 16
    i32.add
    local.set 4
    local.get 3
    i32.const 1
    i32.atomic.rmw.sub offset=16
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      call $fn_253
    end
    local.get 0
    i32.const 120
    i32.add
    local.set 1
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.set 6
      loop  ;; label = @2
        local.get 6
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 2
          call $via_path_contains_1066
          br 2 (;@1;)
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      i32.const 1
      call $fn_255
    end
    local.get 1
    i32.const 12
    i32.add
    call $fn_339
    drop
    local.get 1
    i32.load offset=4
    local.tee 3
    if  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      local.get 3
      i32.const 3
      i32.shl
      i32.add
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          call $fn_241
        end
        local.get 2
        i32.const 8
        i32.add
        local.tee 2
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 1
      i32.load
      call $free_if_nonzero_208
    end
    block  ;; label = @1
      i32.const 1870676
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1870676
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 28
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i64.const 0
      i64.store offset=4 align=4
      local.get 1
      i32.const 4
      i32.store
      local.get 1
      i32.const 0
      i32.store offset=24
      local.get 1
      i32.const 0
      i32.store8 offset=20
      local.get 1
      i32.const 1
      i32.store offset=16
      i32.const 1870672
      local.get 1
      i32.store
      i32.const 1870676
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1870672
    i32.load
    local.tee 1
    i32.const 16
    i32.add
    local.set 4
    local.get 1
    i32.const 1
    i32.atomic.rmw.sub offset=16
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      call $fn_253
    end
    local.get 0
    i32.const 92
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.set 6
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 6
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 3
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 2
          call $via_path_contains_1066
          br 2 (;@1;)
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      i32.const 1
      call $fn_255
    end
    local.get 3
    i32.const 12
    i32.add
    call $fn_339
    drop
    local.get 3
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 3
      i32.load
      local.tee 2
      local.get 1
      i32.const 52
      i32.mul
      i32.add
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=36
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 5
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 5
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 2
        i32.load
        local.tee 1
        local.get 2
        i32.const 4
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 1
          call $free_if_nonzero_208
        end
        local.get 2
        i32.const 52
        i32.add
        local.tee 2
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      i32.load
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=68
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 3
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 3
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.sub
          local.set 7
          local.get 2
          i32.const 24
          i32.sub
          local.set 8
          local.get 2
          i32.const 16
          i32.sub
          local.set 9
          local.get 2
          i32.const 8
          i32.sub
          local.set 10
          local.get 2
          local.get 3
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const 3
            i32.shl
            local.tee 4
            i32.sub
            local.tee 12
            local.get 8
            local.get 4
            i32.sub
            local.tee 13
            local.get 9
            local.get 4
            i32.sub
            local.tee 14
            local.get 10
            local.get 4
            i32.sub
            local.tee 4
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.const 44
    i32.add
    call $fn_3847
    local.get 0
    i32.const 28
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 12
    i32.add
    call $fn_264
    drop
    local.get 0)
  ;; Function 6116
  (func $fn_6116 (type 36) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 12
      local.get 12
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=96
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.load offset=8
      local.tee 12
      i32.load offset=8
      local.get 3
      i32.load offset=88
      i32.ne
      br_if 0 (;@1;)
      local.get 12
      i32.load offset=120
      i32.load offset=52
      local.tee 12
      local.get 4
      i32.load
      i32.lt_s
      br_if 0 (;@1;)
      local.get 12
      local.get 4
      i32.load offset=4
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 264
      call $allocate_or_abort_207
      local.set 10
      local.get 11
      local.get 4
      i64.load align=4
      i64.store offset=24
      local.get 1
      i32.load
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.set 4
      local.get 11
      local.get 9
      i64.load align=4
      local.tee 13
      i64.store offset=16
      local.get 11
      local.get 11
      i64.load offset=24
      i64.store offset=8
      local.get 11
      local.get 13
      i64.store
      global.get 0
      i32.const 32
      i32.sub
      local.tee 9
      global.set 0
      local.get 9
      local.get 11
      i64.load offset=8 align=4
      local.tee 14
      i64.store offset=24
      local.get 9
      local.get 11
      i64.load align=4
      local.tee 13
      i64.store offset=16
      local.get 9
      local.get 14
      i64.store offset=8
      local.get 9
      local.get 13
      i64.store
      local.get 10
      i32.const 72
      i32.add
      local.get 2
      local.get 3
      local.get 9
      i32.const 8
      i32.add
      local.get 7
      local.get 8
      i32.const 0
      i32.const 1
      local.get 9
      call $fn_3713
      local.get 10
      i32.const 1848572
      i32.store
      i32.const 1848656
      i32.store
      local.get 10
      i64.const 0
      i64.store offset=20 align=4
      local.get 10
      local.get 10
      i32.const 20
      i32.add
      i32.store offset=16
      local.get 10
      local.get 4
      i32.eqz
      i32.store8 offset=13
      local.get 10
      i32.const 1
      i32.store8 offset=12
      local.get 10
      local.get 6
      i32.store offset=8
      local.get 10
      local.get 5
      i32.store8 offset=4
      local.get 10
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=52 align=4
      local.get 10
      i32.load offset=180
      i32.const 3
      i32.eq
      if  ;; label = @2
        local.get 10
        local.get 10
        i32.load offset=84
        i32.const 1
        i32.or
        i32.store offset=84
      end
      local.get 9
      i32.const 32
      i32.add
      global.set 0
    end
    local.get 0
    local.get 10
    i32.store
    local.get 11
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6117
  ;; Public source: skia_private::THashTable<GrTextureProxy*, skgpu::UniqueKey, SkTDynamicHash<GrTextureProxy, skgpu::UniqueKey, GrUniquelyKeyedProxyRegistry::UniquelyKeyedProxyHashTraits>::AdaptedTraits>::removeIfExists(skgpu::UniqueKey const&) | src/gpu/ganesh/GrProxyProvider.cpp (shared by several files) | match: exact
  (func $fn_6117 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    i32.const 1
    local.get 1
    i32.load
    i32.load
    local.tee 2
    local.get 2
    i32.const 1
    i32.le_u
    select
    local.tee 6
    local.get 3
    i32.const 1
    i32.sub
    i32.and
    local.set 2
    loop  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.tee 5
      i32.load
      local.set 4
      local.get 4
      i32.eqz
      if  ;; label = @2
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 6
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          i32.load offset=4
          local.tee 4
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.set 3
          local.get 1
          i32.load
          local.tee 4
          i64.load align=1
          local.get 3
          i32.load
          local.tee 5
          i64.load align=1
          i64.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=4
            local.set 3
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=4
          local.set 3
          local.get 4
          i32.const 8
          i32.add
          local.get 5
          i32.const 8
          i32.add
          local.get 4
          i32.load16_u offset=6
          i32.const 2
          i32.shl
          call $fn_219
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          i32.store
          local.get 0
          i32.load offset=8
          local.tee 7
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.set 5
          local.get 7
          local.get 2
          local.get 3
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.tee 1
          i32.const 3
          i32.shl
          i32.add
          local.set 6
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load
              local.tee 8
              if  ;; label = @6
                local.get 2
                local.set 4
                local.get 3
                i32.const 1
                i32.sub
                local.set 9
                local.get 1
                local.set 2
                loop  ;; label = @7
                  local.get 4
                  local.get 8
                  local.get 9
                  i32.and
                  local.tee 1
                  i32.gt_s
                  local.get 1
                  local.get 2
                  i32.ge_s
                  local.tee 10
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 4
                    i32.le_s
                    br_if 3 (;@5;)
                    local.get 1
                    local.get 4
                    i32.lt_s
                    local.get 10
                    i32.or
                    i32.eqz
                    br_if 3 (;@5;)
                  end
                  local.get 7
                  local.get 2
                  local.get 3
                  i32.const 0
                  local.get 2
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 6
                  i32.load
                  local.tee 8
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              i32.load
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.store
              end
              local.get 3
              i32.const 5
              i32.ge_s
              if  ;; label = @6
                local.get 0
                i32.load
                i32.const 2
                i32.shl
                local.get 3
                i32.gt_s
                br_if 4 (;@2;)
                local.get 0
                local.get 3
                i32.const 1
                i32.shr_u
                call $fn_3710
              end
              return
            end
            local.get 2
            local.get 4
            i32.ne
            if  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load
                if  ;; label = @7
                  local.get 5
                  local.get 6
                  i32.load offset=4
                  i32.store offset=4
                  local.get 0
                  i32.load offset=8
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 5
                local.get 6
                i32.load offset=4
                i32.store offset=4
              end
              local.get 5
              local.get 8
              i32.store
              local.get 0
              i32.load offset=4
              local.set 3
            end
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.set 5
            local.get 7
            local.get 2
            local.get 3
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.tee 1
            i32.const 3
            i32.shl
            i32.add
            local.set 6
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 2
        local.get 3
        i32.const 0
        local.get 2
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 2
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.lt_s
        br_if 1 (;@1;)
      end
    end)
  ;; Function 6118
  (func $fn_6118 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 8
    i32.add
    local.set 5
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 5
      call $fn_435
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 1
      i32.load
      i32.load
      local.tee 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 8
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load offset=20
        local.get 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 2
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 0
          i32.atomic.store8
          i32.const 0
          return
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.get 8
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 3
            local.get 3
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.set 6
            local.get 1
            i32.load
            local.tee 3
            i64.load align=1
            local.get 6
            i32.load
            local.tee 6
            i64.load align=1
            i64.ne
            br_if 0 (;@4;)
            local.get 3
            i32.const 8
            i32.add
            local.get 6
            i32.const 8
            i32.add
            local.get 3
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 2
          local.get 4
          local.get 0
          i32.load offset=16
          local.tee 3
          i32.const 0
          local.get 4
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 4
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 3
          i32.lt_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 2
      i32.load offset=4
      local.set 2
    end
    local.get 5
    i32.const 0
    i32.atomic.store8
    local.get 2)
  ;; Function 6119
  (func $fn_6119 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.get 1
      call $fn_2737
    end)
  ;; Function 6120
  (func $fn_6120 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 0
    i32.load offset=4
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 4
    i32.store offset=4
    local.get 3
    i32.const 8
    i32.add
    local.get 3
    i32.const 4
    i32.add
    local.get 2
    i32.const 68
    i32.add
    call $fn_6124
    block  ;; label = @1
      local.get 3
      i32.load offset=4
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=4
    local.tee 0
    i32.const 8
    i32.add
    local.set 2
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      call $fn_435
    end
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 0
    i32.const 12
    i32.add
    local.set 1
    local.get 0
    i32.load offset=16
    local.tee 4
    i32.const 3
    i32.mul
    local.get 0
    i32.load offset=12
    i32.const 2
    i32.shl
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.const 4
      local.get 4
      i32.const 1
      i32.shl
      local.get 4
      i32.const 0
      i32.le_s
      select
      call $fn_3710
    end
    local.get 1
    local.get 3
    i32.const 12
    i32.add
    call $fn_3709
    local.get 2
    i32.const 0
    i32.atomic.store8
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6121
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_6121 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    drop
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6122
  (func $fn_6122 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    local.get 5
    i32.store offset=12
    local.get 0
    i32.const 104
    i32.add
    local.get 4
    i32.const 12
    i32.add
    local.get 2
    call $fn_3712
    block  ;; label = @1
      local.get 4
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $fn_241
    end
    local.get 1
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 0
    i32.const 1848932
    i32.load
    local.tee 2
    i32.store
    local.get 0
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1848936
    i32.load
    i32.store
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=8
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=56
    call_indirect (type 1)
    i32.load offset=12
    local.set 2
    local.get 0
    i32.const 0
    i32.store8 offset=6
    local.get 0
    i32.const 0
    i32.store8 offset=5
    local.get 0
    local.get 2
    i32.store8 offset=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0
    i32.const 0
    i32.store offset=24
    block  ;; label = @1
      local.get 4
      i32.load offset=8
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $fn_241
    end
    local.get 1
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 32
    i32.add
    local.tee 1
    i32.const 1848940
    i32.load
    local.tee 2
    i32.store
    local.get 1
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1848944
    i32.load
    i32.store
    local.get 1
    local.get 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=8
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.load offset=8
    i32.const 0
    i32.ne
    i32.store8 offset=4
    local.get 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=8
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.load offset=8
    local.set 2
    local.get 1
    i64.const 0
    i64.store offset=20 align=4
    local.get 1
    local.get 1
    i32.const 20
    i32.add
    i32.store offset=16
    local.get 1
    local.get 3
    i32.store8 offset=13
    local.get 1
    i32.const 1
    i32.store8 offset=12
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 1
    local.get 1
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.tee 3
    i32.add
    i32.load offset=8
    local.tee 2
    i32.load offset=68
    i32.load16_u offset=4
    if (result i32)  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.tee 2
      local.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=112
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 2
        i32.load offset=16
      else
        i32.const 0
      end
      i32.load offset=32
      local.tee 6
      i32.load offset=4
      local.tee 3
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      i32.load offset=60
      local.set 2
      local.get 1
      local.get 3
      i32.store offset=60
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 6
      local.get 1
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=8
      call $fn_6120
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
    else
      local.get 3
    end
    local.get 1
    i32.add
    local.tee 2
    i32.load offset=108
    i32.const 3
    i32.eq
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=12
      i32.const 1
      i32.or
      i32.store offset=12
    end
    local.get 1
    local.set 2
    block  ;; label = @1
      local.get 4
      i32.load offset=4
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    local.get 0
    i32.const 1848756
    i32.store
    i32.const 1848884
    i32.store
    local.get 2
    i32.const 1848800
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6123
  (func $fn_6123 (type 66) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 12
    global.set 0
    local.get 12
    local.get 4
    i64.load align=4
    local.tee 13
    i64.store offset=120
    local.get 12
    local.get 11
    i64.load align=4
    local.tee 14
    i64.store offset=112
    local.get 12
    local.get 13
    i64.store offset=48
    local.get 12
    local.get 14
    i64.store offset=40
    local.get 0
    i32.const 104
    i32.add
    local.get 2
    local.get 3
    local.get 12
    i32.const 48
    i32.add
    local.get 7
    i32.const 1
    local.get 8
    local.get 9
    local.get 12
    i32.const 40
    i32.add
    call $fn_3713
    local.get 12
    local.get 13
    i64.store offset=80
    local.get 12
    local.get 14
    i64.store offset=72
    local.get 12
    local.get 13
    i64.store offset=32
    local.get 12
    local.get 14
    i64.store offset=24
    local.get 12
    i32.const 0
    i32.store offset=104
    local.get 0
    i32.const 1848932
    i32.load
    local.tee 2
    i32.store
    local.get 0
    local.get 2
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1848936
    i32.load
    i32.store
    local.get 0
    i32.const 0
    i32.store8 offset=6
    local.get 0
    i32.const 0
    i32.store8 offset=5
    local.get 0
    local.get 5
    i32.store8 offset=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    local.set 2
    block  ;; label = @1
      local.get 12
      i32.load offset=104
      local.tee 0
      local.get 12
      i32.const 88
      i32.add
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 3
      local.get 0
      local.get 0
      i32.load
      local.get 3
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 12
    local.get 13
    i64.store offset=64
    local.get 12
    local.get 14
    i64.store offset=56
    local.get 12
    local.get 13
    i64.store offset=16
    local.get 12
    local.get 14
    i64.store offset=8
    local.get 12
    i32.const 0
    i32.store offset=104
    local.get 2
    i32.const 32
    i32.add
    local.tee 0
    i32.const 1848940
    i32.load
    local.tee 3
    i32.store
    local.get 0
    local.get 3
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.const 1848944
    i32.load
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    local.get 0
    i32.const 20
    i32.add
    i32.store offset=16
    local.get 0
    local.get 10
    i32.store8 offset=13
    local.get 0
    i32.const 1
    i32.store8 offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 6
    i32.store8 offset=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    local.tee 3
    i32.load offset=108
    i32.const 3
    i32.eq
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load offset=12
      i32.const 1
      i32.or
      i32.store offset=12
    end
    local.get 0
    local.set 3
    block  ;; label = @1
      local.get 12
      i32.load offset=104
      local.tee 0
      local.get 12
      i32.const 88
      i32.add
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 5
      local.get 0
      local.get 0
      i32.load
      local.get 5
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 2
    i32.const 1848756
    i32.store
    i32.const 1848884
    i32.store
    local.get 3
    i32.const 1848800
    i32.store
    block  ;; label = @1
      local.get 2
      i32.load8_s offset=4
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=17
      i32.const 64
      i32.and
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load offset=116
      i32.const 4
      i32.or
      i32.store offset=116
    end
    local.get 12
    i32.const 128
    i32.add
    global.set 0
    local.get 2)
  ;; Function 6124
  (func $fn_6124 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load
    local.set 0
    local.get 1
    i32.load
    local.set 4
    local.get 1
    i32.const 0
    i32.store
    local.get 3
    local.get 4
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=68
      i32.load16_u offset=4
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      call $fn_1586
    end
    local.get 0
    i32.const 16
    i32.add
    local.get 2
    call $fn_655
    local.get 3
    i32.load offset=12
    local.set 2
    local.get 3
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=60
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=60
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6125
  ;; Public source: GrTextureProxy::ProxiesAreCompatibleAsDynamicState(GrSurfaceProxy const*, GrSurfaceProxy const*) | src/gpu/ganesh/GrTextureProxy.cpp | match: exact
  (func $fn_6125 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=108
    local.get 1
    i32.load offset=108
    i32.eq
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      local.get 1
      i32.const 16
      i32.add
      call $fn_2228
    else
      i32.const 0
    end)
  ;; Function 6126
  (func $fn_6126 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load
    local.set 5
    local.get 1
    i32.const 0
    i32.store
    local.get 4
    local.get 5
    i32.store offset=12
    local.get 0
    i32.const 72
    i32.add
    local.get 4
    i32.const 12
    i32.add
    local.get 2
    call $fn_3712
    block  ;; label = @1
      local.get 4
      i32.load offset=12
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    local.get 0
    i32.const 1848572
    i32.store
    i32.const 1848656
    i32.store
    local.get 0
    local.get 0
    i32.load offset=80
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.load offset=8
    i32.const 0
    i32.ne
    i32.store8 offset=4
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    i32.add
    i32.load offset=8
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.load offset=8
    local.set 1
    local.get 0
    i64.const 0
    i64.store offset=20 align=4
    local.get 0
    local.get 0
    i32.const 20
    i32.add
    i32.store offset=16
    local.get 0
    local.get 3
    i32.store8 offset=13
    local.get 0
    i32.const 1
    i32.store8 offset=12
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 0
    local.get 0
    i32.load
    i32.const 12
    i32.sub
    i32.load
    local.tee 2
    i32.add
    i32.load offset=8
    local.tee 1
    i32.load offset=68
    i32.load16_u offset=4
    if (result i32)  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=48
      call_indirect (type 1)
      local.tee 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=112
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=16
      else
        i32.const 0
      end
      i32.load offset=32
      local.tee 3
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.load offset=60
      local.set 1
      local.get 0
      local.get 2
      i32.store offset=60
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 3
      local.get 0
      local.get 0
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      i32.load offset=8
      call $fn_6120
      local.get 0
      i32.load
      i32.const 12
      i32.sub
      i32.load
    else
      local.get 2
    end
    local.get 0
    i32.add
    local.tee 1
    i32.load offset=108
    i32.const 3
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.or
      i32.store offset=12
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6127
  ;; Public source: GrSurfaceProxyPriv::exactify() | src/gpu/ganesh/GrSurfaceProxy.cpp | match: exact
  (func $fn_6127 (type 0) (param i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load
    local.tee 3
    i32.load offset=128
    i32.const 1
    i32.ne
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 3
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 140
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i64.load offset=120
        local.tee 4
        i64.store offset=8
        local.get 1
        local.get 4
        i64.store offset=24
        local.get 1
        i32.const 16
        i32.add
        local.tee 2
        local.get 1
        i32.const 8
        i32.add
        call $fn_1427
        local.get 0
        i32.load
        local.set 3
        local.get 2
      end
      local.set 2
      local.get 3
      local.get 2
      i64.load align=4
      i64.store offset=120
      local.get 0
      i32.load
      i32.const 1
      i32.store offset=128
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6128
  ;; Public source: GrSurfaceProxy::GrSurfaceProxy(GrBackendFormat const&, SkISize, SkBackingFit, skgpu::Budgeted, skgpu::Protected, GrInternalSurfaceFlags, GrSurfaceProxy::UseAllocator, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/gpu/ganesh/GrSurfaceProxy.cpp | match: exact
  (func $fn_6128 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i64)
    local.get 0
    local.get 6
    i32.store offset=12
    local.get 0
    i64.const 1
    i64.store offset=4 align=4
    local.get 0
    i32.const 1848516
    i32.store
    local.get 0
    i32.const 16
    i32.add
    local.get 1
    call $fn_841
    drop
    local.get 2
    i64.load align=4
    local.set 9
    local.get 0
    local.get 7
    i32.store offset=136
    local.get 0
    local.get 4
    i32.store8 offset=132
    local.get 0
    local.get 3
    i32.store offset=128
    local.get 0
    local.get 9
    i64.store offset=120
    call $fn_6104
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=172
    local.get 0
    local.get 5
    i32.store8 offset=171
    local.get 0
    i32.const 0
    i32.store8 offset=170
    local.get 0
    i32.const 0
    i32.store16 offset=168
    local.get 0
    i32.const 0
    i32.store offset=160
    local.get 0
    local.get 1
    i32.store offset=140
    local.get 8
    i32.load offset=4
    local.tee 1
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      local.get 8
      i32.load
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.or
            local.tee 3
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 8
            local.get 0
            local.get 3
            i32.const 2147483647
            i32.sub
            i32.store offset=184
            local.get 0
            local.get 8
            i32.store offset=176
            local.get 0
            local.get 1
            i32.store offset=180
            br 1 (;@3;)
          end
          local.get 0
          i32.const 176
          i32.add
          local.set 8
          local.get 0
          local.get 1
          i32.store8 offset=187
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 2
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 8
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      i32.const -1
      i32.store offset=188
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 6129
  ;; Initial table slot: 8594
  (func $fn_6129 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 511
    i32.store offset=12
    local.get 2
    local.get 0
    i32.load offset=8
    i32.load8_u offset=100
    i32.store8 offset=8
    local.get 0
    i32.load offset=8
    i32.load8_u offset=99
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 383
      i32.store offset=12
    end
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.load offset=120
      i32.load8_u offset=21
      i32.const 16
      i32.and
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 1
      i32.load offset=52
      local.tee 1
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 0
      i32.ne
    end
    local.set 3
    i32.const 112
    call $allocate_or_abort_207
    local.tee 1
    i64.const 4294967296
    i64.store offset=12 align=4
    local.get 1
    i64.const 0
    i64.store offset=4 align=4
    local.get 1
    local.get 0
    i32.store
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=20 align=4
    local.get 2
    i64.load offset=8 align=4
    local.set 4
    local.get 1
    i64.const 0
    i64.store offset=44 align=4
    local.get 1
    local.get 4
    i64.store offset=36 align=4
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=56 align=8
    local.get 1
    i32.const 0
    i32.store8 offset=72
    local.get 1
    i32.const 1
    i32.store offset=84
    local.get 1
    i64.const 0
    i64.store offset=76 align=4
    local.get 1
    local.get 3
    i32.store8 offset=73
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=88 align=8
    local.get 1
    i32.const 0
    i32.store offset=104
    local.get 0
    i32.load offset=36
    local.set 3
    local.get 0
    local.get 1
    i32.store offset=36
    local.get 3
    if  ;; label = @1
      local.get 3
      call $fn_2751
      call $free
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 6130
  ;; Public source: skgpu::ganesh::AtlasTextOp::Make(skgpu::ganesh::SurfaceDrawContext*, sktext::gpu::AtlasSubRun const*, GrClip const*, SkMatrix const&, SkPoint, SkPaint const&, sk_sp<SkRefCnt>&&) | src/gpu/ganesh/ops/AtlasTextOp.cpp | match: likely
  (func $fn_6130 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 i64 i64 v128 v128)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 8
    global.set 0
    local.get 5
    f32.load offset=4
    local.set 18
    local.get 5
    f32.load
    local.set 17
    local.get 8
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=176
    local.get 8
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=160 align=8
    local.get 8
    local.get 4
    v128.load align=4
    v128.store offset=144 align=8
    local.get 8
    local.get 8
    i32.const 144
    i32.add
    local.get 17
    local.get 18
    call $fn_867
    local.tee 11
    i64.load offset=32 align=4
    i64.store offset=136
    local.get 8
    local.get 11
    v128.load offset=16 align=4
    v128.store offset=120 align=8
    local.get 8
    local.get 11
    v128.load align=4
    v128.store offset=104 align=8
    local.get 8
    i32.const 84
    i32.add
    local.get 2
    local.get 8
    i32.const 104
    i32.add
    local.get 2
    i32.load
    i32.load offset=40
    call_indirect (type 4)
    block  ;; label = @1
      block  ;; label = @2
        local.get 8
        f32.load offset=88
        local.get 8
        f32.load offset=96
        f32.lt
        if  ;; label = @3
          local.get 8
          f32.load offset=92
          local.get 8
          f32.load offset=100
          f32.lt
          br_if 1 (;@2;)
        end
        local.get 0
        i64.const 0
        i64.store align=4
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.load8_u offset=84
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            i64.load offset=120
            local.set 24
            local.get 8
            local.get 8
            v128.load offset=88 align=4
            v128.store offset=48 align=8
            local.get 3
            i32.eqz
            if  ;; label = @5
              local.get 8
              f32.load offset=48
              local.tee 17
              f32.const 0x0p+0 (;=0;)
              local.get 17
              f32.const 0x0p+0 (;=0;)
              f32.gt
              select
              local.get 8
              f32.load offset=56
              local.tee 18
              local.get 24
              i32.wrap_i64
              f32.convert_i32_s
              local.tee 17
              local.get 17
              local.get 18
              f32.gt
              select
              f32.lt
              i32.eqz
              br_if 3 (;@2;)
              local.get 8
              f32.load offset=52
              local.tee 17
              f32.const 0x0p+0 (;=0;)
              local.get 17
              f32.const 0x0p+0 (;=0;)
              f32.gt
              select
              local.get 8
              f32.load offset=60
              local.tee 18
              local.get 24
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              f32.convert_i32_s
              local.tee 17
              local.get 17
              local.get 18
              f32.gt
              select
              f32.lt
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 8
            i32.const 144
            i32.add
            local.get 3
            local.get 8
            i32.const 48
            i32.add
            i32.const 0
            local.get 3
            i32.load
            i32.load offset=16
            call_indirect (type 6)
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                i32.load offset=144
                br_table 0 (;@6;) 1 (;@5;) 4 (;@2;) 3 (;@3;)
              end
              local.get 8
              i32.load8_u offset=201
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 8
              i32.load offset=196
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
              local.get 8
              f32.load offset=148
              local.tee 17
              f64.promote_f32
              f64.const 0x1p-1 (;=0.5;)
              f64.add
              f64.floor
              f32.demote_f64
              local.set 21
              local.get 8
              f32.load offset=160
              local.set 22
              local.get 8
              f32.load offset=156
              local.set 23
              local.get 8
              f32.load offset=152
              local.set 19
              block  ;; label = @6
                local.get 8
                i32.load8_u offset=200
                i32.eqz
                if  ;; label = @7
                  local.get 22
                  f64.promote_f32
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  f32.demote_f64
                  local.set 17
                  local.get 23
                  f64.promote_f32
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  f32.demote_f64
                  local.set 20
                  local.get 19
                  f64.promote_f32
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  f32.demote_f64
                  local.set 18
                  br 1 (;@6;)
                end
                local.get 21
                local.get 17
                f32.sub
                f32.abs
                f32.const 0x1.0624dep-10 (;=0.001;)
                f32.le
                i32.eqz
                br_if 2 (;@4;)
                local.get 19
                f64.promote_f32
                f64.const 0x1p-1 (;=0.5;)
                f64.add
                f64.floor
                f32.demote_f64
                local.tee 18
                local.get 19
                f32.sub
                f32.abs
                f32.const 0x1.0624dep-10 (;=0.001;)
                f32.le
                i32.eqz
                br_if 2 (;@4;)
                local.get 23
                f64.promote_f32
                f64.const 0x1p-1 (;=0.5;)
                f64.add
                f64.floor
                f32.demote_f64
                local.tee 20
                local.get 23
                f32.sub
                f32.abs
                f32.const 0x1.0624dep-10 (;=0.001;)
                f32.le
                i32.eqz
                br_if 2 (;@4;)
                local.get 22
                f64.promote_f32
                f64.const 0x1p-1 (;=0.5;)
                f64.add
                f64.floor
                f32.demote_f64
                local.tee 17
                local.get 22
                f32.sub
                f32.abs
                f32.const 0x1.0624dep-10 (;=0.001;)
                f32.le
                i32.eqz
                br_if 3 (;@3;)
              end
              local.get 17
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 17
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 17
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 17
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              local.set 15
              local.get 20
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 20
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 17
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 17
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              local.set 9
              local.get 18
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 18
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 17
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 17
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              local.set 12
              local.get 21
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              local.get 21
              f32.const 0x1.fffffep+30 (;=2.14748e+09;)
              f32.lt
              select
              local.tee 17
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              local.get 17
              f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
              f32.gt
              select
              i32.trunc_sat_f32_s
              local.set 11
              block  ;; label = @6
                local.get 8
                f32.load offset=48
                local.tee 19
                local.get 8
                f32.load offset=56
                local.tee 20
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                f32.load offset=52
                local.tee 18
                local.get 8
                f32.load offset=60
                local.tee 17
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 20
                local.get 9
                f32.convert_i32_s
                f32.le
                i32.eqz
                br_if 0 (;@6;)
                local.get 19
                local.get 11
                f32.convert_i32_s
                f32.ge
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                i64.extend_i32_s
                local.get 11
                i64.extend_i32_s
                i64.sub
                local.tee 25
                i64.const 0
                i64.le_s
                br_if 0 (;@6;)
                local.get 15
                i64.extend_i32_s
                local.get 12
                i64.extend_i32_s
                i64.sub
                local.tee 24
                i64.const 0
                i64.le_s
                br_if 0 (;@6;)
                local.get 24
                local.get 25
                i64.or
                i64.const 2147483647
                i64.gt_u
                br_if 0 (;@6;)
                local.get 18
                local.get 12
                f32.convert_i32_s
                f32.ge
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 3
                local.get 17
                local.get 15
                f32.convert_i32_s
                f32.le
                br_if 3 (;@3;)
              end
              i32.const 0
              local.set 3
              local.get 15
              local.set 16
              local.get 9
              local.set 13
              local.get 12
              local.set 14
              local.get 11
              local.set 10
              br 2 (;@3;)
            end
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
        end
        local.get 8
        i32.const 1
        i32.store8 offset=60
        local.get 8
        i32.const 0
        i32.store offset=56
        local.get 8
        i64.const 0
        i64.store offset=48 align=4
        local.get 8
        i32.const 874524
        v128.load align=4
        v128.store offset=64 align=4
        block (result f32)  ;; label = @3
          local.get 2
          i32.load offset=8
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 6
            local.get 4
            i32.const 0
            local.get 8
            i32.const 48
            i32.add
            call $fn_3718
            drop
            local.get 8
            f32.load offset=76
            local.tee 17
            local.set 19
            local.get 17
            local.tee 18
            br 1 (;@3;)
          end
          local.get 1
          local.get 6
          local.get 4
          local.get 8
          i32.const 48
          i32.add
          call $fn_740
          drop
          local.get 8
          f32.load offset=72
          local.set 17
          local.get 8
          f32.load offset=68
          local.set 19
          local.get 8
          f32.load offset=64
          local.set 18
          local.get 8
          f32.load offset=76
        end
        local.set 20
        local.get 5
        i64.load align=4
        local.set 24
        local.get 8
        i32.const 144
        i32.add
        local.get 1
        i32.load offset=36
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        call $fn_1067
        local.get 8
        i32.load offset=144
        local.tee 9
        i32.const 4
        i32.add
        local.set 11
        block  ;; label = @3
          local.get 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 9
          i32.const 20
          i32.add
          call $fn_438
          drop
          local.get 11
          call $fn_280
          drop
          local.get 9
          call $free
        end
        i32.const 0
        local.get 9
        i32.load offset=8
        local.tee 5
        i32.sub
        i32.const 3
        i32.and
        local.tee 12
        i32.const 92
        i32.or
        local.get 9
        i32.load offset=12
        local.get 5
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 11
          i32.const 92
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 9
          i32.load offset=8
          local.tee 5
          i32.sub
          i32.const 3
          i32.and
          local.set 12
        end
        local.get 2
        i32.const 8
        i32.add
        local.set 11
        local.get 9
        local.get 5
        local.get 12
        i32.add
        local.tee 9
        i32.const 92
        i32.add
        i32.store offset=8
        local.get 9
        local.get 2
        i32.store
        local.get 7
        i32.load
        local.set 5
        local.get 7
        i32.const 0
        i32.store
        local.get 9
        local.get 5
        i32.store offset=4
        local.get 9
        local.get 4
        i64.load align=4
        i64.store offset=8 align=4
        local.get 4
        v128.load offset=24 align=4
        local.set 26
        local.get 4
        v128.load offset=8 align=4
        local.set 27
        local.get 9
        i32.const 0
        i32.store offset=88
        local.get 9
        local.get 20
        f32.store offset=84
        local.get 9
        local.get 17
        f32.store offset=80
        local.get 9
        local.get 19
        f32.store offset=76
        local.get 9
        local.get 18
        f32.store offset=72
        local.get 9
        local.get 16
        i32.store offset=68
        local.get 9
        local.get 13
        i32.store offset=64
        local.get 9
        local.get 14
        i32.store offset=60
        local.get 9
        local.get 10
        i32.store offset=56
        local.get 9
        local.get 24
        i64.store offset=48 align=4
        local.get 9
        local.get 27
        v128.store offset=16 align=4
        local.get 9
        local.get 26
        v128.store offset=32 align=4
        local.get 8
        i32.const 45
        i32.add
        local.get 2
        local.get 2
        i32.load
        i32.load offset=44
        call_indirect (type 2)
        block  ;; label = @3
          local.get 0
          block (result i32)  ;; label = @4
            local.get 8
            i32.load8_u offset=45
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 8
              i32.const 144
              i32.add
              local.tee 5
              local.get 11
              local.get 8
              i32.const 104
              i32.add
              call $fn_3804
              local.get 1
              i32.const 20
              i32.add
              i32.const 4
              local.set 12
              i32.const 0
              local.set 13
              local.get 8
              i32.load8_u offset=47
              local.set 10
              block  ;; label = @6
                local.get 8
                i32.load8_u offset=46
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=56
                i32.eqz
                br_if 0 (;@6;)
                i32.const 5
                i32.const 4
                f32.const 0x1p+0 (;=1;)
                local.get 5
                call $via_picture_recorder_finish_2573
                f32.div
                local.tee 17
                f32.const 0x0p+0 (;=0;)
                f32.gt
                local.get 17
                f32.const 0x1.2p+2 (;=4.5;)
                f32.lt
                i32.and
                local.tee 13
                select
                local.set 12
              end
              call $fn_3869
              local.set 14
              local.get 8
              i32.const 144
              i32.add
              local.tee 5
              call $fn_926
              local.set 7
              local.get 8
              i32.load offset=180
              local.tee 4
              i32.const 128
              i32.and
              if  ;; label = @6
                local.get 8
                local.get 5
                call $fn_252
                local.tee 4
                i32.store offset=180
              end
              i32.const 0
              i32.const 2
              local.get 4
              i32.const 12
              i32.and
              select
              local.set 5
              local.get 4
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 8
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 8
                f32.load offset=176
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 8
                f32.load offset=172
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 8
                f32.load offset=168
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 4
                i32.store offset=180
              end
              local.get 4
              i32.const 1
              i32.shr_u
              i32.const 4
              i32.and
              i32.const 64
              i32.const 0
              local.get 14
              select
              i32.const 0
              i32.const 128
              local.get 10
              i32.const 1
              i32.and
              select
              i32.or
              local.get 7
              i32.or
              local.get 5
              i32.or
              i32.or
              local.set 4
              local.get 13
              if  ;; label = @6
                i32.const 16
                i32.const 16
                i32.const 0
                local.get 1
                i32.load offset=56
                local.tee 1
                i32.const 4
                i32.eq
                select
                local.get 1
                i32.const 2
                i32.eq
                select
                i32.const 32
                i32.const 0
                local.get 1
                i32.const 3
                i32.sub
                i32.const 2
                i32.lt_u
                select
                i32.or
                local.get 4
                i32.or
                i32.const 8
                i32.or
                local.set 4
              end
              local.get 12
              i32.const 3
              local.get 10
              i32.const 1
              i32.and
              select
              local.set 10
              local.get 2
              i32.load offset=204
              local.set 7
              local.get 6
              call $fn_1734
              local.set 5
              block  ;; label = @6
                i32.const 1028
                i32.load
                local.tee 2
                if  ;; label = @7
                  i32.const 1028
                  i32.const 0
                  i32.store
                  br 1 (;@6;)
                end
                i32.const 76
                i32.const 2
                call $fn_313
                local.set 2
              end
              local.get 8
              local.get 8
              v128.load offset=88 align=4
              v128.store offset=8 align=8
              local.get 8
              i32.const 48
              i32.add
              local.set 1
              block  ;; label = @6
                i32.const 1870620
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1870620
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1870616
                call $fn_445
                i32.store
                i32.const 1870620
                i32.const 257
                i32.store16 align=1
              end
              local.get 2
              i32.const 1870616
              i32.load
              i32.store16 offset=12
              local.get 2
              i64.const 0
              i64.store offset=4 align=4
              local.get 2
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 2
              i32.const 0
              i32.store offset=32
              local.get 2
              i32.const 1837944
              i32.store
              local.get 2
              i32.const 1839652
              i32.store
              local.get 2
              local.tee 6
              i32.const 1848388
              i32.store
              local.get 2
              i32.const 36
              i32.add
              local.get 1
              call $fn_488
              drop
              local.get 2
              local.get 7
              i32.store offset=52
              local.get 2
              local.get 2
              i32.load offset=56
              i32.const -32768
              i32.and
              local.get 4
              i32.const 1023
              i32.and
              local.get 10
              i32.const 10
              i32.shl
              i32.const 7168
              i32.and
              i32.const 16384
              i32.or
              i32.or
              i32.or
              local.tee 1
              i32.store offset=56
              local.get 9
              i32.load offset=44
              local.tee 4
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 9
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 9
                f32.load offset=40
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 9
                f32.load offset=36
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 9
                f32.load offset=32
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 4
                i32.store offset=44
                local.get 2
                i32.load offset=56
                local.set 1
              end
              local.get 6
              local.get 9
              i32.store offset=68
              local.get 6
              local.get 5
              i32.store offset=64
              local.get 6
              i32.const 0
              i32.store offset=60
              local.get 6
              local.get 9
              i32.const 88
              i32.add
              i32.store offset=72
              local.get 6
              local.get 1
              i32.const -98305
              i32.and
              local.get 4
              i32.const 12
              i32.shl
              i32.const 32768
              i32.and
              i32.const 65536
              i32.const 0
              local.get 14
              select
              i32.or
              i32.or
              i32.store offset=56
              local.get 6
              local.get 8
              v128.load offset=8 align=4
              v128.store offset=20 align=4
              local.get 6
              i32.const 0
              i32.store16 offset=14
              local.get 6
              br 1 (;@4;)
            end
            local.get 11
            i32.load
            local.tee 5
            i32.const 3
            i32.ge_u
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=204
            local.set 6
            block  ;; label = @5
              i32.const 1028
              i32.load
              local.tee 4
              if  ;; label = @6
                i32.const 1028
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              i32.const 76
              i32.const 2
              call $fn_313
              local.set 4
            end
            local.get 8
            local.get 8
            v128.load offset=88 align=4
            v128.store offset=24 align=8
            local.get 8
            i32.load8_u offset=84
            local.set 7
            local.get 8
            i32.const 48
            i32.add
            local.set 2
            block  ;; label = @5
              i32.const 1870620
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1870620
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1870616
              call $fn_445
              i32.store
              i32.const 1870620
              i32.const 257
              i32.store16 align=1
            end
            local.get 4
            i32.const 1870616
            i32.load
            i32.store16 offset=12
            local.get 4
            i64.const 0
            i64.store offset=4 align=4
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 4
            i32.const 0
            i32.store offset=32
            local.get 4
            i32.const 1837944
            i32.store
            local.get 4
            i32.const 1839652
            i32.store
            local.get 4
            local.tee 10
            i32.const 1848388
            i32.store
            local.get 4
            i32.const 36
            i32.add
            local.get 2
            call $fn_488
            drop
            local.get 4
            local.get 6
            i32.store offset=52
            local.get 4
            local.get 4
            i32.load offset=56
            i32.const -32768
            i32.and
            local.get 5
            i32.const 10
            i32.shl
            i32.const 7168
            i32.and
            i32.const 16384
            i32.const 0
            local.get 7
            select
            i32.or
            i32.or
            local.tee 2
            i32.store offset=56
            local.get 7
            if (result i32)  ;; label = @5
              local.get 9
              i32.load offset=44
              local.tee 6
              i32.const 192
              i32.and
              i32.const 128
              i32.eq
              if  ;; label = @6
                local.get 9
                i32.const 15
                i32.const 15
                i32.const 15
                i32.const 192
                local.get 9
                f32.load offset=40
                f32.const 0x1p+0 (;=1;)
                f32.ne
                select
                local.get 9
                f32.load offset=36
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.get 9
                f32.load offset=32
                f32.const 0x0p+0 (;=0;)
                f32.ne
                select
                local.tee 6
                i32.store offset=44
                local.get 4
                i32.load offset=56
                local.set 2
              end
              local.get 6
              i32.const 12
              i32.shl
              i32.const 32768
              i32.and
            else
              i32.const 0
            end
            local.set 4
            local.get 10
            local.get 9
            i32.store offset=68
            local.get 10
            i64.const 0
            i64.store offset=60 align=4
            local.get 10
            local.get 9
            i32.const 88
            i32.add
            i32.store offset=72
            local.get 10
            local.get 2
            i32.const -98305
            i32.and
            local.get 4
            i32.or
            i32.store offset=56
            local.get 10
            local.get 8
            v128.load offset=24 align=4
            v128.store offset=20 align=4
            local.get 10
            i32.const 0
            i32.store16 offset=14
            block  ;; label = @5
              local.get 5
              i32.const 2
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=24
              local.tee 1
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.get 1
                i32.store offset=60
                br 1 (;@5;)
              end
              local.get 1
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 10
              i32.load offset=60
              local.set 2
              local.get 10
              local.get 1
              i32.store offset=60
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 10
          end
          i32.store offset=4
          local.get 0
          local.get 3
          i32.store
          local.get 8
          i32.load offset=56
          local.set 0
          local.get 8
          i32.const 0
          i32.store offset=56
          local.get 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 8
          i32.load offset=52
          local.set 0
          local.get 8
          i32.const 0
          i32.store offset=52
          local.get 0
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 0
      i64.const 0
      i64.store align=4
    end
    local.get 8
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 6131
  (func $fn_6131 (type 63) (param f32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      i32.const 1853436
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853436
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.const 0
      i32.store8 offset=4
      local.get 1
      i32.const 1
      i32.store
      i32.const 1853432
      local.get 1
      i32.store
      i32.const 1853436
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853432
    i32.load
    local.tee 1
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    i32.const 128
    local.get 0
    f32.const 0x1p+6 (;=64;)
    f32.mul
    i32.trunc_sat_f32_u
    call $fn_3538
    drop
    local.get 3
    i32.const 256
    i32.store offset=12
    local.get 3
    i32.const 8
    i32.store offset=8
    local.get 1
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end
    i32.const -1
    local.get 3
    i32.load offset=8
    local.tee 1
    i32.const 2
    i32.shl
    local.get 1
    i32.const 1073741823
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.set 6
    i32.const 2048
    call $allocate_or_abort_207
    local.set 4
    block  ;; label = @1
      i32.const 1853436
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853436
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i32.const 0
      i32.store8 offset=4
      local.get 1
      i32.const 1
      i32.store
      i32.const 1853432
      local.get 1
      i32.store
      i32.const 1853436
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853432
    i32.load
    local.tee 1
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    i32.const 128
    local.get 0
    f32.const 0x1p+6 (;=64;)
    f32.mul
    i32.trunc_sat_f32_u
    call $fn_3538
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 4
      local.get 2
      i32.const 2048
      memory.copy
    end
    local.get 1
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end
    local.get 2
    i32.const 0
    i32.ne
    local.set 1
    local.get 3
    i32.load offset=8
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 2
            i32.const 2
            i32.shl
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            i32.const 0
            local.get 1
            memory.fill
            br 1 (;@3;)
          end
          local.get 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=12
          local.tee 9
          i32.const 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 9
          i32.const 2
          i32.sub
          local.set 10
          loop  ;; label = @4
            local.get 4
            local.get 7
            local.get 9
            i32.mul
            i32.add
            local.set 11
            i32.const 0
            local.set 1
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 11
                  i32.add
                  local.tee 8
                  i32.load8_s
                  local.tee 5
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 8
                    i32.load8_s offset=1
                    local.tee 8
                    i32.const 0
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 10
                  i32.eq
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 1
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 6
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              f32.const 0x1.fep+6 (;=127.5;)
              local.get 5
              i32.const 255
              i32.and
              f32.convert_i32_u
              f32.sub
              local.get 8
              local.get 5
              i32.sub
              i32.const 255
              i32.and
              f32.convert_i32_u
              f32.div
              local.get 1
              f32.convert_i32_u
              f32.add
              f32.const 0x1.fep+7 (;=255;)
              f32.div
              local.tee 0
              local.get 0
              local.get 0
              f32.const 0x1p+2 (;=4;)
              f32.mul
              f32.const -0x1.8p+2 (;=-6;)
              f32.add
              f32.mul
              f32.const 0x1.4p+2 (;=5;)
              f32.add
              f32.mul
              f32.const 0x1.8p+1 (;=3;)
              f32.div
              f32.const 0x1.4cccccp+0 (;=1.3;)
              f32.mul
              f32.const -0x1.4cccccp-1 (;=-0.65;)
              f32.add
              f32.store
            end
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 4
      call $free
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 6132
  ;; Public source: SkColorToPMColor4f(unsigned int, GrColorInfo const&) | src/gpu/ganesh/SkGr.cpp | match: exact
  (func $fn_6132 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    local.tee 4
    local.get 1
    call $fn_537
    local.get 2
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 3
      local.get 1
      local.get 4
      call $fn_2814
      local.get 3
      local.get 3
      v128.load align=4
      v128.store offset=16 align=8
    end
    local.get 0
    local.get 3
    f32.load offset=16
    local.get 3
    f32.load offset=28
    local.tee 5
    f32.mul
    f32.store
    local.get 0
    local.get 5
    local.get 3
    f32.load offset=20
    f32.mul
    f32.store offset=4
    local.get 3
    f32.load offset=24
    local.set 6
    local.get 0
    local.get 5
    f32.store offset=12
    local.get 0
    local.get 5
    local.get 6
    f32.mul
    f32.store offset=8
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6133
  (func $fn_6133 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 0
    i32.store8 offset=176
    local.get 8
    i32.const 0
    i32.store8 offset=140
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        local.tee 10
        i32.const 30
        i32.ge_u
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.const 2
                i32.shl
                i32.const 874256
                i32.add
                i32.load
                local.get 3
                i32.ne
                if  ;; label = @7
                  local.get 3
                  i32.const 37
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.const 874376
                  i32.add
                  i32.load
                  local.set 6
                  local.get 8
                  i32.const 108
                  i32.add
                  local.get 2
                  call $fn_320
                  local.set 10
                  local.get 8
                  i32.const 76
                  i32.add
                  local.tee 2
                  i32.const 0
                  i32.store offset=8
                  local.get 2
                  i64.const 0
                  i64.store align=4
                  local.get 2
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=12
                  local.get 2
                  i64.const 0
                  i64.store offset=24 align=4
                  local.get 2
                  local.set 3
                  local.get 10
                  i64.load offset=24 align=4
                  local.set 15
                  local.get 8
                  i32.const 180
                  i32.add
                  local.tee 7
                  local.get 10
                  i32.const 12
                  i32.add
                  local.get 6
                  call $fn_824
                  local.get 7
                  i32.load
                  local.set 6
                  local.get 7
                  i32.const 0
                  i32.store
                  local.get 8
                  i32.const 40
                  i32.add
                  local.tee 2
                  local.get 6
                  i32.store
                  local.get 2
                  local.get 7
                  i64.load offset=4 align=4
                  i64.store offset=4 align=4
                  local.get 2
                  local.get 15
                  i64.store offset=12 align=4
                  local.get 7
                  call $fn_211
                  drop
                  local.get 2
                  i32.load offset=4
                  local.tee 7
                  i32.const 30
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  block  ;; label = @8
                    local.get 3
                    local.get 2
                    local.get 2
                    i64.load32_s offset=12
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.const 129996
                    i32.add
                    i64.load32_s
                    i64.mul
                    local.tee 15
                    i32.wrap_i64
                    i32.const 0
                    local.get 15
                    i64.const 2147483648
                    i64.lt_u
                    select
                    call $via_image_encode_to_bytes_623
                    if  ;; label = @9
                      local.get 10
                      local.get 3
                      i32.const 4
                      i32.add
                      i32.const 0
                      i32.const 0
                      call $fn_2466
                      local.get 2
                      call $fn_211
                      drop
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 3
                      i32.load
                      local.tee 7
                      if  ;; label = @10
                        local.get 7
                        i32.const 2
                        i32.store8 offset=85
                      end
                      local.get 2
                      local.get 8
                      i32.const 8
                      i32.add
                      local.get 3
                      call $fn_320
                      local.tee 6
                      call $fn_320
                      local.tee 2
                      i32.const 0
                      i32.store offset=32
                      local.get 8
                      i32.load8_u offset=176
                      i32.const 1
                      i32.ne
                      br_if 3 (;@6;)
                      local.get 8
                      i32.const 140
                      i32.add
                      local.get 2
                      call $fn_2015
                      local.get 2
                      i32.load offset=32
                      local.set 12
                      local.get 2
                      i32.const 0
                      i32.store offset=32
                      local.get 8
                      i32.load offset=172
                      local.set 7
                      local.get 8
                      local.get 12
                      i32.store offset=172
                      local.get 7
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 7
                      i32.const 0
                      call $via_image_make_copy_with_default_mipmaps_287
                      local.get 2
                      i32.load offset=32
                      local.tee 7
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 7
                      i32.const 0
                      call $via_image_make_copy_with_default_mipmaps_287
                      br 4 (;@5;)
                    end
                    local.get 2
                    call $fn_211
                    drop
                  end
                  local.get 0
                  i32.const 0
                  i32.store
                  local.get 3
                  call $fn_246
                  local.get 10
                  call $fn_246
                  br 4 (;@3;)
                end
                local.get 8
                i32.const 140
                i32.add
                local.get 2
                call $fn_320
                local.get 2
                i32.load offset=32
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  call $fn_468
                end
                local.get 2
                i32.store offset=32
                local.get 8
                i32.const 1
                i32.store8 offset=176
                br 2 (;@4;)
              end
              local.get 8
              i32.const 140
              i32.add
              local.get 2
              call $fn_1491
              drop
              local.get 2
              i32.load offset=32
              local.set 7
              local.get 2
              i32.const 0
              i32.store offset=32
              local.get 8
              i32.const 1
              i32.store8 offset=176
              local.get 8
              local.get 7
              i32.store offset=172
            end
            local.get 2
            call $fn_246
            local.get 6
            call $fn_246
            local.get 3
            call $fn_246
            local.get 10
            call $fn_246
            local.get 8
            i32.load8_u offset=176
            i32.const 1
            i32.and
            i32.eqz
            br_if 3 (;@1;)
          end
          local.get 0
          local.set 10
          local.get 8
          i32.const 140
          i32.add
          local.set 11
          global.get 0
          i32.const 176
          i32.sub
          local.tee 6
          global.set 0
          block  ;; label = @4
            local.get 1
            local.tee 2
            i32.load
            local.tee 0
            local.get 0
            i32.load
            i32.load offset=32
            call_indirect (type 1)
            if  ;; label = @5
              local.get 10
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 144
                  i32.add
                  local.get 11
                  call $fn_320
                  local.tee 12
                  i32.load offset=24
                  local.tee 0
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 12
                  i32.load offset=28
                  local.tee 1
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 536870911
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 536870911
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 12
                  i32.load offset=16
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.load offset=20
                  br_if 1 (;@6;)
                end
                local.get 10
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              local.get 6
              i32.const 112
              i32.add
              local.get 12
              call $fn_320
              local.set 3
              local.get 11
              i32.load offset=32
              local.tee 1
              if  ;; label = @6
                local.get 1
                i32.const 0
                call $fn_468
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load
                  local.tee 0
                  local.get 0
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                  if  ;; label = @8
                    local.get 1
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 12
                  i32.load
                  local.tee 0
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.load8_u offset=85
                  else
                    i32.const 0
                  end
                  if  ;; label = @8
                    local.get 1
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 3
                  call $fn_3285
                  local.get 12
                  local.get 3
                  i32.const 4
                  i32.add
                  local.tee 9
                  i32.const 0
                  i32.const 0
                  call $fn_2466
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i32.const 0
                    i32.store
                    local.get 1
                    local.set 0
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 11
                    i32.load offset=32
                    local.tee 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.set 0
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 0
                    local.get 7
                    i32.const 0
                    call $fn_468
                    local.get 7
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                    local.get 9
                    i32.const 0
                    i32.const 0
                    call $fn_1727
                    local.set 7
                    local.get 1
                    if  ;; label = @9
                      local.get 1
                      i32.const 0
                      call $via_image_make_copy_with_default_mipmaps_287
                    end
                    local.get 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    i32.load offset=48
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 6
                      i32.const 40
                      i32.add
                      local.set 1
                      local.get 6
                      i32.const 80
                      i32.add
                      local.set 9
                      loop  ;; label = @10
                        local.get 6
                        i64.const 0
                        i64.store offset=72
                        local.get 9
                        i64.const 0
                        i64.store offset=4 align=4
                        local.get 9
                        i32.const 0
                        i32.store
                        local.get 9
                        i64.const 0
                        i64.store offset=12 align=4
                        local.get 6
                        i64.const 0
                        i64.store offset=32
                        local.get 1
                        i64.const 0
                        i64.store offset=4 align=4
                        local.get 1
                        i32.const 0
                        i32.store
                        local.get 1
                        i64.const 0
                        i64.store offset=12 align=4
                        local.get 11
                        i32.load offset=32
                        local.tee 13
                        if  ;; label = @11
                          local.get 13
                          i32.const 0
                          call $fn_468
                        end
                        local.get 13
                        local.get 0
                        local.get 6
                        i32.const 72
                        i32.add
                        local.tee 14
                        call $fn_1201
                        drop
                        local.get 13
                        i32.const 0
                        call $via_image_make_copy_with_default_mipmaps_287
                        local.get 7
                        local.get 0
                        local.get 6
                        i32.const 32
                        i32.add
                        call $fn_1201
                        drop
                        local.get 14
                        local.get 1
                        local.get 6
                        i32.load offset=32
                        local.get 6
                        i32.load offset=36
                        i32.const 0
                        i32.const 0
                        call $via_image_encode_to_bytes_2131
                        drop
                        local.get 1
                        call $fn_211
                        drop
                        local.get 9
                        call $fn_211
                        drop
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 7
                        i32.load offset=48
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 7
                    local.set 0
                  end
                  local.get 3
                  i32.load
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    i32.const 2
                    i32.store8 offset=85
                  end
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    if  ;; label = @9
                      local.get 3
                      i64.load offset=24 align=4
                      local.tee 15
                      i32.wrap_i64
                      local.get 15
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      call $fn_1024
                      br_if 1 (;@8;)
                    end
                    global.get 0
                    i32.const 208
                    i32.sub
                    local.tee 1
                    global.set 0
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=16
                      local.tee 4
                      i32.const 30
                      i32.lt_u
                      if  ;; label = @10
                        local.get 3
                        i64.load offset=24 align=4
                        local.set 15
                        local.get 1
                        i32.const 104
                        i32.add
                        local.get 2
                        i32.load
                        i32.load offset=8
                        i32.load offset=120
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.const 874668
                        i32.add
                        i32.load
                        i32.const 0
                        call $fn_553
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u offset=200
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.const 0
                            i32.store offset=72
                            br 1 (;@11;)
                          end
                          local.get 1
                          i32.const 40
                          i32.add
                          local.get 3
                          call $fn_320
                          local.set 7
                          i32.const 36
                          call $allocate_or_abort_207
                          local.tee 4
                          i32.const 1849260
                          i32.store
                          local.get 4
                          i32.const 4
                          i32.add
                          local.get 7
                          call $fn_320
                          drop
                          local.get 1
                          i32.const 44
                          i32.store offset=28
                          local.get 1
                          i32.const 45606
                          i32.store offset=24
                          local.get 1
                          local.get 15
                          i64.store offset=32
                          local.get 1
                          local.get 4
                          i32.store offset=88
                          local.get 1
                          local.get 15
                          i64.store offset=16
                          local.get 1
                          local.get 1
                          i64.load offset=24 align=4
                          i64.store offset=8
                          local.get 1
                          i32.const 100
                          i32.add
                          local.get 2
                          local.get 1
                          i32.const 72
                          i32.add
                          local.tee 11
                          local.get 1
                          i32.const 104
                          i32.add
                          local.get 1
                          i32.const 16
                          i32.add
                          i32.const 0
                          i32.const 0
                          local.get 5
                          i32.const 1
                          local.get 1
                          i32.const 8
                          i32.add
                          call $fn_6116
                          block  ;; label = @12
                            local.get 11
                            local.get 1
                            i32.load offset=88
                            local.tee 4
                            i32.eq
                            if (result i32)  ;; label = @13
                              i32.const 16
                            else
                              local.get 4
                              i32.eqz
                              br_if 1 (;@12;)
                              i32.const 20
                            end
                            local.set 5
                            local.get 4
                            local.get 4
                            i32.load
                            local.get 5
                            i32.add
                            i32.load
                            call_indirect (type 0)
                          end
                          local.get 7
                          call $fn_246
                          local.get 6
                          local.get 1
                          i32.load offset=100
                          i32.store offset=72
                        end
                        local.get 1
                        i32.const 104
                        i32.add
                        local.tee 4
                        i32.load8_u offset=80
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 4
                          local.get 4
                          i32.load
                          i32.load
                          call_indirect (type 1)
                          drop
                        end
                        local.get 4
                        i32.const 0
                        i32.store8 offset=80
                        local.get 1
                        i32.const 208
                        i32.add
                        global.set 0
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    local.get 6
                    i32.load offset=72
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 3
                  call $fn_320
                  local.set 11
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i32.const 72
                      i32.add
                      local.get 11
                      call $fn_320
                      drop
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 0
                    call $fn_468
                    local.get 6
                    i32.const 72
                    i32.add
                    local.get 11
                    call $fn_320
                    drop
                    local.get 0
                    i32.const 0
                    call $fn_468
                  end
                  local.get 6
                  local.get 0
                  i32.store offset=104
                  global.get 0
                  i32.const 240
                  i32.sub
                  local.tee 1
                  global.set 0
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.const 208
                      i32.add
                      local.get 6
                      i32.const 72
                      i32.add
                      local.tee 4
                      call $fn_320
                      local.tee 7
                      i32.load offset=16
                      local.tee 5
                      i32.const 30
                      i32.lt_u
                      if  ;; label = @10
                        local.get 1
                        i32.const 104
                        i32.add
                        local.get 2
                        i32.load
                        i32.load offset=8
                        i32.load offset=120
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.const 874668
                        i32.add
                        i32.load
                        i32.const 0
                        call $fn_553
                        local.get 1
                        i32.load8_u offset=200
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i32.const 0
                          i32.store offset=32
                          br 3 (;@8;)
                        end
                        local.get 4
                        i32.load offset=32
                        local.tee 5
                        if  ;; label = @11
                          local.get 5
                          i32.const 0
                          call $fn_468
                          br 2 (;@9;)
                        end
                        local.get 7
                        i32.const 4
                        i32.add
                        i32.const 0
                        i32.const 1
                        call $fn_1727
                        local.tee 5
                        br_if 1 (;@9;)
                        local.get 6
                        i32.const 0
                        i32.store offset=32
                        br 2 (;@8;)
                      end
                      unreachable
                    end
                    local.get 7
                    i64.load offset=24 align=4
                    local.set 15
                    local.get 1
                    i32.const 36
                    i32.add
                    local.get 7
                    call $fn_320
                    local.set 4
                    local.get 5
                    i32.const 0
                    call $fn_468
                    local.get 4
                    local.get 5
                    i32.store offset=32
                    i32.const 40
                    call $allocate_or_abort_207
                    local.tee 9
                    i32.const 1849296
                    i32.store
                    local.get 9
                    i32.const 4
                    i32.add
                    local.get 4
                    call $fn_1491
                    drop
                    local.get 4
                    i32.load offset=32
                    local.set 13
                    local.get 4
                    i32.const 0
                    i32.store offset=32
                    local.get 9
                    local.get 13
                    i32.store offset=36
                    local.get 1
                    i32.const 41
                    i32.store offset=20
                    local.get 1
                    i32.const 45651
                    i32.store offset=16
                    local.get 1
                    local.get 15
                    i64.store offset=24
                    local.get 1
                    local.get 9
                    i32.store offset=88
                    local.get 1
                    local.get 15
                    i64.store offset=8
                    local.get 1
                    local.get 1
                    i64.load offset=16 align=4
                    i64.store
                    local.get 1
                    i32.const 100
                    i32.add
                    local.get 2
                    local.get 1
                    i32.const 72
                    i32.add
                    local.tee 13
                    local.get 1
                    i32.const 104
                    i32.add
                    local.get 1
                    i32.const 8
                    i32.add
                    i32.const 1
                    i32.const 2
                    i32.const 1
                    i32.const 1
                    local.get 1
                    call $fn_6116
                    block  ;; label = @9
                      local.get 13
                      local.get 1
                      i32.load offset=88
                      local.tee 9
                      i32.eq
                      if (result i32)  ;; label = @10
                        i32.const 16
                      else
                        local.get 9
                        i32.eqz
                        br_if 1 (;@9;)
                        i32.const 20
                      end
                      local.set 13
                      local.get 9
                      local.get 9
                      i32.load
                      local.get 13
                      i32.add
                      i32.load
                      call_indirect (type 0)
                    end
                    local.get 4
                    i32.load offset=32
                    local.tee 9
                    if  ;; label = @9
                      local.get 9
                      i32.const 0
                      call $via_image_make_copy_with_default_mipmaps_287
                    end
                    local.get 4
                    call $fn_246
                    local.get 6
                    local.get 1
                    i32.load offset=100
                    i32.store offset=32
                    local.get 5
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 1
                  i32.const 104
                  i32.add
                  local.tee 4
                  i32.load8_u offset=80
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load
                    call_indirect (type 1)
                    drop
                  end
                  local.get 4
                  i32.const 0
                  i32.store8 offset=80
                  local.get 7
                  call $fn_246
                  local.get 1
                  i32.const 240
                  i32.add
                  global.set 0
                  local.get 6
                  i32.load offset=32
                  local.set 4
                  local.get 6
                  i32.const 0
                  i32.store offset=32
                  local.get 6
                  i32.load offset=104
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 6
                  i32.const 72
                  i32.add
                  call $fn_246
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 11
                  call $fn_246
                end
                local.get 4
                i32.eqz
                if  ;; label = @7
                  local.get 10
                  i32.const 0
                  i32.store
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 2
                  i32.load
                  local.tee 1
                  local.get 1
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=68
                    local.set 1
                    local.get 6
                    local.get 4
                    local.get 4
                    i32.load
                    i32.const 12
                    i32.sub
                    i32.load
                    i32.add
                    i32.store offset=72
                    local.get 6
                    i32.const 72
                    i32.add
                    local.get 1
                    call $fn_2169
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 10
                  local.get 4
                  i32.store
                  br 1 (;@6;)
                end
                local.get 10
                i32.const 0
                i32.store
                local.get 4
                local.get 4
                i32.load
                i32.const 12
                i32.sub
                i32.load
                i32.add
                local.tee 1
                i32.const 4
                i32.add
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 0
              if  ;; label = @6
                local.get 0
                i32.const 0
                call $via_image_make_copy_with_default_mipmaps_287
              end
              local.get 3
              call $fn_246
            end
            local.get 12
            call $fn_246
          end
          local.get 6
          i32.const 176
          i32.add
          global.set 0
        end
        local.get 8
        i32.load8_u offset=176
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 8
          i32.load offset=172
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 0
            call $via_image_make_copy_with_default_mipmaps_287
          end
          local.get 8
          i32.const 140
          i32.add
          call $fn_246
        end
        local.get 8
        i32.const 192
        i32.add
        global.set 0
        return
      end
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 6134
  (func $fn_6134 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load16_u offset=8
    local.set 5
    local.get 2
    i32.load offset=4
    local.set 4
    local.get 2
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=170
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        i32.load offset=120
        local.tee 6
        local.get 2
        i32.const 16
        i32.add
        local.get 6
        i32.load
        i32.load offset=20
        call_indirect (type 3)
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 20
        i32.store offset=20
        local.get 3
        i32.const 26955
        i32.store offset=16
        local.get 3
        local.get 2
        i32.store offset=24
        local.get 3
        local.get 3
        i64.load offset=16 align=4
        i64.store offset=8
        local.get 3
        i32.const 28
        i32.add
        local.get 1
        local.get 3
        i32.const 24
        i32.add
        local.get 4
        i32.const 1
        i32.const 1
        local.get 3
        i32.const 8
        i32.add
        i32.const 0
        call $fn_2170
        block  ;; label = @3
          local.get 3
          i32.load offset=24
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 3
        i32.load offset=28
        local.set 1
        local.get 0
        local.get 5
        i32.store16 offset=8
        local.get 0
        local.get 4
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.store16 offset=8
      local.get 0
      local.get 4
      i32.store offset=4
      local.get 0
      i32.const 0
      i32.store
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 2
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6135
  ;; Public source: make_clamped_gradient(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, SkRGBA4f<(SkAlphaType)2>, SkRGBA4f<(SkAlphaType)2>, bool) | src/gpu/ganesh/gradients/GrGradientShader.cpp | match: likely
  (func $fn_6135 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        i32.const 1870464
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1870464
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        i32.store8 offset=14
        local.get 5
        i32.const 0
        i32.store8 offset=23
        local.get 5
        i32.const 0
        i32.store16 offset=12
        local.get 5
        i32.const 0
        i32.store8 offset=39
        local.get 5
        i64.const 0
        i64.store offset=15 align=1
        local.get 5
        local.get 5
        i32.load offset=19 align=1
        i32.store offset=32 align=1
        local.get 5
        i32.const 0
        i32.store16 offset=37 align=1
        local.get 5
        i32.const 0
        i32.store8 offset=24
        local.get 5
        local.get 5
        i64.load offset=12 align=2
        i64.store offset=25 align=1
        local.get 5
        i64.const 0
        i64.store offset=40
        local.get 5
        i32.const 1
        i32.store8 offset=36
        local.get 5
        i32.const 56
        i32.add
        local.get 5
        i32.const 52
        i32.add
        i32.const 4721
        call $fn_236
        local.tee 7
        local.get 5
        i32.const 24
        i32.add
        call $fn_460
        local.get 7
        call $fn_209
        drop
        local.get 5
        i32.load offset=56
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.const 0
        i32.store offset=56
        local.get 5
        i32.const 60
        i32.add
        call $fn_209
        drop
        block  ;; label = @3
          local.get 5
          i32.load offset=56
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        i32.const 1870460
        local.get 7
        i32.store
        i32.const 1870464
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1870460
      i32.load
      local.set 7
      local.get 1
      i32.load offset=32
      local.set 6
      local.get 5
      local.get 0
      i32.store offset=56
      local.get 5
      local.get 1
      i32.store offset=52
      local.get 5
      i32.const 1
      i32.store8 offset=24
      local.get 5
      local.get 6
      i32.const 2
      i32.and
      i32.const 1
      i32.shr_u
      local.tee 1
      i32.store offset=28
      global.get 0
      i32.const 16
      i32.sub
      local.tee 6
      global.set 0
      local.get 7
      call $fn_361
      local.get 7
      i32.load offset=40
      local.get 7
      i32.load offset=36
      i32.sub
      i32.const 24
      i32.div_s
      i32.add
      call $fn_432
      local.get 7
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 6
      local.get 7
      i32.store offset=12
      local.get 6
      i32.const 12
      i32.add
      i32.const 30018
      i32.const 3
      i32.const 1
      local.get 1
      select
      i32.const 1
      local.get 4
      select
      call $fn_447
      local.set 4
      block  ;; label = @2
        local.get 6
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 4
      i32.load offset=52
      local.set 1
      local.get 5
      i32.load offset=56
      local.set 0
      local.get 5
      i32.const 0
      i32.store offset=56
      local.get 4
      local.get 0
      i32.const 0
      call $fn_801
      local.get 5
      i32.load offset=52
      local.set 0
      local.get 5
      i32.const 0
      i32.store offset=52
      local.get 4
      local.get 0
      i32.const 0
      call $fn_801
      local.get 4
      local.get 2
      v128.load align=1
      v128.store offset=72 align=1
      local.get 4
      local.get 3
      v128.load align=1
      v128.store offset=88 align=1
      local.get 5
      i32.load8_u offset=24
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.const 72
        i32.add
        local.get 1
        i32.add
        i32.const 1
        i32.store8 offset=2
      end
      local.get 4
      local.get 5
      i32.load offset=28
      i32.store offset=104 align=1
      local.get 6
      i32.const 16
      i32.add
      global.set 0
      local.get 4
      local.get 5
      i32.load offset=52
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=52
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=56
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=56
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 5
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    local.get 5
    i32.const 219
    i32.store offset=4
    local.get 5
    i32.const 56062
    i32.store
    local.get 5
    local.get 5
    i32.load offset=60
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 5
    call $fn_231
    unreachable)
  ;; Function 6136
  ;; Public source: make_tiled_gradient(GrFPArgs const&, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, bool, bool) | src/gpu/ganesh/gradients/GrGradientShader.cpp | match: likely
  (func $fn_6136 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        i32.const 1870456
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1870456
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        i32.store8 offset=38
        local.get 5
        i32.const 0
        i32.store8 offset=47
        local.get 5
        i32.const 0
        i32.store16 offset=36
        local.get 5
        i32.const 0
        i32.store8 offset=63
        local.get 5
        i64.const 0
        i64.store offset=39 align=1
        local.get 5
        local.get 5
        i32.load offset=43 align=1
        i32.store offset=56 align=1
        local.get 5
        i32.const 0
        i32.store16 offset=61 align=1
        local.get 5
        i32.const 0
        i32.store8 offset=48
        local.get 5
        local.get 5
        i64.load offset=36 align=2
        i64.store offset=49 align=1
        local.get 5
        i64.const 0
        i64.store offset=64
        local.get 5
        i32.const 1
        i32.store8 offset=60
        local.get 5
        i32.const 72
        i32.add
        local.get 5
        i32.const 20
        i32.add
        i32.const 1519
        call $fn_236
        local.tee 6
        local.get 5
        i32.const 48
        i32.add
        call $fn_460
        local.get 6
        call $fn_209
        drop
        local.get 5
        i32.load offset=72
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.const 0
        i32.store offset=72
        local.get 5
        i32.const 76
        i32.add
        call $fn_209
        drop
        block  ;; label = @3
          local.get 5
          i32.load offset=72
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        i32.const 1870452
        local.get 7
        i32.store
        i32.const 1870456
        i32.const 257
        i32.store16 align=1
      end
      local.get 2
      i32.load offset=32
      local.set 7
      i32.const 1870452
      i32.load
      local.set 6
      local.get 0
      i32.load
      i32.load offset=4
      i32.load offset=8
      i32.load offset=120
      i32.load offset=12
      i32.load8_u offset=32
      local.set 0
      local.get 5
      local.get 1
      i32.store offset=32
      local.get 5
      local.get 2
      i32.store offset=28
      local.get 5
      local.get 3
      i32.store offset=52
      local.get 5
      i32.const 1
      i32.store8 offset=48
      local.get 5
      i32.const 1
      i32.store8 offset=72
      local.get 5
      local.get 7
      i32.const 2
      i32.and
      i32.const 1
      i32.shr_u
      local.tee 2
      i32.store offset=76
      local.get 5
      local.get 0
      i32.store offset=24
      local.get 5
      i32.const 1
      i32.store8 offset=20
      global.get 0
      i32.const 16
      i32.sub
      local.tee 1
      global.set 0
      local.get 6
      call $fn_361
      local.get 6
      i32.load offset=40
      local.get 6
      i32.load offset=36
      i32.sub
      i32.const 24
      i32.div_s
      i32.add
      call $fn_432
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 1
      local.get 6
      i32.store offset=12
      local.get 1
      i32.const 12
      i32.add
      i32.const 30034
      i32.const 3
      i32.const 1
      local.get 2
      select
      i32.const 1
      local.get 4
      select
      call $fn_447
      local.set 0
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=52
      local.set 2
      local.get 5
      i32.load offset=32
      local.set 3
      local.get 5
      i32.const 0
      i32.store offset=32
      local.get 0
      local.get 3
      i32.const 0
      call $fn_801
      local.get 5
      i32.load offset=28
      local.set 3
      local.get 5
      i32.const 0
      i32.store offset=28
      local.get 0
      local.get 3
      i32.const 0
      call $fn_801
      local.get 0
      local.get 2
      i32.add
      local.set 2
      local.get 5
      i32.load8_u offset=48
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store8 offset=72
      end
      local.get 0
      local.get 5
      i32.load offset=52
      i32.store offset=72 align=1
      local.get 5
      i32.load8_u offset=72
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store8 offset=73
      end
      local.get 0
      local.get 5
      i32.load offset=76
      i32.store offset=76 align=1
      local.get 5
      i32.load8_u offset=20
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store8 offset=74
      end
      local.get 0
      local.get 5
      i32.load offset=24
      i32.store offset=80 align=1
      local.get 1
      i32.const 16
      i32.add
      global.set 0
      local.get 5
      i32.load offset=28
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=28
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=32
      local.set 1
      local.get 5
      i32.const 0
      i32.store offset=32
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 5
      i32.const 80
      i32.add
      global.set 0
      local.get 0
      return
    end
    local.get 5
    i32.const 219
    i32.store offset=4
    local.get 5
    i32.const 56062
    i32.store
    local.get 5
    local.get 5
    i32.load offset=76
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 5
    call $fn_231
    unreachable)
  ;; Function 6137
  ;; Public source: make_dual_interval_colorizer(SkRGBA4f<(SkAlphaType)2> const&, SkRGBA4f<(SkAlphaType)2> const&, SkRGBA4f<(SkAlphaType)2> const&, SkRGBA4f<(SkAlphaType)2> const&, float) | src/gpu/ganesh/gradients/GrGradientShader.cpp | match: likely
  (func $fn_6137 (type 78) (param i32 i32 i32 i32 f32) (result i32)
    (local i32 i32 i32 v128 v128 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        i32.const 1870032
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1870032
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        i32.store8 offset=14
        local.get 5
        i32.const 0
        i32.store8 offset=23
        local.get 5
        i32.const 0
        i32.store16 offset=12
        local.get 5
        i32.const 0
        i32.store8 offset=39
        local.get 5
        i64.const 0
        i64.store offset=15 align=1
        local.get 5
        local.get 5
        i32.load offset=19 align=1
        i32.store offset=32 align=1
        local.get 5
        i32.const 0
        i32.store16 offset=37 align=1
        local.get 5
        i32.const 0
        i32.store8 offset=24
        local.get 5
        local.get 5
        i64.load offset=12 align=2
        i64.store offset=25 align=1
        local.get 5
        i64.const 0
        i64.store offset=40
        local.get 5
        i32.const 1
        i32.store8 offset=36
        local.get 5
        i32.const 56
        i32.add
        local.get 5
        i32.const 52
        i32.add
        i32.const 15318
        call $fn_236
        local.tee 6
        local.get 5
        i32.const 24
        i32.add
        call $fn_460
        local.get 6
        call $fn_209
        drop
        local.get 5
        i32.load offset=56
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        i32.const 0
        i32.store offset=56
        local.get 5
        i32.const 60
        i32.add
        call $fn_209
        drop
        block  ;; label = @3
          local.get 5
          i32.load offset=56
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        i32.const 1870028
        local.get 7
        i32.store
        i32.const 1870032
        i32.const 257
        i32.store16 align=1
      end
      local.get 3
      v128.load align=4
      local.set 9
      local.get 2
      v128.load align=4
      local.set 10
      local.get 1
      v128.load align=4
      local.set 11
      local.get 0
      v128.load align=4
      local.set 8
      i32.const 1870028
      i32.load
      local.tee 0
      call $fn_361
      local.get 0
      i32.load offset=40
      local.get 0
      i32.load offset=36
      i32.sub
      i32.const 24
      i32.div_s
      i32.add
      call $fn_432
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 5
      local.get 0
      i32.store offset=24
      local.get 5
      i32.const 24
      i32.add
      i32.const 39605
      i32.const 0
      call $fn_447
      local.set 0
      block  ;; label = @2
        local.get 5
        i32.load offset=24
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      local.get 4
      f32.store offset=136 align=1
      local.get 0
      local.get 8
      v128.store offset=104 align=1
      local.get 0
      local.get 11
      local.get 8
      f32x4.sub
      local.get 4
      f32x4.splat
      local.tee 8
      f32x4.div
      v128.store offset=72 align=1
      local.get 0
      local.get 9
      local.get 10
      f32x4.sub
      f32.const 0x1p+0 (;=1;)
      local.get 4
      f32.sub
      f32x4.splat
      f32x4.div
      local.tee 9
      v128.store offset=88 align=1
      local.get 0
      local.get 10
      local.get 8
      local.get 9
      f32x4.mul
      f32x4.sub
      v128.store offset=120 align=1
      local.get 5
      i32.const -64
      i32.sub
      global.set 0
      local.get 0
      return
    end
    local.get 5
    i32.const 219
    i32.store offset=4
    local.get 5
    i32.const 56062
    i32.store
    local.get 5
    local.get 5
    i32.load offset=60
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 5
    call $fn_231
    unreachable)
  ;; Function 6138
  ;; Public source: skia_private::TArray<skgpu::TClientMappedBufferManager<GrGpuBuffer, GrDirectContext::DirectContextID>::BufferFinishedMessage, false>::installDataAndUpdateCapacity(SkSpan<std::byte, 4294967295ul>) | src/gpu/ganesh/GrDirectContext.cpp (shared by several files) | match: likely
  (func $fn_6138 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 7
      loop  ;; label = @2
        local.get 0
        i32.load
        local.get 7
        local.get 4
        i32.const 3
        i32.shl
        local.tee 6
        i32.add
        local.tee 2
        i64.const 0
        i64.store align=4
        local.get 6
        i32.add
        local.tee 3
        i32.load
        local.set 8
        local.get 3
        i32.const 0
        i32.store
        local.get 2
        i32.load
        local.set 5
        local.get 2
        local.get 8
        i32.store
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          call $fn_241
        end
        local.get 2
        local.get 3
        i32.load offset=4
        i32.store offset=4
        local.get 3
        i32.const 0
        i32.store offset=4
        block  ;; label = @3
          local.get 0
          i32.load
          local.get 6
          i32.add
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          call $fn_241
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 0
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load
      call $free_if_nonzero_208
    end
    local.get 0
    local.get 1
    i64.load align=4
    local.tee 9
    i64.store32
    local.get 0
    local.get 9
    i64.const 34
    i64.shr_u
    i32.wrap_i64
    i32.const 1
    i32.or
    i32.store offset=8)
  ;; Function 6139
  ;; Public source: skgpu::TAsyncReadResult<GrGpuBuffer, GrDirectContext::DirectContextID, skgpu::ganesh::SurfaceContext::PixelTransferResult>::~TAsyncReadResult() | src/gpu/ganesh/SurfaceContext.cpp | match: likely
  ;; Initial table slot: 8536
  (func $fn_6139 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.const 1848132
    i32.store
    local.get 0
    i32.load offset=56
    local.tee 1
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=52
          local.get 6
          i32.const 12
          i32.mul
          i32.add
          local.tee 1
          i32.load offset=4
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=64
          local.set 2
          local.get 1
          i32.const 0
          i32.store offset=4
          local.get 7
          local.get 2
          i32.store offset=12
          local.get 7
          local.get 4
          i32.store offset=8
          i32.const 0
          local.set 2
          global.get 0
          i32.const 16
          i32.sub
          local.tee 4
          global.set 0
          call $fn_3798
          local.tee 1
          i32.const 16
          i32.add
          local.set 8
          local.get 1
          i32.const 1
          i32.atomic.rmw.sub offset=16
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 8
            call $fn_253
          end
          local.get 7
          i32.const 8
          i32.add
          local.set 3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=12
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 1
                  i32.load offset=4
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 5
                  i32.load offset=24
                  local.get 3
                  i32.load offset=4
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    local.get 1
                    i32.load offset=12
                    i32.ge_s
                    br_if 3 (;@5;)
                    local.get 3
                    i32.load
                    local.set 2
                    local.get 3
                    i32.const 0
                    i32.store
                    local.get 4
                    local.get 2
                    i32.store offset=8
                    local.get 4
                    local.get 3
                    i32.load offset=4
                    i32.store offset=12
                    local.get 3
                    i32.const 0
                    i32.store offset=4
                    local.get 5
                    local.tee 1
                    i32.const 12
                    i32.add
                    local.set 10
                    local.get 1
                    i32.const 1
                    i32.atomic.rmw.sub offset=12
                    i32.const 0
                    i32.le_s
                    if  ;; label = @9
                      local.get 10
                      call $fn_253
                    end
                    global.get 0
                    i32.const 32
                    i32.sub
                    local.tee 2
                    global.set 0
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=4
                      local.tee 3
                      local.get 1
                      i32.load offset=8
                      i32.const 1
                      i32.shr_u
                      i32.lt_s
                      if  ;; label = @10
                        local.get 1
                        i32.load
                        local.get 3
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 3
                        i64.const 0
                        i64.store align=4
                        local.get 4
                        i32.load offset=8
                        local.set 9
                        local.get 4
                        i32.const 0
                        i32.store offset=8
                        local.get 3
                        i32.load
                        local.set 5
                        local.get 3
                        local.get 9
                        i32.store
                        block  ;; label = @11
                          local.get 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 5
                          call $fn_241
                        end
                        local.get 3
                        local.get 4
                        i32.load offset=12
                        i32.store offset=4
                        local.get 4
                        i32.const 0
                        i32.store offset=12
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 536870911
                      i32.ge_u
                      if  ;; label = @10
                        call $fn_230
                        local.get 1
                        i32.load offset=4
                        local.set 3
                      end
                      local.get 2
                      i64.const 536870911
                      i64.store offset=24
                      local.get 2
                      i32.const 8
                      i32.store offset=16
                      local.get 2
                      i32.const 8
                      i32.add
                      local.get 2
                      i32.const 16
                      i32.add
                      local.get 3
                      i32.const 1
                      i32.add
                      f64.const 0x1.8p+0 (;=1.5;)
                      call $fn_220
                      local.get 2
                      i32.load offset=8
                      local.get 1
                      i32.load offset=4
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 3
                      i64.const 0
                      i64.store align=4
                      local.get 4
                      i32.load offset=8
                      local.set 9
                      local.get 4
                      i32.const 0
                      i32.store offset=8
                      local.get 3
                      i32.load
                      local.set 5
                      local.get 3
                      local.get 9
                      i32.store
                      block  ;; label = @10
                        local.get 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 5
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 5
                        call $fn_241
                      end
                      local.get 3
                      local.get 4
                      i32.load offset=12
                      i32.store offset=4
                      local.get 4
                      i32.const 0
                      i32.store offset=12
                      local.get 2
                      local.get 2
                      i64.load offset=8
                      local.tee 11
                      i64.store offset=16
                      local.get 2
                      local.get 11
                      i64.store
                      local.get 1
                      local.get 2
                      call $fn_6138
                    end
                    local.get 1
                    local.get 1
                    i32.load offset=4
                    i32.const 1
                    i32.add
                    i32.store offset=4
                    local.get 2
                    i32.const 32
                    i32.add
                    global.set 0
                    local.get 1
                    i32.const 1
                    i32.atomic.rmw.add offset=12
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 10
                      i32.const 1
                      call $fn_255
                    end
                    local.get 4
                    i32.load offset=8
                    local.tee 1
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 1
                    call $fn_241
                    br 2 (;@6;)
                  end
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 1
                  i32.load offset=12
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 8
              i32.const 1
              i32.atomic.rmw.add
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.const 1
                call $fn_255
              end
              local.get 4
              i32.const 16
              i32.add
              global.set 0
              br 1 (;@4;)
            end
            unreachable
          end
          local.get 7
          i32.load offset=8
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $fn_241
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=56
        local.tee 1
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 6
      local.get 1
      i32.const 12
      i32.mul
      i32.add
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=4
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          call $fn_241
        end
        block  ;; label = @3
          local.get 6
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 2
          if  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.get 2
            call_indirect (type 2)
          end
          local.get 1
          call $free
        end
        local.get 6
        i32.const 12
        i32.add
        local.tee 6
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=60
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=52
      call $free_if_nonzero_208
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6140
  ;; Public source: skgpu::ganesh::SurfaceContext::AsyncReadPixelContext::runClientCallbackMaybe() | src/gpu/ganesh/SurfaceContext.cpp | match: close
  (func $fn_6140 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=188
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=184
          br_table 2 (;@1;) 0 (;@3;) 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        i32.load offset=24
        local.set 2
        i32.const 68
        call $allocate_or_abort_207
        local.tee 1
        i32.const 1848132
        i32.store
        local.get 1
        local.get 2
        i32.store offset=64
        local.get 1
        i64.const 34359738368
        i64.store offset=56 align=4
        local.get 1
        local.get 1
        i32.const 4
        i32.add
        i32.store offset=52
      end
      local.get 0
      i32.load offset=12
      i32.const 2
      i32.div_s
      local.set 6
      local.get 0
      i32.load offset=8
      i32.const 2
      i32.div_s
      local.set 7
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -64
        i32.sub
        local.set 5
        local.get 0
        i32.const 24
        i32.add
        local.set 4
        local.get 0
        i64.load offset=8
        local.set 9
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 3
            local.get 9
            i64.store offset=40
            local.get 0
            i32.load offset=16
            local.set 2
            local.get 0
            i32.load offset=28
            local.set 8
            local.get 3
            local.get 9
            i64.store offset=32
            local.get 1
            local.get 4
            local.get 3
            i32.const 32
            i32.add
            local.get 8
            local.get 2
            call $fn_2744
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            local.get 4
            i32.load
            local.set 2
          end
          i32.const 0
          local.set 1
          local.get 2
          i32.load offset=144
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load
          local.tee 2
          i32.load offset=112
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load offset=156
            i32.const 4
            i32.ne
            local.get 2
            i32.load
            i32.load offset=64
            call_indirect (type 2)
            local.get 2
            i32.const 0
            i32.store offset=144
          end
        end
        local.get 5
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i64.extend_i32_u
        local.get 6
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        local.set 10
        local.get 0
        i32.const 104
        i32.add
        local.set 4
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 3
            local.get 10
            i64.store offset=40
            local.get 0
            i32.load offset=16
            local.set 2
            local.get 0
            i32.load offset=68
            local.set 6
            local.get 3
            local.get 10
            i64.store offset=24
            local.get 1
            local.get 5
            local.get 3
            i32.const 24
            i32.add
            local.get 6
            local.get 2
            call $fn_2744
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            local.get 5
            i32.load
            local.set 2
          end
          i32.const 0
          local.set 1
          local.get 2
          i32.load offset=144
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load
          local.tee 2
          i32.load offset=112
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load offset=156
            i32.const 4
            i32.ne
            local.get 2
            i32.load
            i32.load offset=64
            call_indirect (type 2)
            local.get 2
            i32.const 0
            i32.store offset=144
          end
        end
        local.get 4
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 144
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 3
            local.get 10
            i64.store offset=40
            local.get 0
            i32.load offset=16
            local.set 2
            local.get 0
            i32.load offset=108
            local.set 6
            local.get 3
            local.get 10
            i64.store offset=16
            local.get 1
            local.get 4
            local.get 3
            i32.const 16
            i32.add
            local.get 6
            local.get 2
            call $fn_2744
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            local.get 4
            i32.load
            local.set 2
          end
          i32.const 0
          local.set 1
          local.get 2
          i32.load offset=144
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load
          local.tee 2
          i32.load offset=112
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load offset=156
            i32.const 4
            i32.ne
            local.get 2
            i32.load
            i32.load offset=64
            call_indirect (type 2)
            local.get 2
            i32.const 0
            i32.store offset=144
          end
        end
        local.get 5
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        if  ;; label = @3
          local.get 3
          local.get 9
          i64.store offset=40
          local.get 0
          i32.load offset=16
          local.set 2
          local.get 0
          i32.load offset=148
          local.set 4
          local.get 3
          local.get 9
          i64.store offset=8
          local.get 1
          local.get 5
          local.get 3
          i32.const 8
          i32.add
          local.get 4
          local.get 2
          call $fn_2744
          br_if 1 (;@2;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          local.get 5
          i32.load
          local.set 2
        end
        i32.const 0
        local.set 1
        local.get 2
        i32.load offset=144
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.load
        local.tee 2
        i32.load offset=112
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load offset=156
          i32.const 4
          i32.ne
          local.get 2
          i32.load
          i32.load offset=64
          call_indirect (type 2)
          local.get 2
          i32.const 0
          i32.store offset=144
        end
      end
      local.get 0
      i32.load offset=4
      local.get 1
      local.get 0
      i32.load
      call_indirect (type 2)
      block  ;; label = @2
        local.get 0
        i32.load offset=176
        local.tee 1
        local.get 0
        i32.const 160
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 2
        local.get 1
        local.get 1
        i32.load
        local.get 2
        i32.add
        i32.load
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=152
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=144
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_241
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=136
        local.tee 1
        local.get 0
        i32.const 120
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 2
        local.get 1
        local.get 1
        i32.load
        local.get 2
        i32.add
        i32.load
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=112
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=104
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_241
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=96
        local.tee 1
        local.get 0
        i32.const 80
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 2
        local.get 1
        local.get 1
        i32.load
        local.get 2
        i32.add
        i32.load
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=64
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_241
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=56
        local.tee 1
        local.get 0
        i32.const 40
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          i32.const 20
        end
        local.set 2
        local.get 1
        local.get 1
        i32.load
        local.get 2
        i32.add
        i32.load
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $fn_241
      end
      local.get 0
      call $free
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6141
  ;; Public source: std::__2::__function::__value_func<void (void*, void const*)>::swap[abi:nn190106](std::__2::__function::__value_func<void (void*, void const*)>&) | src/gpu/ganesh/SurfaceContext.cpp | match: exact
  (func $fn_6141 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.set 2
      local.get 0
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 3
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 2)
          local.get 0
          i32.load offset=16
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 0)
          local.get 0
          i32.const 0
          i32.store offset=16
          local.get 1
          i32.load offset=16
          local.tee 2
          local.get 0
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 2)
          local.get 1
          i32.load offset=16
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=16
          call_indirect (type 0)
          local.get 1
          i32.const 0
          i32.store offset=16
          local.get 0
          local.get 0
          i32.store offset=16
          local.get 3
          local.get 1
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 2)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=16
          call_indirect (type 0)
          local.get 1
          local.get 1
          i32.store offset=16
          br 2 (;@1;)
        end
        local.get 4
        local.get 1
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        local.get 0
        i32.load offset=16
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=16
        call_indirect (type 0)
        local.get 0
        local.get 1
        i32.load offset=16
        i32.store offset=16
        local.get 1
        local.get 1
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 0
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        local.get 1
        i32.load offset=16
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=16
        call_indirect (type 0)
        local.get 1
        local.get 0
        i32.load offset=16
        i32.store offset=16
        local.get 0
        local.get 0
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 1
      local.get 4
      i32.store offset=16
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6142
  (func $fn_6142 (type 51) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 1360
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        i32.const 0
        local.get 9
        call_indirect (type 2)
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 13
        if (result i32)  ;; label = @3
          local.get 13
          local.get 13
          i32.load
          i32.load offset=20
          call_indirect (type 1)
        else
          i32.const 0
        end
        local.tee 13
        i32.eqz
        br_if 0 (;@2;)
        local.get 13
        i32.load8_u offset=6
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 10
          i32.const 0
          local.get 9
          call_indirect (type 2)
          br 2 (;@1;)
        end
        local.get 13
        local.get 13
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load8_u offset=12
        i32.const 8
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.const 0
        local.get 9
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.tee 13
      i32.load8_u offset=171
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 10
        i32.const 0
        local.get 9
        call_indirect (type 2)
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load
              local.get 5
              i32.load offset=8
              local.get 5
              i32.load
              local.tee 12
              i32.sub
              i32.ne
              br_if 0 (;@5;)
              local.get 6
              i32.load offset=4
              local.get 5
              i32.load offset=12
              local.get 5
              i32.load offset=4
              local.tee 15
              i32.sub
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=20
              local.get 4
              i32.load
              call $via_image_reinterpret_color_space_1028
              local.get 0
              i32.load offset=8
              local.tee 13
              if  ;; label = @6
                local.get 13
                i32.const 1
                i32.atomic.rmw.add offset=4
                drop
              end
              local.get 11
              local.get 13
              i32.store offset=1348
              local.get 11
              i32.const 1356
              i32.add
              local.get 0
              i32.load16_u offset=16
              i32.store16
              local.get 11
              local.get 0
              i32.load offset=12
              i32.store offset=1352
              i32.eqz
              br_if 1 (;@4;)
              local.get 11
              i32.const 1348
              i32.add
              i32.load
              local.tee 4
              if (result i32)  ;; label = @6
                local.get 4
                local.get 4
                i32.load
                i32.load offset=12
                call_indirect (type 1)
              else
                i32.const 0
              end
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=4
              local.set 4
              local.get 11
              local.get 11
              i32.load offset=1348
              i32.store offset=1320
              local.get 11
              i32.const 0
              i32.store offset=1348
              local.get 11
              i32.const 1328
              i32.add
              local.get 11
              i32.const 1352
              i32.add
              local.tee 7
              i32.load16_u offset=4
              i32.store16
              local.get 11
              local.get 7
              i32.load
              i32.store offset=1324
              local.get 11
              i32.const 46
              i32.store offset=1316
              local.get 11
              i32.const 106583
              i32.store offset=1312
              local.get 11
              local.get 5
              v128.load align=4
              v128.store offset=112 align=8
              local.get 11
              local.get 11
              i64.load offset=1312 align=4
              i64.store offset=104
              local.get 11
              i32.const 1072
              i32.add
              local.get 4
              local.get 11
              i32.const 1320
              i32.add
              i32.const 0
              local.get 11
              i32.const 112
              i32.add
              i32.const 0
              i32.const 1
              local.get 11
              i32.const 104
              i32.add
              call $fn_1863
              local.get 11
              i32.load offset=1072
              local.set 5
              local.get 11
              i32.const 0
              i32.store offset=1072
              local.get 11
              i32.load offset=1348
              local.set 4
              local.get 11
              local.get 5
              i32.store offset=1348
              block  ;; label = @6
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 11
              local.get 11
              i32.load offset=1076
              i32.store offset=1352
              local.get 11
              local.get 11
              i32.load16_u offset=1080
              i32.store16 offset=1356
              block  ;; label = @6
                local.get 11
                i32.load offset=1072
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              block  ;; label = @6
                local.get 11
                i32.load offset=1320
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                local.get 4
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              i32.const 0
              local.set 15
              i32.const 0
              local.set 12
              local.get 11
              i32.load offset=1348
              br_if 2 (;@3;)
              local.get 10
              i32.const 0
              local.get 9
              call_indirect (type 2)
              br 3 (;@2;)
            end
            local.get 13
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 11
            local.get 13
            i32.store offset=1348
            local.get 11
            i32.const 1356
            i32.add
            local.get 0
            i32.load16_u offset=16
            i32.store16
            local.get 11
            local.get 0
            i32.load offset=12
            i32.store offset=1352
          end
          local.get 11
          local.get 6
          i64.load align=4
          i64.store offset=1336
          local.get 0
          i32.load offset=32
          local.set 13
          local.get 4
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 11
          local.get 4
          i32.store offset=1332
          local.get 11
          local.get 11
          i64.load offset=1336
          i64.store offset=96
          local.get 11
          i32.const 672
          i32.add
          local.get 11
          i32.const 96
          i32.add
          i32.const 4
          local.get 13
          local.get 11
          i32.const 1332
          i32.add
          call $fn_1341
          block  ;; label = @4
            local.get 11
            i32.load offset=1332
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            call $free
          end
          local.get 11
          i32.const 784
          i32.add
          local.get 11
          i32.const 672
          i32.add
          call $fn_657
          local.set 13
          local.get 11
          local.get 5
          v128.load align=4
          v128.store offset=1032 align=8
          local.get 11
          local.get 0
          i32.load offset=4
          i32.store offset=984
          local.get 11
          i32.const 984
          i32.add
          local.get 11
          i32.const 1072
          i32.add
          local.get 13
          call $fn_347
          local.tee 5
          i32.const 1
          local.get 0
          i32.load offset=8
          i32.load8_u offset=171
          i32.const 0
          call $fn_1157
          local.set 4
          local.get 5
          call $fn_251
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 11
              local.get 4
              i32.load offset=8
              i64.load offset=120
              local.tee 17
              i64.store32 offset=584
              local.get 11
              i64.const 0
              i64.store offset=576 align=4
              local.get 11
              local.get 17
              i64.const 32
              i64.shr_u
              i64.store32 offset=588
              local.get 11
              local.get 11
              v128.load offset=1032 align=8
              v128.store offset=64 align=8
              local.get 11
              local.get 11
              v128.load offset=576 align=4
              v128.store offset=80 align=8
              local.get 0
              local.get 4
              local.get 11
              i32.const 80
              i32.add
              local.get 11
              i32.const -64
              i32.sub
              local.get 7
              local.get 8
              call $fn_2748
              br_if 1 (;@4;)
              local.get 4
              local.get 4
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 13
            call $fn_251
            local.get 10
            i32.const 0
            local.get 9
            call_indirect (type 2)
            local.get 11
            i32.const 672
            i32.add
            call $fn_211
            drop
            br 2 (;@2;)
          end
          local.get 13
          call $fn_251
          local.get 4
          i32.load offset=8
          local.tee 7
          if  ;; label = @4
            local.get 7
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 4
          i32.load16_u offset=16
          local.set 8
          local.get 4
          i32.load offset=12
          local.set 13
          local.get 11
          i32.load offset=1348
          local.set 5
          local.get 11
          local.get 7
          i32.store offset=1348
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 11
          local.get 8
          i32.store16 offset=1356
          local.get 11
          local.get 13
          i32.store offset=1352
          local.get 4
          local.get 4
          i32.load
          i32.load offset=4
          call_indirect (type 0)
          local.get 11
          i32.const 672
          i32.add
          call $fn_211
          drop
          i32.const 0
          local.set 15
          i32.const 0
          local.set 12
        end
        local.get 11
        local.get 6
        i64.load align=4
        local.tee 17
        i64.store offset=56
        local.get 11
        local.get 17
        i64.store offset=1280
        local.get 11
        i32.const 1292
        i32.add
        local.tee 5
        local.tee 4
        local.get 11
        i64.load offset=56 align=4
        i64.store offset=12 align=4
        local.get 4
        i64.const 8589934593
        i64.store offset=4 align=4
        local.get 4
        i32.const 0
        i32.store
        local.get 11
        local.get 1
        i32.store offset=1072
        local.get 11
        i32.const 1072
        i32.add
        local.tee 8
        local.get 11
        i32.const 1256
        i32.add
        local.get 5
        call $fn_657
        local.tee 4
        i32.const 0
        i32.const 0
        i32.const 0
        call $fn_1157
        local.set 7
        local.get 4
        call $fn_251
        i32.const 0
        local.set 4
        local.get 3
        if  ;; label = @3
          local.get 11
          local.get 1
          i32.store offset=1072
          local.get 8
          local.get 11
          i32.const 1232
          i32.add
          local.get 5
          call $fn_657
          local.tee 5
          i32.const 0
          i32.const 0
          i32.const 0
          call $fn_1157
          local.set 4
          local.get 5
          call $fn_251
        end
        local.get 11
        i32.load offset=1308
        local.set 13
        local.get 11
        i32.load offset=1304
        local.set 14
        local.get 11
        i32.const 1292
        i32.add
        local.tee 16
        i32.load
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 11
        i32.const 1212
        i32.add
        local.tee 5
        local.get 8
        i32.store
        local.get 5
        local.get 16
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 5
        local.get 14
        i32.const 2
        i32.div_s
        i64.extend_i32_u
        local.get 13
        i32.const 2
        i32.div_s
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.store offset=12 align=4
        local.get 11
        local.get 1
        i32.store offset=1072
        local.get 11
        i32.const 1072
        i32.add
        local.tee 8
        local.get 11
        i32.const 1188
        i32.add
        local.get 5
        call $fn_657
        local.tee 14
        i32.const 0
        i32.const 0
        i32.const 0
        call $fn_1157
        local.set 13
        local.get 14
        call $fn_251
        local.get 11
        local.get 1
        i32.store offset=1072
        local.get 8
        local.get 11
        i32.const 1164
        i32.add
        local.get 5
        call $fn_657
        local.tee 8
        i32.const 0
        i32.const 0
        i32.const 0
        call $fn_1157
        local.set 14
        local.get 8
        call $fn_251
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 13
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 14
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i32.const 0
                    local.get 9
                    call_indirect (type 2)
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    br_if 0 (;@8;)
                    local.get 10
                    i32.const 0
                    local.get 9
                    call_indirect (type 2)
                    br 2 (;@6;)
                  end
                  local.get 2
                  local.get 11
                  i32.const 1072
                  i32.add
                  call $fn_6234
                  local.get 11
                  i32.const 1032
                  i32.add
                  local.tee 2
                  i64.const 69784829952
                  i64.store offset=32 align=4
                  local.get 2
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store offset=16 align=4
                  local.get 2
                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                  v128.store align=4
                  local.get 2
                  local.get 12
                  f32.convert_i32_s
                  local.get 15
                  f32.convert_i32_s
                  call $fn_292
                  local.get 11
                  i32.const 1024
                  i32.add
                  local.get 0
                  i32.load offset=4
                  i32.load offset=8
                  i32.load offset=120
                  local.get 7
                  i32.load offset=28
                  local.get 7
                  i32.load offset=8
                  i32.const 16
                  i32.add
                  i32.const 1
                  call $fn_2226
                  local.get 11
                  i32.load offset=1024
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i32.const 0
                    local.get 9
                    call_indirect (type 2)
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.load offset=4
                  i32.load offset=8
                  i32.load offset=120
                  i32.load offset=20
                  local.get 11
                  i32.load offset=1028
                  local.set 12
                  local.get 11
                  i32.const 0
                  i32.store offset=1016
                  local.get 11
                  i32.const 0
                  i32.store offset=992
                  local.get 11
                  i32.const 0
                  i32.store offset=984
                  local.get 11
                  i32.const 0
                  i32.store offset=976
                  local.get 11
                  i32.const 0
                  i32.store offset=952
                  local.get 11
                  i32.const 0
                  i32.store offset=944
                  local.get 11
                  i32.const 0
                  i32.store offset=936
                  local.get 11
                  i32.const 0
                  i32.store offset=912
                  local.get 11
                  i32.const 0
                  i32.store offset=904
                  local.get 11
                  i32.const 0
                  i32.store offset=896
                  local.get 11
                  i32.const 0
                  i32.store offset=872
                  local.get 11
                  i32.const 0
                  i32.store offset=864
                  local.get 11
                  i32.const 0
                  i32.store offset=840
                  local.get 11
                  i64.const 0
                  i64.store offset=832
                  local.get 11
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=816
                  local.get 11
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=800
                  local.get 11
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=784
                  local.get 11
                  local.get 11
                  i32.const 1088
                  i32.add
                  i32.load
                  i32.store offset=860
                  local.get 11
                  local.get 11
                  v128.load offset=1072
                  v128.store offset=844 align=4
                  local.get 11
                  i32.load offset=1348
                  local.tee 2
                  if  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  i32.const 1
                  i32.shr_u
                  local.get 12
                  i32.const 0
                  i32.ne
                  i32.and
                  local.set 8
                  local.get 11
                  local.get 11
                  i32.const 1356
                  i32.add
                  i32.load16_u
                  i32.store16 offset=780
                  local.get 11
                  local.get 11
                  i32.load offset=1352
                  i32.store offset=776
                  local.get 11
                  local.get 2
                  i32.store offset=772
                  local.get 11
                  i32.const 772
                  i32.add
                  local.get 0
                  i32.load offset=32
                  local.get 11
                  i32.const 1032
                  i32.add
                  i32.const 0
                  call $fn_535
                  local.set 12
                  block  ;; label = @8
                    local.get 11
                    i32.load offset=772
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 7
                  local.get 12
                  local.get 11
                  i32.const 784
                  i32.add
                  i32.const 0
                  i32.const 1
                  i32.const 0
                  call $fn_1857
                  call $fn_2171
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      local.get 7
                      i32.load offset=8
                      i64.load offset=120
                      local.tee 17
                      i64.store32 offset=584
                      local.get 11
                      i64.const 0
                      i64.store offset=576 align=4
                      local.get 11
                      local.get 17
                      i64.const 32
                      i64.shr_u
                      i64.store32 offset=588
                      local.get 11
                      i32.const 672
                      i32.add
                      local.tee 2
                      local.get 7
                      i32.const 1
                      local.get 11
                      i32.const 576
                      i32.add
                      call $fn_2172
                      local.get 11
                      i32.const 984
                      i32.add
                      local.get 2
                      call $fn_2745
                      local.get 2
                      call $fn_1410
                      local.get 11
                      i32.load offset=984
                      br_if 0 (;@9;)
                      local.get 10
                      i32.const 0
                      local.get 9
                      call_indirect (type 2)
                      br 1 (;@8;)
                    end
                    local.get 11
                    i32.const 1352
                    i32.add
                    local.set 2
                    block  ;; label = @9
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      i32.load offset=1348
                      local.tee 12
                      if  ;; label = @10
                        local.get 12
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 11
                      local.get 12
                      i32.store offset=760
                      local.get 11
                      local.get 2
                      i32.load16_u offset=4
                      i32.store16 offset=768
                      local.get 11
                      local.get 2
                      i32.load
                      i32.store offset=764
                      local.get 11
                      i32.const 760
                      i32.add
                      local.get 0
                      i32.load offset=32
                      local.get 11
                      i32.const 1032
                      i32.add
                      i32.const 0
                      call $fn_535
                      local.set 15
                      block  ;; label = @10
                        local.get 11
                        i32.load offset=760
                        local.tee 12
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 12
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 12
                        local.get 12
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 4
                      local.get 15
                      call $fn_2171
                      local.get 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      local.get 4
                      i32.load offset=8
                      i64.load offset=120
                      local.tee 17
                      i64.store32 offset=584
                      local.get 11
                      i64.const 0
                      i64.store offset=576 align=4
                      local.get 11
                      local.get 17
                      i64.const 32
                      i64.shr_u
                      i64.store32 offset=588
                      local.get 11
                      i32.const 672
                      i32.add
                      local.tee 12
                      local.get 4
                      i32.const 1
                      local.get 11
                      i32.const 576
                      i32.add
                      call $fn_2172
                      local.get 11
                      i32.const 944
                      i32.add
                      local.get 12
                      call $fn_2745
                      local.get 12
                      call $fn_1410
                      local.get 11
                      i32.load offset=944
                      br_if 0 (;@9;)
                      local.get 10
                      i32.const 0
                      local.get 9
                      call_indirect (type 2)
                      br 1 (;@8;)
                    end
                    local.get 11
                    i32.const 1032
                    i32.add
                    f32.const 0x1p+1 (;=2;)
                    f32.const 0x1p+1 (;=2;)
                    call $fn_972
                    local.get 11
                    i32.const 0
                    i32.store offset=728
                    local.get 11
                    i64.const 0
                    i64.store offset=720
                    local.get 11
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=704
                    local.get 11
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=688
                    local.get 11
                    local.get 11
                    i32.const 1108
                    i32.add
                    i32.load
                    i32.store offset=748
                    local.get 11
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=672
                    local.get 11
                    local.get 11
                    v128.load offset=1092 align=4
                    v128.store offset=732 align=4
                    local.get 11
                    i32.load offset=1348
                    local.tee 12
                    if  ;; label = @9
                      local.get 12
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 11
                    local.get 12
                    i32.store offset=660
                    local.get 11
                    local.get 2
                    i32.load16_u offset=4
                    i32.store16 offset=668
                    local.get 11
                    local.get 2
                    i32.load
                    i32.store offset=664
                    local.get 11
                    i32.const 660
                    i32.add
                    local.get 0
                    i32.load offset=32
                    local.get 11
                    i32.const 1032
                    i32.add
                    i32.const 1
                    call $fn_535
                    local.set 15
                    block  ;; label = @9
                      local.get 11
                      i32.load offset=660
                      local.tee 12
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 12
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 12
                      local.get 12
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 13
                    local.get 15
                    local.get 11
                    i32.const 672
                    i32.add
                    i32.const 0
                    i32.const 1
                    i32.const 0
                    call $fn_1857
                    call $fn_2171
                    block  ;; label = @9
                      local.get 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      local.get 13
                      i32.load offset=8
                      i64.load offset=120
                      local.tee 17
                      i64.store32 offset=528
                      local.get 11
                      i64.const 0
                      i64.store offset=520 align=4
                      local.get 11
                      local.get 17
                      i64.const 32
                      i64.shr_u
                      i64.store32 offset=532
                      local.get 11
                      i32.const 576
                      i32.add
                      local.tee 12
                      local.get 13
                      i32.const 1
                      local.get 11
                      i32.const 520
                      i32.add
                      call $fn_2172
                      local.get 11
                      i32.const 904
                      i32.add
                      local.get 12
                      call $fn_2745
                      local.get 12
                      call $fn_1410
                      local.get 11
                      i32.load offset=904
                      br_if 0 (;@9;)
                      local.get 10
                      i32.const 0
                      local.get 9
                      call_indirect (type 2)
                      br 1 (;@8;)
                    end
                    local.get 11
                    i32.const 0
                    i32.store offset=632
                    local.get 11
                    i64.const 0
                    i64.store offset=624
                    local.get 11
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=608
                    local.get 11
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=592
                    local.get 11
                    local.get 11
                    i32.const 1128
                    i32.add
                    i32.load
                    i32.store offset=652
                    local.get 11
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=576
                    local.get 11
                    local.get 11
                    v128.load offset=1112 align=8
                    v128.store offset=636 align=4
                    local.get 11
                    i32.load offset=1348
                    local.set 12
                    local.get 11
                    i32.const 0
                    i32.store offset=1348
                    local.get 11
                    local.get 12
                    i32.store offset=564
                    local.get 11
                    local.get 2
                    i32.load16_u offset=4
                    i32.store16 offset=572
                    local.get 11
                    local.get 2
                    i32.load
                    i32.store offset=568
                    local.get 11
                    i32.const 564
                    i32.add
                    local.get 0
                    i32.load offset=32
                    local.get 11
                    i32.const 1032
                    i32.add
                    i32.const 1
                    call $fn_535
                    local.set 12
                    block  ;; label = @9
                      local.get 11
                      i32.load offset=564
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 14
                    local.get 12
                    local.get 11
                    i32.const 576
                    i32.add
                    i32.const 0
                    i32.const 1
                    i32.const 0
                    call $fn_1857
                    call $fn_2171
                    block  ;; label = @9
                      local.get 8
                      if  ;; label = @10
                        local.get 11
                        local.get 14
                        i32.load offset=8
                        i64.load offset=120
                        local.tee 17
                        i64.store32 offset=488
                        local.get 11
                        i64.const 0
                        i64.store offset=480 align=4
                        local.get 11
                        local.get 17
                        i64.const 32
                        i64.shr_u
                        i64.store32 offset=492
                        local.get 11
                        i32.const 520
                        i32.add
                        local.tee 2
                        local.get 14
                        i32.const 1
                        local.get 11
                        i32.const 480
                        i32.add
                        call $fn_2172
                        local.get 11
                        i32.const 864
                        i32.add
                        local.get 2
                        call $fn_2745
                        local.get 2
                        call $fn_1410
                        local.get 11
                        i32.load offset=864
                        br_if 1 (;@9;)
                        local.get 10
                        i32.const 0
                        local.get 9
                        call_indirect (type 2)
                        br 2 (;@8;)
                      end
                      local.get 11
                      i32.const 520
                      i32.add
                      local.get 11
                      i32.const 480
                      i32.add
                      local.tee 0
                      local.get 11
                      i32.const 1292
                      i32.add
                      local.tee 2
                      call $fn_657
                      local.tee 6
                      call $fn_1420
                      local.get 6
                      call $fn_251
                      local.get 0
                      local.get 11
                      i32.const 440
                      i32.add
                      local.tee 0
                      local.get 5
                      call $fn_657
                      local.tee 6
                      call $fn_1420
                      local.get 6
                      call $fn_251
                      local.get 0
                      local.get 11
                      i32.const 400
                      i32.add
                      local.tee 6
                      local.get 5
                      call $fn_657
                      local.tee 0
                      call $fn_1420
                      local.get 0
                      call $fn_251
                      local.get 11
                      i64.const 0
                      i64.store offset=400
                      local.get 11
                      i32.const 408
                      i32.add
                      local.tee 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store align=4
                      local.get 0
                      local.set 8
                      local.get 11
                      i32.const 0
                      i32.store offset=432
                      local.get 3
                      if  ;; label = @10
                        local.get 11
                        i32.const 364
                        i32.add
                        local.tee 0
                        local.get 11
                        i32.const 340
                        i32.add
                        local.get 2
                        call $fn_657
                        local.tee 2
                        call $fn_1420
                        local.get 6
                        local.get 0
                        call $fn_2749
                        local.get 0
                        call $fn_570
                        local.get 2
                        call $fn_251
                      end
                      local.get 11
                      local.get 11
                      i64.load offset=520
                      i64.store offset=304
                      local.get 11
                      i32.const 312
                      i32.add
                      local.get 11
                      i32.const 528
                      i32.add
                      call $fn_347
                      drop
                      local.get 11
                      i32.load offset=552
                      local.tee 0
                      if  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.atomic.rmw.add
                        drop
                      end
                      local.get 11
                      i64.const 0
                      i64.store offset=296 align=4
                      local.get 11
                      local.get 0
                      i32.store offset=336
                      local.get 11
                      i64.const 0
                      i64.store offset=48
                      block  ;; label = @10
                        local.get 7
                        local.get 1
                        local.get 11
                        i32.const 304
                        i32.add
                        local.get 11
                        i32.const 48
                        i32.add
                        call $fn_1068
                        if  ;; label = @11
                          local.get 11
                          local.get 11
                          i64.load offset=480
                          i64.store offset=256
                          local.get 11
                          i32.const 264
                          i32.add
                          local.get 11
                          i32.const 488
                          i32.add
                          call $fn_347
                          drop
                          local.get 11
                          i32.load offset=512
                          local.tee 0
                          if  ;; label = @12
                            local.get 0
                            i32.const 1
                            i32.atomic.rmw.add
                            drop
                          end
                          local.get 11
                          i64.const 0
                          i64.store offset=248 align=4
                          local.get 11
                          local.get 0
                          i32.store offset=288
                          local.get 11
                          i64.const 0
                          i64.store offset=40
                          local.get 13
                          local.get 1
                          local.get 11
                          i32.const 256
                          i32.add
                          local.get 11
                          i32.const 40
                          i32.add
                          call $fn_1068
                          if  ;; label = @12
                            local.get 11
                            local.get 11
                            i64.load offset=440
                            i64.store offset=208
                            local.get 11
                            i32.const 216
                            i32.add
                            local.get 11
                            i32.const 448
                            i32.add
                            call $fn_347
                            drop
                            local.get 11
                            i32.load offset=472
                            local.tee 0
                            if  ;; label = @13
                              local.get 0
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                            end
                            local.get 11
                            i64.const 0
                            i64.store offset=200 align=4
                            local.get 11
                            local.get 0
                            i32.store offset=240
                            local.get 11
                            i64.const 0
                            i64.store offset=32
                            local.get 14
                            local.get 1
                            local.get 11
                            i32.const 208
                            i32.add
                            local.get 11
                            i32.const 32
                            i32.add
                            call $fn_1068
                            local.set 2
                            block  ;; label = @13
                              local.get 3
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 2
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 11
                              local.get 11
                              i64.load offset=400
                              i64.store offset=160
                              local.get 11
                              i32.const 168
                              i32.add
                              local.get 8
                              call $fn_347
                              drop
                              local.get 11
                              i32.load offset=432
                              local.tee 0
                              if  ;; label = @14
                                local.get 0
                                i32.const 1
                                i32.atomic.rmw.add
                                drop
                              end
                              local.get 11
                              i64.const 0
                              i64.store offset=152 align=4
                              local.get 11
                              local.get 0
                              i32.store offset=192
                              local.get 11
                              i64.const 0
                              i64.store offset=24
                              local.get 4
                              local.get 1
                              local.get 11
                              i32.const 160
                              i32.add
                              local.tee 0
                              local.get 11
                              i32.const 24
                              i32.add
                              call $fn_1068
                              local.set 2
                              local.get 0
                              call $fn_570
                            end
                            local.get 11
                            i32.const 208
                            i32.add
                            call $fn_570
                            local.get 11
                            i32.const 256
                            i32.add
                            call $fn_570
                            local.get 11
                            i32.const 304
                            i32.add
                            call $fn_570
                            i32.const 0
                            local.set 0
                            local.get 2
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 1
                            i32.load offset=48
                            local.set 1
                            i32.const 68
                            call $allocate_or_abort_207
                            local.tee 0
                            i32.const 1848132
                            i32.store
                            local.get 0
                            local.get 1
                            i32.store offset=64
                            local.get 0
                            i64.const 34359738368
                            i64.store offset=56 align=4
                            local.get 0
                            local.get 0
                            i32.const 4
                            i32.add
                            i32.store offset=52
                            local.get 11
                            i32.load offset=552
                            local.tee 1
                            if  ;; label = @13
                              local.get 1
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                            end
                            local.get 11
                            local.get 1
                            i32.store offset=148
                            local.get 0
                            local.get 11
                            i32.const 148
                            i32.add
                            local.tee 1
                            local.get 11
                            i32.load offset=524
                            call $fn_2746
                            local.get 1
                            call $via_image_encode_to_bytes_833
                            local.get 11
                            i32.load offset=512
                            local.tee 1
                            if  ;; label = @13
                              local.get 1
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                            end
                            local.get 11
                            local.get 1
                            i32.store offset=144
                            local.get 0
                            local.get 11
                            i32.const 144
                            i32.add
                            local.tee 1
                            local.get 11
                            i32.load offset=484
                            call $fn_2746
                            local.get 1
                            call $via_image_encode_to_bytes_833
                            local.get 11
                            i32.load offset=472
                            local.tee 1
                            if  ;; label = @13
                              local.get 1
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                            end
                            local.get 11
                            local.get 1
                            i32.store offset=140
                            local.get 0
                            local.get 11
                            i32.const 140
                            i32.add
                            local.tee 1
                            local.get 11
                            i32.load offset=444
                            call $fn_2746
                            local.get 1
                            call $via_image_encode_to_bytes_833
                            local.get 3
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 11
                            i32.load offset=432
                            local.tee 1
                            if  ;; label = @13
                              local.get 1
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                            end
                            local.get 11
                            local.get 1
                            i32.store offset=136
                            local.get 0
                            local.get 11
                            i32.const 136
                            i32.add
                            local.tee 1
                            local.get 11
                            i32.load offset=404
                            call $fn_2746
                            local.get 1
                            call $via_image_encode_to_bytes_833
                            br 2 (;@10;)
                          end
                          local.get 11
                          i32.const 256
                          i32.add
                          call $fn_570
                        end
                        local.get 11
                        i32.const 304
                        i32.add
                        call $fn_570
                        i32.const 0
                        local.set 0
                      end
                      local.get 10
                      local.get 0
                      local.get 9
                      call_indirect (type 2)
                      local.get 11
                      i32.const 400
                      i32.add
                      call $fn_570
                      local.get 11
                      i32.const 440
                      i32.add
                      call $fn_570
                      local.get 11
                      i32.const 480
                      i32.add
                      call $fn_570
                      local.get 11
                      i32.const 520
                      i32.add
                      call $fn_570
                      br 1 (;@8;)
                    end
                    i32.const 192
                    call $allocate_or_abort_207
                    local.set 2
                    local.get 11
                    local.get 6
                    i64.load align=4
                    local.tee 17
                    i64.store offset=128
                    local.get 1
                    i32.load offset=84
                    local.set 12
                    local.get 11
                    local.get 17
                    i64.store offset=16
                    local.get 11
                    i32.const 904
                    i32.add
                    local.set 3
                    local.get 11
                    i32.const 864
                    i32.add
                    local.set 6
                    local.get 11
                    i32.const 944
                    i32.add
                    local.set 8
                    local.get 2
                    local.get 10
                    i32.store offset=4
                    local.get 2
                    local.get 9
                    i32.store
                    local.get 11
                    i64.load offset=16 align=4
                    local.set 17
                    local.get 2
                    local.get 12
                    i32.store offset=16
                    local.get 2
                    local.get 17
                    i64.store offset=8
                    local.get 11
                    i32.const 984
                    i32.add
                    local.tee 9
                    i32.load
                    local.set 10
                    local.get 9
                    i32.const 0
                    i32.store
                    local.get 2
                    local.get 10
                    i32.store offset=24
                    local.get 2
                    local.get 9
                    i32.load offset=4
                    i32.store offset=28
                    local.get 9
                    i32.load offset=8
                    local.set 10
                    local.get 9
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    local.get 10
                    i32.store offset=32
                    block  ;; label = @9
                      local.get 9
                      i32.load offset=32
                      local.tee 10
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.store offset=56
                        br 1 (;@9;)
                      end
                      local.get 9
                      i32.const 16
                      i32.add
                      local.get 10
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        local.get 2
                        i32.const 40
                        i32.add
                        local.tee 10
                        i32.store offset=56
                        local.get 9
                        i32.load offset=32
                        local.tee 9
                        local.get 10
                        local.get 9
                        i32.load
                        i32.load offset=12
                        call_indirect (type 2)
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 10
                      i32.store offset=56
                      local.get 9
                      i32.const 0
                      i32.store offset=32
                    end
                    local.get 3
                    i32.load
                    local.set 9
                    local.get 3
                    i32.const 0
                    i32.store
                    local.get 2
                    local.get 9
                    i32.store offset=64
                    local.get 2
                    local.get 3
                    i32.load offset=4
                    i32.store offset=68
                    local.get 3
                    i32.load offset=8
                    local.set 9
                    local.get 3
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    local.get 9
                    i32.store offset=72
                    block  ;; label = @9
                      local.get 3
                      i32.load offset=32
                      local.tee 9
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.store offset=96
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 16
                      i32.add
                      local.get 9
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        local.get 2
                        i32.const 80
                        i32.add
                        local.tee 9
                        i32.store offset=96
                        local.get 3
                        i32.load offset=32
                        local.tee 3
                        local.get 9
                        local.get 3
                        i32.load
                        i32.load offset=12
                        call_indirect (type 2)
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 9
                      i32.store offset=96
                      local.get 3
                      i32.const 0
                      i32.store offset=32
                    end
                    local.get 6
                    i32.load
                    local.set 3
                    local.get 6
                    i32.const 0
                    i32.store
                    local.get 2
                    local.get 3
                    i32.store offset=104
                    local.get 2
                    local.get 6
                    i32.load offset=4
                    i32.store offset=108
                    local.get 6
                    i32.load offset=8
                    local.set 3
                    local.get 6
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    local.get 3
                    i32.store offset=112
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=32
                      local.tee 3
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.store offset=136
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.const 16
                      i32.add
                      local.get 3
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        local.get 2
                        i32.const 120
                        i32.add
                        local.tee 3
                        i32.store offset=136
                        local.get 6
                        i32.load offset=32
                        local.tee 6
                        local.get 3
                        local.get 6
                        i32.load
                        i32.load offset=12
                        call_indirect (type 2)
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 3
                      i32.store offset=136
                      local.get 6
                      i32.const 0
                      i32.store offset=32
                    end
                    local.get 8
                    i32.load
                    local.set 3
                    local.get 8
                    i32.const 0
                    i32.store
                    local.get 2
                    local.get 3
                    i32.store offset=144
                    local.get 2
                    local.get 8
                    i32.load offset=4
                    i32.store offset=148
                    local.get 8
                    i32.load offset=8
                    local.set 3
                    local.get 8
                    i32.const 0
                    i32.store offset=8
                    local.get 2
                    local.get 3
                    i32.store offset=152
                    block  ;; label = @9
                      local.get 8
                      i32.load offset=32
                      local.tee 3
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 0
                        i32.store offset=176
                        br 1 (;@9;)
                      end
                      local.get 8
                      i32.const 16
                      i32.add
                      local.get 3
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        local.get 2
                        i32.const 160
                        i32.add
                        local.tee 3
                        i32.store offset=176
                        local.get 8
                        i32.load offset=32
                        local.tee 6
                        local.get 3
                        local.get 6
                        i32.load
                        i32.load offset=12
                        call_indirect (type 2)
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 3
                      i32.store offset=176
                      local.get 8
                      i32.const 0
                      i32.store offset=32
                    end
                    local.get 2
                    i32.const 0
                    i32.store8 offset=188
                    local.get 2
                    i32.const 0
                    i32.store offset=184
                    local.get 11
                    i32.const 0
                    i32.store offset=536
                    local.get 11
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=520 align=8
                    local.get 11
                    local.get 2
                    i32.store offset=548
                    local.get 11
                    local.get 2
                    i32.store offset=540
                    local.get 11
                    i32.const 8531
                    i32.store offset=544
                    local.get 11
                    i32.const 8532
                    i32.store offset=532
                    local.get 11
                    local.get 1
                    i32.store offset=400
                    local.get 11
                    local.get 0
                    i32.load offset=8
                    local.tee 0
                    i32.const 0
                    i32.ne
                    i32.store offset=484
                    local.get 11
                    local.get 0
                    i32.store offset=440
                    local.get 11
                    local.get 11
                    i32.const 440
                    i32.add
                    i32.store offset=480
                    local.get 11
                    local.get 11
                    i64.load offset=480 align=4
                    i64.store offset=8
                    local.get 11
                    i32.const 364
                    i32.add
                    local.get 11
                    i32.const 400
                    i32.add
                    local.get 11
                    i32.const 8
                    i32.add
                    local.get 11
                    i32.const 520
                    i32.add
                    call $fn_1264
                  end
                  local.get 11
                  i32.const 864
                  i32.add
                  call $fn_1410
                  local.get 11
                  i32.const 904
                  i32.add
                  call $fn_1410
                  local.get 11
                  i32.const 944
                  i32.add
                  call $fn_1410
                  local.get 11
                  i32.const 984
                  i32.add
                  call $fn_1410
                  br 1 (;@6;)
                end
                local.get 10
                i32.const 0
                local.get 9
                call_indirect (type 2)
                local.get 14
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 14
              local.get 14
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 13
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 13
          local.get 13
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 5
        call $fn_211
        drop
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 7
        if  ;; label = @3
          local.get 7
          local.get 7
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 11
        i32.const 1292
        i32.add
        call $fn_211
        drop
      end
      local.get 11
      i32.load offset=1348
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 11
    i32.const 1360
    i32.add
    global.set 0)
  ;; Function 6143
  ;; Initial table slot: 8530, 8532
  (func $fn_6143 (type 0) (param i32)
    local.get 0
    i32.const 1
    i32.store8 offset=188
    local.get 0
    call $fn_6140)
  ;; Function 6144
  ;; Public source: skgpu::ganesh::SurfaceContext::asyncReadPixels(GrDirectContext*, SkIRect const&, SkColorType, void (*)(void*, std::__2::unique_ptr<SkImage::AsyncReadResult const, std::__2::default_delete<SkImage::AsyncReadResult const>>), void*)::$_0::__invoke(void*, bool) | src/gpu/ganesh/SurfaceContext.cpp | match: exact
  ;; Initial table slot: 8529, 8531
  (func $fn_6144 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.set 1
        local.get 0
        i32.load offset=24
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=136
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=64
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=136
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=104
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=112
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=136
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=144
        i32.eqz
        br_if 1 (;@1;)
        i32.const 2
        local.set 1
        local.get 0
        i32.load offset=152
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        i32.const 1
        i32.const 2
        local.get 2
        i32.load8_u offset=136
        select
        local.set 1
        br 1 (;@1;)
      end
      i32.const 2
      local.set 1
    end
    local.get 0
    local.get 1
    i32.store offset=184
    local.get 0
    call $fn_6140)
  ;; Function 6145
  (func $fn_6145 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.const 0
          local.get 6
          call_indirect (type 2)
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 8
          if (result i32)  ;; label = @4
            local.get 8
            local.get 8
            i32.load
            i32.load offset=20
            call_indirect (type 1)
          else
            i32.const 0
          end
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load8_u offset=6
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.const 0
            local.get 6
            call_indirect (type 2)
            br 2 (;@2;)
          end
          local.get 8
          local.get 8
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load8_u offset=12
          i32.const 8
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const 0
          local.get 6
          call_indirect (type 2)
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 2
                                                            i32.load offset=4
                                                            local.tee 8
                                                            br_table 23 (;@5;) 25 (;@3;) 25 (;@3;) 24 (;@4;) 0 (;@28;) 2 (;@26;) 3 (;@25;) 9 (;@19;) 11 (;@17;) 10 (;@18;) 23 (;@5;) 23 (;@5;) 23 (;@5;) 12 (;@16;) 5 (;@23;) 6 (;@22;) 7 (;@21;) 8 (;@20;) 13 (;@15;) 14 (;@14;) 18 (;@10;) 19 (;@9;) 20 (;@8;) 15 (;@13;) 16 (;@12;) 17 (;@11;) 21 (;@7;) 1 (;@27;) 22 (;@6;) 4 (;@24;) 27 (;@1;)
                                                          end
                                                          i32.const 5
                                                          local.set 8
                                                          br 24 (;@3;)
                                                        end
                                                        i32.const 6
                                                        local.set 8
                                                        br 23 (;@3;)
                                                      end
                                                      i32.const 7
                                                      local.set 8
                                                      br 22 (;@3;)
                                                    end
                                                    i32.const 9
                                                    local.set 8
                                                    br 21 (;@3;)
                                                  end
                                                  i32.const 10
                                                  local.set 8
                                                  br 20 (;@3;)
                                                end
                                                i32.const 15
                                                local.set 8
                                                br 19 (;@3;)
                                              end
                                              i32.const 20
                                              local.set 8
                                              br 18 (;@3;)
                                            end
                                            i32.const 18
                                            local.set 8
                                            br 17 (;@3;)
                                          end
                                          i32.const 19
                                          local.set 8
                                          br 16 (;@3;)
                                        end
                                        i32.const 11
                                        local.set 8
                                        br 15 (;@3;)
                                      end
                                      i32.const 13
                                      local.set 8
                                      br 14 (;@3;)
                                    end
                                    i32.const 12
                                    local.set 8
                                    br 13 (;@3;)
                                  end
                                  i32.const 14
                                  local.set 8
                                  br 12 (;@3;)
                                end
                                i32.const 21
                                local.set 8
                                br 11 (;@3;)
                              end
                              i32.const 8
                              local.set 8
                              br 10 (;@3;)
                            end
                            i32.const 22
                            local.set 8
                            br 9 (;@3;)
                          end
                          i32.const 32
                          local.set 8
                          br 8 (;@3;)
                        end
                        i32.const 23
                        local.set 8
                        br 7 (;@3;)
                      end
                      i32.const 17
                      local.set 8
                      br 6 (;@3;)
                    end
                    i32.const 33
                    local.set 8
                    br 5 (;@3;)
                  end
                  i32.const 24
                  local.set 8
                  br 4 (;@3;)
                end
                i32.const 25
                local.set 8
                br 3 (;@3;)
              end
              i32.const 31
              local.set 8
              br 2 (;@3;)
            end
            local.get 7
            i32.const 0
            local.get 6
            call_indirect (type 2)
            br 2 (;@2;)
          end
          i32.const 4
          local.set 8
        end
        i32.const 1
        local.set 10
        block  ;; label = @3
          local.get 2
          i64.load offset=12 align=4
          local.tee 15
          i32.wrap_i64
          local.get 3
          i32.load offset=8
          local.get 3
          i32.load
          i32.sub
          i32.ne
          br_if 0 (;@3;)
          local.get 15
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.get 3
          i32.load offset=12
          local.get 3
          i32.load offset=4
          i32.sub
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=12
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=32
          local.get 2
          i32.load offset=8
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=20
          local.get 2
          i32.load
          call $via_image_reinterpret_color_space_1028
          i32.const 1
          i32.xor
          local.set 10
        end
        local.get 9
        i32.const 72
        i32.add
        local.get 0
        i32.load offset=8
        i32.const 16
        i32.add
        call $fn_841
        local.set 13
        local.get 9
        i32.const -64
        i32.sub
        local.get 0
        i32.load offset=4
        i32.load offset=8
        i32.load offset=120
        local.get 0
        i32.load offset=28
        local.get 13
        local.get 8
        call $fn_2226
        block  ;; label = @3
          local.get 9
          i32.load offset=64
          local.tee 11
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.const 0
            local.get 6
            call_indirect (type 2)
            br 1 (;@3;)
          end
          local.get 11
          i32.const 37
          i32.ge_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=28
          local.tee 12
          i32.const 37
          i32.ge_u
          br_if 2 (;@1;)
          local.get 12
          i32.const 2
          i32.shl
          i32.const 873580
          i32.add
          i32.load
          local.get 8
          i32.const 2
          i32.shl
          i32.const 873180
          i32.add
          i32.load
          local.get 11
          i32.const 2
          i32.shl
          i32.const 873312
          i32.add
          i32.load
          i32.and
          i32.and
          if  ;; label = @4
            local.get 7
            i32.const 0
            local.get 6
            call_indirect (type 2)
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 10
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.load offset=4
              local.set 8
              local.get 3
              i32.load
              local.set 5
              i32.const 0
              local.set 3
              br 1 (;@4;)
            end
            local.get 9
            i32.const 40
            i32.add
            local.tee 8
            local.get 9
            i32.const 212
            i32.add
            local.tee 10
            local.get 2
            call $fn_657
            local.tee 11
            local.get 0
            i32.load offset=28
            call $fn_1273
            local.get 11
            call $fn_251
            local.get 9
            local.get 3
            v128.load align=4
            v128.store offset=176 align=8
            local.get 9
            local.get 0
            i32.load offset=4
            i32.store offset=236
            local.get 9
            i32.const 236
            i32.add
            local.get 10
            local.get 8
            call $fn_347
            local.tee 8
            i32.const 1
            local.get 0
            i32.load offset=8
            i32.load8_u offset=171
            i32.const 0
            call $fn_1157
            local.set 3
            local.get 8
            call $fn_251
            block  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 9
                local.get 3
                i32.load offset=8
                i64.load offset=120
                local.tee 15
                i64.store32 offset=204
                local.get 9
                i64.const 0
                i64.store offset=196 align=4
                local.get 9
                local.get 15
                i64.const 32
                i64.shr_u
                i64.store32 offset=208
                local.get 9
                local.get 9
                v128.load offset=176 align=8
                v128.store offset=8 align=8
                local.get 9
                local.get 9
                v128.load offset=196 align=4
                v128.store offset=24 align=8
                local.get 0
                local.get 3
                local.get 9
                i32.const 24
                i32.add
                local.get 9
                i32.const 8
                i32.add
                local.get 4
                local.get 5
                call $fn_2748
                br_if 1 (;@5;)
                local.get 3
                local.get 3
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 7
              i32.const 0
              local.get 6
              call_indirect (type 2)
              local.get 9
              i32.const 40
              i32.add
              call $fn_251
              br 2 (;@3;)
            end
            local.get 9
            i32.const 40
            i32.add
            call $fn_251
            i32.const 0
            local.set 8
            i32.const 0
            local.set 5
            local.get 3
            local.set 0
          end
          local.get 2
          i64.load offset=12 align=4
          local.set 15
          local.get 9
          local.get 8
          i32.store offset=216
          local.get 9
          i64.const -2147483647
          i64.const 2147483647
          local.get 8
          i64.extend_i32_s
          local.get 15
          i64.const 32
          i64.shr_s
          i64.add
          local.tee 16
          local.get 16
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 16
          local.get 16
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=224
          local.get 9
          local.get 5
          i32.store offset=212
          local.get 9
          i64.const -2147483647
          i64.const 2147483647
          local.get 5
          i64.extend_i32_s
          local.get 15
          i64.extend32_s
          i64.add
          local.tee 15
          local.get 15
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 15
          local.get 15
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=220
          local.get 9
          i32.const 212
          i32.add
          local.set 5
          local.get 2
          i32.load offset=4
          local.set 4
          global.get 0
          i32.const 240
          i32.sub
          local.tee 2
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=8
                    i32.load8_u offset=171
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                  end
                  local.get 7
                  i32.const 0
                  local.get 6
                  call_indirect (type 2)
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 30
                i32.ge_u
                br_if 1 (;@5;)
                local.get 1
                i32.load offset=84
                local.set 8
                local.get 2
                i32.const 192
                i32.add
                local.get 0
                local.get 4
                i32.const 2
                i32.shl
                i32.const 873460
                i32.add
                i32.load
                local.get 5
                call $fn_2172
                block  ;; label = @7
                  local.get 2
                  i32.load offset=192
                  local.tee 10
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.load
                    local.set 8
                    local.get 5
                    i32.load offset=8
                    local.set 10
                    local.get 2
                    local.get 5
                    i32.load offset=12
                    local.get 5
                    i32.load offset=4
                    i32.sub
                    i32.store offset=168
                    local.get 2
                    local.get 10
                    local.get 8
                    i32.sub
                    i32.store offset=164
                    local.get 0
                    i32.load offset=32
                    local.set 10
                    local.get 0
                    i32.load offset=20
                    local.tee 8
                    if  ;; label = @9
                      local.get 8
                      i32.const 1
                      i32.atomic.rmw.add
                      drop
                    end
                    local.get 2
                    i32.const 160
                    i32.add
                    local.tee 11
                    local.get 8
                    i32.store
                    local.get 2
                    local.get 2
                    i64.load offset=164 align=4
                    i64.store offset=24
                    local.get 2
                    i32.const 172
                    i32.add
                    local.get 2
                    i32.const 24
                    i32.add
                    local.get 4
                    local.get 10
                    local.get 11
                    call $fn_1341
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=160
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      call $free
                    end
                    block  ;; label = @9
                      i32.const 1870008
                      i32.atomic.load8_u
                      i32.const 1
                      i32.and
                      br_if 0 (;@9;)
                      i32.const 1870008
                      call $fn_215
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1870004
                      i32.const 0
                      i32.store
                      i32.const 1870008
                      i32.const 257
                      i32.store16 align=1
                    end
                    i32.const 68
                    call $allocate_or_abort_207
                    local.set 4
                    i32.const 1870004
                    i32.load
                    local.set 8
                    local.get 4
                    local.get 4
                    i32.const 4
                    i32.add
                    i32.store offset=52
                    local.get 4
                    i32.const 1848132
                    i32.store
                    local.get 4
                    local.get 8
                    i32.store offset=64
                    local.get 4
                    i64.const 34359738368
                    i64.store offset=56 align=4
                    local.get 2
                    i32.const 120
                    i32.add
                    local.get 2
                    i32.const 96
                    i32.add
                    local.get 2
                    i32.const 172
                    i32.add
                    call $fn_657
                    local.tee 8
                    call $fn_1420
                    local.get 8
                    call $fn_251
                    local.get 2
                    i32.load offset=152
                    local.tee 10
                    if  ;; label = @9
                      local.get 10
                      i32.const 1
                      i32.atomic.rmw.add
                      drop
                    end
                    local.get 4
                    i32.const 52
                    i32.add
                    local.set 11
                    local.get 2
                    i32.load offset=124
                    local.set 12
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=56
                      local.tee 8
                      local.get 4
                      i32.load offset=60
                      i32.const 1
                      i32.shr_u
                      i32.lt_s
                      if  ;; label = @10
                        local.get 11
                        i32.load
                        local.get 8
                        i32.const 12
                        i32.mul
                        i32.add
                        local.tee 11
                        local.get 12
                        i32.store offset=8
                        local.get 11
                        i32.const 0
                        i32.store offset=4
                        local.get 11
                        local.get 10
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 8
                      i32.const 357913941
                      i32.ge_u
                      if  ;; label = @10
                        call $fn_230
                        local.get 4
                        i32.load offset=56
                        local.set 8
                      end
                      local.get 2
                      i64.const 357913941
                      i64.store offset=104
                      local.get 2
                      i32.const 12
                      i32.store offset=96
                      local.get 2
                      i32.const 232
                      i32.add
                      local.get 2
                      i32.const 96
                      i32.add
                      local.get 8
                      i32.const 1
                      i32.add
                      f64.const 0x1.8p+0 (;=1.5;)
                      call $fn_220
                      local.get 2
                      i32.load offset=232
                      local.get 4
                      i32.load offset=56
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 8
                      local.get 12
                      i32.store offset=8
                      local.get 8
                      i32.const 0
                      i32.store offset=4
                      local.get 8
                      local.get 10
                      i32.store
                      local.get 2
                      local.get 2
                      i64.load offset=232
                      local.tee 15
                      i64.store offset=96
                      local.get 2
                      local.get 15
                      i64.store offset=16
                      local.get 11
                      local.get 2
                      i32.const 16
                      i32.add
                      call $fn_2747
                      local.get 4
                      i32.load offset=56
                      local.set 8
                    end
                    local.get 4
                    local.get 8
                    i32.const 1
                    i32.add
                    i32.store offset=56
                    local.get 5
                    i32.load offset=4
                    local.set 8
                    local.get 5
                    i32.load
                    local.set 10
                    local.get 2
                    local.get 2
                    i64.load offset=120
                    i64.store offset=56
                    local.get 2
                    i32.const -64
                    i32.sub
                    local.get 2
                    i32.const 128
                    i32.add
                    local.tee 11
                    call $fn_347
                    local.get 2
                    i32.load offset=152
                    local.tee 5
                    if  ;; label = @9
                      local.get 5
                      i32.const 1
                      i32.atomic.rmw.add
                      drop
                    end
                    local.get 2
                    local.get 8
                    i32.store offset=52
                    local.get 2
                    local.get 10
                    i32.store offset=48
                    local.get 2
                    local.get 5
                    i32.store offset=88
                    local.get 2
                    local.get 2
                    i64.load offset=48 align=4
                    i64.store offset=8
                    local.get 0
                    local.get 1
                    local.get 2
                    i32.const 56
                    i32.add
                    local.get 2
                    i32.const 8
                    i32.add
                    call $fn_1068
                    local.set 1
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=88
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=4
                      local.tee 5
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=12
                        local.get 0
                        i32.load offset=8
                        local.get 5
                        call_indirect (type 2)
                      end
                      local.get 0
                      call $free
                    end
                    call $fn_251
                    local.get 7
                    local.get 4
                    i32.const 0
                    local.get 1
                    select
                    local.get 6
                    call_indirect (type 2)
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=152
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=4
                      local.tee 5
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=12
                        local.get 0
                        i32.load offset=8
                        local.get 5
                        call_indirect (type 2)
                      end
                      local.get 0
                      call $free
                    end
                    local.get 11
                    call $fn_251
                    local.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      local.get 4
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 2
                    i32.const 172
                    i32.add
                    call $fn_211
                    drop
                    br 1 (;@7;)
                  end
                  i32.const 192
                  call $allocate_or_abort_207
                  local.set 4
                  local.get 5
                  i32.load
                  local.set 11
                  local.get 5
                  i32.load offset=8
                  local.set 12
                  local.get 5
                  i32.load offset=4
                  local.set 14
                  local.get 5
                  i32.load offset=12
                  local.set 5
                  local.get 4
                  local.get 8
                  i32.store offset=16
                  local.get 4
                  local.get 7
                  i32.store offset=4
                  local.get 4
                  local.get 6
                  i32.store
                  local.get 4
                  local.get 12
                  local.get 11
                  i32.sub
                  i64.extend_i32_u
                  local.get 5
                  local.get 14
                  i32.sub
                  i64.extend_i32_u
                  i64.const 32
                  i64.shl
                  i64.or
                  i64.store offset=8
                  local.get 2
                  i32.const 0
                  i32.store offset=192
                  local.get 4
                  local.get 10
                  i32.store offset=24
                  local.get 4
                  local.get 2
                  i32.load offset=196
                  i32.store offset=28
                  local.get 2
                  i32.load offset=200
                  local.set 5
                  local.get 2
                  i32.const 0
                  i32.store offset=200
                  local.get 4
                  local.get 5
                  i32.store offset=32
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=224
                    local.tee 5
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      i32.const 0
                      i32.store offset=56
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.const 208
                    i32.add
                    local.get 5
                    i32.eq
                    if  ;; label = @9
                      local.get 4
                      local.get 4
                      i32.const 40
                      i32.add
                      local.tee 6
                      i32.store offset=56
                      local.get 5
                      local.get 6
                      local.get 5
                      i32.load
                      i32.load offset=12
                      call_indirect (type 2)
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 5
                    i32.store offset=56
                    local.get 2
                    i32.const 0
                    i32.store offset=224
                  end
                  local.get 4
                  i32.const 0
                  i32.store8 offset=188
                  local.get 4
                  i32.const 0
                  i32.store offset=184
                  local.get 4
                  i32.const 0
                  i32.store offset=176
                  local.get 4
                  i32.const 0
                  i32.store offset=152
                  local.get 4
                  i64.const 0
                  i64.store offset=144 align=4
                  local.get 4
                  i32.const 0
                  i32.store offset=136
                  local.get 4
                  i32.const 0
                  i32.store offset=112
                  local.get 4
                  i64.const 0
                  i64.store offset=104 align=4
                  local.get 4
                  i32.const 0
                  i32.store offset=96
                  local.get 4
                  i32.const 0
                  i32.store offset=72
                  local.get 4
                  i64.const 0
                  i64.store offset=64 align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=136
                  local.get 2
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=120 align=8
                  local.get 2
                  local.get 4
                  i32.store offset=148
                  local.get 2
                  local.get 4
                  i32.store offset=140
                  local.get 2
                  i32.const 8529
                  i32.store offset=144
                  local.get 2
                  i32.const 8530
                  i32.store offset=132
                  local.get 2
                  local.get 1
                  i32.store offset=232
                  local.get 2
                  local.get 0
                  i32.load offset=8
                  local.tee 0
                  i32.const 0
                  i32.ne
                  i32.store offset=100
                  local.get 2
                  local.get 0
                  i32.store offset=172
                  local.get 2
                  local.get 2
                  i32.const 172
                  i32.add
                  i32.store offset=96
                  local.get 2
                  local.get 2
                  i64.load offset=96 align=4
                  i64.store offset=32
                  local.get 2
                  i32.const 46
                  i32.add
                  local.get 2
                  i32.const 232
                  i32.add
                  local.get 2
                  i32.const 32
                  i32.add
                  local.get 2
                  i32.const 120
                  i32.add
                  call $fn_1264
                end
                i32.const 16
                local.set 0
                block  ;; label = @7
                  local.get 2
                  i32.load offset=224
                  local.tee 1
                  local.get 2
                  i32.const 208
                  i32.add
                  i32.ne
                  if  ;; label = @8
                    i32.const 20
                    local.set 0
                    local.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 1
                  local.get 1
                  i32.load
                  local.get 0
                  i32.add
                  i32.load
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 2
                  i32.load offset=200
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 2
                i32.load offset=192
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                call $fn_241
              end
              local.get 2
              i32.const 240
              i32.add
              global.set 0
              br 1 (;@4;)
            end
            unreachable
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 13
        i32.load8_u offset=80
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 13
          local.get 13
          i32.load
          i32.load
          call_indirect (type 1)
          drop
        end
        local.get 13
        i32.const 0
        i32.store8 offset=80
      end
      local.get 9
      i32.const 240
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6146
  (func $fn_6146 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 6
      local.get 6
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 6
      i32.load offset=16
      local.tee 7
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if (result i32)  ;; label = @2
        local.get 7
        i32.const 48
        i32.add
        local.get 8
        i32.const 40
        i32.add
        i32.const 65971
        call $fn_236
        local.tee 6
        call $fn_352
        local.get 6
        call $fn_209
        drop
        local.get 1
        i32.load offset=4
      else
        local.get 6
      end
      i32.load offset=8
      i32.load offset=120
      local.set 9
      local.get 1
      i32.load offset=8
      local.tee 6
      i32.load8_u offset=12
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      local.set 7
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=12
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 6
        i32.const 16
        i32.add
        local.get 7
        i32.const 16
        i32.add
        call $fn_2228
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=8
        local.tee 10
        i64.extend_i32_s
        local.get 4
        i32.load
        local.tee 11
        i64.extend_i32_s
        i64.sub
        local.tee 15
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=12
        local.tee 12
        i64.extend_i32_s
        local.get 4
        i32.load offset=4
        local.tee 13
        i64.extend_i32_s
        i64.sub
        local.tee 16
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 15
        local.get 16
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 10
        local.get 6
        i64.load offset=120
        local.tee 15
        i32.wrap_i64
        i32.gt_s
        br_if 0 (;@2;)
        local.get 11
        local.get 13
        i32.or
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 15
        i64.const 32
        i64.shr_s
        local.tee 16
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 15
        i64.extend32_s
        local.tee 17
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 16
        local.get 17
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 12
        local.get 15
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        local.tee 10
        i64.extend_i32_s
        local.get 3
        i32.load
        local.tee 11
        i64.extend_i32_s
        i64.sub
        local.tee 15
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=12
        local.tee 12
        i64.extend_i32_s
        local.get 3
        i32.load offset=4
        local.tee 13
        i64.extend_i32_s
        i64.sub
        local.tee 16
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 15
        local.get 16
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 10
        local.get 7
        i64.load offset=120
        local.tee 15
        i32.wrap_i64
        i32.gt_s
        br_if 0 (;@2;)
        local.get 11
        local.get 13
        i32.or
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 15
        i64.const 32
        i64.shr_s
        local.tee 16
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 15
        i64.extend32_s
        local.tee 17
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 16
        local.get 17
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 12
        local.get 15
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.gt_s
        br_if 0 (;@2;)
        local.get 9
        local.get 6
        local.get 4
        local.get 7
        local.get 3
        local.get 9
        i32.load
        i32.load offset=100
        call_indirect (type 10)
        local.set 14
      end
      local.get 14
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 5
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load
        call $fn_1588
        br_if 0 (;@2;)
        i32.const 0
        local.set 6
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 4
          i32.load offset=8
          local.get 4
          i32.load
          i32.sub
          local.get 3
          i32.load offset=8
          local.tee 7
          local.get 3
          i32.load
          i32.sub
          i32.le_s
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 7
          local.get 2
          i32.load
          local.tee 9
          i32.load offset=120
          i32.ne
          br_if 0 (;@3;)
          drop
          local.get 8
          i32.const 40
          i32.add
          local.get 9
          call $fn_486
          local.get 7
          local.get 8
          i32.load offset=40
          i32.lt_s
        end
        local.set 9
        block  ;; label = @3
          local.get 4
          i32.load offset=12
          local.get 4
          i32.load offset=4
          i32.sub
          local.get 3
          i32.load offset=12
          local.tee 7
          local.get 3
          i32.load offset=4
          i32.sub
          i32.le_s
          br_if 0 (;@3;)
          local.get 7
          local.get 2
          i32.load
          local.tee 10
          i32.load offset=124
          i32.ne
          br_if 0 (;@3;)
          local.get 8
          i32.const 40
          i32.add
          local.get 10
          call $fn_486
          local.get 7
          local.get 8
          i32.load offset=44
          i32.lt_s
          local.set 6
        end
        local.get 6
        local.get 9
        i32.or
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      i32.load offset=36
      local.get 1
      i32.load offset=8
      local.tee 7
      if  ;; label = @2
        local.get 7
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 8
      local.get 7
      i32.store offset=36
      local.get 1
      i32.load offset=12
      local.set 1
      local.get 8
      local.get 4
      v128.load align=4
      v128.store offset=16 align=8
      local.get 8
      local.get 3
      v128.load align=4
      v128.store align=8
      local.get 0
      local.set 3
      local.set 0
      global.get 0
      i32.const 48
      i32.sub
      local.tee 4
      global.set 0
      block  ;; label = @2
        local.get 2
        i32.load
        i32.load8_u offset=12
        i32.const 8
        i32.and
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=32
        local.tee 6
        if  ;; label = @3
          local.get 6
          local.get 0
          i32.load
          call $fn_799
          local.get 0
          i32.const 0
          i32.store offset=32
        end
        local.get 8
        i32.load offset=36
        local.set 6
        local.get 8
        i32.const 0
        i32.store offset=36
        local.get 4
        local.get 6
        i32.store offset=40
        local.get 2
        i32.load
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 4
        local.get 6
        i32.store offset=36
        local.get 4
        local.get 8
        v128.load offset=16 align=4
        v128.store offset=16 align=8
        local.get 4
        local.get 8
        v128.load align=4
        v128.store align=8
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        i32.const 144
        call $allocate_or_abort_207
        local.get 4
        i32.load offset=40
        local.set 9
        local.get 4
        i32.const 0
        i32.store offset=40
        local.get 4
        i32.load offset=36
        local.set 10
        local.get 4
        i32.const 0
        i32.store offset=36
        call $fn_1611
        local.tee 6
        local.get 10
        i32.store offset=100
        local.get 6
        i32.const 1846428
        i32.store
        local.get 6
        local.get 4
        v128.load align=4
        v128.store offset=104 align=4
        local.get 4
        v128.load offset=16 align=4
        local.set 18
        local.get 6
        local.get 1
        i32.store offset=140
        local.get 6
        local.get 5
        i32.store offset=136
        local.get 6
        local.get 18
        v128.store offset=120 align=4
        local.get 7
        local.get 9
        i32.store offset=12
        local.get 6
        local.get 0
        local.get 7
        i32.const 12
        i32.add
        call $fn_2201
        block  ;; label = @3
          local.get 7
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        local.get 6
        i32.store offset=44
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 4
          i32.load offset=36
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 4
          i32.load offset=40
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 3
        local.get 4
        i32.load offset=44
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 4
          local.get 1
          i32.store offset=32
          local.get 0
          local.get 4
          i32.const 32
          i32.add
          call $fn_2173
          drop
          block  ;; label = @4
            local.get 4
            i32.load offset=32
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 4
          i32.load offset=44
          local.get 0
          local.get 2
          i32.load
          i32.const 0
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          i32.load offset=120
          call $fn_1610
          local.get 4
          i32.load offset=44
          local.get 0
          i32.load
          call $fn_799
          local.get 4
          i32.load offset=44
        else
          i32.const 0
        end
        i32.store
      end
      local.get 4
      i32.const 48
      i32.add
      global.set 0
      local.get 8
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 8
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 6147
  (func $fn_6147 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.store offset=44
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=8
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 2
    local.get 1
    i32.store offset=60
    local.get 2
    local.get 1
    i32.const 0
    i32.ne
    i32.store offset=56
    local.get 2
    local.get 2
    i32.const 60
    i32.add
    i32.store offset=52
    local.get 2
    local.get 2
    i64.load offset=52 align=4
    i64.store
    local.get 2
    i32.const 50
    i32.add
    local.get 2
    i32.const 44
    i32.add
    local.get 2
    local.get 2
    i32.const 8
    i32.add
    call $fn_1264
    local.get 2
    i32.load8_u offset=50
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6148
  ;; Initial table slot: 8533
  (func $fn_6148 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1848112
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_251
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6149
  (func $fn_6149 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    local.get 4
    i32.load
    local.set 5
    local.get 3
    i32.load
    local.tee 8
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      local.get 5
      local.get 8
      i32.sub
      local.tee 5
      i32.store
      local.get 3
      i32.const 0
      i32.store
      i32.const 0
      local.set 8
    end
    local.get 2
    i32.load
    local.set 12
    local.get 1
    i32.load offset=8
    local.get 5
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      local.get 8
      local.get 5
      i32.sub
      local.tee 8
      i32.store
      local.get 4
      i32.const 0
      i32.store
      i32.const 0
      local.set 5
    end
    local.get 12
    i64.load offset=120
    local.set 16
    i64.load offset=120
    local.set 17
    local.get 4
    i32.load offset=4
    local.set 7
    local.get 3
    i32.load offset=4
    local.tee 2
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      local.get 7
      local.get 2
      i32.sub
      local.tee 7
      i32.store offset=4
      local.get 3
      i32.const 0
      i32.store offset=4
      i32.const 0
      local.set 2
    end
    local.get 7
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 3
      local.get 2
      local.get 7
      i32.sub
      local.tee 2
      i32.store offset=4
      local.get 4
      i32.const 0
      i32.store offset=4
      i32.const 0
      local.set 7
    end
    local.get 16
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.set 13
    local.get 17
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.set 14
    local.get 17
    i32.wrap_i64
    local.tee 9
    local.get 8
    i32.add
    local.get 5
    i32.sub
    local.get 3
    i32.load offset=8
    local.tee 10
    local.get 16
    i32.wrap_i64
    local.tee 15
    local.get 10
    local.get 15
    i32.lt_s
    select
    local.tee 11
    local.get 11
    local.get 5
    local.get 8
    i32.sub
    i32.add
    local.tee 5
    local.get 9
    i32.gt_s
    select
    local.set 11
    local.get 10
    local.get 15
    i32.le_s
    local.get 5
    local.get 9
    i32.le_s
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 11
      i32.store offset=8
      local.get 11
      local.set 10
    end
    local.get 2
    local.get 14
    i32.add
    local.get 7
    i32.sub
    local.get 3
    i32.load offset=12
    local.tee 5
    local.get 13
    local.get 5
    local.get 13
    i32.lt_s
    select
    local.tee 9
    local.get 9
    local.get 7
    local.get 2
    i32.sub
    i32.add
    local.tee 9
    local.get 14
    i32.gt_s
    select
    local.set 7
    local.get 5
    local.get 13
    i32.le_s
    local.get 9
    local.get 14
    i32.le_s
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 7
      i32.store offset=12
      local.get 7
      local.set 5
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 11
          i64.extend_i32_s
          local.get 8
          i64.extend_i32_u
          i64.sub
          local.tee 16
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 7
          i64.extend_i32_s
          local.get 2
          i64.extend_i32_u
          i64.sub
          local.tee 17
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 16
          local.get 17
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      i64.load align=4
      local.set 16
      local.get 12
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 6
      i64.const -2147483647
      i64.const 2147483647
      local.get 10
      local.get 8
      i32.sub
      i64.extend_i32_s
      local.get 16
      i64.extend32_s
      i64.add
      local.tee 17
      local.get 17
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 17
      local.get 17
      i64.const -2147483647
      i64.le_s
      select
      i64.store32 offset=52
      local.get 6
      local.get 16
      i64.const 32
      i64.shr_u
      i64.store32 offset=48
      local.get 6
      local.get 16
      i64.store32 offset=44
      local.get 6
      local.get 12
      i32.store offset=60
      local.get 6
      i64.const -2147483647
      i64.const 2147483647
      local.get 5
      local.get 2
      i32.sub
      i64.extend_i32_s
      local.get 16
      i64.const 32
      i64.shr_s
      i64.add
      local.tee 16
      local.get 16
      i64.const 2147483647
      i64.ge_s
      select
      local.tee 16
      local.get 16
      i64.const -2147483647
      i64.le_s
      select
      i64.store32 offset=56
      local.get 3
      v128.load align=4
      local.set 18
      local.get 6
      local.get 6
      i64.load offset=52 align=4
      i64.store offset=16
      local.get 6
      local.get 6
      i64.load offset=44 align=4
      i64.store offset=8
      local.get 6
      local.get 18
      v128.store offset=24 align=8
      local.get 0
      local.get 1
      local.get 6
      i32.const 60
      i32.add
      local.get 6
      i32.const 24
      i32.add
      local.get 6
      i32.const 8
      i32.add
      i32.const 0
      call $fn_6146
      local.get 6
      i32.load offset=60
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6150
  (func $fn_6150 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 5
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 11
      local.get 0
      i32.load offset=8
      i64.load offset=120
      local.tee 23
      i64.store offset=16
      local.get 11
      local.get 23
      i64.store offset=32
      local.get 11
      i32.const 40
      i32.add
      local.get 2
      local.get 11
      i32.const 16
      i32.add
      local.get 3
      call $fn_6152
      local.get 2
      local.get 11
      i64.load offset=40
      i64.store align=4
      local.get 2
      i32.const 8
      i32.add
      local.get 11
      i32.const 48
      i32.add
      local.tee 10
      call $fn_1422
      local.get 11
      i32.load offset=72
      local.set 4
      local.get 11
      i32.const 0
      i32.store offset=72
      local.get 2
      i32.load offset=32
      local.set 5
      local.get 2
      local.get 4
      i32.store offset=32
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 4
          if  ;; label = @4
            local.get 5
            i32.load offset=12
            local.get 5
            i32.load offset=8
            local.get 4
            call_indirect (type 2)
          end
          local.get 5
          call $free
        end
        local.get 11
        i32.load offset=72
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=4
        local.tee 4
        if  ;; label = @3
          local.get 5
          i32.load offset=12
          local.get 5
          i32.load offset=8
          local.get 4
          call_indirect (type 2)
        end
        local.get 5
        call $free
      end
      local.get 10
      call $fn_251
      local.get 2
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=16
              local.tee 5
              i32.const 1
              i32.sub
              local.tee 4
              i32.const 29
              i32.lt_u
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 5
                br_table 5 (;@1;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 0 (;@6;) 2 (;@4;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 0 (;@6;)
              end
              unreachable
            end
            local.get 2
            i32.load offset=4
            local.set 10
            i32.const 1
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 0 (;@8;) 0 (;@8;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 0 (;@8;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 1 (;@7;) 2 (;@6;) 6 (;@2;) 0 (;@8;) 0 (;@8;) 2 (;@6;) 2 (;@6;) 2 (;@6;) 3 (;@5;) 0 (;@8;) 1 (;@7;) 1 (;@7;) 2 (;@6;) 1 (;@7;) 3 (;@5;) 1 (;@7;) 1 (;@7;) 5 (;@3;) 6 (;@2;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 6 (;@2;)
                  end
                  i32.const 2
                  local.set 5
                  br 5 (;@2;)
                end
                i32.const 4
                local.set 5
                br 4 (;@2;)
              end
              i32.const 8
              local.set 5
              br 3 (;@2;)
            end
            i32.const 16
            local.set 5
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=4
          local.set 10
        end
        i32.const 3
        local.set 5
      end
      local.get 10
      local.get 5
      i32.rem_u
      br_if 0 (;@1;)
      local.get 11
      local.get 3
      i64.load align=4
      local.tee 23
      i64.store offset=8
      local.get 11
      local.get 23
      i64.store offset=24
      block (result i32)  ;; label = @2
        i32.const 0
        local.set 5
        global.get 0
        i32.const 832
        i32.sub
        local.tee 4
        global.set 0
        local.get 0
        i32.load offset=4
        i32.load offset=16
        local.tee 3
        i32.load8_u offset=64
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 48
          i32.add
          local.get 4
          i32.const 120
          i32.add
          i32.const 34999
          call $fn_236
          local.tee 3
          call $fn_352
          local.get 3
          call $fn_209
          drop
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.tee 10
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=8
            local.tee 13
            i32.load offset=12
            local.tee 1
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=16
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 8
            i32.and
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=20
            i32.eqz
            local.get 0
            i32.load offset=32
            i32.eqz
            i32.xor
            br_if 0 (;@4;)
            local.get 13
            local.get 10
            i32.load offset=68
            local.get 13
            i32.load
            i32.load offset=8
            call_indirect (type 3)
            i32.eqz
            br_if 0 (;@4;)
            local.get 13
            i32.load offset=8
            local.set 17
            i32.const 1
            local.set 6
            block  ;; label = @5
              local.get 4
              i32.const 120
              i32.add
              local.get 2
              i32.const 8
              i32.add
              local.tee 7
              i32.load
              local.get 2
              i32.load offset=20
              local.get 0
              i32.const 20
              i32.add
              local.tee 18
              i32.load
              local.get 0
              i32.load offset=32
              call $fn_428
              local.tee 1
              i32.load8_u offset=1
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 1
              i32.load8_u offset=3
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 1
              i32.load8_u offset=5
              local.set 6
            end
            local.get 1
            i32.load8_u offset=6
            local.set 3
            local.get 1
            i32.load8_u
            local.set 1
            local.get 4
            i32.const 728
            i32.add
            local.get 10
            i32.load offset=8
            i32.load offset=120
            local.tee 9
            i32.const 5
            i32.const 0
            call $fn_553
            block  ;; label = @5
              block  ;; label = @6
                local.get 9
                i32.load8_u offset=21
                i32.const 4
                i32.and
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 2
                  i32.load offset=16
                  i32.const 5
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                local.get 0
                i32.load offset=28
                local.set 14
                local.get 0
                local.get 0
                i32.load
                i32.load offset=8
                call_indirect (type 1)
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 14
                  i32.const 5
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 1 (;@6;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                local.get 4
                i32.load8_u offset=824
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 10
                i32.load8_u offset=76
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i64.const 0
                  i64.store offset=720 align=4
                  local.get 4
                  local.get 10
                  i32.store offset=592
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=136 align=8
                  local.get 4
                  i64.const 0
                  i64.store offset=64
                  local.get 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=120 align=8
                  local.get 4
                  i32.const 528
                  i32.add
                  local.get 4
                  i32.const 592
                  i32.add
                  local.get 4
                  i32.const -64
                  i32.sub
                  local.get 4
                  i32.const 120
                  i32.add
                  call $fn_1264
                  local.get 4
                  i32.load8_u offset=528
                  i32.const 1
                  i32.ne
                  br_if 2 (;@5;)
                end
                local.get 4
                local.get 10
                i32.store offset=120
                local.get 4
                i32.const 120
                i32.add
                call $fn_6155
                local.set 5
              end
              local.get 0
              i32.load offset=4
              local.tee 14
              local.get 14
              i32.load
              i32.load offset=32
              call_indirect (type 1)
              br_if 0 (;@5;)
              local.get 5
              local.get 17
              i32.load8_u offset=148
              i32.const 1
              i32.and
              if (result i32)  ;; label = @6
                i32.const 0
              else
                local.get 9
                local.get 17
                local.get 9
                i32.load
                i32.load offset=96
                call_indirect (type 3)
              end
              i32.const 1
              i32.xor
              i32.or
              if  ;; label = @6
                local.get 4
                i32.const 704
                i32.add
                local.tee 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=4
                local.get 4
                i32.const 120
                i32.add
                local.tee 3
                i32.const 0
                i32.store8 offset=96
                local.get 3
                i64.const 5
                i64.store offset=88
                local.get 3
                i32.const 0
                i32.store8 offset=80
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 5
                    if  ;; label = @9
                      local.get 18
                      i32.load
                      local.tee 1
                      if  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.atomic.rmw.add
                        drop
                      end
                      local.get 4
                      i32.const 700
                      i32.add
                      local.tee 13
                      local.get 1
                      i32.store
                      local.get 6
                      local.get 4
                      i32.const 592
                      i32.add
                      i32.const 5
                      i32.const 3
                      local.get 13
                      call $fn_765
                      local.tee 1
                      call $fn_2204
                      local.get 1
                      call $fn_251
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=700
                        local.tee 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        call $free
                      end
                      local.get 3
                      local.get 4
                      i32.const 728
                      i32.add
                      call $fn_1428
                      i32.const 12816
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 18
                    call $fn_2204
                    local.get 4
                    i32.const 592
                    i32.add
                    local.tee 1
                    local.get 13
                    i32.const 16
                    i32.add
                    call $fn_3933
                    local.get 3
                    local.get 1
                    call $fn_1428
                    local.get 1
                    i32.load8_u offset=80
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load
                      call_indirect (type 1)
                      drop
                    end
                    local.get 1
                    i32.const 0
                    i32.store8 offset=80
                    local.get 3
                    i32.load8_u offset=96
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 0
                    i32.load16_u offset=16
                  end
                  local.set 13
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=8
                  call_indirect (type 1)
                  local.set 9
                  local.get 0
                  i32.load offset=12
                  local.set 12
                  local.get 10
                  i32.load offset=32
                  local.set 1
                  local.get 2
                  i64.load offset=24 align=4
                  local.set 23
                  local.get 4
                  i32.const 34
                  i32.store offset=572
                  local.get 4
                  i32.const 35035
                  i32.store offset=568
                  local.get 4
                  local.get 23
                  i64.store offset=576
                  local.get 4
                  local.get 23
                  i64.store offset=40
                  local.get 4
                  local.get 4
                  i64.load offset=568 align=4
                  i64.store offset=32
                  local.get 4
                  i32.const 588
                  i32.add
                  local.get 1
                  local.get 3
                  local.get 4
                  i32.const 40
                  i32.add
                  i32.const 0
                  i32.const 1
                  i32.const 0
                  i32.const 0
                  i32.const 1
                  i32.const 0
                  local.get 4
                  i32.const 32
                  i32.add
                  i32.const 1
                  call $fn_1261
                  local.get 4
                  i32.load offset=588
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  i32.const 4
                  i32.add
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                  local.get 1
                  local.get 1
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.tee 1
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 4
                  local.get 13
                  i32.store16 offset=608
                  local.get 4
                  i32.const 0
                  local.get 12
                  local.get 9
                  select
                  local.tee 8
                  i32.store offset=604
                  local.get 4
                  local.get 1
                  i32.store offset=600
                  local.get 4
                  local.get 10
                  i32.store offset=596
                  local.get 4
                  i32.const 1848112
                  i32.store offset=592
                  local.get 4
                  i32.const 612
                  i32.add
                  local.get 6
                  call $fn_1854
                  drop
                  local.get 4
                  local.get 2
                  i64.load align=4
                  i64.store offset=528
                  local.get 4
                  i32.const 536
                  i32.add
                  local.get 7
                  call $fn_347
                  local.set 9
                  local.get 2
                  i32.load offset=32
                  local.tee 2
                  if  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 4
                  local.get 2
                  i32.store offset=560
                  local.get 4
                  local.get 4
                  i64.load offset=528
                  i64.store offset=488
                  local.get 4
                  i32.const 496
                  i32.add
                  local.get 9
                  call $fn_347
                  local.set 7
                  local.get 4
                  i32.load offset=560
                  local.tee 2
                  if  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 4
                  local.get 2
                  i32.store offset=520
                  local.get 5
                  if  ;; label = @8
                    local.get 4
                    i32.const 428
                    i32.add
                    local.tee 2
                    local.get 9
                    i32.const 5
                    call $fn_1273
                    local.get 4
                    i32.const 488
                    i32.add
                    local.get 4
                    i32.const 452
                    i32.add
                    local.get 2
                    local.get 4
                    i32.load offset=528
                    local.get 4
                    i32.load offset=532
                    call $fn_3727
                    local.tee 9
                    call $fn_2749
                    local.get 9
                    call $fn_570
                    local.get 2
                    call $fn_251
                  end
                  local.get 4
                  local.get 4
                  i64.load offset=488
                  i64.store offset=392
                  local.get 4
                  i32.const 400
                  i32.add
                  local.get 7
                  call $fn_347
                  drop
                  local.get 4
                  i32.load offset=520
                  local.tee 2
                  if  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 4
                  i64.const 0
                  i64.store offset=384 align=4
                  local.get 4
                  local.get 2
                  i32.store offset=424
                  local.get 4
                  i64.const 0
                  i64.store offset=24
                  local.get 4
                  i32.const 592
                  i32.add
                  local.get 10
                  local.get 4
                  i32.const 392
                  i32.add
                  local.tee 2
                  local.get 4
                  i32.const 24
                  i32.add
                  call $fn_6150
                  local.set 9
                  local.get 2
                  call $fn_570
                  block (result i32)  ;; label = @8
                    i32.const 0
                    local.get 9
                    i32.eqz
                    br_if 0 (;@8;)
                    drop
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=8
                    call_indirect (type 1)
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        if  ;; label = @11
                          local.get 4
                          local.get 13
                          i32.store16 offset=380
                          local.get 4
                          local.get 8
                          i32.store offset=376
                          local.get 4
                          local.get 1
                          i32.store offset=372
                          local.get 4
                          local.get 10
                          i32.store offset=452
                          local.get 4
                          i32.const 372
                          i32.add
                          local.get 6
                          i32.load offset=12
                          i32.const 908636
                          i32.const 0
                          call $fn_535
                          call $fn_6154
                          local.set 2
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=372
                            local.tee 1
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 1
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                          end
                          local.get 4
                          i32.load offset=544
                          i32.const 9
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 4
                          i32.const 12306
                          i32.store16 offset=452
                          local.get 2
                          local.get 4
                          i32.const 452
                          i32.add
                          call $fn_2820
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 13
                        i32.store16 offset=368
                        local.get 4
                        local.get 8
                        i32.store offset=364
                        local.get 4
                        local.get 1
                        i32.store offset=360
                        local.get 4
                        i32.const 360
                        i32.add
                        local.get 6
                        i32.load offset=12
                        i32.const 908636
                        i32.const 0
                        call $fn_535
                        local.set 2
                        local.get 4
                        i32.load offset=360
                        local.tee 1
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 1
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 2
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 1
                        i32.const 0
                        br 2 (;@8;)
                      end
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=8
                      call_indirect (type 1)
                      local.get 4
                      local.get 4
                      i64.load offset=512
                      local.tee 23
                      i64.store32 offset=460
                      local.get 4
                      i64.const 0
                      i64.store offset=452 align=4
                      local.get 4
                      local.get 23
                      i64.const 32
                      i64.shr_u
                      i64.store32 offset=464
                      local.get 4
                      local.get 11
                      i64.load offset=8 align=4
                      local.tee 24
                      i64.store32 offset=344
                      local.get 4
                      local.get 24
                      i64.const 32
                      i64.shr_u
                      i64.store32 offset=348
                      local.get 4
                      i64.const -2147483647
                      i64.const 2147483647
                      local.get 24
                      i64.const 32
                      i64.shr_s
                      local.get 23
                      i64.const 32
                      i64.shr_s
                      i64.add
                      local.tee 25
                      local.get 25
                      i64.const 2147483647
                      i64.ge_s
                      select
                      local.tee 25
                      local.get 25
                      i64.const -2147483647
                      i64.le_s
                      select
                      i64.store32 offset=356
                      local.get 4
                      i64.const -2147483647
                      i64.const 2147483647
                      local.get 24
                      i64.extend32_s
                      local.get 23
                      i64.extend32_s
                      i64.add
                      local.tee 23
                      local.get 23
                      i64.const 2147483647
                      i64.ge_s
                      select
                      local.tee 23
                      local.get 23
                      i64.const -2147483647
                      i64.le_s
                      select
                      i64.store32 offset=352
                      local.get 4
                      i32.const 452
                      i32.add
                      local.get 4
                      i32.const 344
                      i32.add
                      local.get 2
                      call $fn_6151
                      i32.const 0
                      local.set 1
                      i32.const 1
                      br 1 (;@8;)
                    end
                    local.get 11
                    i64.load offset=8 align=4
                    local.set 23
                    local.get 4
                    i32.load offset=588
                    local.set 5
                    local.get 4
                    i32.const 0
                    i32.store offset=588
                    local.get 4
                    i64.load offset=512
                    local.tee 24
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    local.set 10
                    i32.const 0
                    local.set 2
                    local.get 5
                    if  ;; label = @9
                      local.get 5
                      local.get 5
                      i32.load
                      i32.const 12
                      i32.sub
                      i32.load
                      i32.add
                      local.set 2
                    end
                    local.get 4
                    local.get 24
                    i64.store32 offset=332
                    local.get 4
                    local.get 10
                    i32.store offset=336
                    local.get 4
                    local.get 4
                    i64.load offset=332 align=4
                    i64.store offset=16
                    local.get 4
                    i64.const 0
                    i64.store offset=324 align=4
                    local.get 4
                    local.get 2
                    i32.store offset=340
                    local.get 4
                    local.get 23
                    i64.store offset=312
                    local.get 4
                    i64.const 0
                    i64.store offset=8
                    local.get 4
                    local.get 23
                    i64.store
                    local.get 4
                    i32.const 452
                    i32.add
                    local.get 0
                    local.get 4
                    i32.const 340
                    i32.add
                    local.get 4
                    i32.const 8
                    i32.add
                    local.get 4
                    call $fn_6149
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=452
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 2
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 0
                    i32.const 0
                    i32.ne
                  end
                  local.set 8
                  local.get 4
                  i32.const 488
                  i32.add
                  call $fn_570
                  local.get 4
                  i32.const 528
                  i32.add
                  call $fn_570
                  local.get 4
                  i32.const 592
                  i32.add
                  call $fn_6148
                  drop
                  block  ;; label = @8
                    local.get 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 4
                  i32.load offset=588
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.const 12
                  i32.sub
                  i32.load
                  i32.add
                  local.tee 0
                  i32.const 4
                  i32.add
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 3
                i32.load8_u offset=80
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load
                  call_indirect (type 1)
                  drop
                end
                local.get 3
                i32.const 0
                i32.store8 offset=80
                local.get 6
                call $fn_251
                br 1 (;@5;)
              end
              local.get 4
              i32.const 452
              i32.add
              local.get 9
              local.get 0
              i32.load offset=28
              local.get 13
              i32.const 16
              i32.add
              local.get 2
              i32.load offset=16
              local.tee 5
              local.get 9
              i32.load
              i32.load offset=44
              call_indirect (type 9)
              local.get 0
              i32.load offset=12
              local.set 19
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            local.get 3
                            i32.or
                            local.get 6
                            i32.or
                            i32.const 1
                            i32.and
                            br_if 0 (;@12;)
                            local.get 19
                            i32.const 1
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 9
                            i32.load offset=20
                            i32.const 8
                            i32.and
                            local.tee 3
                            i32.const 3
                            i32.shr_u
                            local.set 1
                            local.get 3
                            i32.const 0
                            local.get 4
                            i32.load offset=452
                            local.tee 6
                            local.get 5
                            i32.eq
                            select
                            br_if 3 (;@9;)
                            local.get 5
                            local.get 6
                            i32.ne
                            br_if 1 (;@11;)
                            i32.const 1
                            local.set 1
                            local.get 3
                            br_if 3 (;@9;)
                            i32.const 0
                            local.set 6
                            loop  ;; label = @13
                              local.get 2
                              local.get 12
                              i32.const 36
                              i32.mul
                              i32.add
                              local.tee 3
                              i32.load offset=16
                              local.tee 5
                              i32.const 37
                              i32.ge_u
                              br_if 10 (;@3;)
                              local.get 3
                              i32.load offset=4
                              local.get 3
                              i32.load offset=24
                              local.get 5
                              i32.const 2
                              i32.shl
                              i32.const 873876
                              i32.add
                              i32.load
                              i32.mul
                              i32.ne
                              if  ;; label = @14
                                local.get 4
                                i32.const 120
                                i32.add
                                local.tee 5
                                local.get 3
                                i32.const 8
                                i32.add
                                local.get 4
                                i32.load offset=452
                                call $fn_1273
                                local.get 4
                                i32.load offset=128
                                local.tee 8
                                i32.const 37
                                i32.ge_u
                                br_if 11 (;@3;)
                                local.get 8
                                i32.const 2
                                i32.shl
                                i32.const 873876
                                i32.add
                                i32.load
                                local.set 8
                                local.get 4
                                i32.load offset=136
                                local.set 7
                                local.get 5
                                call $fn_251
                                local.get 1
                                local.get 3
                                i64.load32_u offset=28
                                local.get 7
                                local.get 8
                                i32.mul
                                i64.extend_i32_u
                                i64.mul
                                local.tee 23
                                i64.const 32
                                i64.shr_u
                                i32.wrap_i64
                                i32.const 0
                                i32.ne
                                i32.const -1
                                i32.xor
                                i32.and
                                local.get 6
                                local.get 23
                                i32.wrap_i64
                                local.get 6
                                i32.add
                                local.tee 6
                                i32.le_u
                                i32.and
                                local.set 1
                              end
                              local.get 12
                              i32.const 1
                              i32.add
                              local.tee 12
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 1
                            local.set 5
                            i32.const 0
                            local.set 1
                            i32.const 0
                            local.set 12
                            i32.const 0
                            br 2 (;@10;)
                          end
                          local.get 9
                          i32.load8_u offset=20
                          i32.const 8
                          i32.and
                          i32.const 3
                          i32.shr_u
                          local.set 1
                        end
                        i32.const 0
                        local.set 6
                        i32.const 1
                        local.set 5
                        loop  ;; label = @11
                          local.get 4
                          i32.const 120
                          i32.add
                          local.tee 3
                          local.get 2
                          local.get 8
                          i32.const 36
                          i32.mul
                          i32.add
                          local.tee 7
                          i32.const 8
                          i32.add
                          local.get 4
                          i32.load offset=452
                          call $fn_1273
                          local.get 4
                          i32.load offset=128
                          local.tee 12
                          i32.const 36
                          i32.gt_u
                          br_if 8 (;@3;)
                          local.get 12
                          i32.const 2
                          i32.shl
                          i32.const 873876
                          i32.add
                          i32.load
                          local.set 12
                          local.get 4
                          i32.load offset=136
                          local.set 14
                          local.get 3
                          call $fn_251
                          local.get 5
                          local.get 7
                          i64.load32_u offset=28
                          local.get 12
                          local.get 14
                          i32.mul
                          i64.extend_i32_u
                          i64.mul
                          local.tee 23
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          i32.const 0
                          i32.ne
                          i32.const -1
                          i32.xor
                          i32.and
                          local.get 6
                          local.get 23
                          i32.wrap_i64
                          local.get 6
                          i32.add
                          local.tee 6
                          i32.le_u
                          i32.and
                          local.set 5
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        i32.const 1
                        local.set 12
                        i32.const 0
                      end
                      local.set 8
                      local.get 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      i32.const 704
                      i32.add
                      i32.const 0
                      local.get 6
                      call $fn_395
                      local.get 4
                      i32.load offset=704
                      local.tee 3
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=704
                    i32.const 0
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.load offset=12
                end
                local.set 6
                local.get 4
                i32.const 0
                i32.store offset=304
                local.get 4
                i32.const 0
                i32.store offset=120
                local.get 4
                i32.const 120
                i32.add
                local.tee 7
                i32.load
                local.set 5
                local.get 7
                i32.load offset=184
                local.tee 3
                i32.const 0
                i32.gt_s
                if (result i32)  ;; label = @7
                  local.get 5
                  local.get 3
                  i32.const 12
                  i32.mul
                  i32.add
                  local.set 3
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      i32.const 4
                      i32.sub
                      i32.load
                      local.tee 14
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 14
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 14
                      i32.load offset=4
                      local.tee 15
                      if  ;; label = @10
                        local.get 14
                        i32.load offset=12
                        local.get 14
                        i32.load offset=8
                        local.get 15
                        call_indirect (type 2)
                      end
                      local.get 14
                      call $free
                    end
                    local.get 3
                    i32.const 12
                    i32.sub
                    local.tee 3
                    local.get 5
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                  local.get 7
                  i32.load
                  local.set 5
                  local.get 7
                  i32.load offset=184
                else
                  local.get 3
                end
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 7
                  i32.const 4
                  i32.add
                  local.tee 3
                  local.get 5
                  i32.ne
                  if  ;; label = @8
                    local.get 5
                    call $free_if_nonzero_208
                  end
                  local.get 7
                  i32.const 1
                  i32.store offset=184
                  local.get 7
                  local.get 3
                  local.tee 5
                  i32.store
                end
                i32.const 12
                local.tee 3
                if  ;; label = @7
                  local.get 5
                  i32.const 0
                  local.get 3
                  memory.fill
                end
                i32.const 1
                local.set 14
                local.get 4
                i32.const 600
                i32.add
                local.set 20
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 12
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        if  ;; label = @11
                          local.get 2
                          local.get 8
                          i32.const 36
                          i32.mul
                          i32.add
                          i32.load offset=4
                          local.set 5
                          br 2 (;@9;)
                        end
                        local.get 2
                        local.get 8
                        i32.const 36
                        i32.mul
                        i32.add
                        local.tee 3
                        i32.load offset=16
                        local.tee 7
                        i32.const 37
                        i32.ge_u
                        br_if 7 (;@3;)
                        local.get 3
                        i32.load offset=4
                        local.tee 5
                        local.get 3
                        i32.load offset=24
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.const 873876
                        i32.add
                        i32.load
                        i32.mul
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 0
                      i32.load offset=32
                      local.set 5
                      local.get 4
                      i32.load offset=452
                      local.set 7
                      local.get 18
                      i32.load
                      local.tee 3
                      if  ;; label = @10
                        local.get 3
                        i32.const 1
                        i32.atomic.rmw.add
                        drop
                      end
                      local.get 4
                      i32.const 116
                      i32.add
                      local.tee 15
                      local.get 3
                      i32.store
                      local.get 4
                      local.get 2
                      local.get 8
                      i32.const 36
                      i32.mul
                      i32.add
                      local.tee 16
                      i64.load offset=24 align=4
                      i64.store offset=592
                      local.get 4
                      i32.const 488
                      i32.add
                      local.get 7
                      local.get 5
                      local.get 15
                      local.get 4
                      i32.const 592
                      i32.add
                      call $fn_938
                      local.set 7
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=116
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        call $free
                      end
                      local.get 4
                      i32.load offset=496
                      local.tee 3
                      i32.const 37
                      i32.ge_u
                      br_if 6 (;@3;)
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.const 873876
                      i32.add
                      i32.load
                      local.set 3
                      local.get 4
                      i32.load offset=504
                      local.set 5
                      local.get 4
                      i32.const 592
                      i32.add
                      local.get 4
                      i32.const 528
                      i32.add
                      local.get 4
                      i32.const 92
                      i32.add
                      local.get 7
                      call $fn_347
                      local.tee 15
                      call $fn_347
                      local.tee 21
                      local.get 6
                      local.get 3
                      local.get 5
                      i32.mul
                      local.tee 22
                      call $fn_742
                      local.set 3
                      local.get 21
                      call $fn_251
                      local.get 15
                      call $fn_251
                      local.get 3
                      local.get 16
                      local.get 19
                      i32.const 1
                      i32.eq
                      call $fn_1421
                      drop
                      local.get 3
                      i32.load
                      local.set 3
                      local.get 4
                      i32.load offset=596
                      local.set 16
                      local.get 4
                      i32.load offset=704
                      local.tee 15
                      if  ;; label = @10
                        local.get 15
                        i32.const 1
                        i32.atomic.rmw.add
                        drop
                      end
                      local.get 8
                      local.get 4
                      i32.load offset=304
                      i32.ge_s
                      br_if 6 (;@3;)
                      local.get 4
                      i32.load offset=120
                      local.get 8
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 5
                      local.get 16
                      i32.store offset=4
                      local.get 5
                      local.get 3
                      i32.store
                      local.get 5
                      i32.load offset=8
                      local.set 3
                      local.get 5
                      local.get 15
                      i32.store offset=8
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load offset=4
                        local.tee 5
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=12
                          local.get 3
                          i32.load offset=8
                          local.get 5
                          call_indirect (type 2)
                        end
                        local.get 3
                        call $free
                      end
                      local.get 4
                      i32.load offset=620
                      local.get 22
                      i32.mul
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=624
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load offset=4
                        local.tee 15
                        if  ;; label = @11
                          local.get 3
                          i32.load offset=12
                          local.get 3
                          i32.load offset=8
                          local.get 15
                          call_indirect (type 2)
                        end
                        local.get 3
                        call $free
                      end
                      local.get 6
                      i32.add
                      local.set 6
                      local.get 20
                      call $fn_251
                      local.get 7
                      call $fn_251
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 8
                    i32.const 36
                    i32.mul
                    i32.add
                    local.tee 15
                    i32.load
                    local.set 3
                    local.get 15
                    i32.load offset=32
                    local.tee 16
                    if  ;; label = @9
                      local.get 16
                      i32.const 1
                      i32.atomic.rmw.add
                      drop
                    end
                    local.get 8
                    local.get 4
                    i32.load offset=304
                    i32.ge_s
                    br_if 5 (;@3;)
                    local.get 4
                    i32.load offset=120
                    local.get 8
                    i32.const 12
                    i32.mul
                    i32.add
                    local.tee 7
                    local.get 5
                    i32.store offset=4
                    local.get 7
                    local.get 3
                    i32.store
                    local.get 7
                    i32.load offset=8
                    local.set 3
                    local.get 7
                    local.get 16
                    i32.store offset=8
                    block  ;; label = @9
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=4
                      local.tee 5
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=12
                        local.get 3
                        i32.load offset=8
                        local.get 5
                        call_indirect (type 2)
                      end
                      local.get 3
                      call $free
                    end
                    local.get 14
                    local.get 15
                    i32.load offset=32
                    i32.const 0
                    i32.ne
                    i32.and
                    local.set 14
                  end
                  local.get 8
                  i32.const 1
                  i32.add
                  local.tee 8
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 11
                block (result i32)  ;; label = @7
                  local.get 19
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 17
                    i32.load offset=144
                    local.get 11
                    i32.load offset=12
                    local.get 2
                    i32.load offset=28
                    i32.add
                    i32.sub
                    br 1 (;@7;)
                  end
                  local.get 11
                  i32.load offset=12
                end
                i32.store offset=12
                block  ;; label = @7
                  local.get 9
                  i32.load8_u offset=22
                  i32.const 2
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 8
                    local.get 10
                    local.get 13
                    call $fn_6147
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 10
                  i32.load offset=36
                  local.set 9
                  local.get 13
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                  local.get 4
                  local.get 13
                  i32.store offset=88
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 2
                  i64.load offset=24 align=4
                  local.tee 24
                  i64.extend32_s
                  local.get 11
                  i64.load offset=8 align=4
                  local.tee 23
                  i64.extend32_s
                  i64.add
                  local.tee 25
                  local.get 25
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 25
                  local.get 25
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=80
                  local.get 4
                  local.get 23
                  i64.store offset=72 align=4
                  local.get 4
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 24
                  i64.const 32
                  i64.shr_s
                  local.get 23
                  i64.const 32
                  i64.shr_s
                  i64.add
                  local.tee 24
                  local.get 24
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 24
                  local.get 24
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=84
                  local.get 0
                  i32.load offset=28
                  local.set 0
                  local.get 4
                  local.get 4
                  i64.load offset=80 align=4
                  i64.store offset=56
                  local.get 4
                  local.get 23
                  i64.store offset=48
                  local.get 4
                  i32.load offset=452
                  local.set 2
                  local.get 4
                  i32.load offset=120
                  local.set 1
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 3
                  global.set 0
                  local.get 9
                  i32.load offset=32
                  local.tee 5
                  if  ;; label = @8
                    local.get 5
                    local.get 9
                    i32.load
                    call $fn_799
                    local.get 9
                    i32.const 0
                    i32.store offset=32
                  end
                  local.get 4
                  i32.load offset=88
                  local.set 5
                  local.get 4
                  i32.const 0
                  i32.store offset=88
                  local.get 3
                  local.get 5
                  i32.store offset=24
                  local.get 3
                  local.get 4
                  v128.load offset=48 align=4
                  v128.store offset=8 align=8
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 8
                  global.set 0
                  i32.const 324
                  call $allocate_or_abort_207
                  local.get 3
                  i32.load offset=24
                  local.set 6
                  local.get 3
                  i32.const 0
                  i32.store offset=24
                  local.get 8
                  local.get 6
                  i32.store offset=28
                  local.get 8
                  local.get 3
                  v128.load offset=8 align=4
                  v128.store offset=8 align=8
                  global.get 0
                  i32.const 16
                  i32.sub
                  local.tee 12
                  global.set 0
                  call $fn_1611
                  local.tee 5
                  i32.const 0
                  i32.store offset=296
                  local.get 5
                  i32.const 0
                  i32.store offset=100
                  local.get 5
                  i32.const 1846492
                  i32.store
                  local.get 8
                  v128.load offset=8 align=4
                  local.set 26
                  local.get 5
                  local.get 0
                  i32.store offset=320
                  local.get 5
                  local.get 2
                  i32.store offset=316
                  local.get 5
                  local.get 26
                  v128.store offset=300 align=4
                  local.get 8
                  i32.load offset=28
                  local.set 0
                  local.get 8
                  i32.const 0
                  i32.store offset=28
                  local.get 12
                  local.get 0
                  i32.store offset=12
                  local.get 5
                  local.get 9
                  local.get 12
                  i32.const 12
                  i32.add
                  call $fn_2201
                  local.get 5
                  i32.const 100
                  i32.add
                  local.set 6
                  block  ;; label = @8
                    local.get 12
                    i32.load offset=12
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 6
                  i32.load
                  local.set 0
                  local.get 6
                  i32.load offset=196
                  local.tee 2
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    i32.const 12
                    i32.mul
                    i32.add
                    local.set 2
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 4
                        i32.sub
                        i32.load
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 7
                        i32.load offset=4
                        local.tee 18
                        if  ;; label = @11
                          local.get 7
                          i32.load offset=12
                          local.get 7
                          i32.load offset=8
                          local.get 18
                          call_indirect (type 2)
                        end
                        local.get 7
                        call $free
                      end
                      local.get 2
                      i32.const 12
                      i32.sub
                      local.tee 2
                      local.get 0
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    local.get 6
                    i32.load offset=196
                    local.set 2
                    local.get 6
                    i32.load
                    local.set 0
                  end
                  local.get 2
                  i32.const 1
                  i32.ne
                  if  ;; label = @8
                    local.get 6
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 0
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      call $free_if_nonzero_208
                    end
                    local.get 6
                    i32.const 1
                    i32.store offset=196
                    local.get 6
                    local.get 2
                    local.tee 0
                    i32.store
                  end
                  i32.const 12
                  local.tee 2
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    local.get 2
                    memory.fill
                  end
                  local.get 1
                  i32.const 12
                  i32.add
                  local.set 7
                  local.get 6
                  i32.load
                  local.set 0
                  loop  ;; label = @8
                    local.get 0
                    local.get 1
                    i64.load align=4
                    i64.store align=4
                    block  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=8
                      local.tee 6
                      if  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.atomic.rmw.add
                        drop
                      end
                      local.get 0
                      i32.load offset=8
                      local.set 2
                      local.get 0
                      local.get 6
                      i32.store offset=8
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=4
                      local.tee 6
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=12
                        local.get 2
                        i32.load offset=8
                        local.get 6
                        call_indirect (type 2)
                      end
                      local.get 2
                      call $free
                    end
                    local.get 0
                    i32.const 12
                    i32.add
                    local.set 0
                    local.get 1
                    i32.const 12
                    i32.add
                    local.tee 1
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 12
                  i32.const 16
                  i32.add
                  global.set 0
                  local.get 3
                  i32.const 28
                  i32.add
                  local.tee 17
                  local.get 5
                  i32.store
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=28
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 8
                  i32.const 32
                  i32.add
                  global.set 0
                  local.get 9
                  local.get 17
                  call $fn_2173
                  local.set 0
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=28
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=24
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    local.get 9
                    i32.load
                    call $fn_799
                  end
                  local.get 3
                  i32.const 32
                  i32.add
                  global.set 0
                  local.get 0
                  i32.const 0
                  i32.ne
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=88
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  i32.const 0
                  local.set 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 14
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    local.get 13
                    call $fn_6147
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  i32.const 1
                  local.set 8
                end
                local.get 4
                i32.const 120
                i32.add
                local.tee 0
                i32.load
                local.set 3
                local.get 0
                i32.load offset=184
                local.tee 1
                i32.const 0
                i32.gt_s
                if (result i32)  ;; label = @7
                  local.get 3
                  local.get 1
                  i32.const 12
                  i32.mul
                  i32.add
                  local.set 1
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.const 4
                      i32.sub
                      i32.load
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=4
                      local.tee 5
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=12
                        local.get 2
                        i32.load offset=8
                        local.get 5
                        call_indirect (type 2)
                      end
                      local.get 2
                      call $free
                    end
                    local.get 1
                    i32.const 12
                    i32.sub
                    local.tee 1
                    local.get 3
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                  local.get 0
                  i32.load
                  local.set 3
                  local.get 0
                  i32.load offset=184
                else
                  local.get 1
                end
                if  ;; label = @7
                  local.get 0
                  i32.const 4
                  i32.add
                  local.get 3
                  i32.ne
                  if  ;; label = @8
                    local.get 3
                    call $free_if_nonzero_208
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=184
                  local.get 0
                  i32.const 0
                  i32.store
                end
              end
              local.get 4
              i32.const 704
              i32.add
              call $via_image_encode_to_bytes_833
            end
            local.get 4
            i32.const 728
            i32.add
            local.tee 0
            i32.load8_u offset=80
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load
              i32.load
              call_indirect (type 1)
              drop
            end
            local.get 0
            i32.const 0
            i32.store8 offset=80
          end
          local.get 4
          i32.const 832
          i32.add
          global.set 0
          local.get 8
          br 1 (;@2;)
        end
        unreachable
      end
      local.set 6
    end
    local.get 11
    i32.const 80
    i32.add
    global.set 0
    local.get 6)
  ;; Function 6151
  ;; Public source: skgpu::ganesh::SurfaceFillContext::fillRectToRectWithFP(SkIRect const&, SkIRect const&, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/SurfaceContext.cpp | match: close
  (func $fn_6151 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store
    local.get 4
    local.get 2
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store offset=16
    local.get 4
    i32.const 84
    i32.add
    local.tee 1
    local.get 4
    i32.const 16
    i32.add
    local.get 4
    call $via_image_filter_make_image_495
    local.get 4
    local.get 1
    i32.const 908636
    local.get 4
    i32.load8_u offset=124
    select
    local.tee 1
    v128.load offset=8 align=4
    v128.store offset=48 align=8
    local.get 4
    i32.const -64
    i32.sub
    local.get 1
    v128.load offset=24 align=4
    v128.store align=8
    local.get 4
    local.get 1
    i64.load align=4
    i64.store offset=40
    local.get 0
    local.get 2
    local.get 4
    i32.const 40
    i32.add
    local.get 3
    call $fn_2780
    local.get 4
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 6152
  ;; Public source: GrPixmapBase<void, GrPixmap>::clip(SkISize, SkIPoint*) | src/gpu/ganesh/SurfaceContext.cpp | match: exact
  (func $fn_6152 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 0
    i64.store offset=56 align=4
    local.get 4
    local.get 2
    i32.load
    i32.store offset=64
    local.get 4
    local.get 2
    i32.load offset=4
    i32.store offset=68
    local.get 1
    i64.load offset=24 align=4
    local.set 13
    local.get 4
    local.get 3
    i64.load align=4
    local.tee 11
    i64.store32 offset=40
    local.get 4
    local.get 11
    i64.const 32
    i64.shr_u
    i64.store32 offset=44
    local.get 4
    i64.const -2147483647
    i64.const 2147483647
    local.get 13
    i64.const 32
    i64.shr_s
    local.get 11
    i64.const 32
    i64.shr_s
    i64.add
    local.tee 12
    local.get 12
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 12
    local.get 12
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=52
    local.get 4
    i64.const -2147483647
    i64.const 2147483647
    local.get 13
    i64.extend32_s
    local.get 11
    i64.extend32_s
    i64.add
    local.tee 11
    local.get 11
    i64.const 2147483647
    i64.ge_s
    select
    local.tee 11
    local.get 11
    i64.const -2147483647
    i64.le_s
    select
    i64.store32 offset=48
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 40
        i32.add
        local.tee 2
        local.get 2
        local.get 4
        i32.const 56
        i32.add
        call $fn_248
        i32.eqz
        if  ;; label = @3
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 0
          i32.store offset=32
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 0
          i32.const 8
          i32.add
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 0
          i32.store offset=32
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.tee 5
        i32.const 37
        i32.ge_u
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.set 7
        local.get 1
        i32.load offset=4
        local.set 8
        local.get 3
        i32.load offset=4
        local.set 9
        local.get 4
        i32.load offset=40
        local.set 2
        local.get 3
        local.get 4
        i32.load offset=44
        local.tee 6
        i32.store offset=4
        local.get 3
        i32.load
        local.set 10
        local.get 3
        local.get 2
        i32.store
        local.get 4
        local.get 4
        i32.load offset=52
        local.get 6
        i32.sub
        i32.store offset=12
        local.get 4
        local.get 4
        i32.load offset=48
        local.get 2
        i32.sub
        i32.store offset=8
        local.get 4
        local.get 4
        i64.load offset=8 align=4
        i64.store
        local.get 4
        i32.const 16
        i32.add
        local.tee 3
        local.get 1
        i32.const 8
        i32.add
        local.get 4
        call $fn_3867
        local.get 5
        i32.const 2
        i32.shl
        i32.const 873876
        i32.add
        i32.load
        local.set 5
        local.get 1
        i32.load offset=4
        local.set 1
        local.get 0
        local.get 4
        i32.const 72
        i32.add
        local.get 3
        call $fn_347
        local.tee 0
        local.get 7
        local.get 8
        local.get 6
        local.get 9
        i32.sub
        i32.mul
        i32.add
        local.get 5
        local.get 2
        local.get 10
        i32.sub
        i32.mul
        i32.add
        local.get 1
        call $fn_742
        drop
        local.get 0
        call $fn_251
        local.get 3
        call $fn_251
      end
      local.get 4
      i32.const 96
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6153
  (func $fn_6153 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1848112
    i32.store
    local.get 2
    i32.load
    local.set 1
    local.get 2
    i32.const 0
    i32.store
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0
    local.get 2
    i32.load offset=4
    i32.store offset=12
    local.get 0
    local.get 2
    i32.load16_u offset=8
    i32.store16 offset=16
    local.get 0
    i32.const 20
    i32.add
    local.get 3
    call $fn_1854
    drop
    local.get 0)
  ;; Function 6154
  ;; Public source: make_premul_effect(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>) | src/gpu/ganesh/GrDirectContextPriv.cpp | match: likely
  (func $fn_6154 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      if (result i32)  ;; label = @2
        block  ;; label = @3
          i32.const 1870000
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1870000
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.store8 offset=14
          local.get 1
          i32.const 0
          i32.store8 offset=23
          local.get 1
          i32.const 0
          i32.store16 offset=12
          local.get 1
          i32.const 0
          i32.store8 offset=39
          local.get 1
          i64.const 0
          i64.store offset=15 align=1
          local.get 1
          local.get 1
          i32.load offset=19 align=1
          i32.store offset=32 align=1
          local.get 1
          i32.const 0
          i32.store16 offset=37 align=1
          local.get 1
          i32.const 0
          i32.store8 offset=24
          local.get 1
          local.get 1
          i64.load offset=12 align=2
          i64.store offset=25 align=1
          local.get 1
          i64.const 0
          i64.store offset=40
          local.get 1
          i32.const 1
          i32.store8 offset=36
          local.get 1
          i32.const 56
          i32.add
          local.get 1
          i32.const 52
          i32.add
          i32.const 4335
          call $fn_236
          local.tee 2
          local.get 1
          i32.const 24
          i32.add
          call $fn_720
          local.get 2
          call $fn_209
          drop
          local.get 1
          i32.load offset=56
          local.tee 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.const 0
          i32.store offset=56
          local.get 1
          i32.const 60
          i32.add
          call $fn_209
          drop
          block  ;; label = @4
            local.get 1
            i32.load offset=56
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          i32.const 1869996
          local.get 3
          i32.store
          i32.const 1870000
          i32.const 257
          i32.store16 align=1
        end
        i32.const 1869996
        i32.load
        local.tee 2
        call $fn_361
        local.get 2
        i32.load offset=40
        local.get 2
        i32.load offset=36
        i32.sub
        i32.const 24
        i32.div_s
        i32.add
        call $fn_432
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 1
        local.get 2
        i32.store offset=24
        local.get 1
        i32.const 24
        i32.add
        i32.const 50562
        i32.const 0
        call $fn_447
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 3
        local.get 0
        call $fn_1164
        local.get 3
        call $fn_2817
      else
        i32.const 0
      end
      local.get 1
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    local.get 1
    i32.const 219
    i32.store offset=4
    local.get 1
    i32.const 56062
    i32.store
    local.get 1
    local.get 1
    i32.load offset=60
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 121689
    local.get 1
    call $fn_231
    unreachable)
  ;; Function 6155
  ;; Public source: GrDirectContextPriv::validPMUPMConversionExists() | src/gpu/ganesh/GrDirectContextPriv.cpp | match: likely
  (func $fn_6155 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 i64)
    global.get 0
    i32.const 480
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 9
        i32.load8_u offset=76
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 9
          i32.load8_u offset=77
          local.set 0
          br 1 (;@2;)
        end
        i32.const 196608
        i32.const 4
        call $fn_277
        local.set 11
        loop  ;; label = @3
          local.get 11
          local.get 2
          i32.const 10
          i32.shl
          i32.add
          local.set 4
          local.get 2
          i32x4.splat
          local.set 18
          v128.const i32x4 0x0000000c 0x0000000d 0x0000000e 0x0000000f
          local.set 19
          v128.const i32x4 0x00000008 0x00000009 0x0000000a 0x0000000b
          local.set 20
          v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
          local.set 21
          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
          local.set 22
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 4
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.tee 0
            local.get 2
            i32.store8 offset=3
            local.get 0
            local.get 2
            i32.store8 offset=63
            local.get 0
            local.get 2
            i32.store8 offset=59
            local.get 0
            local.get 2
            i32.store8 offset=55
            local.get 0
            local.get 2
            i32.store8 offset=51
            local.get 0
            local.get 2
            i32.store8 offset=47
            local.get 0
            local.get 2
            i32.store8 offset=43
            local.get 0
            local.get 2
            i32.store8 offset=39
            local.get 0
            local.get 2
            i32.store8 offset=35
            local.get 0
            local.get 2
            i32.store8 offset=31
            local.get 0
            local.get 2
            i32.store8 offset=27
            local.get 0
            local.get 2
            i32.store8 offset=23
            local.get 0
            local.get 2
            i32.store8 offset=19
            local.get 0
            local.get 2
            i32.store8 offset=15
            local.get 0
            local.get 2
            i32.store8 offset=11
            local.get 0
            local.get 2
            i32.store8 offset=7
            local.get 0
            i32.const 62
            i32.add
            local.get 18
            local.get 22
            i32x4.min_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            local.get 18
            local.get 21
            i32x4.min_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i16x8.narrow_i32x4_u
            local.get 18
            local.get 20
            i32x4.min_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            local.get 18
            local.get 19
            i32x4.min_u
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            v128.and
            i16x8.narrow_i32x4_u
            i8x16.narrow_i16x8_u
            local.tee 17
            v128.store8_lane 15
            local.get 0
            i32.const 58
            i32.add
            local.get 17
            v128.store8_lane 14
            local.get 0
            i32.const 54
            i32.add
            local.get 17
            v128.store8_lane 13
            local.get 0
            i32.const 50
            i32.add
            local.get 17
            v128.store8_lane 12
            local.get 0
            i32.const 46
            i32.add
            local.get 17
            v128.store8_lane 11
            local.get 0
            i32.const 42
            i32.add
            local.get 17
            v128.store8_lane 10
            local.get 0
            i32.const 38
            i32.add
            local.get 17
            v128.store8_lane 9
            local.get 0
            i32.const 34
            i32.add
            local.get 17
            v128.store8_lane 8
            local.get 0
            i32.const 30
            i32.add
            local.get 17
            v128.store8_lane 7
            local.get 0
            i32.const 26
            i32.add
            local.get 17
            v128.store8_lane 6
            local.get 0
            i32.const 22
            i32.add
            local.get 17
            v128.store8_lane 5
            local.get 0
            i32.const 18
            i32.add
            local.get 17
            v128.store8_lane 4
            local.get 0
            i32.const 14
            i32.add
            local.get 17
            v128.store8_lane 3
            local.get 0
            i32.const 10
            i32.add
            local.get 17
            v128.store8_lane 2
            local.get 0
            i32.const 6
            i32.add
            local.get 17
            v128.store8_lane 1
            local.get 0
            local.get 17
            v128.store8_lane offset=2 0
            local.get 0
            i32.const 61
            i32.add
            local.get 17
            v128.store8_lane 15
            local.get 0
            i32.const 57
            i32.add
            local.get 17
            v128.store8_lane 14
            local.get 0
            i32.const 53
            i32.add
            local.get 17
            v128.store8_lane 13
            local.get 0
            i32.const 49
            i32.add
            local.get 17
            v128.store8_lane 12
            local.get 0
            i32.const 45
            i32.add
            local.get 17
            v128.store8_lane 11
            local.get 0
            i32.const 41
            i32.add
            local.get 17
            v128.store8_lane 10
            local.get 0
            i32.const 37
            i32.add
            local.get 17
            v128.store8_lane 9
            local.get 0
            i32.const 33
            i32.add
            local.get 17
            v128.store8_lane 8
            local.get 0
            i32.const 29
            i32.add
            local.get 17
            v128.store8_lane 7
            local.get 0
            i32.const 25
            i32.add
            local.get 17
            v128.store8_lane 6
            local.get 0
            i32.const 21
            i32.add
            local.get 17
            v128.store8_lane 5
            local.get 0
            i32.const 17
            i32.add
            local.get 17
            v128.store8_lane 4
            local.get 0
            i32.const 13
            i32.add
            local.get 17
            v128.store8_lane 3
            local.get 0
            i32.const 9
            i32.add
            local.get 17
            v128.store8_lane 2
            local.get 0
            i32.const 5
            i32.add
            local.get 17
            v128.store8_lane 1
            local.get 0
            local.get 17
            v128.store8_lane offset=1 0
            local.get 0
            i32.const 60
            i32.add
            local.get 17
            v128.store8_lane 15
            local.get 0
            i32.const 56
            i32.add
            local.get 17
            v128.store8_lane 14
            local.get 0
            i32.const 52
            i32.add
            local.get 17
            v128.store8_lane 13
            local.get 0
            i32.const 48
            i32.add
            local.get 17
            v128.store8_lane 12
            local.get 0
            i32.const 44
            i32.add
            local.get 17
            v128.store8_lane 11
            local.get 0
            i32.const 40
            i32.add
            local.get 17
            v128.store8_lane 10
            local.get 0
            i32.const 36
            i32.add
            local.get 17
            v128.store8_lane 9
            local.get 0
            i32.const 32
            i32.add
            local.get 17
            v128.store8_lane 8
            local.get 0
            i32.const 28
            i32.add
            local.get 17
            v128.store8_lane 7
            local.get 0
            i32.const 24
            i32.add
            local.get 17
            v128.store8_lane 6
            local.get 0
            i32.const 20
            i32.add
            local.get 17
            v128.store8_lane 5
            local.get 0
            i32.const 16
            i32.add
            local.get 17
            v128.store8_lane 4
            local.get 0
            i32.const 12
            i32.add
            local.get 17
            v128.store8_lane 3
            local.get 0
            i32.const 8
            i32.add
            local.get 17
            v128.store8_lane 2
            local.get 0
            i32.const 4
            i32.add
            local.get 17
            v128.store8_lane 1
            local.get 0
            local.get 17
            v128.store8_lane 0
            local.get 22
            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
            i32x4.add
            local.set 22
            local.get 21
            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
            i32x4.add
            local.set 21
            local.get 20
            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
            i32x4.add
            local.set 20
            local.get 19
            v128.const i32x4 0x00000010 0x00000010 0x00000010 0x00000010
            i32x4.add
            local.set 19
            local.get 7
            i32.const 16
            i32.add
            local.tee 7
            i32.const 256
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          i32.const 256
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 1
        i32.const 460
        i32.add
        local.tee 6
        i32.const 256
        i32.const 256
        i32.const 4
        i32.const 2
        call $via_image_encode_to_bytes_560
        local.get 1
        i64.load offset=472 align=4
        local.set 23
        local.get 1
        i32.const 336
        i32.add
        local.tee 2
        local.get 6
        i32.const 3
        call $fn_858
        local.get 2
        i32.load
        local.set 0
        local.get 2
        i32.const 0
        i32.store
        local.get 1
        i32.const 440
        i32.add
        local.tee 7
        local.get 0
        i32.store
        local.get 7
        local.get 2
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 7
        local.get 23
        i64.store offset=12 align=4
        local.get 2
        call $fn_211
        drop
        local.get 1
        local.get 9
        i32.store offset=336
        local.get 1
        i32.const 416
        i32.add
        local.get 7
        call $fn_657
        local.set 3
        local.get 1
        i32.const 25
        i32.store offset=412
        local.get 1
        i32.const 48957
        i32.store offset=408
        local.get 1
        local.get 1
        i64.load offset=408 align=4
        i64.store offset=32
        i32.const 0
        local.set 0
        local.get 2
        local.get 3
        local.get 1
        i32.const 32
        i32.add
        i32.const 1
        i32.const 0
        i32.const 0
        call $fn_1832
        local.set 4
        local.get 3
        call $fn_251
        local.get 1
        local.get 9
        i32.store offset=336
        local.get 1
        i32.const 384
        i32.add
        local.get 6
        call $fn_657
        local.set 3
        local.get 1
        i32.const 25
        i32.store offset=380
        local.get 1
        i32.const 48931
        i32.store offset=376
        local.get 1
        local.get 1
        i64.load offset=376 align=4
        i64.store offset=24
        local.get 2
        local.get 3
        local.get 1
        i32.const 24
        i32.add
        i32.const 1
        i32.const 0
        i32.const 0
        call $fn_1832
        local.set 6
        local.get 3
        call $fn_251
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=460
              local.tee 3
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 1
              i32.const 316
              i32.add
              local.tee 2
              local.get 3
              i32.store
              local.get 2
              local.get 1
              i64.load offset=464 align=4
              i64.store offset=4 align=4
              local.get 2
              local.get 1
              i64.load offset=472 align=4
              i64.store offset=12 align=4
              local.get 2
              i32.load
              local.tee 8
              if  ;; label = @6
                local.get 8
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 1
              i32.const 272
              i32.add
              local.tee 3
              local.get 8
              i32.store
              local.get 3
              local.get 2
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 3
              local.get 2
              i64.load offset=12 align=4
              i64.store offset=12 align=4
              local.get 1
              i32.const 336
              i32.add
              local.tee 8
              local.get 3
              local.get 11
              i32.const 1024
              i32.const 0
              i32.const 0
              call $fn_2768
              local.get 3
              call $fn_211
              drop
              local.get 2
              call $fn_211
              drop
              local.get 1
              i32.load8_u offset=372
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              local.get 9
              local.get 8
              i32.const 0
              i32.const 1
              call $fn_1158
              local.get 1
              local.get 1
              i32.load16_u offset=280
              i32.store16 offset=312
              local.get 1
              local.get 1
              i32.load offset=276
              i32.store offset=308
              local.get 1
              i32.load offset=272
              local.tee 2
              if  ;; label = @6
                local.get 11
                i32.const 262144
                i32.add
                local.tee 13
                i32.const 0
                i32.const 524288
                memory.fill
                local.get 3
                local.get 1
                i32.const 208
                i32.add
                local.tee 0
                local.get 1
                i32.const 248
                i32.add
                local.get 7
                call $fn_657
                local.tee 3
                call $fn_347
                local.tee 5
                local.get 13
                i32.const 1024
                call $fn_742
                local.set 8
                local.get 5
                call $fn_251
                local.get 3
                call $fn_251
                local.get 0
                local.get 1
                i32.const 128
                i32.add
                local.get 1
                i32.const 184
                i32.add
                local.get 7
                call $fn_657
                local.tee 0
                call $fn_347
                local.tee 5
                local.get 11
                i32.const 524288
                i32.add
                local.tee 14
                i32.const 1024
                call $fn_742
                local.set 3
                local.get 5
                call $fn_251
                local.get 0
                call $fn_251
                local.get 1
                local.get 1
                i32.load16_u offset=312
                i32.store16 offset=180
                local.get 1
                local.get 2
                i32.store offset=172
                local.get 1
                local.get 1
                i32.load offset=308
                i32.store offset=176
                local.get 1
                i32.const 172
                i32.add
                i32.const 2
                i32.const 908636
                i32.const 0
                call $fn_535
                call $fn_3728
                local.set 2
                block  ;; label = @7
                  local.get 1
                  i32.load offset=172
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 1
                v128.const i32x4 0x00000000 0x00000000 0x00000100 0x00000100
                v128.store offset=128
                local.get 4
                local.get 1
                i32.const 128
                i32.add
                local.get 2
                call $fn_1267
                local.get 1
                local.get 8
                i64.load
                i64.store offset=128
                local.get 1
                i32.const 136
                i32.add
                local.get 8
                i32.const 8
                i32.add
                local.tee 16
                call $fn_347
                local.get 8
                i32.load offset=32
                local.tee 0
                if  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 1
                i64.const 0
                i64.store offset=120 align=4
                local.get 1
                local.get 0
                i32.store offset=160
                local.get 1
                i64.const 0
                i64.store offset=16
                local.get 4
                local.get 9
                local.get 1
                i32.const 128
                i32.add
                local.get 1
                i32.const 16
                i32.add
                call $fn_1068
                local.set 5
                block  ;; label = @7
                  local.get 1
                  i32.load offset=160
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=4
                  local.tee 10
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=12
                    local.get 0
                    i32.load offset=8
                    local.get 10
                    call_indirect (type 2)
                  end
                  local.get 0
                  call $free
                end
                call $fn_251
                i32.const 0
                local.set 0
                block  ;; label = @7
                  local.get 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=8
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 1
                  local.get 0
                  i32.store offset=108
                  local.get 1
                  local.get 4
                  i32.load16_u offset=16
                  i32.store16 offset=116
                  local.get 1
                  local.get 4
                  i32.load offset=12
                  i32.store offset=112
                  local.get 1
                  i32.const 108
                  i32.add
                  local.get 4
                  i32.load offset=32
                  i32.const 908636
                  i32.const 0
                  call $fn_535
                  call $fn_6154
                  local.set 2
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=108
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 1
                  v128.const i32x4 0x00000000 0x00000000 0x00000100 0x00000100
                  v128.store offset=48
                  local.get 6
                  local.get 1
                  i32.const 48
                  i32.add
                  local.get 2
                  call $fn_1267
                  local.get 6
                  i32.load offset=8
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 1
                  local.get 0
                  i32.store offset=96
                  local.get 1
                  local.get 6
                  i32.load16_u offset=16
                  i32.store16 offset=104
                  local.get 1
                  local.get 6
                  i32.load offset=12
                  i32.store offset=100
                  local.get 1
                  i32.const 96
                  i32.add
                  local.get 6
                  i32.load offset=32
                  i32.const 908636
                  i32.const 0
                  call $fn_535
                  call $fn_3728
                  local.set 2
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=96
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 1
                  v128.const i32x4 0x00000000 0x00000000 0x00000100 0x00000100
                  v128.store offset=48
                  local.get 4
                  local.get 1
                  i32.const 48
                  i32.add
                  local.get 2
                  call $fn_1267
                  local.get 1
                  local.get 3
                  i64.load
                  i64.store offset=48
                  local.get 1
                  i32.const 56
                  i32.add
                  local.get 3
                  i32.const 8
                  i32.add
                  call $fn_347
                  local.get 3
                  i32.load offset=32
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 1
                  i64.const 0
                  i64.store offset=40 align=4
                  local.get 1
                  local.get 0
                  i32.store offset=80
                  local.get 1
                  i64.const 0
                  i64.store offset=8
                  local.get 4
                  local.get 9
                  local.get 1
                  i32.const 48
                  i32.add
                  local.get 1
                  i32.const 8
                  i32.add
                  call $fn_1068
                  local.set 5
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=80
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=4
                    local.tee 10
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=12
                      local.get 0
                      i32.load offset=8
                      local.get 10
                      call_indirect (type 2)
                    end
                    local.get 0
                    call $free
                  end
                  call $fn_251
                  local.get 5
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 0
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.set 5
                  loop  ;; label = @8
                    local.get 15
                    i32.const 8
                    i32.shl
                    local.set 10
                    i32.const 0
                    local.set 0
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 13
                      local.get 2
                      local.get 10
                      i32.add
                      i32.const 2
                      i32.shl
                      local.tee 12
                      i32.add
                      i32.load
                      local.get 12
                      local.get 14
                      i32.add
                      i32.load
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 10
                    i32.const 256
                    i32.or
                    local.set 10
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 13
                      local.get 2
                      local.get 10
                      i32.add
                      i32.const 2
                      i32.shl
                      local.tee 12
                      i32.add
                      i32.load
                      local.get 12
                      local.get 14
                      i32.add
                      i32.load
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 2
                      local.get 5
                      i32.ne
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    i32.const 2
                    i32.add
                    local.set 5
                    i32.const 1
                    local.set 0
                    local.get 15
                    i32.const 2
                    i32.add
                    local.tee 15
                    i32.const 256
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 3
                  i32.load offset=32
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=4
                  local.tee 5
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=12
                    local.get 2
                    i32.load offset=8
                    local.get 5
                    call_indirect (type 2)
                  end
                  local.get 2
                  call $free
                end
                local.get 3
                i32.const 8
                i32.add
                call $fn_251
                block  ;; label = @7
                  local.get 8
                  i32.load offset=32
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=4
                  local.tee 3
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=12
                    local.get 2
                    i32.load offset=8
                    local.get 3
                    call_indirect (type 2)
                  end
                  local.get 2
                  call $free
                end
                local.get 16
                call $fn_251
              end
              local.get 1
              i32.load8_u offset=372
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=368
              local.tee 2
              if  ;; label = @6
                local.get 2
                i32.const 0
                call $via_image_make_copy_with_default_mipmaps_287
              end
              local.get 1
              i32.const 336
              i32.add
              call $fn_246
            end
            local.get 6
            if  ;; label = @5
              local.get 6
              local.get 6
              i32.load
              i32.load offset=4
              call_indirect (type 0)
            end
            local.get 4
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 7
        call $fn_211
        drop
        local.get 1
        i32.const 460
        i32.add
        call $fn_211
        drop
        local.get 11
        call $free_if_nonzero_208
        local.get 9
        i32.const 1
        i32.store8 offset=76
        local.get 9
        local.get 0
        i32.store8 offset=77
      end
      local.get 1
      i32.const 480
      i32.add
      global.set 0
      local.get 0
      i32.const 1
      i32.and
      return
    end
    call $fn_237
    unreachable)
  ;; Function 6156
  (func $fn_6156 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            call $fn_241
          end
          local.get 3
          i32.const 8
          i32.add
          local.tee 3
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 1
          i32.load
          local.set 3
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          local.get 3
          i32.store
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.and
          local.get 1
          i32.load offset=8
          i32.const -2
          i32.and
          i32.or
          i32.store offset=8
          local.get 1
          local.get 1
          i32.load offset=8
          i32.const 1
          i32.and
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 3
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.gt_s
        if (result i32)  ;; label = @3
          i32.const 0
          local.set 2
          local.get 3
          i32.const 536870912
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=4
            local.set 2
          end
          local.get 4
          i64.const 536870911
          i64.store offset=24
          local.get 4
          i32.const 8
          i32.store offset=16
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 16
          i32.add
          local.get 2
          local.get 3
          i32.add
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 4
          local.get 4
          i64.load offset=8 align=4
          i64.store
          local.get 0
          local.get 4
          call $fn_6138
          local.get 1
          i32.load offset=4
        else
          local.get 3
        end
        i32.store offset=4
        local.get 1
        i32.load offset=4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.set 7
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.load
          local.get 7
          local.get 3
          i32.const 3
          i32.shl
          local.tee 6
          i32.add
          local.tee 0
          i64.const 0
          i64.store align=4
          local.get 6
          i32.add
          local.tee 2
          i32.load
          local.set 8
          local.get 2
          i32.const 0
          i32.store
          local.get 0
          i32.load
          local.set 5
          local.get 0
          local.get 8
          i32.store
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            call $fn_241
          end
          local.get 0
          local.get 2
          i32.load offset=4
          i32.store offset=4
          local.get 2
          i32.const 0
          i32.store offset=4
          block  ;; label = @4
            local.get 1
            i32.load
            local.get 6
            i32.add
            i32.load
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            call $fn_241
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=4
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 0
      i32.store offset=4
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6157
  ;; Public source: GrDrawingManager::getLastRenderTask(GrSurfaceProxy const*) const | src/gpu/ganesh/GrDrawingManager.cpp | match: exact
  (func $fn_6157 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=140
      local.tee 3
      local.get 0
      i32.load offset=100
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=104
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=100
      block  ;; label = @2
        local.get 0
        i32.load offset=92
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.get 3
        i32.const 16
        i32.shr_u
        local.get 3
        i32.xor
        i32.const -2048144789
        i32.mul
        local.tee 1
        i32.const 16
        i32.shr_u
        local.get 1
        i32.xor
        local.tee 1
        local.get 1
        i32.const 1
        i32.le_u
        select
        local.tee 6
        local.get 4
        i32.const 1
        i32.sub
        i32.and
        local.set 1
        local.get 0
        i32.load offset=96
        local.set 7
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load
          local.tee 8
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 6
            local.get 8
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 2
              i32.load offset=4
              i32.eq
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 2
            local.get 1
            local.get 4
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 1
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 2
        i32.const 4
        i32.add
        local.set 2
      end
      local.get 0
      local.get 2
      i32.const 4
      i32.add
      i32.const 0
      local.get 2
      select
      local.tee 1
      i32.store offset=104
    end
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 1
    i32.load)
  ;; Function 6158
  ;; Public source: GrHashMapWithCache<unsigned int, GrRenderTask*, GrDrawingManager::SurfaceIDKeyTraits, GrCheapHash>::set(unsigned int, GrRenderTask*) | src/gpu/ganesh/GrDrawingManager.cpp | match: exact
  (func $fn_6158 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=12
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 2
      i32.store
      return
    end
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.tee 4
    i32.const 3
    i32.mul
    local.get 0
    i32.load
    i32.const 2
    i32.shl
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 4
      local.get 4
      i32.const 1
      i32.shl
      local.get 4
      i32.const 0
      i32.le_s
      select
      call $fn_2809
      local.get 0
      i32.load offset=4
      local.set 4
    end
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      i32.const 1
      local.get 1
      i32.const 16
      i32.shr_u
      local.get 1
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 3
      i32.const 16
      i32.shr_u
      local.get 3
      i32.xor
      local.tee 3
      local.get 3
      i32.const 1
      i32.le_u
      select
      local.tee 6
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 5
      local.get 0
      i32.load offset=8
      local.set 7
      loop  ;; label = @2
        local.get 7
        local.get 5
        i32.const 12
        i32.mul
        i32.add
        local.tee 3
        i32.load
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.store offset=8
          local.get 3
          local.get 1
          i32.store offset=4
          local.get 3
          local.get 6
          i32.store
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.load offset=4
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 6
          i32.store
          local.get 3
          local.get 2
          i32.store offset=8
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          br 2 (;@1;)
        end
        i32.const 0
        local.set 3
        local.get 5
        local.get 4
        i32.const 0
        local.get 5
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 5
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.const 4
    i32.add
    i32.store offset=16)
  ;; Function 6159
  ;; Public source: GrDrawingManager::setLastRenderTask(GrSurfaceProxy const*, GrRenderTask*) | src/gpu/ganesh/GrDrawingManager.cpp | match: exact
  (func $fn_6159 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.const 88
    i32.add
    local.set 6
    local.get 1
    i32.load offset=140
    local.set 3
    local.get 2
    if  ;; label = @1
      local.get 6
      local.get 3
      local.get 2
      call $fn_6158
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=100
        local.get 3
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=104
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 3
        i32.store offset=100
        block  ;; label = @3
          local.get 0
          i32.load offset=92
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 3
          i32.const 16
          i32.shr_u
          local.get 3
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 1
          i32.const 16
          i32.shr_u
          local.get 1
          i32.xor
          local.tee 1
          local.get 1
          i32.const 1
          i32.le_u
          select
          local.tee 7
          local.get 5
          i32.const 1
          i32.sub
          i32.and
          local.set 2
          local.get 0
          i32.load offset=96
          local.set 8
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 10
            i32.load
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 7
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 10
              i32.load offset=4
              i32.eq
              br_if 4 (;@1;)
            end
            local.get 2
            local.get 5
            i32.const 0
            local.get 2
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 2
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.const 0
        i32.store offset=104
      end
      return
    end
    local.get 0
    i32.const 0
    i32.store offset=104
    local.get 0
    local.get 3
    i32.store offset=100
    i32.const 0
    local.set 3
    block  ;; label = @1
      local.get 6
      i32.load offset=4
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 0
      i32.load offset=100
      local.tee 9
      i32.const 16
      i32.shr_u
      local.get 9
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 0
      i32.const 16
      i32.shr_u
      local.get 0
      i32.xor
      local.tee 0
      local.get 0
      i32.const 1
      i32.le_u
      select
      local.tee 2
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 0
      local.get 6
      i32.load offset=8
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.get 0
        i32.const 12
        i32.mul
        i32.add
        local.tee 7
        i32.load
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
            local.get 9
            local.get 7
            i32.load offset=4
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            local.get 6
            i32.load
            i32.const 1
            i32.sub
            i32.store
            local.get 5
            local.get 0
            local.get 4
            i32.const 0
            local.get 0
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.tee 1
            i32.const 12
            i32.mul
            i32.add
            local.set 8
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.load
                  local.tee 3
                  if  ;; label = @8
                    local.get 0
                    local.set 2
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 9
                    local.get 1
                    local.set 0
                    loop  ;; label = @9
                      local.get 2
                      local.get 3
                      local.get 9
                      i32.and
                      local.tee 10
                      i32.gt_s
                      local.get 0
                      local.get 10
                      i32.le_s
                      local.tee 1
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.le_s
                        br_if 3 (;@7;)
                        local.get 2
                        local.get 10
                        i32.gt_s
                        local.get 1
                        i32.or
                        i32.eqz
                        br_if 3 (;@7;)
                      end
                      local.get 5
                      local.get 0
                      local.get 4
                      i32.const 0
                      local.get 0
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.tee 0
                      i32.const 12
                      i32.mul
                      i32.add
                      local.tee 8
                      i32.load
                      local.tee 3
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 7
                  i32.load
                  if  ;; label = @8
                    local.get 7
                    i32.const 0
                    i32.store
                  end
                  local.get 4
                  i32.const 5
                  i32.ge_s
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                local.get 0
                local.get 2
                i32.ne
                if  ;; label = @7
                  local.get 8
                  i64.load offset=4 align=4
                  local.set 11
                  local.get 7
                  local.get 3
                  i32.store
                  local.get 7
                  local.get 11
                  i64.store offset=4 align=4
                  local.get 6
                  i32.load offset=4
                  local.set 4
                  local.get 6
                  i32.load offset=8
                  local.set 5
                end
                local.get 5
                local.get 0
                i32.const 12
                i32.mul
                i32.add
                local.set 7
                local.get 5
                local.get 0
                local.get 4
                i32.const 0
                local.get 0
                i32.const 0
                i32.le_s
                select
                i32.add
                i32.const 1
                i32.sub
                local.tee 1
                i32.const 12
                i32.mul
                i32.add
                local.set 8
                br 1 (;@5;)
              end
            end
            local.get 6
            i32.load
            i32.const 2
            i32.shl
            local.get 4
            i32.gt_s
            br_if 1 (;@3;)
            local.get 6
            local.get 4
            i32.const 1
            i32.shr_u
            call $fn_2809
            br 3 (;@1;)
          end
          local.get 0
          local.get 4
          i32.const 0
          local.get 0
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 0
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 4
          i32.ne
          br_if 1 (;@2;)
        end
      end
    end)
  ;; Function 6160
  ;; Public source: bool GrTTopoSort_Visit<GrRenderTask, GrRenderTask::TopoSortTraits>(GrRenderTask*, unsigned int*) | src/gpu/ganesh/GrDrawingManager.cpp | match: exact
  (func $fn_6160 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=52
    local.tee 2
    i32.const 64
    i32.and
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 2
    i32.const 32
    i32.and
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    local.get 2
    i32.const 64
    i32.or
    local.tee 2
    i32.store offset=52
    i32.const 1
    local.set 3
    local.get 0
    i32.load offset=68
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 0
        i32.load offset=64
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 1
        call $fn_6160
        local.get 3
        i32.and
        local.set 3
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=68
        i32.lt_s
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=52
      local.set 2
    end
    local.get 0
    local.get 2
    local.get 1
    i32.load
    i32.const 7
    i32.shl
    i32.or
    i32.const 32
    i32.or
    i32.store offset=52
    local.get 1
    local.get 1
    i32.load
    i32.const 1
    i32.add
    i32.store
    local.get 0
    local.get 0
    i32.load offset=52
    i32.const -65
    i32.and
    i32.store offset=52
    local.get 3)
  ;; Function 6161
  ;; Public source: skgpu::ganesh::SoftwarePathRenderer::DrawAroundInvPath(skgpu::ganesh::SurfaceDrawContext*, GrPaint&&, GrUserStencilSettings const&, GrClip const*, SkMatrix const&, SkIRect const&, SkIRect const&) | src/gpu/ganesh/ops/SoftwarePathRenderer.cpp | match: exact
  (func $fn_6161 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    i32.const 100
    i32.add
    local.tee 8
    local.get 4
    call $fn_303
    block  ;; label = @1
      local.get 7
      i32.load8_u offset=140
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      i64.load offset=132 align=4
      i64.store offset=88
      local.get 7
      local.get 7
      v128.load offset=116 align=4
      v128.store offset=72 align=8
      local.get 7
      local.get 7
      v128.load offset=100 align=4
      v128.store offset=56 align=8
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32
      block  ;; label = @2
        local.get 5
        i32.load offset=4
        local.tee 4
        local.get 6
        i32.load offset=4
        local.tee 9
        i32.ge_s
        br_if 0 (;@2;)
        local.get 7
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        v128.load align=4
        local.get 4
        i32x4.replace_lane 1
        v128.load32_lane 2
        local.get 9
        i32x4.replace_lane 3
        f32x4.convert_i32x4_s
        v128.store offset=32
        local.get 7
        local.get 1
        call $fn_2790
        local.set 4
        local.get 8
        local.get 7
        i32.const 32
        i32.add
        local.tee 9
        i32.const 908636
        call $fn_446
        local.get 7
        i32.const 152
        i32.add
        local.get 9
        local.get 7
        i32.const 56
        i32.add
        call $fn_446
        local.get 7
        i32.const 0
        i32.store offset=204
        local.get 0
        local.get 3
        local.get 4
        local.get 8
        local.get 2
        call $fn_705
        local.get 4
        i32.load offset=8
        local.set 8
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 8
        if  ;; label = @3
          local.get 8
          local.get 8
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=4
        local.set 8
        local.get 4
        i32.const 0
        i32.store offset=4
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 8
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 5
        i32.load
        local.tee 4
        local.get 6
        i32.load
        local.tee 8
        i32.ge_s
        br_if 0 (;@2;)
        local.get 7
        local.get 6
        i32.const 12
        i32.add
        local.get 6
        i32.const 4
        i32.add
        local.get 4
        i32x4.splat
        v128.load32_lane 1
        local.get 8
        i32x4.replace_lane 2
        v128.load32_lane 3
        f32x4.convert_i32x4_s
        v128.store offset=32
        local.get 7
        local.get 1
        call $fn_2790
        local.set 4
        local.get 7
        i32.const 100
        i32.add
        local.tee 8
        local.get 7
        i32.const 32
        i32.add
        local.tee 9
        i32.const 908636
        call $fn_446
        local.get 7
        i32.const 152
        i32.add
        local.get 9
        local.get 7
        i32.const 56
        i32.add
        call $fn_446
        local.get 7
        i32.const 0
        i32.store offset=204
        local.get 0
        local.get 3
        local.get 4
        local.get 8
        local.get 2
        call $fn_705
        local.get 4
        i32.load offset=8
        local.set 8
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 8
        if  ;; label = @3
          local.get 8
          local.get 8
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=4
        local.set 8
        local.get 4
        i32.const 0
        i32.store offset=4
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 8
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 5
        i32.load offset=8
        local.tee 4
        local.get 6
        i32.load offset=8
        local.tee 8
        i32.le_s
        br_if 0 (;@2;)
        local.get 7
        local.get 6
        i32.const 12
        i32.add
        local.get 6
        i32.const 4
        i32.add
        local.get 8
        i32x4.splat
        v128.load32_lane 1
        local.get 4
        i32x4.replace_lane 2
        v128.load32_lane 3
        f32x4.convert_i32x4_s
        v128.store offset=32
        local.get 7
        local.get 1
        call $fn_2790
        local.set 4
        local.get 7
        i32.const 100
        i32.add
        local.tee 8
        local.get 7
        i32.const 32
        i32.add
        local.tee 9
        i32.const 908636
        call $fn_446
        local.get 7
        i32.const 152
        i32.add
        local.get 9
        local.get 7
        i32.const 56
        i32.add
        call $fn_446
        local.get 7
        i32.const 0
        i32.store offset=204
        local.get 0
        local.get 3
        local.get 4
        local.get 8
        local.get 2
        call $fn_705
        local.get 4
        i32.load offset=8
        local.set 8
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 8
        if  ;; label = @3
          local.get 8
          local.get 8
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=4
        local.set 8
        local.get 4
        i32.const 0
        i32.store offset=4
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 8
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 5
      i32.load offset=12
      local.tee 4
      local.get 6
      i32.load offset=12
      local.tee 6
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      local.get 5
      i32.const 8
      i32.add
      local.get 5
      v128.load align=4
      local.get 6
      i32x4.replace_lane 1
      v128.load32_lane 2
      local.get 4
      i32x4.replace_lane 3
      f32x4.convert_i32x4_s
      v128.store offset=32
      local.get 7
      i32.const 100
      i32.add
      local.tee 4
      local.get 7
      i32.const 32
      i32.add
      local.tee 5
      i32.const 908636
      call $fn_446
      local.get 7
      i32.const 152
      i32.add
      local.get 5
      local.get 7
      i32.const 56
      i32.add
      call $fn_446
      local.get 7
      i32.const 0
      i32.store offset=204
      local.get 0
      local.get 3
      local.get 1
      local.get 4
      local.get 2
      call $fn_705
    end
    local.get 7
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 6162
  ;; Public source: (anonymous namespace)::DefaultPathOp::DefaultPathOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkPath const&, float, unsigned char, SkMatrix const&, bool, GrAAType, SkRect const&, GrUserStencilSettings const*) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: likely
  (func $fn_6162 (type 245) (param i32 i32 i32 i32 f32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 v128 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 11
    global.set 0
    block  ;; label = @1
      i32.const 1869976
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869976
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869972
      call $fn_445
      i32.store
      i32.const 1869976
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869972
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i64.const 8589934592
    i64.store offset=52 align=4
    local.get 0
    i32.const 1847940
    i32.store
    local.get 0
    local.get 0
    i32.const 36
    i32.add
    i32.store offset=48
    local.get 0
    i32.const 60
    i32.add
    local.get 1
    local.get 8
    local.get 10
    call $fn_1418
    drop
    local.get 2
    v128.load align=4
    local.set 12
    local.get 0
    local.get 5
    i32.store8 offset=88
    local.get 0
    local.get 12
    v128.store offset=72 align=4
    local.get 0
    local.get 6
    i64.load align=4
    i64.store offset=92 align=4
    local.get 0
    local.get 6
    v128.load offset=8 align=4
    v128.store offset=100 align=4
    local.get 0
    local.get 6
    v128.load offset=24 align=4
    v128.store offset=116 align=4
    local.get 0
    local.get 7
    i32.store8 offset=132
    local.get 0
    i32.const 0
    i32.store offset=148
    local.get 0
    i64.const 0
    i64.store offset=140 align=4
    local.get 0
    i32.const 4
    i32.store offset=136
    local.get 0
    i32.const 0
    i32.store offset=152
    local.get 3
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 11
    i32.const 12
    i32.add
    local.tee 1
    local.get 2
    i32.store
    local.get 1
    local.get 3
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 1
    local.get 4
    f32.store offset=8
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      local.tee 10
      local.get 0
      i32.load offset=56
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=48
        local.get 10
        i32.const 12
        i32.mul
        i32.add
        local.set 2
        local.get 1
        i32.load
        local.set 3
        local.get 1
        i32.const 0
        i32.store
        local.get 2
        local.get 3
        i32.store
        local.get 2
        local.get 1
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 2
        local.get 1
        f32.load offset=8
        f32.store offset=8
        br 1 (;@1;)
      end
      local.get 10
      i32.const 357913941
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=52
        local.set 10
      end
      local.get 11
      i64.const 357913941
      i64.store offset=40
      local.get 11
      i32.const 12
      i32.store offset=32
      local.get 11
      i32.const 24
      i32.add
      local.get 11
      i32.const 32
      i32.add
      local.get 10
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 11
      i32.load offset=24
      local.get 0
      i32.load offset=52
      i32.const 12
      i32.mul
      i32.add
      local.set 2
      local.get 1
      i32.load
      local.set 3
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      local.get 3
      i32.store
      local.get 2
      local.get 1
      i32.load16_u offset=4
      i32.store16 offset=4
      local.get 2
      local.get 1
      f32.load offset=8
      f32.store offset=8
      local.get 11
      i64.load offset=24
      local.tee 13
      i64.const 32
      i64.shr_u
      local.set 14
      local.get 13
      i32.wrap_i64
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=52
        i32.const 12
        i32.mul
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.load offset=48
        local.get 3
        memory.copy
      end
      local.get 0
      i32.load8_u offset=56
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=48
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 2
      i32.store offset=48
      local.get 0
      local.get 14
      i32.wrap_i64
      i32.const 12
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=56
    end
    local.get 0
    local.get 0
    i32.load offset=52
    i32.const 1
    i32.add
    i32.store offset=52
    local.get 1
    call $fn_217
    drop
    local.get 0
    local.get 9
    v128.load align=4
    v128.store offset=20 align=4
    local.get 0
    local.get 8
    i32.const 0
    i32.ne
    i32.const 2
    i32.const 0
    local.get 7
    select
    i32.or
    i32.store16 offset=14
    local.get 11
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6163
  ;; Public source: (anonymous namespace)::DefaultPathOp::Make(GrRecordingContext*, GrPaint&&, SkPath const&, float, unsigned char, SkMatrix const&, bool, GrAAType, SkRect const&, GrUserStencilSettings const*) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: close
  (func $fn_6163 (type 246) (param i32 i32 f32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 9
    global.set 0
    local.get 1
    i32.load
    local.tee 10
    if  ;; label = @1
      local.get 10
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 9
    local.get 10
    i32.store
    local.get 9
    local.get 1
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 9
    local.set 10
    local.get 9
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=40
    local.get 9
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=24 align=8
    local.get 9
    local.get 4
    v128.load align=4
    v128.store offset=8 align=8
    local.get 9
    local.get 7
    v128.load align=4
    v128.store offset=48 align=8
    local.get 9
    local.get 0
    v128.load offset=16 align=4
    v128.store offset=64 align=8
    block (result i32)  ;; label = @1
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 156
        call $allocate_or_abort_207
        i32.const 0
        local.get 9
        i32.const -64
        i32.sub
        local.get 9
        local.get 2
        local.get 3
        local.get 9
        i32.const 8
        i32.add
        local.get 5
        local.get 6
        local.get 9
        i32.const 48
        i32.add
        local.get 8
        call $fn_6162
        br 1 (;@1;)
      end
      i32.const 172
      call $allocate_or_abort_207
      local.tee 1
      local.get 1
      i32.const 156
      i32.add
      local.get 0
      call $fn_488
      local.get 9
      i32.const -64
      i32.sub
      local.get 10
      local.get 2
      local.get 3
      local.get 9
      i32.const 8
      i32.add
      local.get 5
      local.get 6
      local.get 9
      i32.const 48
      i32.add
      local.get 8
      call $fn_6162
    end
    local.get 10
    call $fn_217
    drop
    local.get 9
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 6164
  ;; Public source: skgpu::ganesh::DefaultPathRenderer::internalDrawPath(skgpu::ganesh::SurfaceDrawContext*, GrPaint&&, GrAAType, GrUserStencilSettings const&, GrClip const*, SkMatrix const&, GrStyledShape const&, bool) | src/gpu/ganesh/ops/DefaultPathRenderer.cpp | match: exact
  (func $fn_6164 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 152
    i32.add
    local.get 6
    local.get 6
    i32.const 56
    i32.add
    local.tee 9
    call $fn_263
    i32.const 1
    i32.eq
    local.get 6
    i32.load offset=72
    i32.eqz
    i32.and
    call $fn_584
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 9
        local.get 5
        local.get 8
        i32.const 148
        i32.add
        call $fn_1837
        local.tee 12
        if  ;; label = @3
          local.get 8
          f32.load offset=148
          local.get 8
          i64.const 0
          i64.store offset=136
          f32.const 0x1.fep+7 (;=255;)
          f32.mul
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          local.tee 21
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 21
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 21
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 21
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          local.set 9
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 8
              i32.const 872820
              i32.store offset=136
              br 1 (;@4;)
            end
            local.get 8
            local.get 3
            i32.store offset=136
          end
          i32.const 1
          local.set 3
          i32.const 0
          br 1 (;@2;)
        end
        local.get 8
        i64.const 0
        i64.store offset=136
        block  ;; label = @3
          local.get 6
          i32.load8_u offset=4
          i32.const 1
          i32.shr_u
          local.get 6
          i32.load8_u offset=55
          local.get 6
          i32.load8_u offset=52
          i32.const 4
          i32.eq
          select
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 9
            call $fn_263
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=72
            br_if 0 (;@4;)
            local.get 6
            local.get 9
            call $fn_263
            i32.const 1
            i32.eq
            local.get 6
            i32.load offset=72
            i32.eqz
            i32.and
            call $fn_1033
            i32.eqz
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 8
              i32.const 872820
              i32.store offset=136
              br 1 (;@4;)
            end
            local.get 8
            local.get 3
            i32.store offset=136
          end
          i32.const 1
          local.set 3
          i32.const 255
          local.set 9
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 0
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 8
                            i32.load8_u offset=156
                            br_table 5 (;@7;) 1 (;@11;) 4 (;@8;) 0 (;@12;) 11 (;@1;)
                          end
                          local.get 8
                          i32.const 872848
                          i32.store offset=136
                          i32.const 255
                          local.set 9
                          local.get 7
                          i32.eqz
                          br_if 1 (;@10;)
                          br 8 (;@3;)
                        end
                        local.get 8
                        i32.const 872848
                        i32.store offset=136
                        i32.const 255
                        local.set 9
                        local.get 7
                        i32.eqz
                        br_if 1 (;@9;)
                        br 6 (;@4;)
                      end
                      local.get 8
                      i32.const 872876
                      i32.store offset=140
                      br 3 (;@6;)
                    end
                    local.get 8
                    i32.const 872904
                    i32.store offset=140
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.const 872932
                  i32.store offset=136
                  i32.const 255
                  local.set 9
                  local.get 7
                  br_if 4 (;@3;)
                  local.get 8
                  i32.const 872960
                  i32.store offset=140
                  br 1 (;@6;)
                end
                local.get 8
                i32.const 872932
                i32.store offset=136
                i32.const 255
                local.set 9
                local.get 7
                br_if 2 (;@4;)
                local.get 8
                i32.const 872988
                i32.store offset=140
                br 1 (;@5;)
              end
              i32.const 1
              local.set 13
            end
            i32.const 2
            local.set 3
            i32.const 1
            br 2 (;@2;)
          end
          i32.const 1
          local.set 3
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 1
        local.set 13
        i32.const 1
        local.set 3
        i32.const 0
      end
      local.set 14
      f32.const 0x1p-2 (;=0.25;)
      local.get 5
      local.get 8
      i32.const 152
      i32.add
      local.tee 6
      i32.load
      i32.const 60
      i32.add
      call $fn_2520
      local.set 21
      local.get 8
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=120 align=8
      local.get 8
      i32.const 112
      i32.add
      local.get 0
      i32.load offset=8
      local.tee 10
      if (result i32)  ;; label = @2
        local.get 10
        local.get 10
        i32.load
        i32.load offset=20
        call_indirect (type 1)
      else
        i32.const 0
      end
      local.tee 10
      local.get 10
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
      call $fn_486
      local.get 8
      local.get 8
      i64.load offset=112 align=4
      i64.store offset=8
      local.get 8
      i32.const 120
      i32.add
      local.set 10
      block  ;; label = @2
        local.get 6
        i32.load8_u offset=4
        i32.const 2
        i32.and
        if  ;; label = @3
          local.get 8
          i32.load offset=8
          local.set 6
          local.get 8
          i32.load offset=12
          local.set 11
          local.get 10
          i64.const 0
          i64.store align=4
          local.get 10
          local.get 11
          f32.convert_i32_s
          f32.store offset=12
          local.get 10
          local.get 6
          f32.convert_i32_s
          f32.store offset=8
          br 1 (;@2;)
        end
        local.get 10
        local.get 6
        i32.load
        v128.load offset=60 align=4
        v128.store align=4
        local.get 5
        local.get 10
        local.get 10
        call $fn_259
        drop
      end
      i32.const 15
      i32.const 0
      local.get 2
      i32.const 2
      i32.eq
      select
      local.set 11
      local.get 7
      local.get 14
      i32.or
      local.set 15
      local.get 8
      i32.const 136
      i32.add
      local.get 3
      i32.const 1
      i32.sub
      local.tee 16
      i32.const 2
      i32.shl
      i32.add
      local.set 17
      local.get 8
      i32.const 212
      i32.add
      local.set 18
      local.get 9
      i32.const 255
      i32.and
      local.set 10
      i32.const 0
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 16
          i32.eq
          local.get 14
          i32.and
          if  ;; label = @4
            local.get 8
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=96 align=8
            local.get 8
            i32.const 908668
            i64.load align=4
            i64.store offset=88
            local.get 8
            i32.const 908652
            v128.load align=4
            v128.store offset=72 align=8
            local.get 8
            i32.const 908636
            v128.load align=4
            v128.store offset=56 align=8
            block (result i32)  ;; label = @5
              local.get 13
              if  ;; label = @6
                local.get 8
                local.get 8
                v128.load offset=120 align=8
                v128.store offset=96 align=8
                local.get 8
                i64.const 69784829952
                i64.store offset=48
                local.get 8
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=32
                local.get 8
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=16
                local.get 5
                i32.load offset=36
                local.tee 9
                i32.const 192
                i32.and
                i32.const 128
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.const 15
                  i32.const 15
                  i32.const 15
                  i32.const 192
                  local.get 5
                  f32.load offset=32
                  f32.const 0x1p+0 (;=1;)
                  f32.ne
                  select
                  local.get 5
                  f32.load offset=28
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  local.get 5
                  f32.load offset=24
                  f32.const 0x0p+0 (;=0;)
                  f32.ne
                  select
                  local.tee 9
                  i32.store offset=36
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      i32.const 8
                      i32.and
                      br_if 0 (;@9;)
                      local.get 8
                      i32.const 160
                      i32.add
                      local.get 5
                      call $fn_303
                      local.get 8
                      i32.load8_u offset=200
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      local.get 8
                      i64.load offset=192 align=4
                      i64.store offset=48
                      local.get 8
                      local.get 8
                      v128.load offset=176 align=4
                      v128.store offset=32
                      local.get 8
                      local.get 8
                      v128.load offset=160 align=4
                      v128.store offset=16
                      local.get 8
                      i32.const 16
                      i32.add
                      local.get 8
                      i32.const 96
                      i32.add
                      local.tee 7
                      local.get 7
                      call $fn_259
                      drop
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const 160
                    i32.add
                    local.get 5
                    call $fn_303
                    local.get 8
                    i32.load8_u offset=200
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 8
                    local.get 8
                    i64.load offset=192 align=4
                    i64.store offset=88
                    local.get 8
                    local.get 8
                    v128.load offset=176 align=4
                    v128.store offset=72 align=8
                    local.get 8
                    local.get 8
                    v128.load offset=160 align=4
                    v128.store offset=56 align=8
                  end
                  local.get 5
                  i32.load offset=36
                  local.tee 7
                  i32.const 192
                  i32.and
                  i32.const 128
                  i32.eq
                  if  ;; label = @8
                    local.get 5
                    i32.const 15
                    i32.const 15
                    i32.const 15
                    i32.const 192
                    local.get 5
                    f32.load offset=32
                    f32.const 0x1p+0 (;=1;)
                    f32.ne
                    select
                    local.get 5
                    f32.load offset=28
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.get 5
                    f32.load offset=24
                    f32.const 0x0p+0 (;=0;)
                    f32.ne
                    select
                    local.tee 7
                    i32.store offset=36
                  end
                  local.get 5
                  local.get 7
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  drop
                  i32.const 908636
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 9
                br 5 (;@1;)
              end
              local.get 8
              local.get 8
              i32.load offset=152
              v128.load offset=60 align=4
              v128.store offset=96 align=8
              local.get 5
            end
            local.set 7
            local.get 17
            i32.load
            local.set 9
            local.get 8
            i32.const 160
            i32.add
            local.tee 19
            local.get 8
            i32.const 96
            i32.add
            local.tee 20
            local.get 7
            call $fn_446
            local.get 18
            local.get 20
            local.get 8
            i32.const 56
            i32.add
            call $fn_446
            local.get 8
            local.get 11
            i32.store offset=264
            local.get 0
            local.get 4
            local.get 1
            local.get 19
            local.get 9
            call $fn_705
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 15
            if  ;; label = @5
              local.get 8
              i64.const 0
              i64.store offset=164 align=4
              local.get 8
              i32.const 873016
              v128.load align=4
              v128.store offset=176 align=4
              local.get 8
              i32.const 0
              i32.store8 offset=172
              local.get 8
              i32.const 1845624
              i32.store offset=160
              local.get 8
              i32.const 160
              i32.add
              local.get 8
              i32.const 152
              i32.add
              local.get 21
              local.get 10
              local.get 5
              local.get 12
              local.get 2
              local.get 8
              i32.const 120
              i32.add
              local.get 8
              i32.const 136
              i32.add
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              call $fn_6163
              local.set 9
              local.get 8
              i32.load offset=168
              local.set 7
              local.get 8
              i32.const 0
              i32.store offset=168
              local.get 7
              if  ;; label = @6
                local.get 7
                local.get 7
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 8
              i32.load offset=164
              local.set 7
              local.get 8
              i32.const 0
              i32.store offset=164
              local.get 7
              i32.eqz
              br_if 1 (;@4;)
              local.get 7
              local.get 7
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              br 1 (;@4;)
            end
            local.get 1
            local.get 8
            i32.const 152
            i32.add
            local.get 21
            local.get 10
            local.get 5
            local.get 12
            local.get 2
            local.get 8
            i32.const 120
            i32.add
            local.get 8
            i32.const 136
            i32.add
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            call $fn_6163
            local.set 9
          end
          local.get 8
          i32.const 0
          i32.store offset=176
          local.get 0
          local.get 4
          local.get 9
          local.get 8
          i32.const 160
          i32.add
          local.tee 9
          call $fn_454
          local.get 9
          local.get 8
          i32.load offset=176
          local.tee 7
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 16
          else
            local.get 7
            i32.eqz
            br_if 1 (;@3;)
            i32.const 20
          end
          local.set 9
          local.get 7
          local.get 7
          i32.load
          local.get 9
          i32.add
          i32.load
          call_indirect (type 0)
        end
        i32.const 1
        local.set 9
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 152
    i32.add
    call $fn_217
    drop
    local.get 8
    i32.const 272
    i32.add
    global.set 0
    local.get 9)
  ;; Function 6165
  ;; Initial table slot: 8493, 8571
  (func $fn_6165 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=48
    local.get 4
    i64.const 0
    i64.store offset=16 align=4
    local.get 4
    local.get 4
    i32.const 16
    i32.add
    local.tee 12
    i32.store offset=12
    local.get 4
    i32.const 12
    i32.add
    local.tee 6
    local.get 0
    i32.const 12
    i32.add
    call $fn_655
    local.get 4
    local.get 0
    i32.load8_u offset=60
    i32.store8 offset=60
    local.get 4
    local.get 0
    i32.load offset=56
    i32.store offset=56
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block  ;; label = @1
      i32.const 1870676
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1870676
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 28
      call $allocate_or_abort_207
      local.tee 0
      i32.const 0
      i32.store offset=12
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      i32.const 4
      i32.store
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      i32.const 0
      i32.store8 offset=20
      local.get 0
      i32.const 1
      i32.store offset=16
      i32.const 1870672
      local.get 0
      i32.store
      i32.const 1870676
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1870672
    i32.load
    local.tee 7
    i32.const 16
    i32.add
    local.set 8
    local.get 7
    i32.const 1
    i32.atomic.rmw.sub offset=16
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 8
      call $fn_253
    end
    local.get 7
    i32.load offset=12
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 2
      i32.const 16
      i32.add
      local.set 9
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=44
          local.get 7
          i32.load offset=4
          local.get 10
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 0
          i32.load offset=24
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i64.const 0
          i64.store offset=16 align=4
          local.get 2
          local.get 9
          i32.store offset=12
          local.get 2
          i32.const 0
          i32.store offset=48
          local.get 2
          i32.const 12
          i32.add
          local.get 6
          call $fn_655
          local.get 2
          local.get 6
          i32.load8_u offset=48
          i32.store8 offset=60
          local.get 2
          local.get 6
          i32.load offset=44
          i32.store offset=56
          local.get 0
          i32.const 12
          i32.add
          local.set 11
          local.get 0
          i32.const 1
          i32.atomic.rmw.sub offset=12
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 11
            call $fn_253
          end
          local.get 2
          i32.const 12
          i32.add
          local.set 5
          global.get 0
          i32.const 32
          i32.sub
          local.tee 3
          global.set 0
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 1
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.shr_u
            i32.lt_s
            if  ;; label = @5
              local.get 0
              i32.load
              local.get 1
              i32.const 52
              i32.mul
              i32.add
              local.tee 1
              i32.const 0
              i32.store offset=36
              local.get 1
              i64.const 0
              i64.store offset=4 align=4
              local.get 1
              local.get 1
              i32.const 4
              i32.add
              i32.store
              local.get 1
              local.get 5
              call $fn_655
              local.get 1
              local.get 5
              i32.load8_u offset=48
              i32.store8 offset=48
              local.get 1
              local.get 5
              i32.load offset=44
              i32.store offset=44
              br 1 (;@4;)
            end
            local.get 1
            i32.const 82595524
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 0
              i32.load offset=4
              local.set 1
            end
            local.get 3
            i64.const 82595524
            i64.store offset=24
            local.get 3
            i32.const 52
            i32.store offset=16
            local.get 3
            i32.const 8
            i32.add
            local.get 3
            i32.const 16
            i32.add
            local.get 1
            i32.const 1
            i32.add
            f64.const 0x1.8p+0 (;=1.5;)
            call $fn_220
            local.get 3
            i32.load offset=8
            local.get 0
            i32.load offset=4
            i32.const 52
            i32.mul
            i32.add
            local.tee 1
            i32.const 0
            i32.store offset=36
            local.get 1
            i64.const 0
            i64.store offset=4 align=4
            local.get 1
            local.get 1
            i32.const 4
            i32.add
            i32.store
            local.get 1
            local.get 5
            call $fn_655
            local.get 1
            local.get 5
            i32.load8_u offset=48
            i32.store8 offset=48
            local.get 1
            local.get 5
            i32.load offset=44
            i32.store offset=44
            local.get 3
            local.get 3
            i64.load offset=8
            local.tee 13
            i64.store offset=16
            local.get 3
            local.get 13
            i64.store
            local.get 0
            local.get 3
            call $fn_6106
          end
          local.get 0
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 3
          i32.const 32
          i32.add
          global.set 0
          local.get 0
          i32.const 1
          i32.atomic.rmw.add offset=12
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 11
            i32.const 1
            call $fn_255
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=48
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 3
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.get 0
              i32.load offset=8
              local.get 3
              call_indirect (type 2)
            end
            local.get 0
            call $free
          end
          local.get 2
          i32.load offset=12
          local.tee 0
          local.get 9
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          call $free_if_nonzero_208
        end
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 7
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 8
      i32.const 1
      call $fn_255
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.load offset=48
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    local.get 12
    local.get 4
    i32.load offset=12
    local.tee 0
    i32.ne
    if  ;; label = @1
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 6166
  ;; Public source: (anonymous namespace)::is_newer_better(SkData*, SkData*) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: exact
  ;; Initial table slot: 8474
  (func $fn_6166 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.load8_u offset=4
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=8
      local.get 1
      i32.load offset=12
      f32.load offset=8
      f32.le
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 6167
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::Triangulate(GrEagerVertexAllocator*, SkMatrix const&, GrStyledShape const&, SkIRect const&, float, bool*, int*) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: likely
  (func $fn_6167 (type 129) (param i32 i32 i32 i32 f32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 3
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store offset=48
    local.get 7
    i32.const 68
    i32.add
    local.get 1
    call $fn_303
    block (result i32)  ;; label = @1
      local.get 7
      i32.load8_u offset=108
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.store8
        local.get 6
        i32.const 0
        i32.store
        i32.const 1
        br 1 (;@1;)
      end
      local.get 7
      local.get 7
      i64.load offset=100 align=4
      i64.store offset=40
      local.get 7
      local.get 7
      v128.load offset=84 align=4
      v128.store offset=24 align=8
      local.get 7
      local.get 7
      v128.load offset=68 align=4
      v128.store offset=8 align=8
      local.get 7
      i32.const 8
      i32.add
      local.get 7
      i32.const 48
      i32.add
      local.tee 10
      local.get 10
      call $fn_259
      drop
      local.get 7
      i32.const 68
      i32.add
      local.tee 1
      local.get 2
      local.get 2
      i32.const 56
      i32.add
      call $fn_263
      i32.const 1
      i32.eq
      local.get 2
      i32.load offset=72
      i32.eqz
      i32.and
      call $fn_584
      global.get 0
      i32.const 80
      i32.sub
      local.tee 2
      global.set 0
      local.get 6
      i32.const 0
      i32.store
      block  ;; label = @2
        local.get 1
        call $fn_730
        i32.eqz
        if  ;; label = @3
          i32.const 1
          local.set 9
          local.get 5
          i32.const 1
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        i32.const -64
        i32.sub
        i32.const 0
        i32.const 0
        i32.const 16384
        call $fn_375
        local.set 11
        local.get 2
        i32.const 1842692
        i32.store offset=20
        local.get 2
        i32.const 24
        i32.add
        local.set 3
        local.get 1
        i32.load
        local.tee 8
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 3
        local.get 8
        i32.store
        local.get 3
        local.get 1
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 2
        i32.const 52
        i32.add
        local.tee 8
        i32.const 0
        i32.store
        local.get 2
        local.get 11
        i32.store offset=32
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=36 align=4
        local.get 2
        i32.const 0
        i32.store offset=60
        local.get 2
        local.get 8
        i32.store offset=56
        local.get 2
        i32.const 12
        i32.add
        local.get 2
        i32.const 20
        i32.add
        local.tee 8
        local.get 4
        local.get 10
        local.get 5
        call $fn_3760
        local.get 2
        i32.load8_u offset=16
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 8
          local.get 2
          i32.load offset=12
          local.get 0
          local.get 6
          call $fn_6276
          local.set 9
        end
        local.get 2
        i32.const 1842692
        i32.store offset=20
        local.get 3
        call $fn_217
        drop
        local.get 11
        call $fn_280
        drop
      end
      local.get 2
      i32.const 80
      i32.add
      global.set 0
      local.get 1
      call $fn_217
      drop
      local.get 9
    end
    local.get 7
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 6168
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::CreateKey(skgpu::UniqueKey*, GrStyledShape const&, SkIRect const&) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: close
  (func $fn_6168 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 1869968
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869968
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869964
      call $fn_514
      i32.store16
      i32.const 1869968
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.load8_u offset=52
    i32.const 4
    i32.eq
    local.set 5
    local.get 1
    i32.load8_u offset=4
    i32.const 2
    i32.and
    i32.const 1
    i32.shr_u
    local.set 6
    local.get 1
    i32.load8_u offset=55
    local.set 7
    local.get 1
    call $fn_861
    local.tee 8
    i32.const 4
    i32.add
    i32.const 65535
    i32.and
    local.set 4
    i32.const 1869964
    i32.load16_u
    local.set 9
    local.get 0
    i32.load
    local.tee 10
    local.get 0
    i32.const 4
    i32.add
    local.tee 3
    i32.ne
    if  ;; label = @1
      local.get 10
      call $free_if_nonzero_208
    end
    local.get 4
    i32.const 7
    i32.ge_u
    if  ;; label = @1
      local.get 4
      i32.const 2
      i32.add
      i32.const 4
      call $fn_277
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store
    local.get 3
    local.get 4
    i32.const 16
    i32.shl
    local.get 9
    i32.or
    i32.store offset=4
    local.get 0
    i32.const 55287
    i32.store offset=40
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    call $fn_1351
    local.get 0
    i32.load
    local.get 8
    i32.const 2
    i32.shl
    i32.add
    local.set 1
    block  ;; label = @1
      local.get 6
      local.get 7
      local.get 5
      select
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        local.get 2
        v128.load align=4
        v128.store offset=8 align=4
        br 1 (;@1;)
      end
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=4
    end
    local.get 0
    i32.load
    local.tee 0
    local.get 0
    i32.const 4
    i32.add
    local.get 0
    i32.load16_u offset=6
    i32.const 2
    i32.shl
    i32.const 4
    i32.add
    i32.const 0
    call $fn_250
    i32.store)
  ;; Function 6169
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::~TriangulatingPathOp() | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: likely
  ;; Initial table slot: 8480
  (func $fn_6169 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=316
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_569
      call $free
    end
    local.get 0
    i32.load offset=240
    if  ;; label = @1
      local.get 0
      i32.load offset=200
      local.tee 1
      local.get 0
      i32.const 204
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=240
      local.get 0
      i32.const 0
      i32.store offset=200
    end
    local.get 0
    i32.load8_u offset=196
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 188
      i32.add
      call $fn_217
      drop
    end
    local.get 0
    i32.load offset=172
    if  ;; label = @1
      local.get 0
      i32.load offset=148
      local.tee 1
      local.get 0
      i32.const 152
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=172
      local.get 0
      i32.const 0
      i32.store offset=148
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=136
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.load8_u offset=116
    i32.const 4
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load8_u offset=68
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.and
      i32.store8 offset=119
      local.get 0
      i32.const -64
      i32.sub
      call $fn_217
      drop
    end
    local.get 0
    i32.const 65536
    i32.store offset=116
    local.get 0
    i32.const 36
    i32.add
    call $fn_487
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6170
  ;; Public source: (anonymous namespace)::TriangulatingPathOp::TriangulatingPathOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, GrStyledShape const&, SkMatrix const&, SkIRect const&, GrAAType, GrUserStencilSettings const*) | src/gpu/ganesh/ops/TriangulatingPathRenderer.cpp | match: likely
  (func $fn_6170 (type 15) (param i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      i32.const 1869960
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869960
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869956
      call $fn_445
      i32.store
      i32.const 1869960
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869956
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i32.const 1847776
    i32.store
    local.get 0
    i32.const 36
    i32.add
    local.get 1
    local.get 6
    local.get 7
    call $fn_1418
    drop
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=48 align=4
    local.get 0
    i32.const -64
    i32.sub
    local.get 3
    call $fn_915
    drop
    local.get 0
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=280 align=4
    local.get 0
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=264 align=4
    local.get 0
    local.get 4
    v128.load align=4
    v128.store offset=248 align=4
    local.get 5
    v128.load align=4
    local.set 9
    local.get 0
    i32.const 0
    i32.store offset=316
    local.get 0
    local.get 6
    i32.const 1
    i32.eq
    i32.store8 offset=304
    local.get 0
    i64.const 0
    i64.store offset=308 align=4
    local.get 0
    local.get 9
    v128.store offset=288 align=4
    local.get 8
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 8
    local.get 3
    call $fn_718
    local.get 4
    local.get 8
    i32.const 16
    i32.add
    local.tee 1
    local.get 8
    call $fn_259
    drop
    local.get 3
    i32.load8_u offset=4
    i32.const 1
    i32.shr_u
    local.get 3
    i32.load8_u offset=55
    local.get 3
    i32.load8_u offset=52
    i32.const 4
    i32.eq
    select
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 8
      local.get 0
      v128.load offset=288 align=8
      f32x4.convert_i32x4_s
      v128.store
      local.get 1
      local.get 8
      call $fn_338
    end
    local.get 0
    local.get 8
    v128.load offset=16 align=8
    v128.store offset=20 align=4
    local.get 0
    local.get 0
    i32.load8_u offset=304
    i32.store16 offset=14
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6171
  ;; Public source: GrAATriangulator::collapseOverlapRegions(GrTriangulator::VertexList*, GrTriangulator::Comparator const&, GrAATriangulator::EventComparator) | src/gpu/ganesh/geometry/GrAATriangulator.cpp | match: exact
  (func $fn_6171 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f64 f64 f64 f64 i64)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i64.const 0
    i64.store offset=56 align=4
    local.get 5
    local.get 3
    i32.store offset=52
    local.get 5
    i32.const 0
    i32.store offset=48
    local.get 5
    i64.const 0
    i64.store offset=40 align=4
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 5
    i32.const 1065353216
    i32.store offset=32
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 11
          i32.load offset=16
          local.get 11
          i32.load offset=24
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          local.get 5
          i32.const 56
          i32.add
          local.get 5
          i32.const 12
          i32.add
          local.get 5
          i32.const 8
          i32.add
          call $fn_6289
          local.get 5
          i32.load offset=12
          local.set 4
          block  ;; label = @4
            local.get 11
            i32.load offset=20
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 4
            i32.eq
            br_if 0 (;@4;)
            block  ;; label = @5
              loop  ;; label = @6
                local.get 3
                i32.load offset=24
                local.set 9
                local.get 5
                i32.const 56
                i32.add
                local.get 3
                call $fn_1415
                i32.const 0
                local.set 10
                i32.const 0
                local.set 6
                block  ;; label = @7
                  local.get 9
                  local.get 4
                  local.get 9
                  select
                  local.tee 9
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 9
                      i32.load offset=12
                      br_table 1 (;@8;) 0 (;@9;) 2 (;@7;)
                    end
                    local.get 9
                    i32.load
                    i32.const 1
                    i32.gt_u
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.load
                  local.tee 4
                  i32.const 0
                  i32.ne
                  local.get 4
                  i32.const -2
                  i32.ne
                  i32.and
                  local.set 6
                end
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=12
                          br_table 1 (;@10;) 0 (;@11;) 2 (;@9;)
                        end
                        i32.const 1
                        local.set 17
                        local.get 3
                        i32.load
                        local.tee 4
                        i32.const 1
                        i32.gt_u
                        local.set 10
                        local.get 9
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 9
                        i32.load
                        local.tee 8
                        i32.eqz
                        local.get 4
                        i32.eqz
                        i32.or
                        br 2 (;@8;)
                      end
                      local.get 3
                      i32.load
                      local.tee 4
                      i32.const 0
                      i32.ne
                      local.get 4
                      i32.const -2
                      i32.ne
                      i32.and
                      local.set 10
                    end
                    local.get 9
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 17
                      br 2 (;@7;)
                    end
                    local.get 3
                    i32.load
                    local.set 4
                    local.get 9
                    i32.load
                    local.set 8
                    i32.const 0
                  end
                  local.set 17
                  local.get 3
                  local.get 4
                  local.get 8
                  i32.sub
                  i32.store
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 10
                    i32.and
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 3
                      call $fn_1596
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 10
                    i32.or
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 3
                    i32.const 8
                    i32.const 4
                    local.get 3
                    i32.load
                    i32.const 0
                    i32.lt_s
                    local.tee 4
                    select
                    i32.add
                    i32.load
                    i32.store offset=4
                    local.get 5
                    local.get 3
                    i32.const 4
                    i32.const 8
                    local.get 4
                    select
                    i32.add
                    i32.load
                    i32.store
                    local.get 5
                    local.get 5
                    i32.const 4
                    i32.add
                    local.tee 4
                    i32.store offset=80
                    local.get 5
                    i32.const 176
                    i32.add
                    local.get 5
                    i32.const 16
                    i32.add
                    local.get 4
                    local.get 5
                    i32.const 80
                    i32.add
                    call $fn_2753
                    local.get 5
                    i32.load offset=176
                    i32.load offset=12
                    local.tee 6
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.get 0
                      i32.load offset=12
                      local.tee 4
                      i32.load offset=4
                      local.tee 6
                      i32.sub
                      i32.const 3
                      i32.and
                      local.tee 10
                      i32.const 12
                      i32.or
                      local.get 4
                      i32.load offset=8
                      local.get 6
                      i32.sub
                      i32.gt_u
                      if  ;; label = @10
                        local.get 4
                        i32.const 12
                        i32.const 4
                        call $fn_232
                        i32.const 0
                        local.get 4
                        i32.load offset=4
                        local.tee 6
                        i32.sub
                        i32.const 3
                        i32.and
                        local.set 10
                      end
                      local.get 4
                      local.get 6
                      local.get 10
                      i32.add
                      local.tee 6
                      i32.const 12
                      i32.add
                      i32.store offset=4
                      local.get 5
                      i32.load offset=4
                      local.set 4
                      local.get 6
                      i64.const 0
                      i64.store offset=4 align=4
                      local.get 6
                      local.get 4
                      i32.store
                      local.get 5
                      local.get 5
                      i32.const 4
                      i32.add
                      local.tee 4
                      i32.store offset=80
                      local.get 5
                      i32.const 176
                      i32.add
                      local.get 5
                      i32.const 16
                      i32.add
                      local.get 4
                      local.get 5
                      i32.const 80
                      i32.add
                      call $fn_2753
                      local.get 5
                      i32.load offset=176
                      local.get 6
                      i32.store offset=12
                    end
                    local.get 5
                    local.get 5
                    i32.store offset=80
                    local.get 5
                    i32.const 176
                    i32.add
                    local.get 5
                    i32.const 16
                    i32.add
                    local.get 5
                    local.get 5
                    i32.const 80
                    i32.add
                    call $fn_2753
                    local.get 5
                    i32.load offset=176
                    i32.load offset=12
                    local.tee 10
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.get 0
                      i32.load offset=12
                      local.tee 4
                      i32.load offset=4
                      local.tee 10
                      i32.sub
                      i32.const 3
                      i32.and
                      local.tee 8
                      i32.const 12
                      i32.or
                      local.get 4
                      i32.load offset=8
                      local.get 10
                      i32.sub
                      i32.gt_u
                      if  ;; label = @10
                        local.get 4
                        i32.const 12
                        i32.const 4
                        call $fn_232
                        i32.const 0
                        local.get 4
                        i32.load offset=4
                        local.tee 10
                        i32.sub
                        i32.const 3
                        i32.and
                        local.set 8
                      end
                      local.get 4
                      local.get 8
                      local.get 10
                      i32.add
                      local.tee 10
                      i32.const 12
                      i32.add
                      i32.store offset=4
                      local.get 5
                      i32.load
                      local.set 4
                      local.get 10
                      i64.const 0
                      i64.store offset=4 align=4
                      local.get 10
                      local.get 4
                      i32.store
                      local.get 5
                      local.get 5
                      i32.store offset=80
                      local.get 5
                      i32.const 176
                      i32.add
                      local.get 5
                      i32.const 16
                      i32.add
                      local.get 5
                      local.get 5
                      i32.const 80
                      i32.add
                      call $fn_2753
                      local.get 5
                      i32.load offset=176
                      local.get 10
                      i32.store offset=12
                    end
                    i32.const 0
                    local.get 0
                    i32.load offset=12
                    local.tee 7
                    i32.load offset=4
                    local.tee 4
                    i32.sub
                    i32.const 3
                    i32.and
                    local.tee 8
                    i32.const 16
                    i32.or
                    local.get 7
                    i32.load offset=8
                    local.get 4
                    i32.sub
                    i32.gt_u
                    if  ;; label = @9
                      local.get 7
                      i32.const 16
                      i32.const 4
                      call $fn_232
                      i32.const 0
                      local.get 7
                      i32.load offset=4
                      local.tee 4
                      i32.sub
                      i32.const 3
                      i32.and
                      local.set 8
                    end
                    local.get 7
                    local.get 4
                    local.get 8
                    i32.add
                    local.tee 7
                    i32.const 16
                    i32.add
                    i32.store offset=4
                    local.get 7
                    local.get 10
                    i32.store offset=12
                    local.get 7
                    local.get 6
                    i32.store offset=8
                    local.get 7
                    i32.const 0
                    i32.store offset=4
                    local.get 7
                    local.get 3
                    i32.store
                    block  ;; label = @9
                      local.get 12
                      local.get 13
                      i32.lt_u
                      if  ;; label = @10
                        local.get 12
                        local.get 7
                        i32.store
                        local.get 12
                        i32.const 4
                        i32.add
                        local.set 12
                        br 1 (;@9;)
                      end
                      local.get 12
                      local.get 16
                      i32.sub
                      local.tee 8
                      i32.const 2
                      i32.shr_s
                      local.tee 15
                      i32.const 1
                      i32.add
                      local.tee 4
                      i32.const 1073741824
                      i32.ge_u
                      br_if 2 (;@7;)
                      local.get 8
                      i32.const 1073741823
                      local.get 13
                      local.get 16
                      i32.sub
                      local.tee 14
                      i32.const 1
                      i32.shr_s
                      local.tee 12
                      local.get 4
                      local.get 4
                      local.get 12
                      i32.lt_u
                      select
                      local.get 14
                      i32.const 2147483644
                      i32.ge_u
                      select
                      local.tee 14
                      if (result i32)  ;; label = @10
                        local.get 14
                        i32.const 1073741824
                        i32.ge_u
                        br_if 5 (;@5;)
                        local.get 14
                        i32.const 2
                        i32.shl
                        call $allocate_or_abort_207
                      else
                        i32.const 0
                      end
                      local.tee 13
                      i32.add
                      local.tee 12
                      local.get 7
                      i32.store
                      local.get 12
                      local.get 15
                      i32.const 2
                      i32.shl
                      i32.sub
                      local.set 4
                      local.get 8
                      if  ;; label = @10
                        local.get 4
                        local.get 16
                        local.get 8
                        memory.copy
                      end
                      local.get 12
                      i32.const 4
                      i32.add
                      local.set 12
                      local.get 13
                      local.get 14
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 13
                      local.get 16
                      if  ;; label = @10
                        local.get 16
                        call $free
                      end
                      local.get 4
                      local.set 16
                    end
                    local.get 10
                    local.get 7
                    i32.store offset=4
                    local.get 6
                    local.get 7
                    i32.store offset=8
                    block  ;; label = @9
                      local.get 7
                      i32.load offset=8
                      i32.load
                      local.tee 4
                      local.get 7
                      i32.load offset=12
                      i32.load
                      local.tee 6
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 4
                      i32.load offset=40
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.load offset=40
                      local.tee 14
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 2
                      i32.store offset=188
                      local.get 5
                      i32.const 1
                      i32.store offset=176
                      local.get 5
                      local.get 4
                      i32.store offset=180
                      local.get 5
                      local.get 8
                      i32.store offset=184
                      local.get 5
                      i32.const 0
                      i32.store16 offset=240
                      local.get 5
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=224 align=8
                      local.get 5
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=208 align=8
                      local.get 5
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=192 align=8
                      local.get 8
                      f32.load offset=4
                      local.set 20
                      local.get 4
                      f32.load offset=4
                      local.set 21
                      local.get 5
                      local.get 4
                      f32.load
                      f64.promote_f32
                      local.tee 22
                      local.get 8
                      f32.load
                      f64.promote_f32
                      local.tee 23
                      f64.sub
                      f64.store offset=256
                      local.get 5
                      local.get 20
                      f64.promote_f32
                      local.tee 24
                      local.get 21
                      f64.promote_f32
                      local.tee 25
                      f64.sub
                      f64.store offset=248
                      local.get 5
                      local.get 25
                      local.get 23
                      f64.mul
                      local.get 22
                      local.get 24
                      f64.mul
                      f64.sub
                      f64.store offset=264
                      local.get 5
                      i32.const 2
                      i32.store offset=92
                      local.get 5
                      i32.const 1
                      i32.store offset=80
                      local.get 5
                      local.get 6
                      i32.store offset=84
                      local.get 5
                      local.get 14
                      i32.store offset=88
                      local.get 5
                      i32.const 0
                      i32.store16 offset=144
                      local.get 5
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=128 align=8
                      local.get 5
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=112 align=8
                      local.get 5
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=96 align=8
                      local.get 14
                      f32.load offset=4
                      local.set 20
                      local.get 6
                      f32.load offset=4
                      local.set 21
                      local.get 5
                      local.get 6
                      f32.load
                      f64.promote_f32
                      local.tee 22
                      local.get 14
                      f32.load
                      f64.promote_f32
                      local.tee 23
                      f64.sub
                      f64.store offset=160
                      local.get 5
                      local.get 20
                      f64.promote_f32
                      local.tee 24
                      local.get 21
                      f64.promote_f32
                      local.tee 25
                      f64.sub
                      f64.store offset=152
                      local.get 5
                      local.get 25
                      local.get 23
                      f64.mul
                      local.get 22
                      local.get 24
                      f64.mul
                      f64.sub
                      f64.store offset=168
                      local.get 5
                      i32.const 176
                      i32.add
                      local.get 5
                      i32.const 80
                      i32.add
                      local.get 5
                      i32.const 72
                      i32.add
                      local.get 5
                      i32.const 71
                      i32.add
                      call $fn_3771
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.get 0
                      i32.load offset=12
                      local.tee 4
                      i32.load offset=4
                      local.tee 6
                      i32.sub
                      i32.const 3
                      i32.and
                      local.tee 8
                      i32.const 16
                      i32.or
                      local.get 4
                      i32.load offset=8
                      local.get 6
                      i32.sub
                      i32.gt_u
                      if  ;; label = @10
                        local.get 4
                        i32.const 16
                        i32.const 4
                        call $fn_232
                        i32.const 0
                        local.get 4
                        i32.load offset=4
                        local.tee 6
                        i32.sub
                        i32.const 3
                        i32.and
                        local.set 8
                      end
                      local.get 4
                      local.get 6
                      local.get 8
                      i32.add
                      local.tee 4
                      i32.const 16
                      i32.add
                      i32.store offset=4
                      local.get 5
                      i32.load8_u offset=71
                      local.set 6
                      local.get 4
                      local.get 7
                      i32.store
                      local.get 5
                      i64.load offset=72
                      local.set 26
                      local.get 4
                      local.get 6
                      i32.store8 offset=12
                      local.get 4
                      local.get 26
                      i64.store offset=4 align=4
                      local.get 7
                      local.get 4
                      i32.store offset=4
                      local.get 5
                      local.get 4
                      i32.store offset=64
                      local.get 5
                      i32.const 40
                      i32.add
                      local.get 5
                      i32.const -64
                      i32.sub
                      call $fn_3734
                    end
                    local.get 17
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      call $fn_1596
                      br 1 (;@8;)
                    end
                    local.get 3
                    f64.const 0x1p+0 (;=1;)
                    f64.const 0x1p+1 (;=2;)
                    local.get 3
                    i32.load offset=12
                    select
                    local.get 3
                    i32.load
                    f64.convert_i32_s
                    f64.copysign
                    i32.trunc_sat_f64_s
                    i32.store
                  end
                  local.get 5
                  i32.load offset=12
                  local.set 4
                  local.get 9
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 9
                  local.tee 3
                  local.get 4
                  i32.eq
                  br_if 3 (;@4;)
                  br 1 (;@6;)
                end
              end
              call $fn_225
              unreachable
            end
            call $fn_237
            unreachable
          end
          local.get 11
          i32.load offset=24
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              local.get 4
              i32.load
              i32.add
              i32.store
            end
            local.get 5
            i32.const 56
            i32.add
            local.get 3
            local.get 4
            call $fn_3767
            local.get 3
            local.tee 4
            i32.load offset=36
            local.tee 3
            br_if 0 (;@4;)
          end
        end
        local.get 11
        i32.load offset=12
        local.tee 11
        br_if 0 (;@2;)
      end
      local.get 5
      i32.load offset=40
      local.tee 17
      local.get 5
      i32.load offset=44
      local.tee 14
      i32.ne
      if  ;; label = @2
        local.get 14
        local.set 8
        local.get 17
        local.set 9
        loop  ;; label = @3
          local.get 9
          i32.load
          local.set 11
          block  ;; label = @4
            local.get 8
            local.get 9
            i32.sub
            i32.const 2
            i32.shr_s
            local.tee 10
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 10
            i32.const 2
            i32.sub
            i32.const 1
            i32.shr_u
            local.set 15
            i32.const 0
            local.set 4
            local.get 5
            i32.load offset=52
            local.set 13
            local.get 9
            local.set 7
            loop  ;; label = @5
              local.get 4
              i32.const 1
              i32.shl
              local.tee 18
              i32.const 1
              i32.or
              local.set 6
              local.get 7
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              local.tee 4
              i32.const 4
              i32.add
              local.set 3
              local.get 7
              block (result i32)  ;; label = @6
                local.get 10
                local.get 18
                i32.const 2
                i32.add
                local.tee 7
                i32.le_s
                if  ;; label = @7
                  local.get 6
                  local.set 4
                  local.get 3
                  i32.load
                  br 1 (;@6;)
                end
                local.get 7
                local.get 6
                local.get 3
                i32.load
                local.tee 6
                i32.load8_u offset=12
                local.tee 7
                local.get 4
                i32.const 8
                i32.add
                local.tee 18
                i32.load
                local.tee 19
                i32.load8_u offset=12
                local.tee 4
                i32.gt_u
                local.get 4
                local.get 7
                i32.gt_u
                local.get 13
                select
                local.tee 7
                select
                local.set 4
                local.get 18
                local.get 3
                local.get 7
                select
                local.set 3
                local.get 19
                local.get 6
                local.get 7
                select
              end
              i32.store
              local.get 3
              local.set 7
              local.get 4
              local.get 15
              i32.le_s
              br_if 0 (;@5;)
            end
            local.get 8
            i32.const 4
            i32.sub
            local.tee 4
            local.get 3
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 11
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            local.get 4
            i32.load
            i32.store
            local.get 4
            local.get 11
            i32.store
            local.get 3
            local.get 9
            i32.sub
            i32.const 4
            i32.add
            i32.const 2
            i32.shr_s
            local.tee 4
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 9
            local.get 4
            i32.const 2
            i32.sub
            i32.const 1
            i32.shr_u
            local.tee 4
            i32.const 2
            i32.shl
            i32.add
            local.tee 6
            i32.load
            local.tee 10
            i32.load8_u offset=12
            local.tee 7
            local.get 3
            i32.load
            local.tee 18
            i32.load8_u offset=12
            local.tee 15
            i32.gt_u
            local.get 7
            local.get 15
            i32.lt_u
            local.get 13
            select
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 6
                local.set 7
                local.get 3
                local.get 10
                i32.store
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                local.set 3
                local.get 9
                local.get 4
                i32.const 1
                i32.sub
                i32.const 1
                i32.shr_u
                local.tee 4
                i32.const 2
                i32.shl
                i32.add
                local.tee 6
                i32.load
                local.tee 10
                i32.load8_u offset=12
                local.tee 19
                local.get 15
                i32.gt_u
                local.get 15
                local.get 19
                i32.gt_u
                local.get 13
                select
                br_if 1 (;@5;)
              end
            end
            local.get 7
            local.get 18
            i32.store
          end
          local.get 5
          local.get 8
          i32.const 4
          i32.sub
          i32.store offset=44
          local.get 5
          i32.const 40
          i32.add
          local.set 10
          block  ;; label = @4
            local.get 11
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=8
            local.tee 6
            i32.load offset=4
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=12
            local.tee 3
            i32.load offset=8
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.load
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load
            local.set 7
            local.get 0
            local.get 11
            i32.const 4
            i32.add
            local.get 11
            i32.load8_u offset=12
            local.get 1
            local.get 6
            i32.load
            local.tee 6
            local.get 2
            call $fn_6283
            local.tee 3
            i32.const 1
            i32.store8 offset=45
            i32.const 0
            local.get 0
            i32.load offset=12
            local.tee 8
            i32.load offset=4
            local.tee 13
            i32.sub
            i32.const 3
            i32.and
            local.tee 15
            i32.const 12
            i32.or
            local.get 8
            i32.load offset=8
            local.get 13
            i32.sub
            i32.gt_u
            if  ;; label = @5
              local.get 8
              i32.const 12
              i32.const 4
              call $fn_232
              i32.const 0
              local.get 8
              i32.load offset=4
              local.tee 13
              i32.sub
              i32.const 3
              i32.and
              local.set 15
            end
            local.get 8
            local.get 13
            local.get 15
            i32.add
            local.tee 8
            i32.const 12
            i32.add
            i32.store offset=4
            local.get 8
            i64.const 0
            i64.store offset=4 align=4
            local.get 8
            local.get 3
            i32.store
            local.get 11
            i32.load
            i32.const 0
            i32.store
            block  ;; label = @5
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 6
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              i32.load8_u offset=45
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 6
                local.get 3
                i32.const 2
                local.get 2
                i32.const 0
                call $fn_1159
                br 1 (;@5;)
              end
              local.get 6
              i32.load offset=40
              local.tee 11
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              local.get 3
              i32.store offset=40
              local.get 6
              i32.const 0
              i32.store offset=40
            end
            block  ;; label = @5
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 7
              i32.eq
              br_if 0 (;@5;)
              local.get 7
              i32.load8_u offset=45
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 3
                i32.const 2
                local.get 2
                i32.const 0
                call $fn_1159
                br 1 (;@5;)
              end
              local.get 7
              i32.load offset=40
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              local.get 3
              i32.store offset=40
              local.get 7
              i32.const 0
              i32.store offset=40
            end
            local.get 9
            local.get 8
            i32.store offset=8
            local.get 4
            local.get 8
            i32.store offset=12
            local.get 8
            local.get 9
            i32.store offset=8
            local.get 8
            local.get 4
            i32.store offset=4
            local.get 4
            i32.load
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.load
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=4
            local.tee 8
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 9
            i32.load offset=4
            local.tee 8
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 4
            i32.load offset=8
            local.tee 8
            local.get 9
            i32.load offset=12
            i32.eq
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                local.get 8
                i32.load
                local.tee 7
                i32.eq
                br_if 0 (;@6;)
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.load8_u offset=45
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 7
                  local.get 3
                  i32.const 2
                  local.get 2
                  i32.const 0
                  call $fn_1159
                  br 1 (;@6;)
                end
                local.get 7
                i32.load offset=40
                local.tee 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                local.get 3
                i32.store offset=40
                local.get 7
                i32.const 0
                i32.store offset=40
              end
              local.get 9
              i32.const 0
              i32.store
              local.get 4
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            local.get 7
            local.get 6
            local.get 3
            call $fn_6282
            local.get 3
            i32.load offset=40
            if  ;; label = @5
              local.get 0
              local.get 4
              local.get 10
              call $fn_6173
              local.get 0
              local.get 9
              local.get 10
              call $fn_6173
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            local.get 4
            i32.load offset=8
            i32.load
            local.get 3
            local.get 10
            local.get 2
            call $fn_6172
            local.get 0
            local.get 9
            local.get 9
            i32.load offset=12
            i32.load
            local.get 3
            local.get 10
            local.get 2
            call $fn_6172
          end
          local.get 5
          i32.load offset=40
          local.tee 9
          local.get 5
          i32.load offset=44
          local.tee 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 12
      local.get 16
      i32.ne
      if  ;; label = @2
        local.get 16
        local.set 3
        loop  ;; label = @3
          local.get 3
          i32.load
          local.tee 1
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.load offset=8
            i32.load
            local.get 1
            i32.load offset=12
            i32.load
            local.get 4
            i32.load offset=12
            local.get 2
            i32.const 0
            call $fn_1159
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 16
      i32.eqz
      br_if 0 (;@1;)
      local.get 16
      call $free
    end
    local.get 5
    i32.load offset=24
    local.tee 3
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        i32.load
        local.get 3
        call $free
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load offset=16
    local.set 0
    local.get 5
    i32.const 0
    i32.store offset=16
    local.get 0
    if  ;; label = @1
      local.get 5
      i32.load offset=20
      drop
      local.get 0
      call $free
    end
    local.get 5
    i32.load offset=40
    local.tee 0
    if  ;; label = @1
      local.get 5
      local.get 0
      i32.store offset=44
      local.get 5
      i32.load offset=48
      drop
      local.get 0
      call $free
    end
    local.get 5
    i32.const 272
    i32.add
    global.set 0
    local.get 14
    local.get 17
    i32.ne)
  ;; Function 6172
  ;; Public source: GrAATriangulator::makeEvent(GrAATriangulator::SSEdge*, GrTriangulator::Vertex*, GrAATriangulator::SSEdge*, GrTriangulator::Vertex*, GrAATriangulator::EventList*, GrTriangulator::Comparator const&) const | src/gpu/ganesh/geometry/GrAATriangulator.cpp | match: exact
  (func $fn_6172 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 f32 f32 f64 f64 f64 f64 i64)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.load offset=40
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 8
      i32.load offset=4
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.load offset=8
      local.tee 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 8
      i64.load offset=88
      i64.store offset=128
      local.get 6
      local.get 8
      v128.load offset=72 align=8
      v128.store offset=112
      local.get 6
      local.get 6
      v128.load offset=112
      local.get 3
      v128.load64_zero align=4
      f64x2.promote_low_f32x4
      f64x2.mul
      local.tee 11
      f64x2.extract_lane 0
      local.get 11
      f64x2.extract_lane 1
      f64.add
      f64.neg
      f64.store offset=128
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=48 align=8
      local.get 6
      i32.const -64
      i32.sub
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 6
      i32.const 0
      i32.store16 offset=80
      local.get 6
      i32.const 2
      i32.store offset=28
      local.get 6
      i32.const 1
      i32.store offset=16
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
      local.get 6
      local.get 2
      i32.store offset=20
      local.get 6
      local.get 7
      i32.store offset=24
      local.get 7
      f32.load offset=4
      local.set 12
      local.get 2
      f32.load offset=4
      local.set 13
      local.get 6
      local.get 2
      f32.load
      f64.promote_f32
      local.tee 14
      local.get 7
      f32.load
      f64.promote_f32
      local.tee 15
      f64.sub
      f64.store offset=96
      local.get 6
      local.get 12
      f64.promote_f32
      local.tee 16
      local.get 13
      f64.promote_f32
      local.tee 17
      f64.sub
      f64.store offset=88
      local.get 6
      local.get 17
      local.get 15
      f64.mul
      local.get 14
      local.get 16
      f64.mul
      f64.sub
      f64.store offset=104
      local.get 3
      i32.load8_u offset=44
      local.set 7
      local.get 6
      i32.const 112
      i32.add
      local.get 6
      i32.const 88
      i32.add
      local.get 6
      i32.const 8
      i32.add
      local.tee 2
      call $fn_990
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      local.get 9
      call $fn_1416
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      local.get 10
      call $fn_1416
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 3
      i32.const 16
      i32.or
      local.get 0
      i32.load offset=8
      local.get 2
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 16
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.set 3
      end
      local.get 0
      local.get 2
      local.get 3
      i32.add
      local.tee 0
      i32.const 16
      i32.add
      i32.store offset=4
      local.get 0
      local.get 1
      i32.store
      local.get 6
      i64.load offset=8
      local.set 18
      local.get 0
      local.get 7
      i32.store8 offset=12
      local.get 0
      local.get 18
      i64.store offset=4 align=4
      local.get 1
      local.get 0
      i32.store offset=4
      local.get 6
      local.get 0
      i32.store offset=4
      local.get 4
      local.get 6
      i32.const 4
      i32.add
      call $fn_3734
    end
    local.get 6
    i32.const 144
    i32.add
    global.set 0)
  ;; Function 6173
  ;; Public source: GrAATriangulator::makeEvent(GrAATriangulator::SSEdge*, GrAATriangulator::EventList*) const | src/gpu/ganesh/geometry/GrAATriangulator.cpp | match: exact
  (func $fn_6173 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f64 f64 f64 f64 i64)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load
      local.tee 4
      local.get 1
      i32.load offset=12
      i32.load
      local.tee 5
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=40
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=40
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=144 align=8
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=160 align=8
      local.get 3
      i32.const 0
      i32.store16 offset=176
      local.get 3
      i32.const 2
      i32.store offset=124
      local.get 3
      i32.const 1
      i32.store offset=112
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=128 align=8
      local.get 3
      local.get 4
      i32.store offset=116
      local.get 3
      local.get 6
      i32.store offset=120
      local.get 6
      f32.load offset=4
      local.set 8
      local.get 4
      f32.load offset=4
      local.set 9
      local.get 3
      local.get 4
      f32.load
      f64.promote_f32
      local.tee 10
      local.get 6
      f32.load
      f64.promote_f32
      local.tee 11
      f64.sub
      f64.store offset=192
      local.get 3
      local.get 8
      f64.promote_f32
      local.tee 12
      local.get 9
      f64.promote_f32
      local.tee 13
      f64.sub
      f64.store offset=184
      local.get 3
      local.get 13
      local.get 11
      f64.mul
      local.get 10
      local.get 12
      f64.mul
      f64.sub
      f64.store offset=200
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=48 align=8
      local.get 3
      i32.const -64
      i32.sub
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 3
      i32.const 0
      i32.store16 offset=80
      local.get 3
      i32.const 2
      i32.store offset=28
      local.get 3
      i32.const 1
      i32.store offset=16
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
      local.get 3
      local.get 5
      i32.store offset=20
      local.get 3
      local.get 7
      i32.store offset=24
      local.get 7
      f32.load offset=4
      local.set 8
      local.get 5
      f32.load offset=4
      local.set 9
      local.get 3
      local.get 5
      f32.load
      f64.promote_f32
      local.tee 10
      local.get 7
      f32.load
      f64.promote_f32
      local.tee 11
      f64.sub
      f64.store offset=96
      local.get 3
      local.get 8
      f64.promote_f32
      local.tee 12
      local.get 9
      f64.promote_f32
      local.tee 13
      f64.sub
      f64.store offset=88
      local.get 3
      local.get 13
      local.get 11
      f64.mul
      local.get 10
      local.get 12
      f64.mul
      f64.sub
      f64.store offset=104
      local.get 3
      i32.const 112
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 7
      i32.add
      call $fn_3771
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 16
      i32.or
      local.get 0
      i32.load offset=8
      local.get 4
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.const 16
        i32.const 4
        call $fn_232
        i32.const 0
        local.get 0
        i32.load offset=4
        local.tee 4
        i32.sub
        i32.const 3
        i32.and
        local.set 5
      end
      local.get 0
      local.get 4
      local.get 5
      i32.add
      local.tee 0
      i32.const 16
      i32.add
      i32.store offset=4
      local.get 3
      i32.load8_u offset=7
      local.set 4
      local.get 0
      local.get 1
      i32.store
      local.get 3
      i64.load offset=8
      local.set 14
      local.get 0
      local.get 4
      i32.store8 offset=12
      local.get 0
      local.get 14
      i64.store offset=4 align=4
      local.get 1
      local.get 0
      i32.store offset=4
      local.get 3
      local.get 0
      i32.store
      local.get 2
      local.get 3
      call $fn_3734
    end
    local.get 3
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 6174
  ;; Initial table slot: 8453, 8577
  (func $fn_6174 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 669
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 6175
  ;; Public source: skgpu::ganesh::AtlasTextOp::onCreateProgramInfo(GrCaps const*, SkArenaAlloc*, GrSurfaceProxyView const&, bool, GrAppliedClip&&, GrDstProxyView const&, GrXferBarrierFlags, GrLoadOp) | src/gpu/ganesh/ops/AtlasTextOp.cpp | match: exact
  ;; Initial table slot: 8470, 8590
  (func $fn_6175 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32))
  ;; Function 6176
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::~SmallPathOp() | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: likely
  ;; Initial table slot: 8460
  (func $fn_6176 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 296
    i32.add
    call $fn_487
    local.get 0
    i32.load offset=284
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=280
      local.tee 1
      local.get 2
      i32.const 240
      i32.mul
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load offset=192
        if  ;; label = @3
          local.get 1
          i32.load offset=152
          local.tee 2
          local.get 1
          i32.const 156
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 2
            call $free_if_nonzero_208
          end
          local.get 1
          i32.const 0
          i32.store offset=192
          local.get 1
          i32.const 0
          i32.store offset=152
        end
        local.get 1
        i32.load8_u offset=148
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 140
          i32.add
          call $fn_217
          drop
        end
        local.get 1
        i32.load offset=124
        if  ;; label = @3
          local.get 1
          i32.load offset=100
          local.tee 2
          local.get 1
          i32.const 104
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 2
            call $free_if_nonzero_208
          end
          local.get 1
          i32.const 0
          i32.store offset=124
          local.get 1
          i32.const 0
          i32.store offset=100
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=88
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.load8_u offset=68
        i32.const 4
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load8_u offset=20
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=71
          local.get 1
          i32.const 16
          i32.add
          call $fn_217
          drop
        end
        local.get 1
        i32.const 65536
        i32.store offset=68
        local.get 1
        i32.const 240
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=288
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=280
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1837944
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 6177
  ;; Public source: skia_private::TArray<skgpu::ganesh::(anonymous namespace)::SmallPathOp::Entry, false>::installDataAndUpdateCapacity(SkSpan<std::byte, 4294967295ul>) | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: close
  (func $fn_6177 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      i32.load
      local.set 6
      loop  ;; label = @2
        local.get 6
        local.get 4
        i32.const 240
        i32.mul
        local.tee 5
        i32.add
        local.tee 2
        local.get 0
        i32.load
        local.get 5
        i32.add
        local.tee 3
        v128.load align=8
        v128.store align=8
        local.get 2
        i32.const 16
        i32.add
        local.get 3
        i32.const 16
        i32.add
        call $fn_915
        drop
        local.get 2
        local.get 3
        i64.load offset=232
        i64.store offset=232
        local.get 2
        local.get 3
        v128.load offset=216 align=8
        v128.store offset=216 align=8
        local.get 2
        local.get 3
        v128.load offset=200 align=8
        v128.store offset=200 align=8
        local.get 0
        i32.load
        local.get 5
        i32.add
        local.tee 2
        i32.load offset=192
        if  ;; label = @3
          local.get 2
          i32.load offset=152
          local.tee 3
          local.get 2
          i32.const 156
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 3
            call $free_if_nonzero_208
          end
          local.get 2
          i32.const 0
          i32.store offset=192
          local.get 2
          i32.const 0
          i32.store offset=152
        end
        local.get 2
        i32.load8_u offset=148
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.const 140
          i32.add
          call $fn_217
          drop
        end
        local.get 2
        i32.load offset=124
        if  ;; label = @3
          local.get 2
          i32.load offset=100
          local.tee 3
          local.get 2
          i32.const 104
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 3
            call $free_if_nonzero_208
          end
          local.get 2
          i32.const 0
          i32.store offset=124
          local.get 2
          i32.const 0
          i32.store offset=100
        end
        block  ;; label = @3
          local.get 2
          i32.load offset=88
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.load8_u offset=68
        i32.const 4
        i32.eq
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load8_u offset=20
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.and
          i32.store8 offset=71
          local.get 2
          i32.const 16
          i32.add
          call $fn_217
          drop
        end
        local.get 2
        i32.const 65536
        i32.store offset=68
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 0
        i32.load offset=4
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load
      call $free_if_nonzero_208
    end
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 0
    local.get 1
    i32.load
    i32.store
    local.get 0
    local.get 2
    i32.const 240
    i32.div_u
    i32.const 1
    i32.shl
    i32.const 1
    i32.or
    i32.store offset=8)
  ;; Function 6178
  ;; Public source: skgpu::ganesh::(anonymous namespace)::SmallPathOp::SmallPathOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, GrStyledShape const&, SkMatrix const&, bool, GrUserStencilSettings const*) | src/gpu/ganesh/ops/SmallPathRenderer.cpp | match: likely
  (func $fn_6178 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      i32.const 1869952
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869952
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869948
      call $fn_445
      i32.store
      i32.const 1869952
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869948
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    i64.const 8589934592
    i64.store offset=284 align=4
    local.get 0
    i32.const 1847640
    i32.store
    local.get 0
    local.get 0
    i32.const 40
    i32.add
    i32.store offset=280
    local.get 0
    i32.const 296
    i32.add
    local.get 1
    i32.const 1
    local.get 6
    call $fn_1418
    drop
    local.get 7
    i32.const 8
    i32.add
    local.tee 1
    local.get 3
    call $fn_718
    local.get 4
    local.get 0
    i32.const 20
    i32.add
    local.get 1
    call $fn_259
    drop
    local.get 0
    i32.const 1
    i32.store16 offset=14
    local.get 0
    i32.const 280
    i32.add
    local.set 8
    local.get 0
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 0
      f32.load offset=28
      local.get 0
      f32.load offset=20
      f32.sub
      f32.const 0x1.44p+7 (;=162;)
      f32.gt
      br_if 0 (;@1;)
      drop
      local.get 0
      local.get 0
      f32.load offset=32
      local.get 0
      f32.load offset=24
      f32.sub
      f32.const 0x1.44p+7 (;=162;)
      f32.gt
      local.tee 1
      i32.store8 offset=36
      i32.const 1
      local.get 1
      br_if 0 (;@1;)
      drop
      local.get 4
      i32.load offset=36
      local.tee 6
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 4
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 4
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 4
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 6
        i32.store offset=36
      end
      local.get 6
      i32.const 8
      i32.and
      i32.const 3
      i32.shr_u
    end
    i32.store8 offset=36
    local.get 7
    local.get 2
    v128.load align=4
    v128.store offset=8 align=8
    local.get 7
    i32.const 24
    i32.add
    local.get 3
    call $fn_915
    local.set 2
    local.get 7
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=240
    local.get 7
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=224 align=8
    local.get 7
    local.get 4
    v128.load align=4
    v128.store offset=208 align=8
    block  ;; label = @1
      local.get 0
      i32.load offset=284
      local.tee 3
      local.get 0
      i32.load offset=288
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 8
        i32.load
        local.get 3
        i32.const 240
        i32.mul
        i32.add
        local.tee 1
        local.get 7
        v128.load offset=8 align=8
        v128.store align=8
        local.get 1
        i32.const 16
        i32.add
        local.get 2
        call $fn_915
        drop
        local.get 1
        local.get 7
        i64.load offset=240
        i64.store offset=232
        local.get 1
        local.get 7
        v128.load offset=224 align=8
        v128.store offset=216 align=8
        local.get 1
        local.get 7
        v128.load offset=208 align=8
        v128.store offset=200 align=8
        br 1 (;@1;)
      end
      local.get 3
      i32.const 17895697
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=284
        local.set 3
      end
      local.get 7
      i64.const 17895697
      i64.store offset=264
      local.get 7
      i32.const 240
      i32.store offset=256
      local.get 7
      i32.const 248
      i32.add
      local.get 7
      i32.const 256
      i32.add
      local.get 3
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 7
      i32.load offset=248
      local.get 0
      i32.load offset=284
      i32.const 240
      i32.mul
      i32.add
      local.tee 1
      local.get 7
      v128.load offset=8 align=8
      v128.store align=8
      local.get 1
      i32.const 16
      i32.add
      local.get 2
      call $fn_915
      drop
      local.get 1
      local.get 7
      i64.load offset=240
      i64.store offset=232
      local.get 1
      local.get 7
      v128.load offset=224 align=8
      v128.store offset=216 align=8
      local.get 1
      local.get 7
      v128.load offset=208 align=8
      v128.store offset=200 align=8
      local.get 7
      local.get 7
      i64.load offset=248
      local.tee 9
      i64.store offset=256
      local.get 7
      local.get 9
      i64.store
      local.get 8
      local.get 7
      call $fn_6177
    end
    local.get 0
    local.get 0
    i32.load offset=284
    i32.const 1
    i32.add
    i32.store offset=284
    local.get 7
    i32.load offset=200
    if  ;; label = @1
      local.get 7
      i32.load offset=160
      local.tee 1
      local.get 7
      i32.const 164
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 7
      i32.const 0
      i32.store offset=200
      local.get 7
      i32.const 0
      i32.store offset=160
    end
    local.get 7
    i32.load8_u offset=156
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 7
      i32.const 148
      i32.add
      call $fn_217
      drop
    end
    local.get 7
    i32.load offset=132
    if  ;; label = @1
      local.get 7
      i32.load offset=108
      local.tee 1
      local.get 7
      i32.const 112
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 7
      i32.const 0
      i32.store offset=132
      local.get 7
      i32.const 0
      i32.store offset=108
    end
    block  ;; label = @1
      local.get 7
      i32.load offset=96
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 7
    i32.load8_u offset=76
    i32.const 4
    i32.eq
    if  ;; label = @1
      local.get 7
      local.get 7
      i32.load8_u offset=28
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.and
      i32.store8 offset=79
      local.get 2
      call $fn_217
      drop
    end
    local.get 0
    local.get 5
    i32.store8 offset=308
    local.get 7
    i32.const 272
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6179
  ;; Public source: skia_private::TArray<PathSegment, true>::push_back_raw(int) | src/gpu/ganesh/GrDistanceFieldGenFromVector.cpp | match: exact
  (func $fn_6179 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.sub
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 3
        br 1 (;@1;)
      end
      i32.const 26843545
      local.get 1
      i32.sub
      i32.const 0
      i32.le_s
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 1
      end
      local.get 2
      i64.const 26843545
      i64.store offset=24
      local.get 2
      i32.const 160
      i32.store offset=16
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.const 16
      i32.add
      local.get 1
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i32.load offset=8
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 160
        i32.mul
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load
        local.get 1
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 3
      i32.store
      local.get 0
      local.get 4
      i32.const 160
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 3
    local.get 1
    i32.const 160
    i32.mul
    i32.add)
  ;; Function 6180
  ;; Public source: PathSegment::init() | src/gpu/ganesh/GrDistanceFieldGenFromVector.cpp | match: exact
  (func $fn_6180 (type 0) (param i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 v128 v128 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.get 0
    i32.load
    local.tee 39
    i32.const 3
    i32.shl
    i32.add
    local.tee 38
    i32.const 12
    i32.add
    f32.load
    local.get 0
    local.get 38
    f32.load offset=8
    local.tee 30
    local.get 0
    v128.load64_zero offset=4 align=4
    local.tee 28
    f32x4.extract_lane 0
    local.tee 31
    local.get 30
    local.get 31
    f32.gt
    select
    local.tee 34
    f32.store offset=152
    local.get 0
    local.get 30
    local.get 31
    local.get 30
    local.get 31
    f32.lt
    select
    local.tee 35
    f32.store offset=144
    local.get 0
    local.get 38
    f32.load offset=12
    local.tee 32
    local.get 28
    f32x4.extract_lane 1
    local.tee 33
    local.get 32
    local.get 33
    f32.lt
    select
    local.tee 36
    f32.store offset=148
    local.get 0
    local.get 32
    local.get 33
    local.get 32
    local.get 33
    f32.gt
    select
    local.tee 32
    f32.store offset=156
    f64.promote_f32
    local.set 6
    local.get 30
    f64.promote_f32
    local.set 7
    local.get 33
    f64.promote_f32
    local.set 3
    local.get 31
    f64.promote_f32
    local.set 4
    block  ;; label = @1
      local.get 39
      i32.eqz
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x3ff00000 0x00000000 0x3ff00000
        local.tee 28
        v128.store offset=112 align=8
        local.get 4
        local.get 7
        f64.sub
        local.tee 2
        local.get 2
        f64.mul
        local.get 3
        local.get 6
        f64.sub
        local.tee 2
        local.get 2
        f64.mul
        f64.add
        f64.sqrt
        local.tee 1
        f64.const 0x1.bff2ee48e053p-333 (;=1e-100;)
        f64.lt
        if  ;; label = @3
          local.get 0
          v128.const i32x4 0x00000000 0x3ff00000 0x00000000 0x00000000
          v128.store offset=96 align=8
          local.get 0
          i64.const 4607182418800017408
          i64.store offset=64
          local.get 0
          i64.const 0
          i64.store offset=72
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=80 align=8
          f64.const 0x1p+0 (;=1;)
          local.set 2
          f64.const 0x0p+0 (;=0;)
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        local.get 7
        local.get 4
        f64.sub
        local.get 1
        f64.div
        local.tee 2
        f64.store offset=96
        local.get 0
        local.get 6
        local.get 3
        f64.sub
        local.get 1
        f64.div
        local.tee 1
        f64.store offset=72
        local.get 0
        local.get 2
        f64.store offset=64
        local.get 0
        local.get 1
        f64.neg
        local.tee 5
        f64.store offset=88
        local.get 0
        local.get 1
        local.get 4
        f64.mul
        local.get 2
        local.get 3
        f64.mul
        f64.sub
        local.tee 9
        f64.store offset=104
        local.get 0
        local.get 2
        local.get 4
        f64.neg
        f64.mul
        local.get 1
        local.get 3
        f64.mul
        f64.sub
        local.tee 8
        f64.store offset=80
        br 1 (;@1;)
      end
      local.get 0
      local.get 35
      local.get 28
      v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
      f32x4.mul
      local.get 0
      v128.load64_zero offset=12 align=4
      local.tee 28
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.mul
      f32x4.add
      local.get 0
      v128.load64_zero offset=20 align=4
      v128.const i32x4 0x3e800000 0x3e800000 0x3e800000 0x3e800000
      f32x4.mul
      f32x4.add
      local.tee 29
      f32x4.extract_lane 0
      local.tee 30
      local.get 30
      local.get 35
      f32.gt
      select
      f32.store offset=144
      local.get 0
      local.get 36
      local.get 29
      f32x4.extract_lane 1
      local.tee 31
      local.get 31
      local.get 36
      f32.gt
      select
      f32.store offset=148
      local.get 0
      local.get 34
      local.get 30
      local.get 29
      local.get 34
      f32x4.splat
      local.get 32
      f32x4.replace_lane 1
      f32x4.lt
      local.tee 29
      i32x4.extract_lane 0
      i32.const 1
      i32.and
      select
      f32.store offset=152
      local.get 0
      local.get 32
      local.get 31
      local.get 29
      i64x2.extend_low_i32x4_s
      i32x4.extract_lane 2
      i32.const 1
      i32.and
      select
      f32.store offset=156
      local.get 0
      local.get 3
      local.get 28
      f32x4.extract_lane 1
      f64.promote_f32
      local.tee 2
      local.get 2
      f64.add
      f64.sub
      local.get 6
      f64.add
      local.tee 5
      local.get 5
      f64.mul
      local.tee 1
      local.get 1
      local.get 4
      local.get 28
      f32x4.extract_lane 0
      f64.promote_f32
      local.tee 1
      local.get 1
      f64.add
      local.tee 8
      f64.sub
      local.get 7
      f64.add
      local.tee 10
      local.get 10
      f64.mul
      local.tee 11
      f64.add
      local.tee 9
      f64.div
      f64.sqrt
      local.tee 12
      local.get 9
      f64.neg
      local.get 11
      local.get 9
      f64.div
      f64.sqrt
      f64.const 0x1p+0 (;=1;)
      local.get 10
      local.get 5
      f64.mul
      local.get 9
      f64.mul
      f64.copysign
      f64.mul
      local.tee 13
      local.get 3
      local.get 6
      f64.mul
      local.tee 10
      local.get 7
      f64.mul
      local.get 7
      local.get 7
      f64.add
      local.tee 5
      local.get 3
      local.get 2
      f64.mul
      local.tee 15
      f64.mul
      local.get 8
      local.get 6
      local.get 2
      f64.mul
      local.tee 16
      f64.mul
      local.get 8
      local.get 15
      f64.mul
      local.get 4
      local.get 4
      f64.add
      local.tee 8
      local.get 16
      f64.mul
      local.get 10
      local.get 4
      f64.mul
      local.get 8
      local.get 2
      local.get 2
      f64.mul
      local.tee 17
      f64.mul
      f64.sub
      f64.add
      local.get 6
      local.get 6
      f64.mul
      local.tee 21
      local.get 4
      f64.mul
      f64.sub
      f64.add
      local.get 10
      local.get 1
      f64.const 0x1p+2 (;=4;)
      f64.mul
      f64.mul
      f64.sub
      f64.add
      local.get 3
      local.get 3
      f64.mul
      local.tee 22
      local.get 7
      f64.mul
      f64.sub
      f64.add
      f64.add
      local.get 5
      local.get 17
      f64.mul
      f64.sub
      local.tee 8
      f64.mul
      local.get 12
      local.get 7
      local.get 7
      f64.mul
      local.tee 23
      local.get 3
      f64.mul
      local.get 1
      local.get 1
      f64.mul
      local.tee 18
      local.get 18
      f64.add
      local.tee 5
      local.get 6
      f64.mul
      local.get 5
      local.get 3
      f64.mul
      local.get 4
      local.get 7
      f64.mul
      local.tee 11
      f64.const 0x1p+2 (;=4;)
      f64.mul
      local.tee 24
      local.get 2
      f64.mul
      local.get 4
      local.get 4
      f64.mul
      local.tee 25
      local.get 6
      f64.mul
      local.get 4
      local.get 1
      f64.mul
      local.tee 19
      local.get 19
      f64.add
      local.tee 5
      local.get 2
      f64.mul
      f64.sub
      local.get 5
      local.get 6
      f64.mul
      f64.sub
      local.get 11
      local.get 3
      f64.mul
      f64.sub
      f64.add
      local.get 11
      local.get 6
      f64.mul
      f64.sub
      f64.add
      f64.add
      local.get 7
      local.get 1
      f64.mul
      local.tee 20
      local.get 20
      f64.add
      local.tee 1
      local.get 3
      f64.mul
      f64.sub
      local.get 1
      local.get 2
      f64.mul
      f64.sub
      f64.add
      local.tee 1
      f64.mul
      f64.sub
      local.tee 2
      local.get 2
      f64.add
      local.tee 26
      f64.div
      local.tee 14
      f64.mul
      local.tee 2
      f64.store offset=96
      local.get 0
      local.get 13
      local.get 14
      f64.mul
      local.tee 5
      f64.store offset=88
      local.get 0
      local.get 12
      local.get 8
      f64.mul
      local.get 13
      local.get 1
      f64.mul
      f64.add
      local.tee 12
      local.get 9
      f64.div
      local.get 14
      f64.mul
      local.tee 8
      f64.store offset=80
      local.get 0
      local.get 2
      f64.store offset=64
      local.get 0
      f64.const 0x1p+0 (;=1;)
      local.get 14
      f64.div
      local.tee 1
      local.get 1
      f64.mul
      local.tee 13
      f64.store offset=120
      local.get 0
      local.get 1
      f64.abs
      local.tee 27
      f64.store offset=112
      local.get 0
      local.get 5
      f64.neg
      local.tee 1
      f64.store offset=72
      local.get 0
      local.get 14
      f64.const 0x1p+0 (;=1;)
      local.get 26
      f64.div
      local.get 22
      local.get 23
      f64.mul
      local.get 10
      local.get 18
      f64.const 0x1p+2 (;=4;)
      f64.mul
      f64.mul
      local.get 24
      local.get 17
      f64.mul
      local.get 25
      local.get 21
      f64.mul
      local.get 19
      f64.const 0x1p+2 (;=4;)
      f64.mul
      local.get 16
      f64.mul
      f64.sub
      local.get 11
      local.get 11
      f64.add
      local.get 10
      f64.mul
      f64.sub
      f64.add
      f64.add
      local.get 20
      f64.const 0x1p+2 (;=4;)
      f64.mul
      local.get 15
      f64.mul
      f64.sub
      f64.add
      local.get 12
      local.get 12
      f64.mul
      local.get 9
      f64.div
      f64.sub
      f64.mul
      f64.mul
      local.tee 9
      f64.store offset=104
      local.get 27
      f64x2.splat
      local.get 13
      f64x2.replace_lane 1
      local.set 28
    end
    local.get 0
    v128.const i32x4 0x00000000 0x3ed00000 0x00000000 0x3e900000
    local.get 28
    f64x2.div
    v128.store offset=128 align=8
    local.get 0
    local.get 9
    local.get 5
    local.get 7
    f64.mul
    local.get 2
    local.get 6
    f64.mul
    f64.add
    f64.add
    f64.store offset=56
    local.get 0
    local.get 8
    local.get 2
    local.get 7
    f64.mul
    local.get 1
    local.get 6
    f64.mul
    f64.add
    f64.add
    f64.store offset=48
    local.get 0
    local.get 9
    local.get 5
    local.get 4
    f64.mul
    local.get 2
    local.get 3
    f64.mul
    f64.add
    f64.add
    f64.store offset=40
    local.get 0
    local.get 8
    local.get 2
    local.get 4
    f64.mul
    local.get 1
    local.get 3
    f64.mul
    f64.add
    f64.add
    f64.store offset=32)
  ;; Function 6181
  ;; Public source: GrBitmapTextGeoProc::addNewViews(GrSurfaceProxyView const*, int, GrSamplerState) | src/gpu/ganesh/effects/GrBitmapTextGeoProc.cpp | match: exact
  (func $fn_6181 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load8_u offset=242
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load
      i64.load offset=120
      i64.store offset=108 align=4
    end
    i32.const 4
    local.get 2
    local.get 2
    i32.const 4
    i32.ge_s
    select
    local.set 6
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 120
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 5
        i32.const 7
        i32.shl
        i32.add
        local.tee 7
        i32.load8_u offset=122
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 5
          i32.const 12
          i32.mul
          i32.add
          local.tee 8
          i32.load
          local.set 9
          local.get 4
          local.get 8
          i32.load16_u offset=8
          i32.store16 offset=30
          local.get 4
          local.get 3
          v128.load align=4
          v128.store offset=8 align=8
          local.get 7
          local.get 4
          i32.const 8
          i32.add
          local.get 9
          i32.const 16
          i32.add
          local.get 4
          i32.const 30
          i32.add
          call $fn_1167
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 6
    i32.store offset=40
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6182
  ;; Public source: GrBitmapTextGeoProc::GrBitmapTextGeoProc(GrShaderCaps const&, SkRGBA4f<(SkAlphaType)2> const&, bool, sk_sp<GrColorSpaceXform>, GrSurfaceProxyView const*, int, GrSamplerState, skgpu::MaskFormat, SkMatrix const&, bool) | src/gpu/ganesh/effects/GrBitmapTextGeoProc.cpp | match: close
  (func $fn_6182 (type 57) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 v128 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.const 24
    i32.store offset=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 1835588
    i32.store
    local.get 0
    i32.const 1847544
    i32.store
    local.get 0
    local.get 2
    v128.load align=4
    v128.store offset=44 align=4
    local.get 4
    i32.load
    local.set 2
    local.get 4
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store offset=60
    local.get 0
    local.get 9
    i64.load align=4
    i64.store offset=64 align=4
    local.get 9
    v128.load offset=24 align=4
    local.set 12
    local.get 9
    v128.load offset=8 align=4
    local.set 13
    local.get 0
    i32.const 1
    i32.store offset=132
    local.get 0
    i64.const 0
    i64.store offset=124 align=4
    local.get 0
    i32.const 0
    i32.store16 offset=120
    local.get 0
    local.get 10
    i32.store8 offset=104
    local.get 0
    local.get 13
    v128.store offset=72 align=4
    local.get 0
    local.get 12
    v128.store offset=88 align=4
    local.get 0
    i32.const 136
    i32.add
    local.tee 2
    i32.const 0
    i32.store8 offset=96
    local.get 2
    i64.const 5
    i64.store offset=88
    local.get 2
    i32.const 0
    i32.store8 offset=80
    local.get 0
    i32.const 1
    i32.store offset=260
    local.get 0
    i64.const 0
    i64.store offset=252 align=4
    local.get 0
    i32.const 0
    i32.store16 offset=248
    local.get 0
    i32.const 0
    i32.store8 offset=242
    local.get 0
    i32.const 12816
    i32.store16 offset=240
    local.get 0
    i32.const 264
    i32.add
    local.tee 2
    i32.const 0
    i32.store8 offset=96
    local.get 2
    i64.const 5
    i64.store offset=88
    local.get 2
    i32.const 0
    i32.store8 offset=80
    local.get 0
    i32.const 1
    i32.store offset=388
    local.get 0
    i64.const 0
    i64.store offset=380 align=4
    local.get 0
    i32.const 0
    i32.store16 offset=376
    local.get 0
    i32.const 0
    i32.store8 offset=370
    local.get 0
    i32.const 12816
    i32.store16 offset=368
    local.get 0
    i32.const 392
    i32.add
    local.tee 2
    i32.const 0
    i32.store8 offset=96
    local.get 2
    i64.const 5
    i64.store offset=88
    local.get 2
    i32.const 0
    i32.store8 offset=80
    local.get 0
    i32.const 1
    i32.store offset=516
    local.get 0
    i64.const 0
    i64.store offset=508 align=4
    local.get 0
    i32.const 0
    i32.store16 offset=504
    local.get 0
    i32.const 0
    i32.store8 offset=498
    local.get 0
    i32.const 12816
    i32.store16 offset=496
    local.get 0
    i32.const 520
    i32.add
    local.tee 2
    i32.const 0
    i32.store8 offset=96
    local.get 2
    i64.const 5
    i64.store offset=88
    local.get 2
    i32.const 0
    i32.store8 offset=80
    local.get 0
    i64.const 0
    i64.store offset=648
    local.get 0
    i32.const 0
    i32.store8 offset=626
    local.get 0
    i32.const 12816
    i32.store16 offset=624
    local.get 0
    i32.const 0
    i32.store8 offset=656
    local.get 0
    i64.const 0
    i64.store offset=664
    local.get 0
    i32.const 1
    i32.store offset=660
    local.get 0
    i32.const 0
    i32.store8 offset=672
    local.get 0
    local.get 8
    i32.store offset=680
    local.get 0
    i32.const 1
    i32.store offset=676
    local.get 0
    i32.const 1
    i32.store offset=644
    local.get 0
    i32.const 15
    i32.const 14
    local.get 10
    select
    i32.store8 offset=640
    local.get 0
    i32.const 2
    i32.const 1
    local.get 10
    select
    i32.store offset=636
    local.get 0
    i32.const 47239
    i32.store offset=632
    local.get 8
    i32.const 1
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=660
      local.get 0
      i32.const 23
      i32.store8 offset=656
      local.get 0
      i32.const 3
      i32.const 17
      local.get 3
      select
      i32.store offset=652
      local.get 0
      i32.const 39275
      i32.store offset=648
    end
    local.get 1
    i32.load8_u offset=13
    local.set 1
    local.get 0
    i32.const 1
    i32.store offset=676
    local.get 0
    i32.const 20
    i32.store offset=668
    local.get 0
    i32.const 36994
    i32.store offset=664
    local.get 0
    i32.const 10
    i32.const 14
    local.get 1
    select
    i32.store8 offset=672
    local.get 0
    i32.const 8
    i32.add
    local.get 0
    i32.const 632
    i32.add
    i32.const 3
    call $fn_501
    block  ;; label = @1
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.load
      i64.load offset=120
      i64.store offset=108 align=4
      i32.const 0
      local.set 9
      local.get 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 120
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 5
        local.get 9
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        i32.load
        local.set 3
        local.get 11
        local.get 2
        i32.load16_u offset=8
        i32.store16 offset=30
        local.get 11
        local.get 7
        v128.load align=4
        v128.store offset=8 align=8
        local.get 1
        local.get 9
        i32.const 7
        i32.shl
        i32.add
        local.get 11
        i32.const 8
        i32.add
        local.get 3
        i32.const 16
        i32.add
        local.get 11
        i32.const 30
        i32.add
        call $fn_1167
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 6
    i32.store offset=40
    local.get 11
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 6183
  ;; Public source: append_multitexture_lookup(GrGeometryProcessor::ProgramImpl::EmitArgs&, int, GrGLSLVarying const&, char const*, char const*) | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: close
  (func $fn_6183 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.sub
          local.set 6
          local.get 1
          i32.const 1
          i32.ne
          if  ;; label = @4
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              local.set 5
              local.get 2
              i32.load offset=12
              local.set 7
              local.get 3
              i32.const 39174
              i32.store offset=40
              local.get 3
              local.get 7
              i32.store offset=32
              local.get 3
              local.get 1
              i32.store offset=36
              local.get 4
              local.get 5
              i32.add
              i32.const 115158
              local.get 3
              i32.const 32
              i32.add
              call $fn_213
              local.get 0
              i32.load offset=4
              local.tee 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.get 0
              i32.load offset=32
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const 27320
              call $fn_940
              local.get 0
              i32.load offset=4
              local.tee 4
              local.get 4
              i32.load
              i32.const 12
              i32.sub
              i32.load
              i32.add
              local.tee 4
              i32.load offset=300
              local.tee 5
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 5
              local.get 4
              i32.load offset=88
              i32.ge_s
              br_if 4 (;@1;)
              local.get 4
              i32.load offset=84
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.const 114692
              call $fn_224
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          local.set 2
          local.get 3
          i32.const 39174
          i32.store offset=16
          local.get 1
          local.get 2
          i32.add
          i32.const 115183
          local.get 3
          i32.const 16
          i32.add
          call $fn_213
          local.get 0
          i32.load offset=4
          local.tee 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.get 0
          i32.load offset=32
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const 27320
          call $fn_940
          local.get 0
          i32.load offset=4
          local.tee 0
          local.get 0
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 0
          i32.load offset=300
          local.tee 1
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 0
          i32.load offset=88
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=84
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 23760
          call $fn_224
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=4
        local.tee 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        local.set 1
        local.get 3
        i32.const 39174
        i32.store
        local.get 0
        local.get 1
        i32.add
        i32.const 100012
        local.get 3
        call $fn_213
      end
      local.get 3
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6184
  ;; Initial table slot: 8422, 8434
  (func $fn_6184 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.const 7
    i32.shl
    i32.add
    i32.const 48
    i32.add)
  ;; Function 6185
  ;; Public source: GrDistanceFieldA8TextGeoProc::addNewViews(GrSurfaceProxyView const*, int, GrSamplerState) | src/gpu/ganesh/effects/GrDistanceFieldGeoProc.cpp | match: exact
  (func $fn_6185 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load8_u offset=170
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load
      i64.load offset=120
      i64.store offset=560
    end
    i32.const 4
    local.get 2
    local.get 2
    i32.const 4
    i32.ge_s
    select
    local.set 6
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 48
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 5
        i32.const 7
        i32.shl
        i32.add
        local.tee 7
        i32.load8_u offset=122
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 5
          i32.const 12
          i32.mul
          i32.add
          local.tee 8
          i32.load
          local.set 9
          local.get 4
          local.get 8
          i32.load16_u offset=8
          i32.store16 offset=30
          local.get 4
          local.get 3
          v128.load align=4
          v128.store offset=8 align=8
          local.get 7
          local.get 4
          i32.const 8
          i32.add
          local.get 9
          i32.const 16
          i32.add
          local.get 4
          i32.const 30
          i32.add
          call $fn_1167
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 6
    i32.store offset=40
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6186
  (func $fn_6186 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    i32.const 1
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 8
        local.get 7
        i32.const 0
        i32.store offset=12
        block  ;; label = @3
          local.get 1
          local.get 3
          local.get 2
          local.get 7
          i32.const 12
          i32.add
          local.get 7
          i32.const 8
          i32.add
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 10)
          local.tee 9
          i32.eqz
          if  ;; label = @4
            i32.const 116476
            i32.const 0
            call $fn_231
            br 1 (;@3;)
          end
          local.get 2
          local.get 3
          i32.mul
          local.tee 3
          if  ;; label = @4
            local.get 9
            local.get 4
            local.get 3
            memory.copy
          end
          local.get 7
          i32.const 0
          i32.store offset=4
          block  ;; label = @4
            local.get 1
            local.get 5
            local.get 7
            i32.const 4
            i32.add
            local.get 7
            local.get 1
            i32.load
            i32.load offset=16
            call_indirect (type 8)
            local.tee 4
            i32.eqz
            if  ;; label = @5
              i32.const 116524
              i32.const 0
              call $fn_231
              br 1 (;@4;)
            end
            local.get 5
            i32.const 1
            i32.shl
            local.tee 3
            if  ;; label = @5
              local.get 4
              local.get 6
              local.get 3
              memory.copy
            end
            local.get 1
            local.get 1
            i32.load
            i32.load offset=116
            call_indirect (type 1)
            local.tee 3
            i32.const 45
            i32.const 4
            call $fn_261
            local.set 1
            local.get 3
            i32.load offset=4
            local.set 6
            local.get 3
            local.get 1
            i32.const 40
            i32.add
            i32.store offset=4
            local.get 3
            i32.const 7383
            local.get 1
            local.get 6
            i32.sub
            call $fn_262
            local.get 1
            i64.const 0
            i64.store offset=32 align=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 7
            i32.load offset=12
            local.set 6
            local.get 7
            i32.const 0
            i32.store offset=12
            local.get 7
            i32.load offset=4
            local.set 8
            local.get 7
            i32.const 0
            i32.store offset=4
            local.get 1
            i32.load
            local.set 3
            local.get 7
            i32.load
            local.set 9
            local.get 7
            i32.load offset=8
            local.set 10
            local.get 1
            local.get 8
            i32.store
            local.get 2
            i32.const 1
            i32.sub
            local.set 8
            i32.const 0
            local.set 2
            local.get 3
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              i32.load offset=12
              call_indirect (type 0)
              local.get 1
              i32.load offset=28
              local.set 2
            end
            local.get 1
            local.get 6
            i32.store offset=28
            local.get 1
            i32.const 0
            i32.store8 offset=24
            local.get 1
            local.get 8
            i32.store16 offset=22
            local.get 1
            i32.const 0
            i32.store16 offset=20
            local.get 1
            local.get 9
            i32.store offset=16
            local.get 1
            i32.const 0
            i32.store offset=8
            local.get 1
            local.get 5
            i32.store offset=4
            local.get 2
            if  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 0)
            end
            local.get 1
            local.get 10
            i32.store offset=36
            local.get 0
            i32.const 144
            i32.add
            call $fn_238
            local.get 0
            i32.load offset=156
            local.tee 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=148
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            local.get 1
            i32.store
          end
          local.get 7
          i32.load offset=4
          local.tee 0
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load
            i32.load offset=12
            call_indirect (type 0)
          end
          local.get 4
          i32.const 0
          i32.ne
          local.set 8
        end
        local.get 7
        i32.load offset=12
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 7
      i32.const 16
      i32.add
      global.set 0
      local.get 8
      return
    end
    unreachable)
  ;; Function 6187
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAFlatteningConvexPathOp::AAFlatteningConvexPathOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkPath const&, float, SkStrokeRec::Style, SkPaint::Join, float, GrUserStencilSettings const*) | src/gpu/ganesh/ops/AALinearizingConvexPathRenderer.cpp | match: close
  (func $fn_6187 (type 247) (param i32 i32 i32 i32 i32 f32 i32 i32 f32 i32) (result i32)
    (local i32 i32 v128 i64 i64 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      i32.const 1869944
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869944
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869940
      call $fn_445
      i32.store
      i32.const 1869944
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869940
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    local.tee 11
    i64.const 8589934592
    i64.store offset=120 align=4
    local.get 11
    i32.const 1847300
    i32.store
    local.get 11
    local.get 11
    i32.const 36
    i32.add
    i32.store offset=116
    local.get 11
    i32.const 128
    i32.add
    local.get 1
    i32.const 1
    local.get 9
    call $fn_1418
    drop
    local.get 11
    i32.const 0
    i32.store offset=156
    local.get 11
    i64.const 0
    i64.store offset=148 align=4
    local.get 11
    i32.const 4
    i32.store offset=144
    local.get 11
    i32.const 0
    i32.store offset=160
    local.get 10
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=40
    local.get 10
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=24 align=8
    local.get 10
    local.get 3
    v128.load align=4
    v128.store offset=8 align=8
    local.get 4
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 10
    i32.const 48
    i32.add
    local.tee 0
    local.get 1
    i32.store
    local.get 0
    local.get 4
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 2
    v128.load align=4
    local.set 12
    local.get 10
    local.get 7
    i32.store8 offset=84
    local.get 10
    local.get 6
    i32.store offset=80
    local.get 10
    local.get 8
    f32.store offset=76
    local.get 10
    local.get 5
    f32.store offset=72
    local.get 10
    local.get 12
    v128.store offset=56 align=8
    block  ;; label = @1
      local.get 11
      i32.load offset=120
      local.tee 6
      local.get 11
      i32.load offset=124
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 11
        i32.load offset=116
        local.get 6
        i32.const 80
        i32.mul
        i32.add
        local.tee 1
        local.get 10
        v128.load offset=8 align=8
        v128.store align=4
        local.get 1
        local.get 10
        i64.load offset=40
        i64.store offset=32 align=4
        local.get 1
        local.get 10
        v128.load offset=24 align=8
        v128.store offset=16 align=4
        local.get 0
        i32.load
        local.set 2
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        local.get 2
        i32.store offset=40
        local.get 1
        local.get 0
        i32.load16_u offset=4
        i32.store16 offset=44
        local.get 1
        local.get 10
        i64.load offset=77 align=1
        i64.store offset=69 align=1
        local.get 1
        i32.const -64
        i32.sub
        local.get 10
        i64.load offset=72 align=4
        i64.store align=4
        local.get 1
        local.get 10
        v128.load offset=56 align=4
        v128.store offset=48 align=4
        br 1 (;@1;)
      end
      local.get 6
      i32.const 53687091
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 11
        i32.load offset=120
        local.set 6
      end
      local.get 10
      i64.const 53687091
      i64.store offset=104
      local.get 10
      i32.const 80
      i32.store offset=96
      local.get 10
      i32.const 88
      i32.add
      local.get 10
      i32.const 96
      i32.add
      local.get 6
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 10
      i32.load offset=88
      local.get 11
      i32.load offset=120
      i32.const 80
      i32.mul
      i32.add
      local.tee 1
      local.get 10
      v128.load offset=8 align=8
      v128.store align=4
      local.get 1
      local.get 10
      i64.load offset=40
      i64.store offset=32 align=4
      local.get 1
      local.get 10
      v128.load offset=24 align=8
      v128.store offset=16 align=4
      local.get 0
      i32.load
      local.set 2
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      local.get 2
      i32.store offset=40
      local.get 1
      local.get 0
      i32.load16_u offset=4
      i32.store16 offset=44
      local.get 1
      local.get 10
      i64.load offset=77 align=1
      i64.store offset=69 align=1
      local.get 1
      i32.const -64
      i32.sub
      local.get 10
      i64.load offset=72 align=4
      i64.store align=4
      local.get 1
      local.get 10
      v128.load offset=56 align=4
      v128.store offset=48 align=4
      local.get 10
      i64.load offset=88
      local.tee 13
      i64.const 32
      i64.shr_u
      local.set 14
      local.get 13
      i32.wrap_i64
      local.set 1
      block  ;; label = @2
        local.get 11
        i32.load offset=120
        i32.const 80
        i32.mul
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 11
        i32.load offset=116
        local.get 2
        memory.copy
      end
      local.get 11
      i32.load8_u offset=124
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 11
        i32.load offset=116
        call $free_if_nonzero_208
      end
      local.get 11
      local.get 1
      i32.store offset=116
      local.get 11
      local.get 14
      i32.wrap_i64
      i32.const 80
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=124
    end
    local.get 11
    local.get 11
    i32.load offset=120
    i32.const 1
    i32.add
    i32.store offset=120
    local.get 0
    call $fn_217
    drop
    local.get 3
    call $fn_829
    local.set 15
    local.get 4
    i32.load
    i32.const 60
    i32.add
    local.set 0
    local.get 10
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 3
    local.get 10
    i32.const 8
    i32.add
    local.get 0
    call $fn_259
    drop
    local.get 10
    f32.load offset=16
    local.set 16
    local.get 10
    f32.load offset=8
    local.set 17
    local.get 10
    f32.load offset=12
    local.set 18
    local.get 10
    f32.load offset=20
    local.set 19
    local.get 11
    i32.const 1
    i32.store16 offset=14
    local.get 11
    local.get 19
    f32.const 0x1p+0 (;=1;)
    f32.const 0x1p+0 (;=1;)
    local.get 8
    local.get 8
    f32.const 0x1p+0 (;=1;)
    f32.lt
    select
    local.get 7
    select
    local.get 5
    local.get 15
    f32.mul
    f32.const 0x1p-1 (;=0.5;)
    f32.mul
    local.tee 5
    f32.const 0x0p+0 (;=0;)
    local.get 5
    f32.const 0x0p+0 (;=0;)
    f32.gt
    select
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    f32.mul
    f32.const 0x1p+0 (;=1;)
    f32.add
    local.tee 5
    f32.add
    f32.store offset=32
    local.get 11
    local.get 5
    local.get 16
    f32.add
    f32.store offset=28
    local.get 11
    local.get 18
    local.get 5
    f32.sub
    f32.store offset=24
    local.get 11
    local.get 17
    local.get 5
    f32.sub
    f32.store offset=20
    local.get 10
    i32.const 112
    i32.add
    global.set 0
    local.get 11)
  ;; Function 6188
  ;; Public source: GrAAConvexTessellator::quadTo(SkPoint const*) | src/gpu/ganesh/geometry/GrAAConvexTessellator.cpp | match: exact
  (func $fn_6188 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 200
    i32.add
    local.tee 2
    local.get 1
    f32.const 0x1.99999ap-3 (;=0.2;)
    call $fn_2519
    local.tee 3
    call $via_make_webgl_gr_context_934
    local.get 4
    local.get 0
    i32.load offset=204
    i32.store offset=12
    local.get 2
    local.get 1
    local.get 1
    i32.const 8
    i32.add
    local.get 1
    i32.const 16
    i32.add
    f32.const 0x1.47ae16p-5 (;=0.04;)
    local.get 4
    i32.const 12
    i32.add
    local.get 3
    call $fn_1745
    local.tee 2
    call $via_make_webgl_gr_context_934
    local.get 2
    i32.const 1
    i32.sub
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.const 2
      i32.ge_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=212
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          local.get 0
          i32.load offset=204
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.const 2
          call $fn_2175
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=212
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=204
      local.get 3
      i32.const 3
      i32.shl
      i32.add
      local.get 2
      i32.const 1
      i32.ne
      call $fn_2175
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 6189
  ;; Public source: GrMeshDrawTarget::allocMesh() | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: close
  (func $fn_6189 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=116
    call_indirect (type 1)
    local.tee 1
    i32.const 45
    i32.const 4
    call $fn_261
    local.set 0
    local.get 1
    i32.load offset=4
    local.set 2
    local.get 1
    local.get 0
    i32.const 40
    i32.add
    i32.store offset=4
    local.get 1
    i32.const 7383
    local.get 0
    local.get 2
    i32.sub
    call $fn_262
    local.get 0
    i64.const 0
    i64.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0)
  ;; Function 6190
  ;; Public source: (anonymous namespace)::set_uv_quad(SkPoint const*, (anonymous namespace)::BezierVertex*) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  (func $fn_6190 (type 2) (param i32 i32)
    (local i32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    call $fn_5269
    local.get 2
    f32.load offset=28
    local.set 5
    local.get 2
    f32.load offset=24
    local.set 6
    local.get 2
    f32.load offset=20
    local.set 7
    local.get 1
    local.get 2
    f32.load offset=16
    local.tee 4
    local.get 2
    f32.load offset=8
    local.tee 9
    local.get 1
    f32.load
    local.tee 3
    f32.mul
    local.get 2
    f32.load offset=12
    local.tee 10
    local.get 1
    f32.load offset=4
    local.tee 8
    f32.mul
    f32.add
    f32.add
    f32.store offset=8
    local.get 1
    local.get 5
    local.get 6
    local.get 8
    f32.mul
    local.get 7
    local.get 3
    f32.mul
    f32.add
    f32.add
    f32.store offset=12
    local.get 1
    local.get 4
    local.get 9
    local.get 1
    f32.load offset=24
    local.tee 3
    f32.mul
    local.get 10
    local.get 1
    f32.load offset=28
    local.tee 8
    f32.mul
    f32.add
    f32.add
    f32.store offset=32
    local.get 1
    local.get 5
    local.get 6
    local.get 8
    f32.mul
    local.get 7
    local.get 3
    f32.mul
    f32.add
    f32.add
    f32.store offset=36
    local.get 1
    local.get 4
    local.get 9
    local.get 1
    f32.load offset=48
    local.tee 3
    f32.mul
    local.get 10
    local.get 1
    f32.load offset=52
    local.tee 8
    f32.mul
    f32.add
    f32.add
    f32.store offset=56
    local.get 1
    local.get 5
    local.get 6
    local.get 8
    f32.mul
    local.get 7
    local.get 3
    f32.mul
    f32.add
    f32.add
    f32.store offset=60
    local.get 1
    local.get 4
    local.get 9
    local.get 1
    f32.load offset=72
    f32.mul
    local.get 10
    local.get 1
    f32.load offset=76
    local.tee 3
    f32.mul
    f32.add
    f32.add
    f32.store offset=80
    local.get 1
    local.get 5
    local.get 6
    local.get 3
    f32.mul
    local.get 7
    local.get 1
    f32.load offset=72
    f32.mul
    f32.add
    f32.add
    f32.store offset=84
    local.get 1
    local.get 4
    local.get 9
    local.get 1
    f32.load offset=96
    f32.mul
    local.get 10
    local.get 1
    f32.load offset=100
    local.tee 4
    f32.mul
    f32.add
    f32.add
    f32.store offset=104
    local.get 1
    local.get 5
    local.get 6
    local.get 4
    f32.mul
    local.get 7
    local.get 1
    f32.load offset=96
    f32.mul
    f32.add
    f32.add
    f32.store offset=108
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6191
  ;; Public source: SkMatrixPriv::MapPointsWithStride(SkMatrix const&, SkPoint*, unsigned long, int) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  (func $fn_6191 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=36
    local.tee 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 15
          i32.and
          br_table 2 (;@1;) 0 (;@3;) 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=20
        local.set 8
        local.get 0
        f32.load offset=8
        local.set 9
        local.get 3
        i32.const 1
        i32.and
        local.get 3
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 2147483646
          i32.and
          local.set 6
          local.get 2
          local.get 2
          i32.add
          local.set 7
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 1
            local.get 8
            local.get 1
            f32.load offset=4 align=1
            f32.add
            f32.store offset=4 align=1
            local.get 1
            local.get 9
            local.get 1
            f32.load align=1
            f32.add
            f32.store align=1
            local.get 1
            local.get 2
            i32.add
            local.tee 0
            local.get 8
            local.get 0
            f32.load offset=4 align=1
            f32.add
            f32.store offset=4 align=1
            local.get 0
            local.get 9
            local.get 0
            f32.load align=1
            f32.add
            f32.store align=1
            local.get 1
            local.get 7
            i32.add
            local.set 1
            local.get 3
            i32.const 2
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 8
        local.get 1
        f32.load offset=4 align=1
        f32.add
        f32.store offset=4 align=1
        local.get 1
        local.get 9
        local.get 1
        f32.load align=1
        f32.add
        f32.store align=1
        br 1 (;@1;)
      end
      local.get 4
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 0
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 0
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 0
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 4
        i32.store offset=36
      end
      local.get 4
      i32.const 8
      i32.and
      if  ;; label = @2
        i32.const 0
        local.set 4
        local.get 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 5
          local.get 1
          i64.load align=4
          local.tee 13
          i64.store offset=8
          local.get 5
          local.get 13
          i64.store offset=16
          local.get 5
          i32.const 24
          i32.add
          local.get 0
          local.get 5
          i32.const 8
          i32.add
          call $fn_377
          local.get 1
          local.get 5
          i64.load offset=24
          i64.store align=4
          local.get 1
          local.get 2
          i32.add
          local.set 1
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 0
        f32.load offset=8
        local.set 8
        local.get 0
        f32.load offset=4
        local.set 9
        local.get 0
        f32.load
        local.set 10
        local.get 1
        local.get 0
        f32.load offset=20
        local.get 0
        f32.load offset=12
        local.get 1
        i64.load align=4
        local.tee 13
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 11
        f32.mul
        local.get 0
        f32.load offset=16
        local.get 13
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        f32.reinterpret_i32
        local.tee 12
        f32.mul
        f32.add
        f32.add
        f32.store offset=4
        local.get 1
        local.get 8
        local.get 10
        local.get 11
        f32.mul
        local.get 9
        local.get 12
        f32.mul
        f32.add
        f32.add
        f32.store
        local.get 1
        local.get 2
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 6192
  ;; Public source: (anonymous namespace)::gather_lines_and_quads(SkPath const&, SkMatrix const&, SkIRect const&, float, bool, skia_private::TArray<SkPoint, true>*, skia_private::TArray<SkPoint, true>*, skia_private::TArray<SkPoint, true>*, skia_private::TArray<int, true>*, skia_private::TArray<float, true>*)::$_2::operator()(SkSpan<SkPoint const, 4294967295ul>) const | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: exact
  (func $fn_6192 (type 41) (param i32 i64)
    (local i32 i32 i32 f32 v128 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load
    local.get 2
    i32.const 2
    i32.store offset=60
    local.get 2
    local.get 1
    i64.store offset=48
    local.get 2
    local.get 1
    i64.store offset=16
    local.get 2
    local.get 2
    i32.const -64
    i32.sub
    local.tee 4
    i32.store offset=56
    local.get 2
    local.get 2
    i64.load offset=56 align=4
    i64.store offset=24
    local.get 2
    i32.const 24
    i32.add
    local.get 2
    i32.const 16
    i32.add
    call $fn_362
    local.get 0
    i32.load offset=4
    local.set 3
    local.get 2
    i32.const 2
    i32.store offset=92
    local.get 2
    local.get 4
    i32.store offset=88
    local.get 2
    local.get 2
    i64.load offset=88 align=4
    i64.store offset=8
    local.get 2
    i32.const 96
    i32.add
    local.tee 4
    local.get 2
    i32.const 8
    i32.add
    call $fn_458
    local.get 2
    local.get 2
    v128.load offset=96
    v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
    f32x4.add
    v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
    local.get 2
    i32.load8_u offset=112
    select
    local.tee 6
    f32x4.extract_lane 3
    f32.ceil
    local.tee 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=44
    local.get 2
    local.get 6
    f32x4.extract_lane 2
    f32.ceil
    local.tee 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=40
    local.get 2
    local.get 6
    f32x4.extract_lane 1
    f32.floor
    local.tee 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=36
    local.get 2
    local.get 6
    f32x4.extract_lane 0
    f32.floor
    local.tee 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 5
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 5
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s
    i32.store offset=32
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=96 align=8
    block  ;; label = @1
      local.get 4
      local.get 3
      local.get 2
      i32.const 32
      i32.add
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.load
      i32.const 2
      call $fn_470
      local.tee 3
      local.get 2
      i64.load offset=64
      local.tee 1
      i64.store align=4
      local.get 3
      local.get 2
      i64.load offset=72
      local.tee 7
      i64.store offset=8 align=4
      local.get 0
      i32.load offset=16
      i32.load
      br_if 0 (;@1;)
      local.get 1
      i32.wrap_i64
      f32.reinterpret_i32
      local.get 7
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      local.get 7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      f32.reinterpret_i32
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      i32.const 1
      i32.store8
      local.get 0
      i32.load offset=24
      local.get 3
      i64.load align=4
      i64.store align=4
    end
    local.get 0
    i32.load offset=16
    local.tee 0
    local.get 0
    i32.load
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 6193
  ;; Initial table slot: 8384, 8385
  (func $fn_6193 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 149
    i32.sub
    local.tee 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 1)
    drop
    local.get 0)
  ;; Function 6194
  ;; Public source: (anonymous namespace)::AAHairlineOp::AAHairlineOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, unsigned char, SkMatrix const&, SkPath const&, SkIRect, float, GrUserStencilSettings const*) | src/gpu/ganesh/ops/AAHairLinePathRenderer.cpp | match: likely
  (func $fn_6194 (type 248) (param i32 i32 i32 i32 i32 i32 i32 f32 i32) (result i32)
    (local i32 i32 v128 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      i32.const 1869816
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869816
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869812
      call $fn_445
      i32.store
      i32.const 1869816
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869812
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    local.tee 9
    i64.const 8589934592
    i64.store offset=108 align=4
    local.get 9
    i32.const 1847184
    i32.store
    local.get 9
    local.get 9
    i32.const 36
    i32.add
    i32.store offset=104
    local.get 9
    i32.const 116
    i32.add
    local.get 1
    i32.const 1
    local.get 8
    call $fn_1418
    drop
    local.get 2
    v128.load align=4
    local.set 11
    local.get 9
    i64.const 0
    i64.store offset=148 align=4
    local.get 9
    i32.const 0
    i32.store8 offset=145
    local.get 9
    local.get 3
    i32.store8 offset=144
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=156 align=4
    local.get 9
    local.get 11
    v128.store offset=128 align=4
    local.get 10
    local.get 4
    i64.load offset=32 align=4
    i64.store offset=32
    local.get 10
    local.get 4
    v128.load offset=16 align=4
    v128.store offset=16 align=8
    local.get 10
    local.get 4
    v128.load align=4
    v128.store align=8
    local.get 5
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 10
    i32.const 40
    i32.add
    local.tee 0
    local.get 1
    i32.store
    local.get 0
    local.get 5
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 10
    local.get 6
    v128.load align=4
    v128.store offset=48 align=8
    local.get 10
    local.get 7
    f32.store offset=64
    block  ;; label = @1
      local.get 9
      i32.load offset=108
      local.tee 3
      local.get 9
      i32.load offset=112
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 9
        i32.load offset=104
        local.get 3
        i32.const 68
        i32.mul
        i32.add
        local.tee 1
        local.get 10
        v128.load align=8
        v128.store align=4
        local.get 1
        local.get 10
        i64.load offset=32
        i64.store offset=32 align=4
        local.get 1
        local.get 10
        v128.load offset=16 align=8
        v128.store offset=16 align=4
        local.get 0
        i32.load
        local.set 2
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        local.get 2
        i32.store offset=40
        local.get 1
        local.get 0
        i32.load16_u offset=4
        i32.store16 offset=44
        local.get 1
        i32.const -64
        i32.sub
        local.get 10
        i32.load offset=64
        i32.store
        local.get 1
        local.get 10
        v128.load offset=48 align=4
        v128.store offset=48 align=4
        br 1 (;@1;)
      end
      local.get 3
      i32.const 63161283
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 9
        i32.load offset=108
        local.set 3
      end
      local.get 10
      i64.const 63161283
      i64.store offset=88
      local.get 10
      i32.const 68
      i32.store offset=80
      local.get 10
      i32.const 72
      i32.add
      local.get 10
      i32.const 80
      i32.add
      local.get 3
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 10
      i32.load offset=72
      local.get 9
      i32.load offset=108
      i32.const 68
      i32.mul
      i32.add
      local.tee 1
      local.get 10
      v128.load align=8
      v128.store align=4
      local.get 1
      local.get 10
      i64.load offset=32
      i64.store offset=32 align=4
      local.get 1
      local.get 10
      v128.load offset=16 align=8
      v128.store offset=16 align=4
      local.get 0
      i32.load
      local.set 2
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      local.get 2
      i32.store offset=40
      local.get 1
      local.get 0
      i32.load16_u offset=4
      i32.store16 offset=44
      local.get 1
      i32.const -64
      i32.sub
      local.get 10
      i32.load offset=64
      i32.store
      local.get 1
      local.get 10
      v128.load offset=48 align=4
      v128.store offset=48 align=4
      local.get 10
      i64.load offset=72
      local.tee 12
      i64.const 32
      i64.shr_u
      local.set 13
      local.get 12
      i32.wrap_i64
      local.set 1
      block  ;; label = @2
        local.get 9
        i32.load offset=108
        i32.const 68
        i32.mul
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 9
        i32.load offset=104
        local.get 2
        memory.copy
      end
      local.get 9
      i32.load8_u offset=112
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 9
        i32.load offset=104
        call $free_if_nonzero_208
      end
      local.get 9
      local.get 1
      i32.store offset=104
      local.get 9
      local.get 13
      i32.wrap_i64
      i32.const 68
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=112
    end
    local.get 9
    local.get 9
    i32.load offset=108
    i32.const 1
    i32.add
    i32.store offset=108
    local.get 0
    call $fn_217
    drop
    local.get 4
    local.get 9
    i32.const 20
    i32.add
    local.get 5
    i32.load
    i32.const 60
    i32.add
    call $fn_259
    drop
    local.get 9
    i32.const 3
    i32.store16 offset=14
    local.get 10
    i32.const 96
    i32.add
    global.set 0
    local.get 9)
  ;; Function 6195
  ;; Public source: skgpu::ganesh::(anonymous namespace)::AAConvexPathOp::AAConvexPathOp(GrProcessorSet*, SkRGBA4f<(SkAlphaType)2> const&, SkMatrix const&, SkPath const&, GrUserStencilSettings const*) | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp | match: likely
  (func $fn_6195 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      i32.const 1869808
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1869808
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1869804
      call $fn_445
      i32.store
      i32.const 1869808
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1869804
    i32.load
    i32.store16 offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 1837944
    i32.store
    local.get 0
    i32.const 1839652
    i32.store
    local.get 0
    local.tee 6
    i32.const 1846824
    i32.store
    local.get 6
    i32.const 36
    i32.add
    local.get 1
    i32.const 1
    local.get 5
    call $fn_1418
    drop
    local.get 6
    i64.const 8589934592
    i64.store offset=116 align=4
    local.get 6
    local.get 6
    i32.const 48
    i32.add
    i32.store offset=112
    local.get 6
    i32.const 0
    i32.store offset=140
    local.get 6
    i64.const 0
    i64.store offset=132 align=4
    local.get 6
    i32.const 8
    i32.store offset=128
    local.get 6
    i32.const 0
    i32.store offset=144
    local.get 7
    local.get 3
    i64.load offset=32 align=4
    i64.store offset=40
    local.get 7
    local.get 3
    v128.load offset=16 align=4
    v128.store offset=24 align=8
    local.get 7
    local.get 3
    v128.load align=4
    v128.store offset=8 align=8
    local.get 4
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 7
    i32.const 48
    i32.add
    local.tee 0
    local.get 1
    i32.store
    local.get 0
    local.get 4
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 7
    local.get 2
    v128.load align=4
    v128.store offset=56 align=8
    block  ;; label = @1
      local.get 6
      i32.load offset=116
      local.tee 2
      local.get 6
      i32.load offset=120
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 6
        i32.load offset=112
        local.get 2
        i32.const 6
        i32.shl
        i32.add
        local.tee 1
        local.get 7
        v128.load offset=8 align=8
        v128.store align=4
        local.get 1
        local.get 7
        i64.load offset=40
        i64.store offset=32 align=4
        local.get 1
        local.get 7
        v128.load offset=24 align=8
        v128.store offset=16 align=4
        local.get 0
        i32.load
        local.set 2
        local.get 0
        i32.const 0
        i32.store
        local.get 1
        local.get 2
        i32.store offset=40
        local.get 1
        local.get 0
        i32.load16_u offset=4
        i32.store16 offset=44
        local.get 1
        local.get 7
        v128.load offset=56 align=4
        v128.store offset=48 align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 67108863
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 6
        i32.load offset=116
        local.set 2
      end
      local.get 7
      i64.const 67108863
      i64.store offset=88
      local.get 7
      i32.const 64
      i32.store offset=80
      local.get 7
      i32.const 72
      i32.add
      local.get 7
      i32.const 80
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 7
      i32.load offset=72
      local.get 6
      i32.load offset=116
      i32.const 6
      i32.shl
      i32.add
      local.tee 1
      local.get 7
      v128.load offset=8 align=8
      v128.store align=4
      local.get 1
      local.get 7
      i64.load offset=40
      i64.store offset=32 align=4
      local.get 1
      local.get 7
      v128.load offset=24 align=8
      v128.store offset=16 align=4
      local.get 0
      i32.load
      local.set 2
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      local.get 2
      i32.store offset=40
      local.get 1
      local.get 0
      i32.load16_u offset=4
      i32.store16 offset=44
      local.get 1
      local.get 7
      v128.load offset=56 align=4
      v128.store offset=48 align=4
      local.get 7
      i64.load offset=72
      local.tee 8
      i32.wrap_i64
      local.set 1
      block  ;; label = @2
        local.get 6
        i32.load offset=116
        i32.const 6
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 6
        i32.load offset=112
        local.get 2
        memory.copy
      end
      local.get 6
      i32.load8_u offset=120
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 6
        i32.load offset=112
        call $free_if_nonzero_208
      end
      local.get 6
      local.get 1
      i32.store offset=112
      local.get 6
      local.get 8
      i64.const 37
      i64.shr_u
      i32.wrap_i64
      i32.const 1
      i32.or
      i32.store offset=120
    end
    local.get 6
    local.get 6
    i32.load offset=116
    i32.const 1
    i32.add
    i32.store offset=116
    local.get 0
    call $fn_217
    drop
    local.get 3
    local.get 6
    i32.const 20
    i32.add
    local.get 4
    i32.load
    i32.const 60
    i32.add
    call $fn_259
    drop
    local.get 6
    i32.const 1
    i32.store16 offset=14
    local.get 7
    i32.const 96
    i32.add
    global.set 0
    local.get 6)
  ;; Function 6196
  ;; Public source: skgpu::ganesh::DashOp::(anonymous namespace)::DashingCircleEffect::addToKey(GrShaderCaps const&, skgpu::KeyBuilder*) const | src/gpu/ganesh/ops/DashOp.cpp | match: exact
  ;; Initial table slot: 8326, 8333
  (func $fn_6196 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.const 60
    i32.add
    local.set 5
    local.get 0
    i32.load offset=96
    local.set 3
    local.get 0
    i32.load offset=104
    local.set 6
    local.get 0
    i32.load8_u offset=100
    local.set 7
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=79
        br_if 0 (;@2;)
        local.get 3
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 3
          i32.store offset=96
        end
        i32.const 0
        local.get 3
        i32.const 15
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 3
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_252
          local.tee 3
          i32.store offset=96
        end
        local.get 3
        i32.const 12
        i32.and
        br_if 0 (;@2;)
        i32.const 8
        br 1 (;@1;)
      end
      local.get 3
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 5
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 5
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 5
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 3
        i32.store offset=96
      end
      local.get 3
      i32.const 8
      i32.and
      i32.const 16
      i32.or
    end
    local.set 0
    local.get 4
    i32.const 7
    i32.store offset=12
    local.get 4
    i32.const 46881
    i32.store offset=8
    local.get 2
    i32.load
    i32.load offset=8
    local.set 1
    local.get 4
    local.get 4
    i64.load offset=8 align=4
    i64.store
    local.get 2
    i32.const 32
    local.get 6
    i32.const 1
    i32.shl
    local.get 7
    i32.or
    local.get 0
    i32.or
    local.get 4
    local.get 1
    call_indirect (type 6)
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 6197
  ;; Initial table slot: 8305
  (func $fn_6197 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=100
    local.set 1
    local.get 0
    i32.load offset=296
    local.tee 2
    i32.const 0
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 1
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 4
          i32.sub
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.tee 4
          if  ;; label = @4
            local.get 3
            i32.load offset=12
            local.get 3
            i32.load offset=8
            local.get 4
            call_indirect (type 2)
          end
          local.get 3
          call $free
        end
        local.get 2
        i32.const 12
        i32.sub
        local.tee 2
        local.get 1
        i32.gt_u
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=100
      local.set 1
      local.get 0
      i32.load offset=296
    else
      local.get 2
    end
    if  ;; label = @1
      local.get 0
      i32.const 104
      i32.add
      local.get 1
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=296
      local.get 0
      i32.const 0
      i32.store offset=100
    end
    local.get 0
    i32.const 1838180
    i32.store
    local.get 0
    i32.load8_u offset=92
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=72
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=28
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=32
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 6198
  ;; Initial table slot: 8298
  (func $fn_6198 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=100
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1838180
    i32.store
    local.get 0
    i32.load8_u offset=92
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=84
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=72
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=44
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=36
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=28
    local.tee 2
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 4
        i32.add
        local.tee 1
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=32
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 6199
  ;; Initial table slot: 8296, 8302
  (func $fn_6199 (type 3) (param i32 i32) (result i32)
    local.get 1
    local.get 0
    i32.load offset=100
    i32.eq)

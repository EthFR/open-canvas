  ;; Function 11589
  ;; Exports: Id = pencil_canvas_write_pixels
  (func $pencil_canvas_write_pixels (type 37) (param $canvas i32) (param $pixels i32) (param $rowBytes i32) (param $width i32) (param $height i32) (param $colorType i32) (param $alphaType i32) (param $colorSpace i32) (param $dstX i32) (param $dstY i32) (result i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get $colorSpace
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 4 (;@3;) 5 (;@2;)
                end
                local.get 10
                i32.const 8
                i32.add
                call $fn_414
                br 5 (;@1;)
              end
              local.get 10
              i32.const 8
              i32.add
              call $fn_909
              br 4 (;@1;)
            end
            local.get 10
            i32.const 8
            i32.add
            i32.const 892920
            i32.const 892948
            call $fn_509
            br 3 (;@1;)
          end
          local.get 10
          i32.const 8
          i32.add
          i32.const 892920
          i32.const 892984
          call $fn_509
          br 2 (;@1;)
        end
        local.get 10
        i32.const 0
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 10
      i32.const 8
      i32.add
      call $fn_414
    end
    local.get 10
    i32.const 12
    i32.add
    local.get $width
    local.get $height
    local.get $colorType
    local.get $alphaType
    local.get 10
    i32.const 8
    i32.add
    call $fn_752
    block  ;; label = @1
      local.get 10
      i32.load offset=8
      local.tee $width
      i32.eqz
      br_if 0 (;@1;)
      local.get $width
      local.get $width
      i32.load
      local.tee $height
      i32.const 1
      i32.sub
      i32.store
      local.get $height
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get $width
      i32.const 1
      i32.store
      local.get $width
      call $free
    end
    i32.const 0
    local.set $alphaType
    global.get 0
    i32.const 48
    i32.sub
    local.tee $width
    global.set 0
    local.get $canvas
    i32.load offset=2600
    local.set $height
    local.get 10
    i32.const 12
    i32.add
    local.tee $colorType
    i64.load32_s offset=12
    local.set 11
    local.get $colorType
    i64.load32_s offset=16
    local.set 12
    local.get $width
    local.get $dstY
    i32.store offset=36
    local.get $width
    local.get $dstX
    i32.store offset=32
    local.get $width
    i64.const -2147483647
    i64.const 2147483647
    local.get 12
    local.get $dstY
    i64.extend_i32_s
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
    i64.store32 offset=44
    local.get $width
    i64.const -2147483647
    i64.const 2147483647
    local.get 11
    local.get $dstX
    i64.extend_i32_s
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
    i64.store32 offset=40
    local.get $width
    i64.const 0
    i64.store offset=4 align=4
    local.get $width
    local.get $height
    i32.load offset=20
    i32.store offset=12
    local.get $width
    local.get $height
    i32.load offset=24
    i32.store offset=16
    block  ;; label = @1
      local.get $width
      i32.const 32
      i32.add
      local.tee $colorSpace
      local.get $colorSpace
      local.get $width
      i32.const 4
      i32.add
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      local.get $canvas
      i32.load offset=2628
      local.tee $canvas
      if  ;; label = @2
        local.get $canvas
        local.get $height
        i64.load offset=20 align=4
        local.tee 11
        i32.wrap_i64
        local.get $width
        i32.load offset=40
        local.get $width
        i32.load offset=32
        i32.sub
        i32.ne
        local.get 11
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.get $width
        i32.load offset=44
        local.get $width
        i32.load offset=36
        i32.sub
        i32.ne
        i32.or
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get $width
      local.get $rowBytes
      i32.store offset=8
      local.get $width
      local.get $pixels
      i32.store offset=4
      local.get $colorType
      i32.load
      local.tee $canvas
      if  ;; label = @2
        local.get $canvas
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get $width
      i32.const 12
      i32.add
      local.tee $pixels
      local.get $canvas
      i32.store
      local.get $pixels
      local.get $colorType
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get $width
      local.get $colorType
      i64.load offset=12 align=4
      i64.store offset=24 align=4
      local.get $height
      local.get $width
      i32.const 4
      i32.add
      local.get $dstX
      local.get $dstY
      local.get $height
      i32.load
      i32.load offset=244
      call_indirect (type 8)
      local.set $alphaType
      local.get $pixels
      call $fn_211
      drop
    end
    local.get $width
    i32.const 48
    i32.add
    global.set 0
    local.get $colorType
    call $fn_211
    drop
    local.get 10
    i32.const 32
    i32.add
    global.set 0
    local.get $alphaType)

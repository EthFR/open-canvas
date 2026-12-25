  ;; Function 11513
  ;; Exports: hf = pencil_image_read_pixels
  (func $pencil_image_read_pixels (type 33) (param $image i32) (param $x i32) (param $y i32) (param $width i32) (param $height i32) (param $colorType i32) (param $alphaType i32) (param $colorSpace i32) (param $sizeOut i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    local.get $colorType
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    block  ;; label = @1
      local.get $colorType
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i32.load
      local.tee 10
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set $colorType
        br 1 (;@1;)
      end
      local.get $width
      local.get 10
      i32.mul
      local.tee 11
      local.get $height
      i32.mul
      local.tee 12
      call $malloc
      local.set 10
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get $colorSpace
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 9
                  i32.const 8
                  i32.add
                  call $fn_414
                  br 5 (;@2;)
                end
                local.get 9
                i32.const 8
                i32.add
                call $fn_909
                br 4 (;@2;)
              end
              local.get 9
              i32.const 8
              i32.add
              i32.const 893120
              i32.const 893148
              call $fn_509
              br 3 (;@2;)
            end
            local.get 9
            i32.const 8
            i32.add
            i32.const 893120
            i32.const 893184
            call $fn_509
            br 2 (;@2;)
          end
          local.get 9
          i32.const 0
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 9
        i32.const 8
        i32.add
        call $fn_414
      end
      local.get 9
      i32.const 12
      i32.add
      local.get $width
      local.get $height
      local.get $colorType
      local.get $alphaType
      local.get 9
      i32.const 8
      i32.add
      call $fn_752
      block  ;; label = @2
        local.get 9
        i32.load offset=8
        local.tee $width
        i32.eqz
        br_if 0 (;@2;)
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
        br_if 0 (;@2;)
        local.get $width
        i32.const 1
        i32.store
        local.get $width
        call $free
      end
      i32.const 0
      local.set $colorType
      block  ;; label = @2
        local.get $image
        i32.const 0
        local.get 9
        i32.const 12
        i32.add
        local.get 10
        local.get 11
        local.get $x
        local.get $y
        i32.const 0
        local.get $image
        i32.load
        i32.load offset=48
        call_indirect (type 15)
        i32.eqz
        if  ;; label = @3
          local.get 10
          call $free
          br 1 (;@2;)
        end
        local.get $sizeOut
        local.get 12
        i32.store
        local.get 10
        local.set $colorType
      end
      local.get 9
      i32.const 12
      i32.add
      call $fn_211
      drop
    end
    local.get 9
    i32.const 32
    i32.add
    global.set 0
    local.get $colorType)

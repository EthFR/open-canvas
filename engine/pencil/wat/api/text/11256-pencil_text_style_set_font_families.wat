  ;; Function 11256
  ;; Exports: Mj = pencil_text_style_set_font_families
  (func $pencil_text_style_set_font_families (type 9) (param $textStyle i32) (param $utf8 i32) (param $byteLength i32) (param $lengths i32) (param $count i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 5
    i64.const 0
    i64.store offset=4 align=4
    local.get 5
    i32.const 4
    i32.add
    local.get $count
    call $fn_6027
    block  ;; label = @1
      local.get $count
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get $lengths
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.tee 10
        i32.load
        local.tee 8
        local.get 6
        i32.add
        local.get $byteLength
        i32.gt_s
        br_if 1 (;@1;)
        local.get $utf8
        local.get 6
        i32.add
        local.set 9
        local.get 5
        block (result i32)  ;; label = @3
          local.get 5
          i32.load offset=8
          local.tee 11
          local.get 5
          i32.load offset=12
          i32.lt_u
          if  ;; label = @4
            local.get 11
            local.get 9
            local.get 8
            call $fn_592
            i32.const 4
            i32.add
            br 1 (;@3;)
          end
          local.get 5
          i32.const 4
          i32.add
          local.get 9
          local.get 8
          call $fn_6026
        end
        i32.store offset=8
        local.get 10
        i32.load
        local.get 6
        i32.add
        local.set 6
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get $count
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.load offset=12
    local.set $lengths
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 5
    i32.load offset=8
    local.set $count
    local.get 5
    i32.load offset=4
    local.set 7
    local.get 5
    i64.const 0
    i64.store offset=4 align=4
    local.get $textStyle
    i32.load offset=24
    local.tee $utf8
    if  ;; label = @1
      local.get $utf8
      local.set $byteLength
      local.get $textStyle
      i32.load offset=28
      local.tee 6
      local.get $utf8
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get $utf8
          local.get 6
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get $textStyle
        i32.load offset=24
        local.set $byteLength
      end
      local.get $textStyle
      local.get $utf8
      i32.store offset=28
      local.get $textStyle
      i32.load offset=32
      drop
      local.get $byteLength
      call $free
    end
    local.get $textStyle
    local.get $lengths
    i32.store offset=32
    local.get $textStyle
    local.get $count
    i32.store offset=28
    local.get $textStyle
    local.get 7
    i32.store offset=24
    local.get 5
    i32.const 16
    i32.add
    global.set 0)

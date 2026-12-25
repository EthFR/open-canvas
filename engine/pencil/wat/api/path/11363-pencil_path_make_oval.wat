  ;; Function 11363
  ;; Exports: xh = pencil_path_make_oval
  (func $pencil_path_make_oval (type 5) (param $bounds i32) (param $direction i32) (param $startIndex i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    i32.const 8
    call $allocate_or_abort_207
    local.set 4
    local.get 3
    local.get $bounds
    v128.load align=4
    v128.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee $bounds
    global.set 0
    local.get $bounds
    i32.const 12
    i32.add
    local.get 3
    local.get $direction
    i32.const 255
    i32.and
    local.get $startIndex
    i32.const 3
    i32.and
    call $fn_2118
    block  ;; label = @1
      local.get $bounds
      i32.load offset=12
      br_if 0 (;@1;)
      call $fn_729
      local.tee $startIndex
      if  ;; label = @2
        local.get $startIndex
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get $bounds
      i32.load offset=12
      local.set $direction
      local.get $bounds
      local.get $startIndex
      i32.store offset=12
      local.get $direction
      i32.eqz
      br_if 0 (;@1;)
      local.get $direction
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get $direction
      call $fn_566
      call $free
    end
    local.get $bounds
    i32.load offset=12
    local.set $direction
    local.get 4
    i32.const 0
    i32.store16 offset=4
    local.get 4
    local.get $direction
    i32.store
    local.get $bounds
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)

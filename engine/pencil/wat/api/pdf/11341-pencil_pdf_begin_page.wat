  ;; Function 11341
  ;; Exports: ji = pencil_pdf_begin_page
  (func $pencil_pdf_begin_page (type 61) (param i32 f32 f32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    local.set 0
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.le
      br_if 0 (;@1;)
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.le
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 0)
      end
      local.get 0
      i32.const 1
      i32.store offset=12
      local.get 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 61)
      local.set 3
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 3)

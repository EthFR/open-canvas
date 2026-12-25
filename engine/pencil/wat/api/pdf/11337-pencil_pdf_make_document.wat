  ;; Function 11337
  ;; Exports: ii = pencil_pdf_make_document
  (func $pencil_pdf_make_document (type 19) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 8
    global.set 0
    i32.const 24
    call $allocate_or_abort_207
    local.tee 4
    i32.const 893264
    i32.store
    local.get 4
    local.get 4
    i32.store offset=4
    i32.const 1048576
    call $allocate_or_abort_207
    local.set 0
    local.get 4
    i32.const 0
    i32.store offset=20
    local.get 4
    i64.const 0
    i64.store offset=12 align=4
    local.get 4
    local.get 0
    i32.store offset=8
    local.get 8
    i32.const 12
    i32.add
    local.tee 2
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 4
    i32.add
    local.tee 19
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 8
    i32.add
    local.tee 20
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 12
    i32.add
    local.tee 21
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 16
    i32.add
    local.tee 22
    i32.const 1853300
    i32.store
    local.get 2
    i32.const 20
    i32.add
    i32.const 106543
    call $fn_236
    local.set 23
    local.get 2
    i32.const 0
    i32.store offset=40
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 2
    i32.const 44
    i32.add
    local.tee 24
    i32.const 1853300
    i32.store
    local.get 2
    i64.const 0
    i64.store offset=85 align=1
    local.get 2
    i64.const 0
    i64.store offset=80 align=4
    local.get 2
    i64.const -4294967296
    i64.store offset=72 align=4
    local.get 2
    i64.const 0
    i64.store offset=64 align=4
    local.get 2
    i32.const 0
    i32.store8 offset=60
    local.get 2
    i32.const 101
    i32.store offset=56
    local.get 2
    i32.const 0
    i32.store8 offset=52
    local.get 2
    i32.const 1116733440
    i32.store offset=48
    local.get 2
    i32.const 9027
    i32.store offset=88
    local.get 2
    i32.const 9028
    i32.store offset=84
    global.get 0
    i32.const 112
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 4
    i32.store offset=108
    local.get 7
    i32.const 12
    i32.add
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 1
    local.get 0
    i32.store
    local.get 1
    i32.const 4
    i32.add
    local.set 12
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 12
    local.get 0
    i32.store
    local.get 1
    i32.const 8
    i32.add
    local.set 13
    block  ;; label = @1
      local.get 2
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 13
    local.get 0
    i32.store
    local.get 1
    i32.const 12
    i32.add
    local.set 14
    block  ;; label = @1
      local.get 2
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 14
    local.get 0
    i32.store
    local.get 1
    i32.const 16
    i32.add
    local.set 15
    block  ;; label = @1
      local.get 2
      i32.load offset=16
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 15
    local.get 0
    i32.store
    local.get 1
    i32.const 20
    i32.add
    local.set 16
    block  ;; label = @1
      local.get 2
      i32.load offset=20
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 16
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.load offset=40
    i32.store offset=40
    local.get 1
    local.get 2
    v128.load offset=24 align=4
    v128.store offset=24 align=4
    local.get 1
    i32.const 44
    i32.add
    local.set 17
    block  ;; label = @1
      local.get 2
      i32.load offset=44
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 17
    local.get 0
    i32.store
    local.get 1
    local.get 2
    v128.load offset=48 align=4
    v128.store offset=48 align=4
    local.get 1
    local.get 2
    i64.load offset=85 align=1
    i64.store offset=85 align=1
    local.get 1
    local.get 2
    i64.load offset=80 align=4
    i64.store offset=80 align=4
    local.get 1
    i32.const -64
    i32.sub
    local.get 2
    i32.const -64
    i32.sub
    v128.load align=4
    v128.store align=4
    local.get 1
    f32.load offset=48
    f32.const 0x0p+0 (;=0;)
    f32.le
    if  ;; label = @1
      local.get 1
      i32.const 1116733440
      i32.store offset=48
    end
    local.get 1
    i32.load offset=56
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store offset=56
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=84
        i32.const 0
        i32.ne
        local.get 1
        i32.load offset=88
        i32.const 0
        i32.ne
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=92
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 8
        local.get 4
        if (result i32)  ;; label = @3
          global.get 0
          i32.const 96
          i32.sub
          local.tee 18
          global.set 0
          i32.const 3156
          call $allocate_or_abort_207
          local.set 0
          local.get 7
          i32.load offset=108
          local.set 5
          local.get 18
          local.get 1
          call $fn_234
          local.tee 3
          i32.const 4
          i32.add
          local.get 1
          i32.const 4
          i32.add
          call $fn_234
          local.get 3
          i32.const 8
          i32.add
          local.tee 26
          local.get 1
          i32.const 8
          i32.add
          call $fn_234
          local.get 3
          i32.const 12
          i32.add
          local.tee 28
          local.get 1
          i32.const 12
          i32.add
          call $fn_234
          local.get 3
          i32.const 16
          i32.add
          local.tee 6
          local.get 1
          i32.const 16
          i32.add
          call $fn_234
          local.get 3
          i32.const 20
          i32.add
          local.tee 9
          local.get 1
          i32.const 20
          i32.add
          call $fn_234
          local.get 3
          local.get 1
          i32.load offset=40
          i32.store offset=40
          local.get 3
          local.get 1
          v128.load offset=24 align=4
          v128.store offset=24 align=4
          local.get 3
          i32.const 44
          i32.add
          local.tee 10
          local.get 1
          i32.const 44
          i32.add
          call $fn_234
          local.get 3
          local.get 1
          i64.load offset=85 align=1
          i64.store offset=85 align=1
          local.get 3
          local.get 1
          i64.load offset=80 align=4
          i64.store offset=80 align=4
          local.get 3
          i32.const -64
          i32.sub
          local.tee 11
          local.get 1
          i32.const -64
          i32.sub
          v128.load align=4
          v128.store align=4
          local.get 3
          local.get 1
          v128.load offset=48 align=4
          v128.store offset=48 align=4
          local.get 0
          i32.const 0
          i32.store offset=12
          local.get 0
          local.get 5
          i32.store offset=8
          local.get 0
          i32.const 1
          i32.store offset=4
          local.get 0
          i32.const 1833348
          i32.store
          local.get 0
          i32.const 1834772
          i32.store
          local.get 0
          i32.const 16
          i32.add
          i32.const 0
          i32.const 156
          memory.fill
          local.get 0
          i64.const -1
          i64.store offset=172 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=180 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=196 align=4
          local.get 0
          i64.const -4294967296
          i64.store offset=212 align=4
          local.get 0
          i32.const 220
          i32.add
          call $via_pdf_make_document_5146
          local.get 0
          i32.const 2928
          i32.add
          i64.const 0
          i64.store align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=2912 align=4
          local.get 0
          i64.const 0
          i64.store offset=2944 align=4
          local.get 0
          i32.const 2936
          i32.add
          i64.const 4294967296
          i64.store align=4
          local.get 0
          i32.const 2952
          i32.add
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i64.const -1
          i64.store offset=2968 align=4
          local.get 0
          i32.const 2976
          i32.add
          local.get 3
          call $fn_234
          drop
          local.get 0
          i32.const 2980
          i32.add
          local.get 3
          i32.const 4
          i32.add
          call $fn_234
          drop
          local.get 0
          i32.const 2984
          i32.add
          local.get 26
          call $fn_234
          drop
          local.get 0
          i32.const 2988
          i32.add
          local.get 28
          call $fn_234
          drop
          local.get 0
          i32.const 2992
          i32.add
          local.get 6
          call $fn_234
          drop
          local.get 0
          i32.const 2996
          i32.add
          local.get 9
          call $fn_234
          drop
          local.get 0
          i32.const 3016
          i32.add
          local.get 3
          i32.load offset=40
          i32.store
          local.get 0
          local.get 3
          v128.load offset=24 align=4
          v128.store offset=3000 align=4
          local.get 0
          i32.const 3020
          i32.add
          local.get 10
          call $fn_234
          drop
          local.get 0
          local.get 3
          v128.load offset=48 align=4
          v128.store offset=3024 align=4
          local.get 0
          i32.const 3040
          i32.add
          local.get 11
          i64.load align=4
          local.tee 33
          i64.store align=4
          local.get 3
          i64.load offset=80 align=4
          local.set 34
          local.get 3
          i64.load offset=85 align=1
          local.set 35
          local.get 0
          local.get 3
          i64.load offset=72 align=4
          local.tee 36
          i64.store32 offset=3080
          local.get 0
          i32.const 3061
          i32.add
          local.get 35
          i64.store align=1
          local.get 0
          i32.const 3056
          i32.add
          local.get 34
          i64.store align=4
          local.get 0
          i32.const 3048
          i32.add
          local.get 36
          i64.store align=4
          local.get 0
          f32.const 0x1.2p+6 (;=72;)
          local.get 0
          f32.load offset=3024
          local.tee 37
          f32.div
          f32.store offset=3076
          local.get 0
          local.get 37
          f32.const 0x1.2p+6 (;=72;)
          f32.div
          f32.store offset=3072
          local.get 0
          i32.load offset=3044
          local.set 9
          local.get 0
          i32.const 3084
          i32.add
          i32.const 0
          i32.const 0
          i32.const 320
          call $fn_375
          local.tee 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 6
          i64.const 0
          i64.store offset=32 align=4
          local.get 6
          i64.const 4294967296
          i64.store offset=40 align=4
          local.get 33
          i32.wrap_i64
          local.tee 10
          if  ;; label = @4
            local.get 6
            i32.const 85
            i32.const 4
            call $fn_261
            local.set 5
            local.get 6
            i32.load offset=4
            local.set 11
            local.get 6
            local.get 5
            i32.const 80
            i32.add
            i32.store offset=4
            local.get 6
            i32.const 6468
            local.get 5
            local.get 11
            i32.sub
            call $fn_262
            local.get 5
            i32.const 0
            i32.const 80
            memory.fill
            local.get 5
            i32.const 1853300
            i32.store offset=32
            local.get 5
            i32.const 1853300
            i32.store offset=36
            local.get 5
            i32.const 1853300
            i32.store offset=40
            local.get 5
            i32.const 1853300
            i32.store offset=44
            local.get 5
            i64.const 0
            i64.store offset=52 align=4
            local.get 5
            i32.const -1
            i32.store offset=48
            local.get 5
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=60 align=4
            local.get 5
            i32.const 0
            i32.store offset=76
            local.get 6
            local.get 9
            i32.store offset=32
            local.get 6
            local.get 5
            i32.store offset=28
            local.get 6
            local.get 10
            local.get 5
            i32.const 0
            call $via_pdf_make_document_4200
          end
          local.get 0
          i32.const 0
          i32.store offset=3152
          local.get 0
          i32.const 0
          i32.store8 offset=3136
          local.get 0
          i32.const 1
          i32.store offset=3132
          local.get 0
          i64.const 0
          i64.store offset=3140 align=4
          local.get 0
          i32.const 3148
          i32.add
          i32.const 0
          i32.store8
          local.get 7
          local.get 0
          i32.store offset=8
          call $fn_209
          drop
          call $fn_209
          drop
          call $fn_209
          drop
          call $fn_209
          drop
          call $fn_209
          drop
          call $fn_209
          drop
          local.get 3
          call $fn_209
          drop
          local.get 18
          i32.const 96
          i32.add
          global.set 0
          local.get 7
          i32.load offset=8
        else
          i32.const 0
        end
        i32.store offset=108
        local.get 17
        call $fn_209
        drop
        local.get 16
        call $fn_209
        drop
        local.get 15
        call $fn_209
        drop
        local.get 14
        call $fn_209
        drop
        local.get 13
        call $fn_209
        drop
        local.get 12
        call $fn_209
        drop
        local.get 1
        call $fn_209
        drop
        local.get 7
        i32.const 112
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      local.get 7
      i32.const 729
      i32.store offset=4
      local.get 7
      i32.const 43174
      i32.store
      i32.const 121588
      local.get 7
      call $fn_231
      unreachable
    end
    local.get 8
    i32.load offset=108
    local.set 1
    local.get 8
    i32.const 0
    i32.store offset=108
    local.get 4
    i32.load offset=20
    local.set 0
    local.get 4
    local.get 1
    i32.store offset=20
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 1
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 8
        i32.load offset=108
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 1
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 24
      call $fn_209
      drop
      local.get 23
      call $fn_209
      drop
      local.get 22
      call $fn_209
      drop
      local.get 21
      call $fn_209
      drop
      local.get 20
      call $fn_209
      drop
      local.get 19
      call $fn_209
      drop
      local.get 2
      call $fn_209
      drop
      block  ;; label = @2
        local.get 4
        i32.load offset=20
        if  ;; label = @3
          local.get 4
          local.set 0
          br 1 (;@2;)
        end
        local.get 4
        i32.const 893264
        i32.store
        local.get 4
        i32.load offset=8
        local.set 1
        i32.const 0
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 1
        if  ;; label = @3
          local.get 1
          call $free
        end
        local.get 4
        call $free
      end
      local.get 8
      i32.const 112
      i32.add
      global.set 0
      local.get 0
      return
    end
    call $fn_407
    unreachable)

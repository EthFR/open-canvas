  ;; Function 11293
  ;; Public source: portable::lowp::check_decal_mask(SkRasterPipelineStage*, unsigned long, unsigned long, unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8], unsigned short vector[8]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 819
  (func $fn_11293 (type 14) (param i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=4
    v128.load align=1
    local.tee 11
    local.get 3
    v128.and
    local.get 11
    local.get 4
    v128.and
    local.get 11
    local.get 5
    v128.and
    local.get 11
    local.get 6
    v128.and
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 14))

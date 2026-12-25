  ;; Function 11530
  ;; Public source: skia::textlayout::FontCollection::enableFontFallback() | modules/skparagraph/src/FontCollection.cpp | match: exact
  ;; Exports: Ve = pencil_font_collection_enable_font_fallback
  (func $pencil_font_collection_enable_font_fallback (type 0) (param $font_collection i32)
    local.get $font_collection
    i32.load8_u offset=20
    i32.eqz
    if  ;; label = @1
      local.get $font_collection
      i32.const 1
      i32.store8 offset=20
      local.get $font_collection
      call $fn_3089
    end)

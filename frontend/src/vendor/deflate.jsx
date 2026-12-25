import { $Ke, Cqe, GKe, JKe, KKe, Sqe, XKe, a8, aqe, bqe, c8, cqe, d8, f8, fqe, gqe, hqe, i8, iqe, l8, mqe, nqe, o8, oqe, pqe, qKe, rqe, u8, uqe, vqe, xqe, yqe } from "../runtime.js";

var wqe = (e, t, n, r) => {
  let i = t * 2,
    a = n * 2;
  return e[i] < e[a] || e[i] === e[a] && r[t] <= r[n];
};
var Tqe = (e, t, n) => {
  let r = e.heap[n],
    i = n << 1;
  for (; i <= e.heap_len && (i < e.heap_len && wqe(t, e.heap[i + 1], e.heap[i], e.depth) && i++, !wqe(t, r, e.heap[i], e.depth));) e.heap[n] = e.heap[i], n = i, i <<= 1;
  e.heap[n] = r;
};
var Eqe = (e, t, n) => {
  let r,
    i,
    a = 0,
    o,
    s;
  if (e.sym_next !== 0) do r = e.pending_buf[e.sym_buf + a++] & 255, r += (e.pending_buf[e.sym_buf + a++] & 255) << 8, i = e.pending_buf[e.sym_buf + a++], r === 0 ? f8(e, i, t) : (o = c8[i], f8(e, o + XKe + 1, t), s = oqe[o], s !== 0 && (i -= uqe[o], d8(e, i, s)), r--, o = gqe(r), f8(e, o, n), s = i8[o], s !== 0 && (r -= l8[o], d8(e, r, s))); while (a < e.sym_next);
  f8(e, nqe, t);
};
var Dqe = (e, t) => {
  let n = t.dyn_tree,
    r = t.stat_desc.static_tree,
    i = t.stat_desc.has_stree,
    a = t.stat_desc.elems,
    o,
    s,
    c = -1,
    l;
  for (e.heap_len = 0, e.heap_max = $Ke, o = 0; o < a; o++) n[o * 2] === 0 ? n[o * 2 + 1] = 0 : (e.heap[++e.heap_len] = c = o, e.depth[o] = 0);
  for (; e.heap_len < 2;) l = e.heap[++e.heap_len] = c < 2 ? ++c : 0, n[l * 2] = 1, e.depth[l] = 0, e.opt_len--, i && (e.static_len -= r[l * 2 + 1]);
  for (t.max_code = c, o = e.heap_len >> 1; o >= 1; o--) Tqe(e, n, o);
  l = a;
  do o = e.heap[1], e.heap[1] = e.heap[e.heap_len--], Tqe(e, n, 1), s = e.heap[1], e.heap[--e.heap_max] = o, e.heap[--e.heap_max] = s, n[l * 2] = n[o * 2] + n[s * 2], e.depth[l] = (e.depth[o] >= e.depth[s] ? e.depth[o] : e.depth[s]) + 1, n[o * 2 + 1] = n[s * 2 + 1] = l, e.heap[1] = l++, Tqe(e, n, 1); while (e.heap_len >= 2);
  e.heap[--e.heap_max] = e.heap[1], yqe(e, t), bqe(n, c, e.bl_count);
};
var Oqe = (e, t, n) => {
  let r,
    i = -1,
    a,
    o = t[1],
    s = 0,
    c = 7,
    l = 4;
  for (o === 0 && (c = 138, l = 3), t[(n + 1) * 2 + 1] = 65535, r = 0; r <= n; r++) a = o, o = t[(r + 1) * 2 + 1], ++s < c && a === o || (s < l ? e.bl_tree[a * 2] += s : a === 0 ? s <= 10 ? e.bl_tree[34]++ : e.bl_tree[36]++ : (a !== i && e.bl_tree[a * 2]++, e.bl_tree[32]++), s = 0, i = a, o === 0 ? (c = 138, l = 3) : a === o ? (c = 6, l = 3) : (c = 7, l = 4));
};
var kqe = (e, t, n) => {
  let r,
    i = -1,
    a,
    o = t[1],
    s = 0,
    c = 7,
    l = 4;
  for (o === 0 && (c = 138, l = 3), r = 0; r <= n; r++) if (a = o, o = t[(r + 1) * 2 + 1], !(++s < c && a === o)) {
    if (s < l) do f8(e, a, e.bl_tree); while (--s !== 0);else a === 0 ? s <= 10 ? (f8(e, iqe, e.bl_tree), d8(e, s - 3, 3)) : (f8(e, aqe, e.bl_tree), d8(e, s - 11, 7)) : (a !== i && (f8(e, a, e.bl_tree), s--), f8(e, rqe, e.bl_tree), d8(e, s - 3, 2));
    s = 0, i = a, o === 0 ? (c = 138, l = 3) : a === o ? (c = 6, l = 3) : (c = 7, l = 4);
  }
};
var Aqe = e => {
  let t;
  for (Oqe(e, e.dyn_ltree, e.l_desc.max_code), Oqe(e, e.dyn_dtree, e.d_desc.max_code), Dqe(e, e.bl_desc), t = 18; t >= 3 && e.bl_tree[cqe[t] * 2 + 1] === 0; t--);
  return e.opt_len += 3 * (t + 1) + 5 + 5 + 4, t;
};
var jqe = (e, t, n, r) => {
  let i;
  for (d8(e, t - 257, 5), d8(e, n - 1, 5), d8(e, r - 4, 4), i = 0; i < r; i++) d8(e, e.bl_tree[cqe[i] * 2 + 1], 3);
  kqe(e, e.dyn_ltree, t - 1), kqe(e, e.dyn_dtree, n - 1);
};
var Mqe = e => {
  let t = 0xf3ffc07f,
    n = 0;
  for (; n <= 31; n++, t >>>= 1) if (t & 1 && e.dyn_ltree[n * 2] !== 0) return KKe;
  if (e.dyn_ltree[18] !== 0 || e.dyn_ltree[20] !== 0 || e.dyn_ltree[26] !== 0) return qKe;
  for (n = 32; n < XKe; n++) if (e.dyn_ltree[n * 2] !== 0) return qKe;
  return KKe;
};
var Nqe = false;
var Pqe = e => {
  Nqe ||= (xqe(), true), e.l_desc = new hqe(e.dyn_ltree, fqe), e.d_desc = new hqe(e.dyn_dtree, pqe), e.bl_desc = new hqe(e.bl_tree, mqe), e.bi_buf = 0, e.bi_valid = 0, Sqe(e);
};
var Fqe = (e, t, n, r) => {
  d8(e, +!!r, 3), Cqe(e), u8(e, n), u8(e, ~n), n && e.pending_buf.set(e.window.subarray(t, t + n), e.pending), e.pending += n;
};
var Iqe = {
  _tr_init: Pqe,
  _tr_stored_block: Fqe,
  _tr_flush_block: (e, t, n, r) => {
    let i,
      a,
      o = 0;
    e.level > 0 ? (e.strm.data_type === JKe && (e.strm.data_type = Mqe(e)), Dqe(e, e.l_desc), Dqe(e, e.d_desc), o = Aqe(e), i = e.opt_len + 3 + 7 >>> 3, a = e.static_len + 3 + 7 >>> 3, a <= i && (i = a)) : i = a = n + 5, n + 4 <= i && t !== -1 ? Fqe(e, t, n, r) : e.strategy === GKe || a === i ? (d8(e, 2 + +!!r, 3), Eqe(e, a8, o8)) : (d8(e, 4 + +!!r, 3), jqe(e, e.l_desc.max_code + 1, e.d_desc.max_code + 1, o + 1), Eqe(e, e.dyn_ltree, e.dyn_dtree)), Sqe(e), r && Cqe(e);
  },
  _tr_tally: (e, t, n) => (e.pending_buf[e.sym_buf + e.sym_next++] = t, e.pending_buf[e.sym_buf + e.sym_next++] = t >> 8, e.pending_buf[e.sym_buf + e.sym_next++] = n, t === 0 ? e.dyn_ltree[n * 2]++ : (e.matches++, t--, e.dyn_ltree[(c8[n] + XKe + 1) * 2]++, e.dyn_dtree[gqe(t) * 2]++), e.sym_next === e.sym_end),
  _tr_align: e => {
    d8(e, 2, 3), f8(e, nqe, a8), vqe(e);
  }
};
var p8 = (e, t, n, r) => {
  let i = e & 65535,
    a = e >>> 16 & 65535,
    o = 0;
  for (; n !== 0;) {
    o = n > 2e3 ? 2e3 : n, n -= o;
    do i = i + t[r++] | 0, a = a + i | 0; while (--o);
    i %= 65521, a %= 65521;
  }
  return i | a << 16;
};
var Lqe = new Uint32Array((() => {
  let e,
    t = [];
  for (var n = 0; n < 256; n++) {
    e = n;
    for (var r = 0; r < 8; r++) e = e & 1 ? 0xedb88320 ^ e >>> 1 : e >>> 1;
    t[n] = e;
  }
  return t;
})());
var m8 = (e, t, n, r) => {
  let i = Lqe,
    a = r + n;
  e ^= -1;
  for (let n = r; n < a; n++) e = e >>> 8 ^ i[(e ^ t[n]) & 255];
  return e ^ -1;
};
var h8 = {
  2: `need dictionary`,
  1: `stream end`,
  0: ``,
  "-1": `file error`,
  "-2": `stream error`,
  "-3": `data error`,
  "-4": `insufficient memory`,
  "-5": `buffer error`,
  "-6": `incompatible version`
};
var g8 = {
  Z_NO_FLUSH: 0,
  Z_PARTIAL_FLUSH: 1,
  Z_SYNC_FLUSH: 2,
  Z_FULL_FLUSH: 3,
  Z_FINISH: 4,
  Z_BLOCK: 5,
  Z_TREES: 6,
  Z_OK: 0,
  Z_STREAM_END: 1,
  Z_NEED_DICT: 2,
  Z_ERRNO: -1,
  Z_STREAM_ERROR: -2,
  Z_DATA_ERROR: -3,
  Z_MEM_ERROR: -4,
  Z_BUF_ERROR: -5,
  Z_NO_COMPRESSION: 0,
  Z_BEST_SPEED: 1,
  Z_BEST_COMPRESSION: 9,
  Z_DEFAULT_COMPRESSION: -1,
  Z_FILTERED: 1,
  Z_HUFFMAN_ONLY: 2,
  Z_RLE: 3,
  Z_FIXED: 4,
  Z_DEFAULT_STRATEGY: 0,
  Z_BINARY: 0,
  Z_TEXT: 1,
  Z_UNKNOWN: 2,
  Z_DEFLATED: 8
};
var {
  _tr_init: Rqe,
  _tr_stored_block: zqe,
  _tr_flush_block: Bqe,
  _tr_tally: _8,
  _tr_align: Vqe
} = Iqe;
var {
  Z_NO_FLUSH: v8,
  Z_PARTIAL_FLUSH: Hqe,
  Z_FULL_FLUSH: Uqe,
  Z_FINISH: y8,
  Z_BLOCK: Wqe,
  Z_OK: b8,
  Z_STREAM_END: Gqe,
  Z_STREAM_ERROR: x8,
  Z_DATA_ERROR: Kqe,
  Z_BUF_ERROR: qqe,
  Z_DEFAULT_COMPRESSION: Jqe,
  Z_FILTERED: Yqe,
  Z_HUFFMAN_ONLY: S8,
  Z_RLE: Xqe,
  Z_FIXED: Zqe,
  Z_DEFAULT_STRATEGY: Qqe,
  Z_UNKNOWN: $qe,
  Z_DEFLATED: C8
} = g8;
var eJe = 9;
var tJe = 15;
var nJe = 8;
var rJe = 573;
var w8 = 3;
var T8 = 258;
var E8 = 262;
var iJe = 32;
var D8 = 42;
var aJe = 57;
var oJe = 69;
var sJe = 73;
var cJe = 91;
var lJe = 103;
var O8 = 113;
var k8 = 666;
var A8 = 1;
var j8 = 2;
var M8 = 3;
var N8 = 4;
var uJe = 3;
var P8 = (e, t) => (e.msg = h8[t], t);
var dJe = e => e * 2 - (e > 4 ? 9 : 0);
var F8 = e => {
  let t = e.length;
  for (; --t >= 0;) e[t] = 0;
};
var fJe = e => {
  let t,
    n,
    r,
    i = e.w_size;
  t = e.hash_size, r = t;
  do n = e.head[--r], e.head[r] = n >= i ? n - i : 0; while (--t);
  t = i, r = t;
  do n = e.prev[--r], e.prev[r] = n >= i ? n - i : 0; while (--t);
};
var I8 = (e, t, n) => (t << e.hash_shift ^ n) & e.hash_mask;
var L8 = e => {
  let t = e.state,
    n = t.pending;
  n > e.avail_out && (n = e.avail_out), n !== 0 && (e.output.set(t.pending_buf.subarray(t.pending_out, t.pending_out + n), e.next_out), e.next_out += n, t.pending_out += n, e.total_out += n, e.avail_out -= n, t.pending -= n, t.pending === 0 && (t.pending_out = 0));
};
var R8 = (e, t) => {
  Bqe(e, e.block_start >= 0 ? e.block_start : -1, e.strstart - e.block_start, t), e.block_start = e.strstart, L8(e.strm);
};
var z8 = (e, t) => {
  e.pending_buf[e.pending++] = t;
};
var B8 = (e, t) => {
  e.pending_buf[e.pending++] = t >>> 8 & 255, e.pending_buf[e.pending++] = t & 255;
};
var pJe = (e, t, n, r) => {
  let i = e.avail_in;
  return i > r && (i = r), i === 0 ? 0 : (e.avail_in -= i, t.set(e.input.subarray(e.next_in, e.next_in + i), n), e.state.wrap === 1 ? e.adler = p8(e.adler, t, i, n) : e.state.wrap === 2 && (e.adler = m8(e.adler, t, i, n)), e.next_in += i, e.total_in += i, i);
};
var mJe = (e, t) => {
  let n = e.max_chain_length,
    r = e.strstart,
    i,
    a,
    o = e.prev_length,
    s = e.nice_match,
    c = e.strstart > e.w_size - E8 ? e.strstart - (e.w_size - E8) : 0,
    l = e.window,
    u = e.w_mask,
    d = e.prev,
    f = e.strstart + T8,
    p = l[r + o - 1],
    m = l[r + o];
  e.prev_length >= e.good_match && (n >>= 2), s > e.lookahead && (s = e.lookahead);
  do if (i = t, l[i + o] === m && l[i + o - 1] === p && l[i] === l[r] && l[++i] === l[r + 1]) {
    r += 2, i++;
    do ; while (l[++r] === l[++i] && l[++r] === l[++i] && l[++r] === l[++i] && l[++r] === l[++i] && l[++r] === l[++i] && l[++r] === l[++i] && l[++r] === l[++i] && l[++r] === l[++i] && r < f);
    if (a = T8 - (f - r), r = f - T8, a > o) {
      if (e.match_start = t, o = a, a >= s) break;
      p = l[r + o - 1], m = l[r + o];
    }
  } while ((t = d[t & u]) > c && --n !== 0);
  return o <= e.lookahead ? o : e.lookahead;
};
var V8 = e => {
  let t = e.w_size,
    n,
    r,
    i;
  do {
    if (r = e.window_size - e.lookahead - e.strstart, e.strstart >= t + (t - E8) && (e.window.set(e.window.subarray(t, t + t - r), 0), e.match_start -= t, e.strstart -= t, e.block_start -= t, e.insert > e.strstart && (e.insert = e.strstart), fJe(e), r += t), e.strm.avail_in === 0) break;
    if (n = pJe(e.strm, e.window, e.strstart + e.lookahead, r), e.lookahead += n, e.lookahead + e.insert >= w8) for (i = e.strstart - e.insert, e.ins_h = e.window[i], e.ins_h = I8(e, e.ins_h, e.window[i + 1]); e.insert && (e.ins_h = I8(e, e.ins_h, e.window[i + w8 - 1]), e.prev[i & e.w_mask] = e.head[e.ins_h], e.head[e.ins_h] = i, i++, e.insert--, !(e.lookahead + e.insert < w8)););
  } while (e.lookahead < E8 && e.strm.avail_in !== 0);
};
var hJe = (e, t) => {
  let n = e.pending_buf_size - 5 > e.w_size ? e.w_size : e.pending_buf_size - 5,
    r,
    i,
    a,
    o = 0,
    s = e.strm.avail_in;
  do {
    if (r = 65535, a = e.bi_valid + 42 >> 3, e.strm.avail_out < a || (a = e.strm.avail_out - a, i = e.strstart - e.block_start, r > i + e.strm.avail_in && (r = i + e.strm.avail_in), r > a && (r = a), r < n && (r === 0 && t !== y8 || t === v8 || r !== i + e.strm.avail_in))) break;
    o = +(t === y8 && r === i + e.strm.avail_in), zqe(e, 0, 0, o), e.pending_buf[e.pending - 4] = r, e.pending_buf[e.pending - 3] = r >> 8, e.pending_buf[e.pending - 2] = ~r, e.pending_buf[e.pending - 1] = ~r >> 8, L8(e.strm), i && (i > r && (i = r), e.strm.output.set(e.window.subarray(e.block_start, e.block_start + i), e.strm.next_out), e.strm.next_out += i, e.strm.avail_out -= i, e.strm.total_out += i, e.block_start += i, r -= i), r && (pJe(e.strm, e.strm.output, e.strm.next_out, r), e.strm.next_out += r, e.strm.avail_out -= r, e.strm.total_out += r);
  } while (o === 0);
  return s -= e.strm.avail_in, s && (s >= e.w_size ? (e.matches = 2, e.window.set(e.strm.input.subarray(e.strm.next_in - e.w_size, e.strm.next_in), 0), e.strstart = e.w_size, e.insert = e.strstart) : (e.window_size - e.strstart <= s && (e.strstart -= e.w_size, e.window.set(e.window.subarray(e.w_size, e.w_size + e.strstart), 0), e.matches < 2 && e.matches++, e.insert > e.strstart && (e.insert = e.strstart)), e.window.set(e.strm.input.subarray(e.strm.next_in - s, e.strm.next_in), e.strstart), e.strstart += s, e.insert += s > e.w_size - e.insert ? e.w_size - e.insert : s), e.block_start = e.strstart), e.high_water < e.strstart && (e.high_water = e.strstart), o ? N8 : t !== v8 && t !== y8 && e.strm.avail_in === 0 && e.strstart === e.block_start ? j8 : (a = e.window_size - e.strstart, e.strm.avail_in > a && e.block_start >= e.w_size && (e.block_start -= e.w_size, e.strstart -= e.w_size, e.window.set(e.window.subarray(e.w_size, e.w_size + e.strstart), 0), e.matches < 2 && e.matches++, a += e.w_size, e.insert > e.strstart && (e.insert = e.strstart)), a > e.strm.avail_in && (a = e.strm.avail_in), a && (pJe(e.strm, e.window, e.strstart, a), e.strstart += a, e.insert += a > e.w_size - e.insert ? e.w_size - e.insert : a), e.high_water < e.strstart && (e.high_water = e.strstart), a = e.bi_valid + 42 >> 3, a = e.pending_buf_size - a > 65535 ? 65535 : e.pending_buf_size - a, n = a > e.w_size ? e.w_size : a, i = e.strstart - e.block_start, (i >= n || (i || t === y8) && t !== v8 && e.strm.avail_in === 0 && i <= a) && (r = i > a ? a : i, o = +(t === y8 && e.strm.avail_in === 0 && r === i), zqe(e, e.block_start, r, o), e.block_start += r, L8(e.strm)), o ? M8 : A8);
};
var gJe = (e, t) => {
  let n, r;
  for (;;) {
    if (e.lookahead < E8) {
      if (V8(e), e.lookahead < E8 && t === v8) return A8;
      if (e.lookahead === 0) break;
    }
    if (n = 0, e.lookahead >= w8 && (e.ins_h = I8(e, e.ins_h, e.window[e.strstart + w8 - 1]), n = e.prev[e.strstart & e.w_mask] = e.head[e.ins_h], e.head[e.ins_h] = e.strstart), n !== 0 && e.strstart - n <= e.w_size - E8 && (e.match_length = mJe(e, n)), e.match_length >= w8) {
      if (r = _8(e, e.strstart - e.match_start, e.match_length - w8), e.lookahead -= e.match_length, e.match_length <= e.max_lazy_match && e.lookahead >= w8) {
        e.match_length--;
        do e.strstart++, e.ins_h = I8(e, e.ins_h, e.window[e.strstart + w8 - 1]), n = e.prev[e.strstart & e.w_mask] = e.head[e.ins_h], e.head[e.ins_h] = e.strstart; while (--e.match_length !== 0);
        e.strstart++;
      } else e.strstart += e.match_length, e.match_length = 0, e.ins_h = e.window[e.strstart], e.ins_h = I8(e, e.ins_h, e.window[e.strstart + 1]);
    } else r = _8(e, 0, e.window[e.strstart]), e.lookahead--, e.strstart++;
    if (r && (R8(e, false), e.strm.avail_out === 0)) return A8;
  }
  return e.insert = e.strstart < 2 ? e.strstart : 2, t === y8 ? (R8(e, true), e.strm.avail_out === 0 ? M8 : N8) : e.sym_next && (R8(e, false), e.strm.avail_out === 0) ? A8 : j8;
};
var H8 = (e, t) => {
  let n, r, i;
  for (;;) {
    if (e.lookahead < E8) {
      if (V8(e), e.lookahead < E8 && t === v8) return A8;
      if (e.lookahead === 0) break;
    }
    if (n = 0, e.lookahead >= w8 && (e.ins_h = I8(e, e.ins_h, e.window[e.strstart + w8 - 1]), n = e.prev[e.strstart & e.w_mask] = e.head[e.ins_h], e.head[e.ins_h] = e.strstart), e.prev_length = e.match_length, e.prev_match = e.match_start, e.match_length = 2, n !== 0 && e.prev_length < e.max_lazy_match && e.strstart - n <= e.w_size - E8 && (e.match_length = mJe(e, n), e.match_length <= 5 && (e.strategy === Yqe || e.match_length === w8 && e.strstart - e.match_start > 4096) && (e.match_length = 2)), e.prev_length >= w8 && e.match_length <= e.prev_length) {
      i = e.strstart + e.lookahead - w8, r = _8(e, e.strstart - 1 - e.prev_match, e.prev_length - w8), e.lookahead -= e.prev_length - 1, e.prev_length -= 2;
      do ++e.strstart <= i && (e.ins_h = I8(e, e.ins_h, e.window[e.strstart + w8 - 1]), n = e.prev[e.strstart & e.w_mask] = e.head[e.ins_h], e.head[e.ins_h] = e.strstart); while (--e.prev_length !== 0);
      if (e.match_available = 0, e.match_length = 2, e.strstart++, r && (R8(e, false), e.strm.avail_out === 0)) return A8;
    } else if (e.match_available) {
      if (r = _8(e, 0, e.window[e.strstart - 1]), r && R8(e, false), e.strstart++, e.lookahead--, e.strm.avail_out === 0) return A8;
    } else e.match_available = 1, e.strstart++, e.lookahead--;
  }
  return e.match_available &&= (r = _8(e, 0, e.window[e.strstart - 1]), 0), e.insert = e.strstart < 2 ? e.strstart : 2, t === y8 ? (R8(e, true), e.strm.avail_out === 0 ? M8 : N8) : e.sym_next && (R8(e, false), e.strm.avail_out === 0) ? A8 : j8;
};
var _Je = (e, t) => {
  let n,
    r,
    i,
    a,
    o = e.window;
  for (;;) {
    if (e.lookahead <= T8) {
      if (V8(e), e.lookahead <= T8 && t === v8) return A8;
      if (e.lookahead === 0) break;
    }
    if (e.match_length = 0, e.lookahead >= w8 && e.strstart > 0 && (i = e.strstart - 1, r = o[i], r === o[++i] && r === o[++i] && r === o[++i])) {
      a = e.strstart + T8;
      do ; while (r === o[++i] && r === o[++i] && r === o[++i] && r === o[++i] && r === o[++i] && r === o[++i] && r === o[++i] && r === o[++i] && i < a);
      e.match_length = T8 - (a - i), e.match_length > e.lookahead && (e.match_length = e.lookahead);
    }
    if (e.match_length >= w8 ? (n = _8(e, 1, e.match_length - w8), e.lookahead -= e.match_length, e.strstart += e.match_length, e.match_length = 0) : (n = _8(e, 0, e.window[e.strstart]), e.lookahead--, e.strstart++), n && (R8(e, false), e.strm.avail_out === 0)) return A8;
  }
  return e.insert = 0, t === y8 ? (R8(e, true), e.strm.avail_out === 0 ? M8 : N8) : e.sym_next && (R8(e, false), e.strm.avail_out === 0) ? A8 : j8;
};
var vJe = (e, t) => {
  let n;
  for (;;) {
    if (e.lookahead === 0 && (V8(e), e.lookahead === 0)) {
      if (t === v8) return A8;
      break;
    }
    if (e.match_length = 0, n = _8(e, 0, e.window[e.strstart]), e.lookahead--, e.strstart++, n && (R8(e, false), e.strm.avail_out === 0)) return A8;
  }
  return e.insert = 0, t === y8 ? (R8(e, true), e.strm.avail_out === 0 ? M8 : N8) : e.sym_next && (R8(e, false), e.strm.avail_out === 0) ? A8 : j8;
};
function U8(e, t, n, r, i) {
  this.good_length = e, this.max_lazy = t, this.nice_length = n, this.max_chain = r, this.func = i;
}

var W8 = [new U8(0, 0, 0, 0, hJe), new U8(4, 4, 8, 4, gJe), new U8(4, 5, 16, 8, gJe), new U8(4, 6, 32, 32, gJe), new U8(4, 4, 16, 16, H8), new U8(8, 16, 32, 32, H8), new U8(8, 16, 128, 128, H8), new U8(8, 32, 128, 256, H8), new U8(32, 128, 258, 1024, H8), new U8(32, 258, 258, 4096, H8)];
var yJe = e => {
  e.window_size = 2 * e.w_size, F8(e.head), e.max_lazy_match = W8[e.level].max_lazy, e.good_match = W8[e.level].good_length, e.nice_match = W8[e.level].nice_length, e.max_chain_length = W8[e.level].max_chain, e.strstart = 0, e.block_start = 0, e.lookahead = 0, e.insert = 0, e.match_length = e.prev_length = 2, e.match_available = 0, e.ins_h = 0;
};
function bJe() {
  this.strm = null, this.status = 0, this.pending_buf = null, this.pending_buf_size = 0, this.pending_out = 0, this.pending = 0, this.wrap = 0, this.gzhead = null, this.gzindex = 0, this.method = C8, this.last_flush = -1, this.w_size = 0, this.w_bits = 0, this.w_mask = 0, this.window = null, this.window_size = 0, this.prev = null, this.head = null, this.ins_h = 0, this.hash_size = 0, this.hash_bits = 0, this.hash_mask = 0, this.hash_shift = 0, this.block_start = 0, this.match_length = 0, this.prev_match = 0, this.match_available = 0, this.strstart = 0, this.match_start = 0, this.lookahead = 0, this.prev_length = 0, this.max_chain_length = 0, this.max_lazy_match = 0, this.level = 0, this.strategy = 0, this.good_match = 0, this.nice_match = 0, this.dyn_ltree = new Uint16Array(rJe * 2), this.dyn_dtree = new Uint16Array(122), this.bl_tree = new Uint16Array(78), F8(this.dyn_ltree), F8(this.dyn_dtree), F8(this.bl_tree), this.l_desc = null, this.d_desc = null, this.bl_desc = null, this.bl_count = new Uint16Array(16), this.heap = new Uint16Array(573), F8(this.heap), this.heap_len = 0, this.heap_max = 0, this.depth = new Uint16Array(573), F8(this.depth), this.sym_buf = 0, this.lit_bufsize = 0, this.sym_next = 0, this.sym_end = 0, this.opt_len = 0, this.static_len = 0, this.matches = 0, this.insert = 0, this.bi_buf = 0, this.bi_valid = 0;
}

var G8 = e => {
  if (!e) return 1;
  let t = e.state;
  return +(!t || t.strm !== e || t.status !== D8 && t.status !== aJe && t.status !== oJe && t.status !== sJe && t.status !== cJe && t.status !== lJe && t.status !== O8 && t.status !== k8);
};
var xJe = e => {
  if (G8(e)) return P8(e, x8);
  e.total_in = e.total_out = 0, e.data_type = $qe;
  let t = e.state;
  return t.pending = 0, t.pending_out = 0, t.wrap < 0 && (t.wrap = -t.wrap), t.status = t.wrap === 2 ? aJe : t.wrap ? D8 : O8, e.adler = t.wrap === 2 ? 0 : 1, t.last_flush = -2, Rqe(t), b8;
};
var SJe = e => {
  let t = xJe(e);
  return t === b8 && yJe(e.state), t;
};
var CJe = (e, t) => G8(e) || e.state.wrap !== 2 ? x8 : (e.state.gzhead = t, b8);
var wJe = (e, t, n, r, i, a) => {
  if (!e) return x8;
  let o = 1;
  if (t === Jqe && (t = 6), r < 0 ? (o = 0, r = -r) : r > 15 && (o = 2, r -= 16), i < 1 || i > eJe || n !== C8 || r < 8 || r > 15 || t < 0 || t > 9 || a < 0 || a > Zqe || r === 8 && o !== 1) return P8(e, x8);
  r === 8 && (r = 9);
  let s = new bJe();
  return e.state = s, s.strm = e, s.status = D8, s.wrap = o, s.gzhead = null, s.w_bits = r, s.w_size = 1 << s.w_bits, s.w_mask = s.w_size - 1, s.hash_bits = i + 7, s.hash_size = 1 << s.hash_bits, s.hash_mask = s.hash_size - 1, s.hash_shift = ~~((s.hash_bits + w8 - 1) / w8), s.window = new Uint8Array(s.w_size * 2), s.head = new Uint16Array(s.hash_size), s.prev = new Uint16Array(s.w_size), s.lit_bufsize = 1 << i + 6, s.pending_buf_size = s.lit_bufsize * 4, s.pending_buf = new Uint8Array(s.pending_buf_size), s.sym_buf = s.lit_bufsize, s.sym_end = (s.lit_bufsize - 1) * 3, s.level = t, s.strategy = a, s.method = n, SJe(e);
};
var K8 = {
  deflateInit: (e, t) => wJe(e, t, C8, tJe, nJe, Qqe),
  deflateInit2: wJe,
  deflateReset: SJe,
  deflateResetKeep: xJe,
  deflateSetHeader: CJe,
  deflate: (e, t) => {
    if (G8(e) || t > Wqe || t < 0) return e ? P8(e, x8) : x8;
    let n = e.state;
    if (!e.output || e.avail_in !== 0 && !e.input || n.status === k8 && t !== y8) return P8(e, e.avail_out === 0 ? qqe : x8);
    let r = n.last_flush;
    if (n.last_flush = t, n.pending !== 0) {
      if (L8(e), e.avail_out === 0) return n.last_flush = -1, b8;
    } else if (e.avail_in === 0 && dJe(t) <= dJe(r) && t !== y8) return P8(e, qqe);
    if (n.status === k8 && e.avail_in !== 0) return P8(e, qqe);
    if (n.status === D8 && n.wrap === 0 && (n.status = O8), n.status === D8) {
      let t = C8 + (n.w_bits - 8 << 4) << 8,
        r = -1;
      if (r = n.strategy >= S8 || n.level < 2 ? 0 : n.level < 6 ? 1 : n.level === 6 ? 2 : 3, t |= r << 6, n.strstart !== 0 && (t |= iJe), t += 31 - t % 31, B8(n, t), n.strstart !== 0 && (B8(n, e.adler >>> 16), B8(n, e.adler & 65535)), e.adler = 1, n.status = O8, L8(e), n.pending !== 0) return n.last_flush = -1, b8;
    }
    if (n.status === aJe) {
      if (e.adler = 0, z8(n, 31), z8(n, 139), z8(n, 8), n.gzhead) z8(n, +!!n.gzhead.text + (n.gzhead.hcrc ? 2 : 0) + (n.gzhead.extra ? 4 : 0) + (n.gzhead.name ? 8 : 0) + (n.gzhead.comment ? 16 : 0)), z8(n, n.gzhead.time & 255), z8(n, n.gzhead.time >> 8 & 255), z8(n, n.gzhead.time >> 16 & 255), z8(n, n.gzhead.time >> 24 & 255), z8(n, n.level === 9 ? 2 : n.strategy >= S8 || n.level < 2 ? 4 : 0), z8(n, n.gzhead.os & 255), n.gzhead.extra && n.gzhead.extra.length && (z8(n, n.gzhead.extra.length & 255), z8(n, n.gzhead.extra.length >> 8 & 255)), n.gzhead.hcrc && (e.adler = m8(e.adler, n.pending_buf, n.pending, 0)), n.gzindex = 0, n.status = oJe;else if (z8(n, 0), z8(n, 0), z8(n, 0), z8(n, 0), z8(n, 0), z8(n, n.level === 9 ? 2 : n.strategy >= S8 || n.level < 2 ? 4 : 0), z8(n, uJe), n.status = O8, L8(e), n.pending !== 0) return n.last_flush = -1, b8;
    }
    if (n.status === oJe) {
      if (n.gzhead.extra) {
        let t = n.pending,
          r = (n.gzhead.extra.length & 65535) - n.gzindex;
        for (; n.pending + r > n.pending_buf_size;) {
          let i = n.pending_buf_size - n.pending;
          if (n.pending_buf.set(n.gzhead.extra.subarray(n.gzindex, n.gzindex + i), n.pending), n.pending = n.pending_buf_size, n.gzhead.hcrc && n.pending > t && (e.adler = m8(e.adler, n.pending_buf, n.pending - t, t)), n.gzindex += i, L8(e), n.pending !== 0) return n.last_flush = -1, b8;
          t = 0, r -= i;
        }
        let i = new Uint8Array(n.gzhead.extra);
        n.pending_buf.set(i.subarray(n.gzindex, n.gzindex + r), n.pending), n.pending += r, n.gzhead.hcrc && n.pending > t && (e.adler = m8(e.adler, n.pending_buf, n.pending - t, t)), n.gzindex = 0;
      }
      n.status = sJe;
    }
    if (n.status === sJe) {
      if (n.gzhead.name) {
        let t = n.pending,
          r;
        do {
          if (n.pending === n.pending_buf_size) {
            if (n.gzhead.hcrc && n.pending > t && (e.adler = m8(e.adler, n.pending_buf, n.pending - t, t)), L8(e), n.pending !== 0) return n.last_flush = -1, b8;
            t = 0;
          }
          r = n.gzindex < n.gzhead.name.length ? n.gzhead.name.charCodeAt(n.gzindex++) & 255 : 0, z8(n, r);
        } while (r !== 0);
        n.gzhead.hcrc && n.pending > t && (e.adler = m8(e.adler, n.pending_buf, n.pending - t, t)), n.gzindex = 0;
      }
      n.status = cJe;
    }
    if (n.status === cJe) {
      if (n.gzhead.comment) {
        let t = n.pending,
          r;
        do {
          if (n.pending === n.pending_buf_size) {
            if (n.gzhead.hcrc && n.pending > t && (e.adler = m8(e.adler, n.pending_buf, n.pending - t, t)), L8(e), n.pending !== 0) return n.last_flush = -1, b8;
            t = 0;
          }
          r = n.gzindex < n.gzhead.comment.length ? n.gzhead.comment.charCodeAt(n.gzindex++) & 255 : 0, z8(n, r);
        } while (r !== 0);
        n.gzhead.hcrc && n.pending > t && (e.adler = m8(e.adler, n.pending_buf, n.pending - t, t));
      }
      n.status = lJe;
    }
    if (n.status === lJe) {
      if (n.gzhead.hcrc) {
        if (n.pending + 2 > n.pending_buf_size && (L8(e), n.pending !== 0)) return n.last_flush = -1, b8;
        z8(n, e.adler & 255), z8(n, e.adler >> 8 & 255), e.adler = 0;
      }
      if (n.status = O8, L8(e), n.pending !== 0) return n.last_flush = -1, b8;
    }
    if (e.avail_in !== 0 || n.lookahead !== 0 || t !== v8 && n.status !== k8) {
      let r = n.level === 0 ? hJe(n, t) : n.strategy === S8 ? vJe(n, t) : n.strategy === Xqe ? _Je(n, t) : W8[n.level].func(n, t);
      if ((r === M8 || r === N8) && (n.status = k8), r === A8 || r === M8) return e.avail_out === 0 && (n.last_flush = -1), b8;
      if (r === j8 && (t === Hqe ? Vqe(n) : t !== Wqe && (zqe(n, 0, 0, false), t === Uqe && (F8(n.head), n.lookahead === 0 && (n.strstart = 0, n.block_start = 0, n.insert = 0))), L8(e), e.avail_out === 0)) return n.last_flush = -1, b8;
    }
    return t === y8 ? n.wrap <= 0 ? Gqe : (n.wrap === 2 ? (z8(n, e.adler & 255), z8(n, e.adler >> 8 & 255), z8(n, e.adler >> 16 & 255), z8(n, e.adler >> 24 & 255), z8(n, e.total_in & 255), z8(n, e.total_in >> 8 & 255), z8(n, e.total_in >> 16 & 255), z8(n, e.total_in >> 24 & 255)) : (B8(n, e.adler >>> 16), B8(n, e.adler & 65535)), L8(e), n.wrap > 0 && (n.wrap = -n.wrap), n.pending === 0 ? Gqe : b8) : b8;
  },
  deflateEnd: e => {
    if (G8(e)) return x8;
    let t = e.state.status;
    return e.state = null, t === O8 ? P8(e, Kqe) : b8;
  },
  deflateSetDictionary: (e, t) => {
    let n = t.length;
    if (G8(e)) return x8;
    let r = e.state,
      i = r.wrap;
    if (i === 2 || i === 1 && r.status !== D8 || r.lookahead) return x8;
    if (i === 1 && (e.adler = p8(e.adler, t, n, 0)), r.wrap = 0, n >= r.w_size) {
      i === 0 && (F8(r.head), r.strstart = 0, r.block_start = 0, r.insert = 0);
      let e = new Uint8Array(r.w_size);
      e.set(t.subarray(n - r.w_size, n), 0), t = e, n = r.w_size;
    }
    let a = e.avail_in,
      o = e.next_in,
      s = e.input;
    for (e.avail_in = n, e.next_in = 0, e.input = t, V8(r); r.lookahead >= w8;) {
      let e = r.strstart,
        t = r.lookahead - 2;
      do r.ins_h = I8(r, r.ins_h, r.window[e + w8 - 1]), r.prev[e & r.w_mask] = r.head[r.ins_h], r.head[r.ins_h] = e, e++; while (--t);
      r.strstart = e, r.lookahead = 2, V8(r);
    }
    return r.strstart += r.lookahead, r.block_start = r.strstart, r.insert = r.lookahead, r.lookahead = 0, r.match_length = r.prev_length = 2, r.match_available = 0, e.next_in = o, e.input = s, e.avail_in = a, r.wrap = i, b8;
  },
  deflateInfo: `pako deflate (from Nodeca project)`
};
var TJe = (e, t) => Object.prototype.hasOwnProperty.call(e, t);
var q8 = {
  assign: function (e) {
    let t = Array.prototype.slice.call(arguments, 1);
    for (; t.length;) {
      let n = t.shift();
      if (n) {
        if (typeof n != `object`) throw TypeError(n + `must be non-object`);
        for (let t in n) TJe(n, t) && (e[t] = n[t]);
      }
    }
    return e;
  },
  flattenChunks: e => {
    let t = 0;
    for (let n = 0, r = e.length; n < r; n++) t += e[n].length;
    let n = new Uint8Array(t);
    for (let t = 0, r = 0, i = e.length; t < i; t++) {
      let i = e[t];
      n.set(i, r), r += i.length;
    }
    return n;
  }
};
var EJe = true;
try {
  String.fromCharCode.apply(null, new Uint8Array(1));
} catch {
  EJe = false;
}
var J8 = new Uint8Array(256);
for (let e = 0; e < 256; e++) J8[e] = e >= 252 ? 6 : e >= 248 ? 5 : e >= 240 ? 4 : e >= 224 ? 3 : e >= 192 ? 2 : 1;
J8[254] = J8[254] = 1;
var DJe = e => {
  if (typeof TextEncoder == `function` && TextEncoder.prototype.encode) return new TextEncoder().encode(e);
  let t,
    n,
    r,
    i,
    a,
    o = e.length,
    s = 0;
  for (i = 0; i < o; i++) n = e.charCodeAt(i), (n & 64512) == 55296 && i + 1 < o && (r = e.charCodeAt(i + 1), (r & 64512) == 56320 && (n = 65536 + (n - 55296 << 10) + (r - 56320), i++)), s += n < 128 ? 1 : n < 2048 ? 2 : n < 65536 ? 3 : 4;
  for (t = new Uint8Array(s), a = 0, i = 0; a < s; i++) n = e.charCodeAt(i), (n & 64512) == 55296 && i + 1 < o && (r = e.charCodeAt(i + 1), (r & 64512) == 56320 && (n = 65536 + (n - 55296 << 10) + (r - 56320), i++)), n < 128 ? t[a++] = n : n < 2048 ? (t[a++] = 192 | n >>> 6, t[a++] = 128 | n & 63) : n < 65536 ? (t[a++] = 224 | n >>> 12, t[a++] = 128 | n >>> 6 & 63, t[a++] = 128 | n & 63) : (t[a++] = 240 | n >>> 18, t[a++] = 128 | n >>> 12 & 63, t[a++] = 128 | n >>> 6 & 63, t[a++] = 128 | n & 63);
  return t;
};
var OJe = (e, t) => {
  if (t < 65534 && e.subarray && EJe) return String.fromCharCode.apply(null, e.length === t ? e : e.subarray(0, t));
  let n = ``;
  for (let r = 0; r < t; r++) n += String.fromCharCode(e[r]);
  return n;
};
var Y8 = {
  string2buf: DJe,
  buf2string: (e, t) => {
    let n = t || e.length;
    if (typeof TextDecoder == `function` && TextDecoder.prototype.decode) return new TextDecoder().decode(e.subarray(0, t));
    let r,
      i,
      a = Array(n * 2);
    for (i = 0, r = 0; r < n;) {
      let t = e[r++];
      if (t < 128) {
        a[i++] = t;
        continue;
      }
      let o = J8[t];
      if (o > 4) a[i++] = 65533, r += o - 1;else {
        for (t &= o === 2 ? 31 : o === 3 ? 15 : 7; o > 1 && r < n;) t = t << 6 | e[r++] & 63, o--;
        o > 1 ? a[i++] = 65533 : t < 65536 ? a[i++] = t : (t -= 65536, a[i++] = 55296 | t >> 10 & 1023, a[i++] = 56320 | t & 1023);
      }
    }
    return OJe(a, i);
  },
  utf8border: (e, t) => {
    t ||= e.length, t > e.length && (t = e.length);
    let n = t - 1;
    for (; n >= 0 && (e[n] & 192) == 128;) n--;
    return n < 0 || n === 0 ? t : n + J8[e[n]] > t ? n : t;
  }
};
function kJe() {
  this.input = null, this.next_in = 0, this.avail_in = 0, this.total_in = 0, this.output = null, this.next_out = 0, this.avail_out = 0, this.total_out = 0, this.msg = ``, this.state = null, this.data_type = 2, this.adler = 0;
}

var AJe = kJe;
var jJe = Object.prototype.toString;
var {
  Z_NO_FLUSH: MJe,
  Z_SYNC_FLUSH: NJe,
  Z_FULL_FLUSH: PJe,
  Z_FINISH: FJe,
  Z_OK: X8,
  Z_STREAM_END: IJe,
  Z_DEFAULT_COMPRESSION: LJe,
  Z_DEFAULT_STRATEGY: RJe,
  Z_DEFLATED: zJe
} = g8;
function Z8(e) {
  this.options = q8.assign({
    level: LJe,
    method: zJe,
    chunkSize: 16384,
    windowBits: 15,
    memLevel: 8,
    strategy: RJe
  }, e || {});
  let t = this.options;
  t.raw && t.windowBits > 0 ? t.windowBits = -t.windowBits : t.gzip && t.windowBits > 0 && t.windowBits < 16 && (t.windowBits += 16), this.err = 0, this.msg = ``, this.ended = false, this.chunks = [], this.strm = new AJe(), this.strm.avail_out = 0;
  let n = K8.deflateInit2(this.strm, t.level, t.method, t.windowBits, t.memLevel, t.strategy);
  if (n !== X8) throw Error(h8[n]);
  if (t.header && K8.deflateSetHeader(this.strm, t.header), t.dictionary) {
    let e;
    if (e = typeof t.dictionary == `string` ? Y8.string2buf(t.dictionary) : jJe.call(t.dictionary) === `[object ArrayBuffer]` ? new Uint8Array(t.dictionary) : t.dictionary, n = K8.deflateSetDictionary(this.strm, e), n !== X8) throw Error(h8[n]);
    this._dict_set = true;
  }
}

Z8.prototype.push = function (e, t) {
  let n = this.strm,
    r = this.options.chunkSize,
    i,
    a;
  if (this.ended) return false;
  for (a = t === ~~t ? t : t === true ? FJe : MJe, n.input = typeof e == `string` ? Y8.string2buf(e) : jJe.call(e) === `[object ArrayBuffer]` ? new Uint8Array(e) : e, n.next_in = 0, n.avail_in = n.input.length;;) if (n.avail_out === 0 && (n.output = new Uint8Array(r), n.next_out = 0, n.avail_out = r), (a === NJe || a === PJe) && n.avail_out <= 6) this.onData(n.output.subarray(0, n.next_out)), n.avail_out = 0;else {
    if (i = K8.deflate(n, a), i === IJe) return n.next_out > 0 && this.onData(n.output.subarray(0, n.next_out)), i = K8.deflateEnd(this.strm), this.onEnd(i), this.ended = true, i === X8;
    if (n.avail_out === 0) this.onData(n.output);else if (a > 0 && n.next_out > 0) this.onData(n.output.subarray(0, n.next_out)), n.avail_out = 0;else if (n.avail_in === 0) break;
  }
  return true;
}, Z8.prototype.onData = function (e) {
  this.chunks.push(e);
}, Z8.prototype.onEnd = function (e) {
  e === X8 && (this.result = q8.flattenChunks(this.chunks)), this.chunks = [], this.err = e, this.msg = this.strm.msg;
};
function BJe(e, t) {
  let n = new Z8(t);
  if (n.push(e, true), n.err) throw n.msg || h8[n.err];
  return n.result;
}

function VJe(e, t) {
  return t ||= {}, t.raw = true, BJe(e, t);
}

function HJe(e, t) {
  return t ||= {}, t.gzip = true, BJe(e, t);
}

var UJe = {
  Deflate: Z8,
  deflate: BJe,
  deflateRaw: VJe,
  gzip: HJe,
  constants: g8
};
var Q8 = 16209;
var WJe = 16191;
var GJe = function (e, t) {
  let n,
    r,
    i,
    a,
    o,
    s,
    c,
    l,
    u,
    d,
    f,
    p,
    m,
    h,
    g,
    _,
    v,
    y,
    b,
    x,
    S,
    C,
    w,
    T,
    E = e.state;
  n = e.next_in, w = e.input, r = n + (e.avail_in - 5), i = e.next_out, T = e.output, a = i - (t - e.avail_out), o = i + (e.avail_out - 257), s = E.dmax, c = E.wsize, l = E.whave, u = E.wnext, d = E.window, f = E.hold, p = E.bits, m = E.lencode, h = E.distcode, g = (1 << E.lenbits) - 1, _ = (1 << E.distbits) - 1;
  e: do for (p < 15 && (f += w[n++] << p, p += 8, f += w[n++] << p, p += 8), v = m[f & g];;) {
    if (y = v >>> 24, f >>>= y, p -= y, y = v >>> 16 & 255, y === 0) T[i++] = v & 65535;else if (y & 16) for (b = v & 65535, y &= 15, y && (p < y && (f += w[n++] << p, p += 8), b += f & (1 << y) - 1, f >>>= y, p -= y), p < 15 && (f += w[n++] << p, p += 8, f += w[n++] << p, p += 8), v = h[f & _];;) {
      if (y = v >>> 24, f >>>= y, p -= y, y = v >>> 16 & 255, y & 16) {
        if (x = v & 65535, y &= 15, p < y && (f += w[n++] << p, p += 8, p < y && (f += w[n++] << p, p += 8)), x += f & (1 << y) - 1, x > s) {
          e.msg = `invalid distance too far back`, E.mode = Q8;
          break e;
        }
        if (f >>>= y, p -= y, y = i - a, x > y) {
          if (y = x - y, y > l && E.sane) {
            e.msg = `invalid distance too far back`, E.mode = Q8;
            break e;
          }
          if (S = 0, C = d, u === 0) {
            if (S += c - y, y < b) {
              b -= y;
              do T[i++] = d[S++]; while (--y);
              S = i - x, C = T;
            }
          } else if (u < y) {
            if (S += c + u - y, y -= u, y < b) {
              b -= y;
              do T[i++] = d[S++]; while (--y);
              if (S = 0, u < b) {
                y = u, b -= y;
                do T[i++] = d[S++]; while (--y);
                S = i - x, C = T;
              }
            }
          } else if (S += u - y, y < b) {
            b -= y;
            do T[i++] = d[S++]; while (--y);
            S = i - x, C = T;
          }
          for (; b > 2;) T[i++] = C[S++], T[i++] = C[S++], T[i++] = C[S++], b -= 3;
          b && (T[i++] = C[S++], b > 1 && (T[i++] = C[S++]));
        } else {
          S = i - x;
          do T[i++] = T[S++], T[i++] = T[S++], T[i++] = T[S++], b -= 3; while (b > 2);
          b && (T[i++] = T[S++], b > 1 && (T[i++] = T[S++]));
        }
      } else if (y & 64) {
        e.msg = `invalid distance code`, E.mode = Q8;
        break e;
      } else {
        v = h[(v & 65535) + (f & (1 << y) - 1)];
        continue;
      }
      break;
    } else if (!(y & 64)) {
      v = m[(v & 65535) + (f & (1 << y) - 1)];
      continue;
    } else if (y & 32) {
      E.mode = WJe;
      break e;
    } else {
      e.msg = `invalid literal/length code`, E.mode = Q8;
      break e;
    }
    break;
  } while (n < r && i < o);
  b = p >> 3, n -= b, p -= b << 3, f &= (1 << p) - 1, e.next_in = n, e.next_out = i, e.avail_in = n < r ? 5 + (r - n) : 5 - (n - r), e.avail_out = i < o ? 257 + (o - i) : 257 - (i - o), E.hold = f, E.bits = p;
};
var $8 = 15;
var KJe = 852;
var qJe = 592;
var JJe = 0;
var YJe = 1;
var XJe = 2;
var ZJe = new Uint16Array([3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59, 67, 83, 99, 115, 131, 163, 195, 227, 258, 0, 0]);
var QJe = new Uint8Array([16, 16, 16, 16, 16, 16, 16, 16, 17, 17, 17, 17, 18, 18, 18, 18, 19, 19, 19, 19, 20, 20, 20, 20, 21, 21, 21, 21, 16, 72, 78]);
var $Je = new Uint16Array([1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385, 513, 769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577, 0, 0]);
var eYe = new Uint8Array([16, 16, 16, 16, 17, 17, 18, 18, 19, 19, 20, 20, 21, 21, 22, 22, 23, 23, 24, 24, 25, 25, 26, 26, 27, 27, 28, 28, 29, 29, 64, 64]);
var ex = (e, t, n, r, i, a, o, s) => {
  let c = s.bits,
    l = 0,
    u = 0,
    d = 0,
    f = 0,
    p = 0,
    m = 0,
    h = 0,
    g = 0,
    _ = 0,
    v = 0,
    y,
    b,
    x,
    S,
    C,
    w = null,
    T,
    E = new Uint16Array(16),
    D = new Uint16Array(16),
    O = null,
    k,
    A,
    j;
  for (l = 0; l <= $8; l++) E[l] = 0;
  for (u = 0; u < r; u++) E[t[n + u]]++;
  for (p = c, f = $8; f >= 1 && E[f] === 0; f--);
  if (p > f && (p = f), f === 0) return i[a++] = 20971520, i[a++] = 20971520, s.bits = 1, 0;
  for (d = 1; d < f && E[d] === 0; d++);
  for (p < d && (p = d), g = 1, l = 1; l <= $8; l++) if (g <<= 1, g -= E[l], g < 0) return -1;
  if (g > 0 && (e === JJe || f !== 1)) return -1;
  for (D[1] = 0, l = 1; l < $8; l++) D[l + 1] = D[l] + E[l];
  for (u = 0; u < r; u++) t[n + u] !== 0 && (o[D[t[n + u]]++] = u);
  if (e === JJe ? (w = O = o, T = 20) : e === YJe ? (w = ZJe, O = QJe, T = 257) : (w = $Je, O = eYe, T = 0), v = 0, u = 0, l = d, C = a, m = p, h = 0, x = -1, _ = 1 << p, S = _ - 1, e === YJe && _ > KJe || e === XJe && _ > qJe) return 1;
  for (;;) {
    k = l - h, o[u] + 1 < T ? (A = 0, j = o[u]) : o[u] >= T ? (A = O[o[u] - T], j = w[o[u] - T]) : (A = 96, j = 0), y = 1 << l - h, b = 1 << m, d = b;
    do b -= y, i[C + (v >> h) + b] = k << 24 | A << 16 | j; while (b !== 0);
    for (y = 1 << l - 1; v & y;) y >>= 1;
    if (y === 0 ? v = 0 : (v &= y - 1, v += y), u++, --E[l] === 0) {
      if (l === f) break;
      l = t[n + o[u]];
    }
    if (l > p && (v & S) !== x) {
      for (h === 0 && (h = p), C += d, m = l - h, g = 1 << m; m + h < f && (g -= E[m + h], !(g <= 0));) m++, g <<= 1;
      if (_ += 1 << m, e === YJe && _ > KJe || e === XJe && _ > qJe) return 1;
      x = v & S, i[x] = p << 24 | m << 16 | C - a;
    }
  }
  return v !== 0 && (i[C + v] = l - h << 24 | 4194304), s.bits = p, 0;
};
var tYe = 0;
var nYe = 1;
var rYe = 2;
var {
  Z_FINISH: iYe,
  Z_BLOCK: aYe,
  Z_TREES: tx,
  Z_OK: nx,
  Z_STREAM_END: oYe,
  Z_NEED_DICT: sYe,
  Z_STREAM_ERROR: rx,
  Z_DATA_ERROR: cYe,
  Z_MEM_ERROR: lYe,
  Z_BUF_ERROR: uYe,
  Z_DEFLATED: dYe
} = g8;
var ix = 16180;
var fYe = 16181;
var pYe = 16182;
var mYe = 16183;
var hYe = 16184;
var gYe = 16185;
var _Ye = 16186;
var vYe = 16187;
var yYe = 16188;
var bYe = 16189;
var ax = 16190;
var ox = 16191;
var xYe = 16192;
var SYe = 16193;
var CYe = 16194;
var wYe = 16195;
var TYe = 16196;
var EYe = 16197;
var DYe = 16198;
var sx = 16199;
var cx = 16200;
var OYe = 16201;
var kYe = 16202;
var AYe = 16203;
var jYe = 16204;
var MYe = 16205;
var NYe = 16206;
var PYe = 16207;
var FYe = 16208;
var lx = 16209;
var IYe = 16210;
var LYe = 16211;
var RYe = 852;
var zYe = 592;
var BYe = 15;
var VYe = e => (e >>> 24 & 255) + (e >>> 8 & 65280) + ((e & 65280) << 8) + ((e & 255) << 24);
function HYe() {
  this.strm = null, this.mode = 0, this.last = false, this.wrap = 0, this.havedict = false, this.flags = 0, this.dmax = 0, this.check = 0, this.total = 0, this.head = null, this.wbits = 0, this.wsize = 0, this.whave = 0, this.wnext = 0, this.window = null, this.hold = 0, this.bits = 0, this.length = 0, this.offset = 0, this.extra = 0, this.lencode = null, this.distcode = null, this.lenbits = 0, this.distbits = 0, this.ncode = 0, this.nlen = 0, this.ndist = 0, this.have = 0, this.next = null, this.lens = new Uint16Array(320), this.work = new Uint16Array(288), this.lendyn = null, this.distdyn = null, this.sane = 0, this.back = 0, this.was = 0;
}

var ux = e => {
  if (!e) return 1;
  let t = e.state;
  return +(!t || t.strm !== e || t.mode < ix || t.mode > LYe);
};
var UYe = e => {
  if (ux(e)) return rx;
  let t = e.state;
  return e.total_in = e.total_out = t.total = 0, e.msg = ``, t.wrap && (e.adler = t.wrap & 1), t.mode = ix, t.last = 0, t.havedict = 0, t.flags = -1, t.dmax = 32768, t.head = null, t.hold = 0, t.bits = 0, t.lencode = t.lendyn = new Int32Array(RYe), t.distcode = t.distdyn = new Int32Array(zYe), t.sane = 1, t.back = -1, nx;
};
var WYe = e => {
  if (ux(e)) return rx;
  let t = e.state;
  return t.wsize = 0, t.whave = 0, t.wnext = 0, UYe(e);
};
var GYe = (e, t) => {
  let n;
  if (ux(e)) return rx;
  let r = e.state;
  return t < 0 ? (n = 0, t = -t) : (n = (t >> 4) + 5, t < 48 && (t &= 15)), t && (t < 8 || t > 15) ? rx : (r.window !== null && r.wbits !== t && (r.window = null), r.wrap = n, r.wbits = t, WYe(e));
};
var KYe = (e, t) => {
  if (!e) return rx;
  let n = new HYe();
  e.state = n, n.strm = e, n.window = null, n.mode = ix;
  let r = GYe(e, t);
  return r !== nx && (e.state = null), r;
};
var qYe = e => KYe(e, BYe);
var JYe = true;
var YYe;
var XYe;
var ZYe = e => {
  if (JYe) {
    YYe = new Int32Array(512), XYe = new Int32Array(32);
    let t = 0;
    for (; t < 144;) e.lens[t++] = 8;
    for (; t < 256;) e.lens[t++] = 9;
    for (; t < 280;) e.lens[t++] = 7;
    for (; t < 288;) e.lens[t++] = 8;
    for (ex(nYe, e.lens, 0, 288, YYe, 0, e.work, {
      bits: 9
    }), t = 0; t < 32;) e.lens[t++] = 5;
    ex(rYe, e.lens, 0, 32, XYe, 0, e.work, {
      bits: 5
    }), JYe = false;
  }
  e.lencode = YYe, e.lenbits = 9, e.distcode = XYe, e.distbits = 5;
};
var QYe = (e, t, n, r) => {
  let i,
    a = e.state;
  return a.window === null && (a.wsize = 1 << a.wbits, a.wnext = 0, a.whave = 0, a.window = new Uint8Array(a.wsize)), r >= a.wsize ? (a.window.set(t.subarray(n - a.wsize, n), 0), a.wnext = 0, a.whave = a.wsize) : (i = a.wsize - a.wnext, i > r && (i = r), a.window.set(t.subarray(n - r, n - r + i), a.wnext), r -= i, r ? (a.window.set(t.subarray(n - r, n), 0), a.wnext = r, a.whave = a.wsize) : (a.wnext += i, a.wnext === a.wsize && (a.wnext = 0), a.whave < a.wsize && (a.whave += i))), 0;
};
var dx = {
  inflateReset: WYe,
  inflateReset2: GYe,
  inflateResetKeep: UYe,
  inflateInit: qYe,
  inflateInit2: KYe,
  inflate: (e, t) => {
    let n,
      r,
      i,
      a,
      o,
      s,
      c,
      l,
      u,
      d,
      f,
      p,
      m,
      h,
      g = 0,
      _,
      v,
      y,
      b,
      x,
      S,
      C,
      w,
      T = new Uint8Array(4),
      E,
      D,
      O = new Uint8Array([16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15]);
    if (ux(e) || !e.output || !e.input && e.avail_in !== 0) return rx;
    n = e.state, n.mode === ox && (n.mode = xYe), o = e.next_out, i = e.output, c = e.avail_out, a = e.next_in, r = e.input, s = e.avail_in, l = n.hold, u = n.bits, d = s, f = c, w = nx;
    e: for (;;) switch (n.mode) {
      case ix:
        if (n.wrap === 0) {
          n.mode = xYe;
          break;
        }
        for (; u < 16;) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        if (n.wrap & 2 && l === 35615) {
          n.wbits === 0 && (n.wbits = 15), n.check = 0, T[0] = l & 255, T[1] = l >>> 8 & 255, n.check = m8(n.check, T, 2, 0), l = 0, u = 0, n.mode = fYe;
          break;
        }
        if (n.head && (n.head.done = false), !(n.wrap & 1) || (((l & 255) << 8) + (l >> 8)) % 31) {
          e.msg = `incorrect header check`, n.mode = lx;
          break;
        }
        if ((l & 15) !== dYe) {
          e.msg = `unknown compression method`, n.mode = lx;
          break;
        }
        if (l >>>= 4, u -= 4, C = (l & 15) + 8, n.wbits === 0 && (n.wbits = C), C > 15 || C > n.wbits) {
          e.msg = `invalid window size`, n.mode = lx;
          break;
        }
        n.dmax = 1 << n.wbits, n.flags = 0, e.adler = n.check = 1, n.mode = l & 512 ? bYe : ox, l = 0, u = 0;
        break;
      case fYe:
        for (; u < 16;) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        if (n.flags = l, (n.flags & 255) !== dYe) {
          e.msg = `unknown compression method`, n.mode = lx;
          break;
        }
        if (n.flags & 57344) {
          e.msg = `unknown header flags set`, n.mode = lx;
          break;
        }
        n.head && (n.head.text = l >> 8 & 1), n.flags & 512 && n.wrap & 4 && (T[0] = l & 255, T[1] = l >>> 8 & 255, n.check = m8(n.check, T, 2, 0)), l = 0, u = 0, n.mode = pYe;
      case pYe:
        for (; u < 32;) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        n.head && (n.head.time = l), n.flags & 512 && n.wrap & 4 && (T[0] = l & 255, T[1] = l >>> 8 & 255, T[2] = l >>> 16 & 255, T[3] = l >>> 24 & 255, n.check = m8(n.check, T, 4, 0)), l = 0, u = 0, n.mode = mYe;
      case mYe:
        for (; u < 16;) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        n.head && (n.head.xflags = l & 255, n.head.os = l >> 8), n.flags & 512 && n.wrap & 4 && (T[0] = l & 255, T[1] = l >>> 8 & 255, n.check = m8(n.check, T, 2, 0)), l = 0, u = 0, n.mode = hYe;
      case hYe:
        if (n.flags & 1024) {
          for (; u < 16;) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          n.length = l, n.head && (n.head.extra_len = l), n.flags & 512 && n.wrap & 4 && (T[0] = l & 255, T[1] = l >>> 8 & 255, n.check = m8(n.check, T, 2, 0)), l = 0, u = 0;
        } else n.head && (n.head.extra = null);
        n.mode = gYe;
      case gYe:
        if (n.flags & 1024 && (p = n.length, p > s && (p = s), p && (n.head && (C = n.head.extra_len - n.length, n.head.extra || (n.head.extra = new Uint8Array(n.head.extra_len)), n.head.extra.set(r.subarray(a, a + p), C)), n.flags & 512 && n.wrap & 4 && (n.check = m8(n.check, r, p, a)), s -= p, a += p, n.length -= p), n.length)) break e;
        n.length = 0, n.mode = _Ye;
      case _Ye:
        if (n.flags & 2048) {
          if (s === 0) break e;
          p = 0;
          do C = r[a + p++], n.head && C && n.length < 65536 && (n.head.name += String.fromCharCode(C)); while (C && p < s);
          if (n.flags & 512 && n.wrap & 4 && (n.check = m8(n.check, r, p, a)), s -= p, a += p, C) break e;
        } else n.head && (n.head.name = null);
        n.length = 0, n.mode = vYe;
      case vYe:
        if (n.flags & 4096) {
          if (s === 0) break e;
          p = 0;
          do C = r[a + p++], n.head && C && n.length < 65536 && (n.head.comment += String.fromCharCode(C)); while (C && p < s);
          if (n.flags & 512 && n.wrap & 4 && (n.check = m8(n.check, r, p, a)), s -= p, a += p, C) break e;
        } else n.head && (n.head.comment = null);
        n.mode = yYe;
      case yYe:
        if (n.flags & 512) {
          for (; u < 16;) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          if (n.wrap & 4 && l !== (n.check & 65535)) {
            e.msg = `header crc mismatch`, n.mode = lx;
            break;
          }
          l = 0, u = 0;
        }
        n.head && (n.head.hcrc = n.flags >> 9 & 1, n.head.done = true), e.adler = n.check = 0, n.mode = ox;
        break;
      case bYe:
        for (; u < 32;) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        e.adler = n.check = VYe(l), l = 0, u = 0, n.mode = ax;
      case ax:
        if (n.havedict === 0) return e.next_out = o, e.avail_out = c, e.next_in = a, e.avail_in = s, n.hold = l, n.bits = u, sYe;
        e.adler = n.check = 1, n.mode = ox;
      case ox:
        if (t === aYe || t === tx) break e;
      case xYe:
        if (n.last) {
          l >>>= u & 7, u -= u & 7, n.mode = NYe;
          break;
        }
        for (; u < 3;) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        switch (n.last = l & 1, l >>>= 1, --u, l & 3) {
          case 0:
            n.mode = SYe;
            break;
          case 1:
            if (ZYe(n), n.mode = sx, t === tx) {
              l >>>= 2, u -= 2;
              break e;
            }
            break;
          case 2:
            n.mode = TYe;
            break;
          case 3:
            e.msg = `invalid block type`, n.mode = lx;
        }
        l >>>= 2, u -= 2;
        break;
      case SYe:
        for (l >>>= u & 7, u -= u & 7; u < 32;) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        if ((l & 65535) != (l >>> 16 ^ 65535)) {
          e.msg = `invalid stored block lengths`, n.mode = lx;
          break;
        }
        if (n.length = l & 65535, l = 0, u = 0, n.mode = CYe, t === tx) break e;
      case CYe:
        n.mode = wYe;
      case wYe:
        if (p = n.length, p) {
          if (p > s && (p = s), p > c && (p = c), p === 0) break e;
          i.set(r.subarray(a, a + p), o), s -= p, a += p, c -= p, o += p, n.length -= p;
          break;
        }
        n.mode = ox;
        break;
      case TYe:
        for (; u < 14;) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        if (n.nlen = (l & 31) + 257, l >>>= 5, u -= 5, n.ndist = (l & 31) + 1, l >>>= 5, u -= 5, n.ncode = (l & 15) + 4, l >>>= 4, u -= 4, n.nlen > 286 || n.ndist > 30) {
          e.msg = `too many length or distance symbols`, n.mode = lx;
          break;
        }
        n.have = 0, n.mode = EYe;
      case EYe:
        for (; n.have < n.ncode;) {
          for (; u < 3;) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          n.lens[O[n.have++]] = l & 7, l >>>= 3, u -= 3;
        }
        for (; n.have < 19;) n.lens[O[n.have++]] = 0;
        if (n.lencode = n.lendyn, n.lenbits = 7, E = {
          bits: n.lenbits
        }, w = ex(tYe, n.lens, 0, 19, n.lencode, 0, n.work, E), n.lenbits = E.bits, w) {
          e.msg = `invalid code lengths set`, n.mode = lx;
          break;
        }
        n.have = 0, n.mode = DYe;
      case DYe:
        for (; n.have < n.nlen + n.ndist;) {
          for (; g = n.lencode[l & (1 << n.lenbits) - 1], _ = g >>> 24, v = g >>> 16 & 255, y = g & 65535, !(_ <= u);) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          if (y < 16) l >>>= _, u -= _, n.lens[n.have++] = y;else {
            if (y === 16) {
              for (D = _ + 2; u < D;) {
                if (s === 0) break e;
                s--, l += r[a++] << u, u += 8;
              }
              if (l >>>= _, u -= _, n.have === 0) {
                e.msg = `invalid bit length repeat`, n.mode = lx;
                break;
              }
              C = n.lens[n.have - 1], p = 3 + (l & 3), l >>>= 2, u -= 2;
            } else if (y === 17) {
              for (D = _ + 3; u < D;) {
                if (s === 0) break e;
                s--, l += r[a++] << u, u += 8;
              }
              l >>>= _, u -= _, C = 0, p = 3 + (l & 7), l >>>= 3, u -= 3;
            } else {
              for (D = _ + 7; u < D;) {
                if (s === 0) break e;
                s--, l += r[a++] << u, u += 8;
              }
              l >>>= _, u -= _, C = 0, p = 11 + (l & 127), l >>>= 7, u -= 7;
            }
            if (n.have + p > n.nlen + n.ndist) {
              e.msg = `invalid bit length repeat`, n.mode = lx;
              break;
            }
            for (; p--;) n.lens[n.have++] = C;
          }
        }
        if (n.mode === lx) break;
        if (n.lens[256] === 0) {
          e.msg = `invalid code -- missing end-of-block`, n.mode = lx;
          break;
        }
        if (n.lenbits = 9, E = {
          bits: n.lenbits
        }, w = ex(nYe, n.lens, 0, n.nlen, n.lencode, 0, n.work, E), n.lenbits = E.bits, w) {
          e.msg = `invalid literal/lengths set`, n.mode = lx;
          break;
        }
        if (n.distbits = 6, n.distcode = n.distdyn, E = {
          bits: n.distbits
        }, w = ex(rYe, n.lens, n.nlen, n.ndist, n.distcode, 0, n.work, E), n.distbits = E.bits, w) {
          e.msg = `invalid distances set`, n.mode = lx;
          break;
        }
        if (n.mode = sx, t === tx) break e;
      case sx:
        n.mode = cx;
      case cx:
        if (s >= 6 && c >= 258) {
          e.next_out = o, e.avail_out = c, e.next_in = a, e.avail_in = s, n.hold = l, n.bits = u, GJe(e, f), o = e.next_out, i = e.output, c = e.avail_out, a = e.next_in, r = e.input, s = e.avail_in, l = n.hold, u = n.bits, n.mode === ox && (n.back = -1);
          break;
        }
        for (n.back = 0; g = n.lencode[l & (1 << n.lenbits) - 1], _ = g >>> 24, v = g >>> 16 & 255, y = g & 65535, !(_ <= u);) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        if (v && !(v & 240)) {
          for (b = _, x = v, S = y; g = n.lencode[S + ((l & (1 << b + x) - 1) >> b)], _ = g >>> 24, v = g >>> 16 & 255, y = g & 65535, !(b + _ <= u);) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          l >>>= b, u -= b, n.back += b;
        }
        if (l >>>= _, u -= _, n.back += _, n.length = y, v === 0) {
          n.mode = MYe;
          break;
        }
        if (v & 32) {
          n.back = -1, n.mode = ox;
          break;
        }
        if (v & 64) {
          e.msg = `invalid literal/length code`, n.mode = lx;
          break;
        }
        n.extra = v & 15, n.mode = OYe;
      case OYe:
        if (n.extra) {
          for (D = n.extra; u < D;) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          n.length += l & (1 << n.extra) - 1, l >>>= n.extra, u -= n.extra, n.back += n.extra;
        }
        n.was = n.length, n.mode = kYe;
      case kYe:
        for (; g = n.distcode[l & (1 << n.distbits) - 1], _ = g >>> 24, v = g >>> 16 & 255, y = g & 65535, !(_ <= u);) {
          if (s === 0) break e;
          s--, l += r[a++] << u, u += 8;
        }
        if (!(v & 240)) {
          for (b = _, x = v, S = y; g = n.distcode[S + ((l & (1 << b + x) - 1) >> b)], _ = g >>> 24, v = g >>> 16 & 255, y = g & 65535, !(b + _ <= u);) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          l >>>= b, u -= b, n.back += b;
        }
        if (l >>>= _, u -= _, n.back += _, v & 64) {
          e.msg = `invalid distance code`, n.mode = lx;
          break;
        }
        n.offset = y, n.extra = v & 15, n.mode = AYe;
      case AYe:
        if (n.extra) {
          for (D = n.extra; u < D;) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          n.offset += l & (1 << n.extra) - 1, l >>>= n.extra, u -= n.extra, n.back += n.extra;
        }
        if (n.offset > n.dmax) {
          e.msg = `invalid distance too far back`, n.mode = lx;
          break;
        }
        n.mode = jYe;
      case jYe:
        if (c === 0) break e;
        if (p = f - c, n.offset > p) {
          if (p = n.offset - p, p > n.whave && n.sane) {
            e.msg = `invalid distance too far back`, n.mode = lx;
            break;
          }
          p > n.wnext ? (p -= n.wnext, m = n.wsize - p) : m = n.wnext - p, p > n.length && (p = n.length), h = n.window;
        } else h = i, m = o - n.offset, p = n.length;
        p > c && (p = c), c -= p, n.length -= p;
        do i[o++] = h[m++]; while (--p);
        n.length === 0 && (n.mode = cx);
        break;
      case MYe:
        if (c === 0) break e;
        i[o++] = n.length, c--, n.mode = cx;
        break;
      case NYe:
        if (n.wrap) {
          for (; u < 32;) {
            if (s === 0) break e;
            s--, l |= r[a++] << u, u += 8;
          }
          if (f -= c, e.total_out += f, n.total += f, n.wrap & 4 && f && (e.adler = n.check = n.flags ? m8(n.check, i, f, o - f) : p8(n.check, i, f, o - f)), f = c, n.wrap & 4 && (n.flags ? l : VYe(l)) !== n.check) {
            e.msg = `incorrect data check`, n.mode = lx;
            break;
          }
          l = 0, u = 0;
        }
        n.mode = PYe;
      case PYe:
        if (n.wrap && n.flags) {
          for (; u < 32;) {
            if (s === 0) break e;
            s--, l += r[a++] << u, u += 8;
          }
          if (n.wrap & 4 && l !== (n.total | 0)) {
            e.msg = `incorrect length check`, n.mode = lx;
            break;
          }
          l = 0, u = 0;
        }
        n.mode = FYe;
      case FYe:
        w = oYe;
        break e;
      case lx:
        w = cYe;
        break e;
      case IYe:
        return lYe;
      case LYe:
      default:
        return rx;
    }
    return e.next_out = o, e.avail_out = c, e.next_in = a, e.avail_in = s, n.hold = l, n.bits = u, (n.wsize || f !== e.avail_out && n.mode < lx && (n.mode < NYe || t !== iYe)) && QYe(e, e.output, e.next_out, f - e.avail_out), d -= e.avail_in, f -= e.avail_out, e.total_in += d, e.total_out += f, n.total += f, n.wrap & 4 && f && (e.adler = n.check = n.flags ? m8(n.check, i, f, e.next_out - f) : p8(n.check, i, f, e.next_out - f)), e.data_type = n.bits + (n.last ? 64 : 0) + (n.mode === ox ? 128 : 0) + (n.mode === sx || n.mode === CYe ? 256 : 0), (d === 0 && f === 0 || t === iYe) && w === nx && (w = uYe), w;
  },
  inflateEnd: e => {
    if (ux(e)) return rx;
    let t = e.state;
    return t.window &&= null, e.state = null, nx;
  },
  inflateGetHeader: (e, t) => {
    if (ux(e)) return rx;
    let n = e.state;
    return n.wrap & 2 ? (n.head = t, t.done = false, nx) : rx;
  },
  inflateSetDictionary: (e, t) => {
    let n = t.length,
      r,
      i,
      a;
    return ux(e) || (r = e.state, r.wrap !== 0 && r.mode !== ax) ? rx : r.mode === ax && (i = 1, i = p8(i, t, n, 0), i !== r.check) ? cYe : (a = QYe(e, t, n, n), a ? (r.mode = IYe, lYe) : (r.havedict = 1, nx));
  },
  inflateInfo: `pako inflate (from Nodeca project)`
};
function $Ye() {
  this.text = 0, this.time = 0, this.xflags = 0, this.os = 0, this.extra = null, this.extra_len = 0, this.name = ``, this.comment = ``, this.hcrc = 0, this.done = false;
}

var eXe = $Ye;
var tXe = Object.prototype.toString;
var {
  Z_NO_FLUSH: nXe,
  Z_FINISH: rXe,
  Z_OK: fx,
  Z_STREAM_END: iXe,
  Z_NEED_DICT: aXe,
  Z_STREAM_ERROR: oXe,
  Z_DATA_ERROR: sXe,
  Z_MEM_ERROR: cXe
} = g8;
function px(e) {
  this.options = q8.assign({
    chunkSize: 65536,
    windowBits: 15,
    to: ``
  }, e || {});
  let t = this.options;
  t.raw && t.windowBits >= 0 && t.windowBits < 16 && (t.windowBits = -t.windowBits, t.windowBits === 0 && (t.windowBits = -15)), t.windowBits >= 0 && t.windowBits < 16 && !(e && e.windowBits) && (t.windowBits += 32), t.windowBits > 15 && t.windowBits < 48 && (t.windowBits & 15 || (t.windowBits |= 15)), this.err = 0, this.msg = ``, this.ended = false, this.chunks = [], this.strm = new AJe(), this.strm.avail_out = 0;
  let n = dx.inflateInit2(this.strm, t.windowBits);
  if (n !== fx || (this.header = new eXe(), dx.inflateGetHeader(this.strm, this.header), t.dictionary && (typeof t.dictionary == `string` ? t.dictionary = Y8.string2buf(t.dictionary) : tXe.call(t.dictionary) === `[object ArrayBuffer]` && (t.dictionary = new Uint8Array(t.dictionary)), t.raw && (n = dx.inflateSetDictionary(this.strm, t.dictionary), n !== fx)))) throw Error(h8[n]);
}

px.prototype.push = function (e, t) {
  let n = this.strm,
    r = this.options.chunkSize,
    i = this.options.dictionary,
    a,
    o,
    s;
  if (this.ended) return false;
  for (o = t === ~~t ? t : t === true ? rXe : nXe, n.input = tXe.call(e) === `[object ArrayBuffer]` ? new Uint8Array(e) : e, n.next_in = 0, n.avail_in = n.input.length;;) {
    for (n.avail_out === 0 && (n.output = new Uint8Array(r), n.next_out = 0, n.avail_out = r), a = dx.inflate(n, o), a === aXe && i && (a = dx.inflateSetDictionary(n, i), a === fx ? a = dx.inflate(n, o) : a === sXe && (a = aXe)); n.avail_in > 0 && a === iXe && n.state.wrap > 0 && e[n.next_in] !== 0;) dx.inflateReset(n), a = dx.inflate(n, o);
    switch (a) {
      case oXe:
      case sXe:
      case aXe:
      case cXe:
        return this.onEnd(a), this.ended = true, false;
    }
    if (s = n.avail_out, n.next_out && (n.avail_out === 0 || a === iXe)) {
      if (this.options.to === `string`) {
        let e = Y8.utf8border(n.output, n.next_out),
          t = n.next_out - e,
          i = Y8.buf2string(n.output, e);
        n.next_out = t, n.avail_out = r - t, t && n.output.set(n.output.subarray(e, e + t), 0), this.onData(i);
      } else this.onData(n.output.length === n.next_out ? n.output : n.output.subarray(0, n.next_out));
    }
    if (a !== fx || s !== 0) {
      if (a === iXe) return a = dx.inflateEnd(this.strm), this.onEnd(a), this.ended = true, true;
      if (n.avail_in === 0) break;
    }
  }
  return true;
}, px.prototype.onData = function (e) {
  this.chunks.push(e);
}, px.prototype.onEnd = function (e) {
  e === fx && (this.result = this.options.to === `string` ? this.chunks.join(``) : q8.flattenChunks(this.chunks)), this.chunks = [], this.err = e, this.msg = this.strm.msg;
};
function lXe(e, t) {
  let n = new px(t);
  if (n.push(e), n.err) throw n.msg || h8[n.err];
  return n.result;
}

function uXe(e, t) {
  return t ||= {}, t.raw = true, lXe(e, t);
}

var dXe = {
  Inflate: px,
  inflate: lXe,
  inflateRaw: uXe,
  ungzip: lXe,
  constants: g8
};
var {
  Deflate: fXe,
  deflate: pXe,
  deflateRaw: mXe,
  gzip: hXe
} = UJe;
var {
  Inflate: gXe,
  inflate: _Xe,
  inflateRaw: vXe,
  ungzip: yXe
} = dXe;
var bXe = vXe;
var mx = typeof window > `u` || typeof document > `u`;
function xXe() {
  return mx && {}.PENCIL_RENDER_TEST;
}

var SXe = mx ? () => 1 : () => window.devicePixelRatio;
var hx = mx ? `` : window.PENCIL_APP_NAME;
!mx && window.electronAPI && window.vscodeapi;
var gx;
function CXe(e) {
  gx = e;
}

var _x = {
  error(e, t) {
    gx?.({
      type: `error`,
      message: e,
      options: t
    });
  },
  warning(e, t) {
    gx?.({
      type: `warning`,
      message: e,
      options: t
    });
  },
  info(e, t) {
    gx?.({
      type: `info`,
      message: e,
      options: t
    });
  }
};

export { CXe, SXe, _x, bXe, hx, mx, xXe };

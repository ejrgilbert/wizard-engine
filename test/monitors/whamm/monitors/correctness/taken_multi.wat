;; Multiple taken probes at the SAME site.
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; target the specific loop backedge br_if
  (func $pred (export "$pred") (param $fid i32) (param $pc i32) (result i32)
    (i32.and (i32.eq (local.get $fid) (i32.const 4))
             (i32.eq (local.get $pc) (i32.const 29))))

  (global $n (mut i32) (i32.const 0))
  (global $a (mut i32) (i32.const 0))
  (global $b (mut i32) (i32.const 0))

  (func (export "wasm:opcode:br_if / $pred(fid, pc) / (arg0)") (param $cond i32)
    (if (local.get $cond)
      (then (global.set $n (i32.add (global.get $n) (i32.const 1))))))

  (func (export "wasm:opcode:br_if:taken / $pred(fid, pc) /")
    (global.set $a (i32.add (global.get $a) (i32.const 1))))
  (func (export "wasm:opcode:br_if:taken / $pred(fid, pc) /")
    (global.set $b (i32.add (global.get $b) (i32.const 1))))

  (func (export "wasm:exit")
    (call $putc (i32.const 110)) (call $putc (i32.const 58)) ;; 'n:'
    (call $puti (global.get $n)) (call $putc (i32.const 10))
    (call $putc (i32.const 97)) (call $putc (i32.const 58)) ;; 'a:'
    (call $puti (global.get $a)) (call $putc (i32.const 10))
    (call $putc (i32.const 98)) (call $putc (i32.const 58)) ;; 'b:'
    (call $puti (global.get $b)) (call $putc (i32.const 10)))
)

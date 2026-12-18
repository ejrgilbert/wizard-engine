(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  (func $in_test_if (export "$in_test_if") (param $fid i32) (result i32)
    (i32.eq (local.get $fid) (i32.const 5)))

  (global $n (mut i32) (i32.const 0)) ;; normal: # of times condition != 0
  (global $t (mut i32) (i32.const 0)) ;; taken:  # of then-edges taken

  (func (export "wasm:opcode:if / $in_test_if(fid) / (arg0)") (param $cond i32)
    (if (local.get $cond)
      (then (global.set $n (i32.add (global.get $n) (i32.const 1))))))

  (func (export "wasm:opcode:if:taken / $in_test_if(fid) /")
    (global.set $t (i32.add (global.get $t) (i32.const 1))))

  (func (export "wasm:exit")
    (call $putc (i32.const 110)) (call $putc (i32.const 58)) ;; 'n:'
    (call $puti (global.get $n)) (call $putc (i32.const 10))
    (call $putc (i32.const 116)) (call $putc (i32.const 58)) ;; 't:'
    (call $puti (global.get $t)) (call $putc (i32.const 10)))
)

((((func_name chacha_core)
   (reg_type (
     ((SingleVar 0) ())
     ((SingleVar 1) ())
     ((SingleVar 2) ())
     ((SingleVar 3) ())
     ((SingleVar 4) (false))
     ((SingleVar 5) ())
     ((SingleVar 6) (false))
     ((SingleVar 7) (false))
     ((SingleVar 8)  ())
     ((SingleVar 9)  ())
     ((SingleVar 10) ())
     ((SingleVar 11) ())
     ((SingleVar 12) ())
     ((SingleVar 13) ())
     ((SingleVar 14) ())
     ((SingleVar 15) ())
     ((SingleVar 16) ())
     ((SingleVar 17) ())
     ((SingleVar 18) ())
     ((SingleVar 19) ())
     ((SingleVar 20) ())
     ((SingleVar 21) ())
     ((SingleVar 22) ())
     ((SingleVar 23) ())
     ((SingleVar 24) ())
     ((SingleVar 25) ())
     ((SingleVar 26) ())
     ((SingleVar 27) ())
     ((SingleVar 28) ())
     ((SingleVar 29) ())
     ((SingleVar 30) ())
     ((SingleVar 31) ())))
   (mem_type (
     ((4 (Unified (() true true)))
      ((
        ((SingleConst 0)
         (SingleConst 8))
        (RangeConst ())
        (SingleTop  ()))))
     ((7 (Unified (() true true)))
      ((
        ((SingleConst 0)
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 1)
             (SingleConst 64))))
        (RangeConst ())
        (SingleTop (true)))))
     ((6 (Unified (() true false)))
      ((
        ((SingleConst 0)
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 4)
             (SingleConst 16))))
        (RangeConst ((
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 4)
              (SingleConst 0)))
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 4)
              (SingleConst 16))))))
        (SingleTop (true)))))))
   (stack_spill_info ())
   (constr_info (
     (constr_in  ())
     (constr_out ()))))
  ((func_name CRYPTO_chacha_20)
   (reg_type (
     ((SingleVar 0) ())
     ((SingleVar 1) (false))
     ((SingleVar 2) (false))
     ((SingleVar 3) ())
     ((SingleVar 4) (false))
     ((SingleVar 5) ())
     ((SingleVar 6) (false))
     ((SingleVar 7) (false))
     ((SingleVar 8) (false))
     ((SingleVar 9) (true))
     ((SingleVar 10) ())
     ((SingleVar 11) ())
     ((SingleVar 12) ())
     ((SingleVar 13) ())
     ((SingleVar 14) ())
     ((SingleVar 15) ())
     ((SingleVar 16) ())
     ((SingleVar 17) ())
     ((SingleVar 18) ())
     ((SingleVar 19) ())
     ((SingleVar 20) ())
     ((SingleVar 21) ())
     ((SingleVar 22) ())
     ((SingleVar 23) ())
     ((SingleVar 24) ())
     ((SingleVar 25) ())
     ((SingleVar 26) ())
     ((SingleVar 27) ())
     ((SingleVar 28) ())
     ((SingleVar 29) ())
     ((SingleVar 30) ())
     ((SingleVar 31) ())))
   (mem_type (
     ((4 (Unified (() true true)))
      ((((SingleConst -184) (SingleConst -120)) (RangeConst ()) (SingleTop ()))
       (((SingleConst -120) (SingleConst -56))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -48)  (SingleConst -40))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -40)  (SingleConst -32))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -32)  (SingleConst -24))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -24)  (SingleConst -16))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -16)  (SingleConst -8))   (RangeConst ()) (SingleTop ()))
       (((SingleConst -8)   (SingleConst 0))    (RangeConst ()) (SingleTop ()))
       (((SingleConst 0)    (SingleConst 8))    (RangeConst ()) (SingleTop ()))))
     ((7 (Unified (() true true)))
      ((
        ((SingleConst 0)
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 1)
             (SingleVar   2))))
        (RangeConst ((
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 1)
              (SingleConst 0)))
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 1)
              (SingleVar   2))))))
        (SingleTop (true)))))
     ((6 (Unified (() true false)))
      ((
        ((SingleConst 0)
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 1)
             (SingleVar   2))))
        (RangeConst ((
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 1)
              (SingleConst 0)))
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 1)
              (SingleVar   2))))))
        (SingleTop (true)))))
     ((1 (Unified (() true false)))
      ((
        ((SingleConst 0)
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 1)
             (SingleConst 32))))
        (RangeConst ((
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 1)
              (SingleConst 0)))
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 1)
              (SingleConst 32))))))
        (SingleTop (true)))))
     ((8 (Unified (() true false)))
      ((
        ((SingleConst 0)
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 1)
             (SingleConst 12))))
        (RangeConst ((
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 1)
              (SingleConst 0)))
          (SingleBExp SingleAdd
            (SingleConst 0)
            (SingleBExp SingleMul
              (SingleConst 1)
              (SingleConst 12))))))
        (SingleTop (true)))))))
   (stack_spill_info (
     (-48 -40)
     (-40 -32)
     (-32 -24)
     (-24 -16)
     (-16 -8)
     (-8  0)))
   (constr_info (
     (constr_in ((
       Cond (
         Le
         (SingleConst 32)
         (SingleBExp SingleSub
           (SingleVar 7)
           (SingleVar 6))))))
     (constr_out ()))))
  ((func_name main)
   (reg_type (
     ((SingleVar 0) ())
     ((SingleVar 1) ())
     ((SingleVar 2) ())
     ((SingleVar 3) ())
     ((SingleVar 4) (false))
     ((SingleVar 5)  ())
     ((SingleVar 6)  ())
     ((SingleVar 7)  ())
     ((SingleVar 8)  ())
     ((SingleVar 9)  ())
     ((SingleVar 10) ())
     ((SingleVar 11) ())
     ((SingleVar 12) ())
     ((SingleVar 13) ())
     ((SingleVar 14) ())
     ((SingleVar 15) ())
     ((SingleVar 16) ())
     ((SingleVar 17) ())
     ((SingleVar 18) ())
     ((SingleVar 19) ())
     ((SingleVar 20) ())
     ((SingleVar 21) ())
     ((SingleVar 22) ())
     ((SingleVar 23) ())
     ((SingleVar 24) ())
     ((SingleVar 25) ())
     ((SingleVar 26) ())
     ((SingleVar 27) ())
     ((SingleVar 28) ())
     ((SingleVar 29) ())
     ((SingleVar 30) ())
     ((SingleVar 31) ())))
   (mem_type ((
     (4 (Unified (() true true)))
     ((((SingleConst -40) (SingleConst -32)) (RangeConst ()) (SingleTop ()))
      (((SingleConst -32) (SingleConst -24)) (RangeConst ()) (SingleTop ()))
      (((SingleConst -24) (SingleConst -16)) (RangeConst ()) (SingleTop ()))
      (((SingleConst -16) (SingleConst -8))  (RangeConst ()) (SingleTop ()))
      (((SingleConst -8)  (SingleConst 0))   (RangeConst ()) (SingleTop ()))
      (((SingleConst 0)   (SingleConst 8))   (RangeConst ()) (SingleTop ()))))))
   (stack_spill_info (
     (-40 -32)
     (-32 -24)
     (-24 -16)
     (-16 -8)
     (-8  0)))
   (constr_info (
     (constr_in  ())
     (constr_out ())))))
 ((.LCPI1_0 ((
    ((SingleConst 0)
     (SingleConst 16))
    (RangeConst ((
      (SingleConst 0)
      (SingleConst 16))))
    (SingleTop (false)))))
  (key ((
    ((SingleConst 0)
     (SingleConst 32))
    (RangeConst ((
      (SingleConst 0)
      (SingleConst 32))))
    (SingleTop (true)))))
  (nonce ((
    ((SingleConst 0)
     (SingleConst 12))
    (RangeConst ((
      (SingleConst 0)
      (SingleConst 12))))
    (SingleTop (true)))))
  (counter ((
    ((SingleConst 0)
     (SingleConst 4))
    (RangeConst ((
      (SingleConst 0)
      (SingleConst 4))))
    (SingleTop (true)))))
  (input ((
    ((SingleConst 0)
     (SingleConst 1024))
    (RangeConst ((
      (SingleConst 0)
      (SingleConst 1024))))
    (SingleTop (true)))))
  (output ((
    ((SingleConst 0)
     (SingleConst 1024))
    (RangeConst ((
      (SingleConst 0)
      (SingleConst 1024))))
    (SingleTop (true)))))))

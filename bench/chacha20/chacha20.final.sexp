((((func_name chacha_core)
   (reg_type (
     ((SingleVar 0)  (false))
     ((SingleVar 1)  (false))
     ((SingleVar 2)  (false))
     ((SingleVar 3)  (false))
     ((SingleVar 4)  (false))
     ((SingleVar 5)  (false))
     ((SingleVar 6)  (false))
     ((SingleVar 7)  (false))
     ((SingleVar 8)  (false))
     ((SingleVar 9)  (false))
     ((SingleVar 10) (false))
     ((SingleVar 11) (false))
     ((SingleVar 12) (false))
     ((SingleVar 13) (false))
     ((SingleVar 14) (false))
     ((SingleVar 15) (false))
     ((SingleVar 16) (false))
     ((SingleVar 17) (false))
     ((SingleVar 18) (false))
     ((SingleVar 19) (false))
     ((SingleVar 20) (false))
     ((SingleVar 21) (false))
     ((SingleVar 22) (false))
     ((SingleVar 23) (false))
     ((SingleVar 24) (false))
     ((SingleVar 25) (false))
     ((SingleVar 26) (false))
     ((SingleVar 27) (false))
     ((SingleVar 28) (false))
     ((SingleVar 29) (false))
     ((SingleVar 30) (false))
     ((SingleVar 31) (false))))
   (mem_type (
     ((4 (() true true))
      ((
        ((SingleConst 0)
         (SingleConst 8))
        (RangeConst ())
        (SingleTop  ()))))
     ((7 (() true true))
      ((
        ((SingleConst 0)
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 1)
             (SingleConst 64))))
        (RangeConst ())
        (SingleTop (true)))))
     ((6 (() true false))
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
   (stack_spill_info ()))
  ((func_name CRYPTO_chacha_20)
   (reg_type (
     ((SingleVar 0)  (false))
     ((SingleVar 1)  (false))
     ((SingleVar 2)  (false))
     ((SingleVar 3)  (false))
     ((SingleVar 4)  (false))
     ((SingleVar 5)  (false))
     ((SingleVar 6)  (false))
     ((SingleVar 7)  (false))
     ((SingleVar 8)  (false))
     ((SingleVar 9)  (true))
     ((SingleVar 10) (false))
     ((SingleVar 11) (false))
     ((SingleVar 12) (false))
     ((SingleVar 13) (false))
     ((SingleVar 14) (false))
     ((SingleVar 15) (false))
     ((SingleVar 16) (false))
     ((SingleVar 17) (false))
     ((SingleVar 18) (false))
     ((SingleVar 19) (false))
     ((SingleVar 20) (false))
     ((SingleVar 21) (false))
     ((SingleVar 22) (false))
     ((SingleVar 23) (false))
     ((SingleVar 24) (false))
     ((SingleVar 25) (false))
     ((SingleVar 26) (false))
     ((SingleVar 27) (false))
     ((SingleVar 28) (false))
     ((SingleVar 29) (false))
     ((SingleVar 30) (false))
     ((SingleVar 31) (false))))
   (mem_type (
     ((4 (() true true))
      ((((SingleConst -184) (SingleConst -120)) (RangeConst ()) (SingleTop ()))
       (((SingleConst -120) (SingleConst -56))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -48)  (SingleConst -40))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -40)  (SingleConst -32))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -32)  (SingleConst -24))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -24)  (SingleConst -16))  (RangeConst ()) (SingleTop ()))
       (((SingleConst -16)  (SingleConst -8))   (RangeConst ()) (SingleTop ()))
       (((SingleConst -8)   (SingleConst 0))    (RangeConst ()) (SingleTop ()))
       (((SingleConst 0)    (SingleConst 8))    (RangeConst ()) (SingleTop ()))))
     ((7 (() true true))
      ((
        ((SingleConst 0)
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 1)
             (SingleVar   2))))
        (RangeConst ())
        (SingleTop (true)))))
     ((6 (() true false))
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
     ((1 (() true false))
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
     ((8 (() true false))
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
     (-8  0))))
  ((func_name main)
   (reg_type (
     ((SingleVar 0)  (false))
     ((SingleVar 1)  (false))
     ((SingleVar 2)  (false))
     ((SingleVar 3)  (false))
     ((SingleVar 4)  (false))
     ((SingleVar 5)  (false))
     ((SingleVar 6)  (false))
     ((SingleVar 7)  (false))
     ((SingleVar 8)  (false))
     ((SingleVar 9)  (false))
     ((SingleVar 10) (false))
     ((SingleVar 11) (false))
     ((SingleVar 12) (false))
     ((SingleVar 13) (false))
     ((SingleVar 14) (false))
     ((SingleVar 15) (false))
     ((SingleVar 16) (false))
     ((SingleVar 17) (false))
     ((SingleVar 18) (false))
     ((SingleVar 19) (false))
     ((SingleVar 20) (false))
     ((SingleVar 21) (false))
     ((SingleVar 22) (false))
     ((SingleVar 23) (false))
     ((SingleVar 24) (false))
     ((SingleVar 25) (false))
     ((SingleVar 26) (false))
     ((SingleVar 27) (false))
     ((SingleVar 28) (false))
     ((SingleVar 29) (false))
     ((SingleVar 30) (false))
     ((SingleVar 31) (false))))
   (mem_type ((
     (4 (() true true))
     ((
       ((SingleConst 0)
        (SingleConst 8))
       (RangeConst ())
       (SingleTop  ()))))))
   (stack_spill_info ())))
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

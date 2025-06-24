((((func_name chacha_core)
   (reg_type (
     ((SingleVar 0)  (true))
     ((SingleVar 1)  (true))
     ((SingleVar 2)  (true))
     ((SingleVar 3)  (true))
     ((SingleVar 4)  (true))
     ((SingleVar 5)  (true))
     ((SingleVar 6)  (true))
     ((SingleVar 7)  (true))
     ((SingleVar 8)  (true))
     ((SingleVar 9)  (true))
     ((SingleVar 10) (true))
     ((SingleVar 11) (true))
     ((SingleVar 12) (true))
     ((SingleVar 13) (true))
     ((SingleVar 14) (true))
     ((SingleVar 15) (true))
     ((SingleVar 16) (true))
     ((SingleVar 17) (true))
     ((SingleVar 18) (true))
     ((SingleVar 19) (true))
     ((SingleVar 20) (true))
     ((SingleVar 21) (true))
     ((SingleVar 22) (true))
     ((SingleVar 23) (true))
     ((SingleVar 24) (true))
     ((SingleVar 25) (true))
     ((SingleVar 26) (true))
     ((SingleVar 27) (true))
     ((SingleVar 28) (true))
     ((SingleVar 29) (true))
     ((SingleVar 30) (true))
     ((SingleVar 31) (true))))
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
     ((SingleVar 0)  (true))
     ((SingleVar 1)  (true))
     ((SingleVar 2)  (false))
     ((SingleVar 3)  (true))
     ((SingleVar 4)  (true))
     ((SingleVar 5)  (true))
     ((SingleVar 6)  (true))
     ((SingleVar 7)  (true))
     ((SingleVar 8)  (true))
     ((SingleVar 9)  (true))
     ((SingleVar 10) (true))
     ((SingleVar 11) (true))
     ((SingleVar 12) (true))
     ((SingleVar 13) (true))
     ((SingleVar 14) (true))
     ((SingleVar 15) (true))
     ((SingleVar 16) (true))
     ((SingleVar 17) (true))
     ((SingleVar 18) (true))
     ((SingleVar 19) (true))
     ((SingleVar 20) (true))
     ((SingleVar 21) (true))
     ((SingleVar 22) (true))
     ((SingleVar 23) (true))
     ((SingleVar 24) (true))
     ((SingleVar 25) (true))
     ((SingleVar 26) (true))
     ((SingleVar 27) (true))
     ((SingleVar 28) (true))
     ((SingleVar 29) (true))
     ((SingleVar 30) (true))
     ((SingleVar 31) (true))))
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
     ((SingleVar 0)  (true))
     ((SingleVar 1)  (true))
     ((SingleVar 2)  (true))
     ((SingleVar 3)  (true))
     ((SingleVar 4)  (true))
     ((SingleVar 5)  (true))
     ((SingleVar 6)  (true))
     ((SingleVar 7)  (true))
     ((SingleVar 8)  (true))
     ((SingleVar 9)  (true))
     ((SingleVar 10) (true))
     ((SingleVar 11) (true))
     ((SingleVar 12) (true))
     ((SingleVar 13) (true))
     ((SingleVar 14) (true))
     ((SingleVar 15) (true))
     ((SingleVar 16) (true))
     ((SingleVar 17) (true))
     ((SingleVar 18) (true))
     ((SingleVar 19) (true))
     ((SingleVar 20) (true))
     ((SingleVar 21) (true))
     ((SingleVar 22) (true))
     ((SingleVar 23) (true))
     ((SingleVar 24) (true))
     ((SingleVar 25) (true))
     ((SingleVar 26) (true))
     ((SingleVar 27) (true))
     ((SingleVar 28) (true))
     ((SingleVar 29) (true))
     ((SingleVar 30) (true))
     ((SingleVar 31) (true))))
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

(((func_name chacha_core)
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
  (mem_type ())
  (constr_info (
    (constr_in  ())
    (constr_out ())))))

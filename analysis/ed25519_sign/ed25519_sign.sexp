(((func_name sha512_block_data_order)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 8)) ((SingleVar 2) (false)))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type (
    ((7 (Unified (() true true)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 8))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 8))))))
       (SingleTop (true)))))
    ((6 (Unified (() true false)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 1)
            (SingleBExp SingleMul
              (SingleVar   2)
              (SingleConst 128)))))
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
             (SingleBExp SingleMul
               (SingleVar   2)
               (SingleConst 128)))))))
       (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name fe_tobytes)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 0)) ((SingleVar 2) ()))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type (
    ((7 (Unified (() true true)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 1)
            (SingleConst 32))))
       (RangeConst ())
       (SingleTop (true)))))
    ((6 (Unified (() true false)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name fe_mul_impl)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 8)) ((SingleVar 2) (false)))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type (
    ((7 (
       Unified (
         ((2 All)
          (6 All))
         true
         true)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))))
    ((6 (Unified (((7 All)) true false)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))))
    ((2 (Unified (((7 All)) true false)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name fe_loose_invert)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 0)) ((SingleVar 2) ()))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type (
    ((7 (Unified (() true true)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))))
    ((6 (Unified (() true false)))
     ((
       ((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name ge_p2_dbl)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 0)) ((SingleVar 2) ()))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type (
    ((7 (Unified (() true true)))
     ((((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 40)
        (SingleBExp SingleAdd
          (SingleConst 40)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 80)
        (SingleBExp SingleAdd
          (SingleConst 80)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 120)
        (SingleBExp SingleAdd
          (SingleConst 120)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))))
    ((6 (Unified (() true false)))
     ((((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))
      (((SingleConst 40)
        (SingleBExp SingleAdd
          (SingleConst 40)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 40)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 40)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))
      (((SingleConst 80)
        (SingleBExp SingleAdd
          (SingleConst 80)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 80)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 80)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name ge_madd)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 8)) ((SingleVar 2) (false)))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type (
    ((7 (Unified (() true true)))
     ((((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 40)
        (SingleBExp SingleAdd
          (SingleConst 40)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 80)
        (SingleBExp SingleAdd
          (SingleConst 80)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 120)
        (SingleBExp SingleAdd
          (SingleConst 120)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))))
    ((6 (Unified (() true false)))
     ((((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))
      (((SingleConst 40)
        (SingleBExp SingleAdd
          (SingleConst 40)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 40)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 40)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))
      (((SingleConst 80)
        (SingleBExp SingleAdd
          (SingleConst 80)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 80)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 80)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))
      (((SingleConst 120)
        (SingleBExp SingleAdd
          (SingleConst 120)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 120)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 120)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))))
    ((2 (Unified (() true false)))
     ((((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 0)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))
      (((SingleConst 40)
        (SingleBExp SingleAdd
          (SingleConst 40)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 40)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 40)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))
      (((SingleConst 80)
        (SingleBExp SingleAdd
          (SingleConst 80)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ((
         (SingleBExp SingleAdd
           (SingleConst 80)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 0)))
         (SingleBExp SingleAdd
           (SingleConst 80)
           (SingleBExp SingleMul
             (SingleConst 8)
             (SingleConst 5))))))
       (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name table_select)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 8)) ((SingleVar 2) (true)))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type ((
    (7 (Unified (() true true)))
    ((((SingleConst 0)
       (SingleBExp SingleAdd
         (SingleConst 0)
         (SingleBExp SingleMul
           (SingleConst 8)
           (SingleConst 5))))
      (RangeConst ())
      (SingleTop (true)))
     (((SingleConst 40)
       (SingleBExp SingleAdd
         (SingleConst 40)
         (SingleBExp SingleMul
           (SingleConst 8)
           (SingleConst 5))))
      (RangeConst ())
      (SingleTop (true)))
     (((SingleConst 80)
       (SingleBExp SingleAdd
         (SingleConst 80)
         (SingleBExp SingleMul
           (SingleConst 8)
           (SingleConst 5))))
      (RangeConst ())
      (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name x25519_ge_scalarmult_base)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 0)) ((SingleVar 2) ()))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type (
    ((7 (Unified (() true true)))
     ((((SingleConst 0)
        (SingleBExp SingleAdd
          (SingleConst 0)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 40)
        (SingleBExp SingleAdd
          (SingleConst 40)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 80)
        (SingleBExp SingleAdd
          (SingleConst 80)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))
      (((SingleConst 120)
        (SingleBExp SingleAdd
          (SingleConst 120)
          (SingleBExp SingleMul
            (SingleConst 8)
            (SingleConst 5))))
       (RangeConst ())
       (SingleTop (true)))))
    ((6 (Unified (() true false)))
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
       (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name x25519_sc_reduce)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 0)) ((SingleVar 2) ()))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 0)) ((SingleVar 6) ()))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type ((
    (7 (Unified (() true true)))
    ((
      ((SingleConst 0)
       (SingleBExp SingleAdd
         (SingleConst 0)
         (SingleBExp SingleMul
           (SingleConst 1)
           (SingleConst 64))))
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
            (SingleConst 64))))))
      (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name ED25519_sign)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 8)) ((SingleVar 1) (false)))
    ((RangeConst (0 8)) ((SingleVar 2) (false)))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5) ()))
    ((RangeConst (0 8)) ((SingleVar 6) (false)))
    ((RangeConst (0 8)) ((SingleVar 7) (false)))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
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
            (SingleConst 64))))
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
             (SingleConst 64))))))
       (SingleTop (true)))))))
  (constr_info (
    (constr_in  ())
    (constr_out ()))))
 ((func_name main)
  (reg_type (
    ((RangeConst (0 0)) ((SingleVar 0) ()))
    ((RangeConst (0 0)) ((SingleVar 1) ()))
    ((RangeConst (0 0)) ((SingleVar 2) ()))
    ((RangeConst (0 8)) ((SingleVar 3) ()))
    ((RangeConst (0 8)) ((SingleVar 4) (false)))
    ((RangeConst (0 8)) ((SingleVar 5)  ()))
    ((RangeConst (0 0)) ((SingleVar 6)  ()))
    ((RangeConst (0 0)) ((SingleVar 7)  ()))
    ((RangeConst (0 0)) ((SingleVar 8)  ()))
    ((RangeConst (0 0)) ((SingleVar 9)  ()))
    ((RangeConst (0 0)) ((SingleVar 10) ()))
    ((RangeConst (0 0)) ((SingleVar 11) ()))
    ((RangeConst (0 8)) ((SingleVar 12) ()))
    ((RangeConst (0 8)) ((SingleVar 13) ()))
    ((RangeConst (0 8)) ((SingleVar 14) ()))
    ((RangeConst (0 8)) ((SingleVar 15) ()))
    ((RangeConst (0 0)) ((SingleVar 16) ()))
    ((RangeConst (0 0)) ((SingleVar 17) ()))
    ((RangeConst (0 0)) ((SingleVar 18) ()))
    ((RangeConst (0 0)) ((SingleVar 19) ()))
    ((RangeConst (0 0)) ((SingleVar 20) ()))
    ((RangeConst (0 0)) ((SingleVar 21) ()))
    ((RangeConst (0 0)) ((SingleVar 22) ()))
    ((RangeConst (0 0)) ((SingleVar 23) ()))
    ((RangeConst (0 0)) ((SingleVar 24) ()))
    ((RangeConst (0 0)) ((SingleVar 25) ()))
    ((RangeConst (0 0)) ((SingleVar 26) ()))
    ((RangeConst (0 0)) ((SingleVar 27) ()))
    ((RangeConst (0 0)) ((SingleVar 28) ()))
    ((RangeConst (0 0)) ((SingleVar 29) ()))
    ((RangeConst (0 0)) ((SingleVar 30) ()))
    ((RangeConst (0 0)) ((SingleVar 31) ()))))
  (mem_type ())
  (constr_info (
    (constr_in  ())
    (constr_out ())))))

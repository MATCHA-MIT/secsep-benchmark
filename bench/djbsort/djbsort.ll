; ModuleID = 'src/bench/bench_djbsort.c'
source_filename = "src/bench/bench_djbsort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@array = dso_local global [2048 x i32] zeroinitializer, section "secret", align 16

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @int32_sort(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp slt i64 %1, 2
  br i1 %3, label %83, label %4

4:                                                ; preds = %2, %4
  %5 = phi i64 [ %8, %4 ], [ 1, %2 ]
  %6 = sub nsw i64 %1, %5
  %7 = icmp slt i64 %5, %6
  %8 = shl nsw i64 %5, 1
  br i1 %7, label %4, label %9, !llvm.loop !4

9:                                                ; preds = %4
  %10 = icmp sgt i64 %5, 0
  br i1 %10, label %11, label %83

11:                                               ; preds = %9, %80
  %12 = phi i64 [ %81, %80 ], [ %5, %9 ]
  %13 = sub nsw i64 %1, %12
  %14 = icmp sgt i64 %13, 0
  br i1 %14, label %17, label %15

15:                                               ; preds = %36, %11
  %16 = icmp sgt i64 %5, %12
  br i1 %16, label %39, label %80

17:                                               ; preds = %11, %36
  %18 = phi i64 [ %37, %36 ], [ 0, %11 ]
  %19 = and i64 %18, %12
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %21, label %36

21:                                               ; preds = %17
  %22 = add nsw i64 %18, %12
  %23 = getelementptr inbounds i32, ptr %0, i64 %22
  %24 = load i32, ptr %23, align 4, !tbaa !6
  %25 = getelementptr inbounds i32, ptr %0, i64 %18
  %26 = load i32, ptr %25, align 4, !tbaa !6
  %27 = xor i32 %26, %24
  %28 = sub nsw i32 %24, %26
  %29 = xor i32 %28, %24
  %30 = and i32 %29, %27
  %31 = xor i32 %30, %28
  %32 = icmp slt i32 %31, 0
  %33 = select i1 %32, i32 %27, i32 0
  %34 = xor i32 %33, %26
  store i32 %34, ptr %25, align 4, !tbaa !6
  %35 = xor i32 %33, %24
  store i32 %35, ptr %23, align 4, !tbaa !6
  br label %36

36:                                               ; preds = %17, %21
  %37 = add nuw nsw i64 %18, 1
  %38 = icmp eq i64 %37, %13
  br i1 %38, label %15, label %17, !llvm.loop !10

39:                                               ; preds = %15, %76
  %40 = phi i64 [ %78, %76 ], [ %5, %15 ]
  %41 = phi i64 [ %77, %76 ], [ 0, %15 ]
  %42 = sub nsw i64 %1, %40
  %43 = icmp slt i64 %41, %42
  br i1 %43, label %44, label %76

44:                                               ; preds = %39
  %45 = icmp sgt i64 %40, %12
  %46 = freeze i1 %45
  br i1 %46, label %47, label %76

47:                                               ; preds = %44, %55
  %48 = phi i64 [ %56, %55 ], [ %41, %44 ]
  %49 = and i64 %48, %12
  %50 = icmp eq i64 %49, 0
  br i1 %50, label %51, label %55

51:                                               ; preds = %47
  %52 = add nsw i64 %48, %12
  %53 = getelementptr inbounds i32, ptr %0, i64 %52
  %54 = load i32, ptr %53, align 4, !tbaa !6
  br label %58

55:                                               ; preds = %75, %47
  %56 = add nsw i64 %48, 1
  %57 = icmp slt i64 %56, %42
  br i1 %57, label %47, label %76, !llvm.loop !11

58:                                               ; preds = %51, %58
  %59 = phi i32 [ %54, %51 ], [ %71, %58 ]
  %60 = phi i64 [ %40, %51 ], [ %73, %58 ]
  %61 = add nsw i64 %60, %48
  %62 = getelementptr inbounds i32, ptr %0, i64 %61
  %63 = load i32, ptr %62, align 4, !tbaa !6
  %64 = xor i32 %63, %59
  %65 = sub nsw i32 %63, %59
  %66 = xor i32 %65, %63
  %67 = and i32 %66, %64
  %68 = xor i32 %67, %65
  %69 = icmp slt i32 %68, 0
  %70 = select i1 %69, i32 %64, i32 0
  %71 = xor i32 %70, %59
  %72 = xor i32 %70, %63
  store i32 %72, ptr %62, align 4, !tbaa !6
  %73 = lshr i64 %60, 1
  %74 = icmp sgt i64 %73, %12
  br i1 %74, label %58, label %75, !llvm.loop !12

75:                                               ; preds = %58
  store i32 %71, ptr %53, align 4, !tbaa !6
  br label %55

76:                                               ; preds = %55, %44, %39
  %77 = phi i64 [ %41, %39 ], [ %42, %44 ], [ %56, %55 ]
  %78 = ashr i64 %40, 1
  %79 = icmp sgt i64 %78, %12
  br i1 %79, label %39, label %80, !llvm.loop !13

80:                                               ; preds = %76, %15
  %81 = lshr i64 %12, 1
  %82 = icmp ult i64 %12, 2
  br i1 %82, label %83, label %11, !llvm.loop !14

83:                                               ; preds = %80, %9, %2
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #1 {
  call void @int32_sort(ptr noundef nonnull @array, i64 noundef 2048)
  ret i32 0
}

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{!"Ubuntu clang version 16.0.6 (23ubuntu4)"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
!6 = !{!7, !7, i64 0}
!7 = !{!"int", !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C/C++ TBAA"}
!10 = distinct !{!10, !5}
!11 = distinct !{!11, !5}
!12 = distinct !{!12, !5}
!13 = distinct !{!13, !5}
!14 = distinct !{!14, !5}

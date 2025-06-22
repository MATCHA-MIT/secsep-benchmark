; ModuleID = 'src/bench/bench_djbsort_simple.c'
source_filename = "src/bench/bench_djbsort_simple.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@array = dso_local global [2048 x i32] zeroinitializer, section "secret", align 16

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @int32_sort(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp slt i64 %1, 1
  br i1 %3, label %76, label %4

4:                                                ; preds = %2, %72
  %5 = phi i64 [ %74, %72 ], [ 0, %2 ]
  %6 = phi i64 [ %73, %72 ], [ %1, %2 ]
  %7 = icmp eq i64 %6, %1
  br i1 %7, label %8, label %10

8:                                                ; preds = %29, %4
  %9 = icmp slt i64 %6, %1
  br i1 %9, label %32, label %72

10:                                               ; preds = %4, %29
  %11 = phi i64 [ %30, %29 ], [ 0, %4 ]
  %12 = and i64 %11, %6
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %14, label %29

14:                                               ; preds = %10
  %15 = add nsw i64 %11, %6
  %16 = getelementptr inbounds i32, ptr %0, i64 %15
  %17 = load i32, ptr %16, align 4, !tbaa !4
  %18 = getelementptr inbounds i32, ptr %0, i64 %11
  %19 = load i32, ptr %18, align 4, !tbaa !4
  %20 = xor i32 %19, %17
  %21 = sub nsw i32 %17, %19
  %22 = xor i32 %21, %17
  %23 = and i32 %22, %20
  %24 = xor i32 %23, %21
  %25 = icmp slt i32 %24, 0
  %26 = select i1 %25, i32 %20, i32 0
  %27 = xor i32 %26, %19
  store i32 %27, ptr %18, align 4, !tbaa !4
  %28 = xor i32 %26, %17
  store i32 %28, ptr %16, align 4, !tbaa !4
  br label %29

29:                                               ; preds = %10, %14
  %30 = add nuw nsw i64 %11, 1
  %31 = icmp eq i64 %30, %5
  br i1 %31, label %8, label %10, !llvm.loop !8

32:                                               ; preds = %8, %67
  %33 = phi i64 [ %70, %67 ], [ 0, %8 ]
  %34 = phi i64 [ %69, %67 ], [ %1, %8 ]
  %35 = phi i64 [ %68, %67 ], [ 0, %8 ]
  %36 = sub nsw i64 %1, %34
  %37 = icmp slt i64 %35, %36
  br i1 %37, label %38, label %67

38:                                               ; preds = %32, %46
  %39 = phi i64 [ %47, %46 ], [ %35, %32 ]
  %40 = and i64 %39, %6
  %41 = icmp eq i64 %40, 0
  br i1 %41, label %42, label %46

42:                                               ; preds = %38
  %43 = add nsw i64 %39, %6
  %44 = getelementptr inbounds i32, ptr %0, i64 %43
  %45 = load i32, ptr %44, align 4, !tbaa !4
  br label %49

46:                                               ; preds = %66, %38
  %47 = add nsw i64 %39, 1
  %48 = icmp slt i64 %47, %36
  br i1 %48, label %38, label %67, !llvm.loop !10

49:                                               ; preds = %42, %49
  %50 = phi i32 [ %45, %42 ], [ %62, %49 ]
  %51 = phi i64 [ %34, %42 ], [ %64, %49 ]
  %52 = add nsw i64 %51, %39
  %53 = getelementptr inbounds i32, ptr %0, i64 %52
  %54 = load i32, ptr %53, align 4, !tbaa !4
  %55 = xor i32 %54, %50
  %56 = sub nsw i32 %54, %50
  %57 = xor i32 %56, %54
  %58 = and i32 %57, %55
  %59 = xor i32 %58, %56
  %60 = icmp slt i32 %59, 0
  %61 = select i1 %60, i32 %55, i32 0
  %62 = xor i32 %61, %50
  %63 = xor i32 %61, %54
  store i32 %63, ptr %53, align 4, !tbaa !4
  %64 = add nsw i64 %51, -1
  %65 = icmp sgt i64 %64, %6
  br i1 %65, label %49, label %66, !llvm.loop !11

66:                                               ; preds = %49
  store i32 %62, ptr %44, align 4, !tbaa !4
  br label %46

67:                                               ; preds = %46, %32
  %68 = phi i64 [ %35, %32 ], [ %47, %46 ]
  %69 = add nsw i64 %34, -1
  %70 = add i64 %33, 1
  %71 = icmp eq i64 %70, %5
  br i1 %71, label %72, label %32, !llvm.loop !12

72:                                               ; preds = %67, %8
  %73 = add nsw i64 %6, -1
  %74 = add nuw nsw i64 %5, 1
  %75 = icmp eq i64 %74, %1
  br i1 %75, label %76, label %4, !llvm.loop !13

76:                                               ; preds = %72, %2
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
!4 = !{!5, !5, i64 0}
!5 = !{!"int", !6, i64 0}
!6 = !{!"omnipotent char", !7, i64 0}
!7 = !{!"Simple C/C++ TBAA"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = distinct !{!11, !9}
!12 = distinct !{!12, !9}
!13 = distinct !{!13, !9}

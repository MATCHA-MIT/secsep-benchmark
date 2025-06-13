; ModuleID = 'src/bench/bench_djbsort_simple.c'
source_filename = "src/bench/bench_djbsort_simple.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@array = dso_local global [2048 x i32] zeroinitializer, section "secret", align 16

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @int32_sort(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp slt i64 %1, 1
  br i1 %3, label %76, label %4

4:                                                ; preds = %2, %73
  %5 = phi i64 [ %74, %73 ], [ %1, %2 ]
  %6 = sub nsw i64 %1, %5
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %10, label %8

8:                                                ; preds = %29, %4
  %9 = icmp slt i64 %5, %1
  br i1 %9, label %32, label %73

10:                                               ; preds = %4, %29
  %11 = phi i64 [ %30, %29 ], [ 0, %4 ]
  %12 = and i64 %11, %5
  %13 = icmp eq i64 %12, 0
  br i1 %13, label %14, label %29

14:                                               ; preds = %10
  %15 = add nsw i64 %11, %5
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
  %31 = icmp eq i64 %30, %6
  br i1 %31, label %8, label %10, !llvm.loop !8

32:                                               ; preds = %8, %69
  %33 = phi i64 [ %71, %69 ], [ %1, %8 ]
  %34 = phi i64 [ %70, %69 ], [ 0, %8 ]
  %35 = sub nsw i64 %1, %33
  %36 = icmp slt i64 %34, %35
  br i1 %36, label %37, label %69

37:                                               ; preds = %32
  %38 = icmp sgt i64 %33, %5
  %39 = freeze i1 %38
  br i1 %39, label %40, label %69

40:                                               ; preds = %37, %48
  %41 = phi i64 [ %49, %48 ], [ %34, %37 ]
  %42 = and i64 %41, %5
  %43 = icmp eq i64 %42, 0
  br i1 %43, label %44, label %48

44:                                               ; preds = %40
  %45 = add nsw i64 %41, %5
  %46 = getelementptr inbounds i32, ptr %0, i64 %45
  %47 = load i32, ptr %46, align 4, !tbaa !4
  br label %51

48:                                               ; preds = %68, %40
  %49 = add nsw i64 %41, 1
  %50 = icmp slt i64 %49, %35
  br i1 %50, label %40, label %69, !llvm.loop !10

51:                                               ; preds = %44, %51
  %52 = phi i32 [ %47, %44 ], [ %64, %51 ]
  %53 = phi i64 [ %33, %44 ], [ %66, %51 ]
  %54 = add nsw i64 %53, %41
  %55 = getelementptr inbounds i32, ptr %0, i64 %54
  %56 = load i32, ptr %55, align 4, !tbaa !4
  %57 = xor i32 %56, %52
  %58 = sub nsw i32 %56, %52
  %59 = xor i32 %58, %56
  %60 = and i32 %59, %57
  %61 = xor i32 %60, %58
  %62 = icmp slt i32 %61, 0
  %63 = select i1 %62, i32 %57, i32 0
  %64 = xor i32 %63, %52
  %65 = xor i32 %63, %56
  store i32 %65, ptr %55, align 4, !tbaa !4
  %66 = lshr i64 %53, 1
  %67 = icmp sgt i64 %66, %5
  br i1 %67, label %51, label %68, !llvm.loop !11

68:                                               ; preds = %51
  store i32 %64, ptr %46, align 4, !tbaa !4
  br label %48

69:                                               ; preds = %48, %37, %32
  %70 = phi i64 [ %34, %32 ], [ %35, %37 ], [ %49, %48 ]
  %71 = lshr i64 %33, 1
  %72 = icmp sgt i64 %71, %5
  br i1 %72, label %32, label %73, !llvm.loop !12

73:                                               ; preds = %69, %8
  %74 = lshr i64 %5, 1
  %75 = icmp ult i64 %5, 2
  br i1 %75, label %76, label %4, !llvm.loop !13

76:                                               ; preds = %73, %2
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

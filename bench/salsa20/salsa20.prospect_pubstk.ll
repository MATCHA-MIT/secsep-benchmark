; ModuleID = 'src/bench/bench_salsa20.c'
source_filename = "src/bench/bench_salsa20.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@salsa20_block.in = internal global [16 x i32] zeroinitializer, section ".secsep.secret", align 16
@salsa20_block.wordout = internal global [16 x i32] zeroinitializer, section ".secsep.secret", align 16
@salsa20.block = internal unnamed_addr global [64 x i8] zeroinitializer, section ".secsep.secret", align 16
@key = dso_local global [32 x i8] c"\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08", section ".secsep.secret", align 16
@nonce = dso_local local_unnamed_addr global i64 0, section ".secsep.secret", align 8
@msg = dso_local global [128 x i8] c"\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08\08\01\02\03\04\05\06\07\07\06\05\04\03\02\01\08", section ".secsep.secret", align 16

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @salsa20_words(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1) local_unnamed_addr #0 {
  %3 = load i32, ptr %1, align 4, !tbaa !4
  %4 = getelementptr inbounds i32, ptr %1, i64 1
  %5 = load i32, ptr %4, align 4, !tbaa !4
  %6 = getelementptr inbounds i32, ptr %1, i64 2
  %7 = load i32, ptr %6, align 4, !tbaa !4
  %8 = getelementptr inbounds i32, ptr %1, i64 3
  %9 = load i32, ptr %8, align 4, !tbaa !4
  %10 = getelementptr inbounds i32, ptr %1, i64 4
  %11 = load i32, ptr %10, align 4, !tbaa !4
  %12 = getelementptr inbounds i32, ptr %1, i64 5
  %13 = load i32, ptr %12, align 4, !tbaa !4
  %14 = getelementptr inbounds i32, ptr %1, i64 6
  %15 = load i32, ptr %14, align 4, !tbaa !4
  %16 = getelementptr inbounds i32, ptr %1, i64 7
  %17 = load i32, ptr %16, align 4, !tbaa !4
  %18 = getelementptr inbounds i32, ptr %1, i64 8
  %19 = load i32, ptr %18, align 4, !tbaa !4
  %20 = getelementptr inbounds i32, ptr %1, i64 9
  %21 = load i32, ptr %20, align 4, !tbaa !4
  %22 = getelementptr inbounds i32, ptr %1, i64 10
  %23 = load i32, ptr %22, align 4, !tbaa !4
  %24 = getelementptr inbounds i32, ptr %1, i64 11
  %25 = load i32, ptr %24, align 4, !tbaa !4
  %26 = getelementptr inbounds i32, ptr %1, i64 12
  %27 = load i32, ptr %26, align 4, !tbaa !4
  %28 = getelementptr inbounds i32, ptr %1, i64 13
  %29 = load i32, ptr %28, align 4, !tbaa !4
  %30 = getelementptr inbounds i32, ptr %1, i64 14
  %31 = load i32, ptr %30, align 4, !tbaa !4
  %32 = getelementptr inbounds i32, ptr %1, i64 15
  %33 = load i32, ptr %32, align 4, !tbaa !4
  br label %82

34:                                               ; preds = %82
  %35 = load i32, ptr %1, align 4, !tbaa !4
  %36 = add i32 %35, %159
  store i32 %36, ptr %0, align 4, !tbaa !4
  %37 = load i32, ptr %4, align 4, !tbaa !4
  %38 = add i32 %37, %150
  %39 = getelementptr inbounds i32, ptr %0, i64 1
  store i32 %38, ptr %39, align 4, !tbaa !4
  %40 = load i32, ptr %6, align 4, !tbaa !4
  %41 = add i32 %40, %153
  %42 = getelementptr inbounds i32, ptr %0, i64 2
  store i32 %41, ptr %42, align 4, !tbaa !4
  %43 = load i32, ptr %8, align 4, !tbaa !4
  %44 = add i32 %43, %156
  %45 = getelementptr inbounds i32, ptr %0, i64 3
  store i32 %44, ptr %45, align 4, !tbaa !4
  %46 = load i32, ptr %10, align 4, !tbaa !4
  %47 = add i32 %46, %168
  %48 = getelementptr inbounds i32, ptr %0, i64 4
  store i32 %47, ptr %48, align 4, !tbaa !4
  %49 = load i32, ptr %12, align 4, !tbaa !4
  %50 = add i32 %49, %171
  %51 = getelementptr inbounds i32, ptr %0, i64 5
  store i32 %50, ptr %51, align 4, !tbaa !4
  %52 = load i32, ptr %14, align 4, !tbaa !4
  %53 = add i32 %52, %162
  %54 = getelementptr inbounds i32, ptr %0, i64 6
  store i32 %53, ptr %54, align 4, !tbaa !4
  %55 = load i32, ptr %16, align 4, !tbaa !4
  %56 = add i32 %55, %165
  %57 = getelementptr inbounds i32, ptr %0, i64 7
  store i32 %56, ptr %57, align 4, !tbaa !4
  %58 = load i32, ptr %18, align 4, !tbaa !4
  %59 = add i32 %58, %177
  %60 = getelementptr inbounds i32, ptr %0, i64 8
  store i32 %59, ptr %60, align 4, !tbaa !4
  %61 = load i32, ptr %20, align 4, !tbaa !4
  %62 = add i32 %61, %180
  %63 = getelementptr inbounds i32, ptr %0, i64 9
  store i32 %62, ptr %63, align 4, !tbaa !4
  %64 = load i32, ptr %22, align 4, !tbaa !4
  %65 = add i32 %64, %183
  %66 = getelementptr inbounds i32, ptr %0, i64 10
  store i32 %65, ptr %66, align 4, !tbaa !4
  %67 = load i32, ptr %24, align 4, !tbaa !4
  %68 = add i32 %67, %174
  %69 = getelementptr inbounds i32, ptr %0, i64 11
  store i32 %68, ptr %69, align 4, !tbaa !4
  %70 = load i32, ptr %26, align 4, !tbaa !4
  %71 = add i32 %70, %186
  %72 = getelementptr inbounds i32, ptr %0, i64 12
  store i32 %71, ptr %72, align 4, !tbaa !4
  %73 = load i32, ptr %28, align 4, !tbaa !4
  %74 = add i32 %73, %189
  %75 = getelementptr inbounds i32, ptr %0, i64 13
  store i32 %74, ptr %75, align 4, !tbaa !4
  %76 = load i32, ptr %30, align 4, !tbaa !4
  %77 = add i32 %76, %192
  %78 = getelementptr inbounds i32, ptr %0, i64 14
  store i32 %77, ptr %78, align 4, !tbaa !4
  %79 = load i32, ptr %32, align 4, !tbaa !4
  %80 = add i32 %79, %195
  %81 = getelementptr inbounds i32, ptr %0, i64 15
  store i32 %80, ptr %81, align 4, !tbaa !4
  ret void

82:                                               ; preds = %2, %82
  %83 = phi i32 [ 0, %2 ], [ %196, %82 ]
  %84 = phi i32 [ %27, %2 ], [ %186, %82 ]
  %85 = phi i32 [ %3, %2 ], [ %159, %82 ]
  %86 = phi i32 [ %11, %2 ], [ %168, %82 ]
  %87 = phi i32 [ %19, %2 ], [ %177, %82 ]
  %88 = phi i32 [ %5, %2 ], [ %150, %82 ]
  %89 = phi i32 [ %13, %2 ], [ %171, %82 ]
  %90 = phi i32 [ %21, %2 ], [ %180, %82 ]
  %91 = phi i32 [ %29, %2 ], [ %189, %82 ]
  %92 = phi i32 [ %15, %2 ], [ %162, %82 ]
  %93 = phi i32 [ %23, %2 ], [ %183, %82 ]
  %94 = phi i32 [ %31, %2 ], [ %192, %82 ]
  %95 = phi i32 [ %7, %2 ], [ %153, %82 ]
  %96 = phi i32 [ %25, %2 ], [ %174, %82 ]
  %97 = phi i32 [ %33, %2 ], [ %195, %82 ]
  %98 = phi i32 [ %9, %2 ], [ %156, %82 ]
  %99 = phi i32 [ %17, %2 ], [ %165, %82 ]
  %100 = add i32 %85, %84
  %101 = call i32 @llvm.fshl.i32(i32 %100, i32 %100, i32 7)
  %102 = xor i32 %101, %86
  %103 = add i32 %102, %85
  %104 = call i32 @llvm.fshl.i32(i32 %103, i32 %103, i32 9)
  %105 = xor i32 %104, %87
  %106 = add i32 %105, %102
  %107 = call i32 @llvm.fshl.i32(i32 %106, i32 %106, i32 13)
  %108 = xor i32 %107, %84
  %109 = add i32 %108, %105
  %110 = call i32 @llvm.fshl.i32(i32 %109, i32 %109, i32 18)
  %111 = xor i32 %110, %85
  %112 = add i32 %89, %88
  %113 = call i32 @llvm.fshl.i32(i32 %112, i32 %112, i32 7)
  %114 = xor i32 %113, %90
  %115 = add i32 %114, %89
  %116 = call i32 @llvm.fshl.i32(i32 %115, i32 %115, i32 9)
  %117 = xor i32 %116, %91
  %118 = add i32 %117, %114
  %119 = call i32 @llvm.fshl.i32(i32 %118, i32 %118, i32 13)
  %120 = xor i32 %119, %88
  %121 = add i32 %120, %117
  %122 = call i32 @llvm.fshl.i32(i32 %121, i32 %121, i32 18)
  %123 = xor i32 %122, %89
  %124 = add i32 %93, %92
  %125 = call i32 @llvm.fshl.i32(i32 %124, i32 %124, i32 7)
  %126 = xor i32 %125, %94
  %127 = add i32 %126, %93
  %128 = call i32 @llvm.fshl.i32(i32 %127, i32 %127, i32 9)
  %129 = xor i32 %128, %95
  %130 = add i32 %129, %126
  %131 = call i32 @llvm.fshl.i32(i32 %130, i32 %130, i32 13)
  %132 = xor i32 %131, %92
  %133 = add i32 %132, %129
  %134 = call i32 @llvm.fshl.i32(i32 %133, i32 %133, i32 18)
  %135 = xor i32 %134, %93
  %136 = add i32 %97, %96
  %137 = call i32 @llvm.fshl.i32(i32 %136, i32 %136, i32 7)
  %138 = xor i32 %137, %98
  %139 = add i32 %138, %97
  %140 = call i32 @llvm.fshl.i32(i32 %139, i32 %139, i32 9)
  %141 = xor i32 %140, %99
  %142 = add i32 %141, %138
  %143 = call i32 @llvm.fshl.i32(i32 %142, i32 %142, i32 13)
  %144 = xor i32 %143, %96
  %145 = add i32 %144, %141
  %146 = call i32 @llvm.fshl.i32(i32 %145, i32 %145, i32 18)
  %147 = xor i32 %146, %97
  %148 = add i32 %138, %111
  %149 = call i32 @llvm.fshl.i32(i32 %148, i32 %148, i32 7)
  %150 = xor i32 %149, %120
  %151 = add i32 %150, %111
  %152 = call i32 @llvm.fshl.i32(i32 %151, i32 %151, i32 9)
  %153 = xor i32 %152, %129
  %154 = add i32 %153, %150
  %155 = call i32 @llvm.fshl.i32(i32 %154, i32 %154, i32 13)
  %156 = xor i32 %155, %138
  %157 = add i32 %156, %153
  %158 = call i32 @llvm.fshl.i32(i32 %157, i32 %157, i32 18)
  %159 = xor i32 %158, %111
  %160 = add i32 %123, %102
  %161 = call i32 @llvm.fshl.i32(i32 %160, i32 %160, i32 7)
  %162 = xor i32 %132, %161
  %163 = add i32 %162, %123
  %164 = call i32 @llvm.fshl.i32(i32 %163, i32 %163, i32 9)
  %165 = xor i32 %141, %164
  %166 = add i32 %165, %162
  %167 = call i32 @llvm.fshl.i32(i32 %166, i32 %166, i32 13)
  %168 = xor i32 %167, %102
  %169 = add i32 %168, %165
  %170 = call i32 @llvm.fshl.i32(i32 %169, i32 %169, i32 18)
  %171 = xor i32 %170, %123
  %172 = add i32 %135, %114
  %173 = call i32 @llvm.fshl.i32(i32 %172, i32 %172, i32 7)
  %174 = xor i32 %144, %173
  %175 = add i32 %174, %135
  %176 = call i32 @llvm.fshl.i32(i32 %175, i32 %175, i32 9)
  %177 = xor i32 %176, %105
  %178 = add i32 %177, %174
  %179 = call i32 @llvm.fshl.i32(i32 %178, i32 %178, i32 13)
  %180 = xor i32 %179, %114
  %181 = add i32 %180, %177
  %182 = call i32 @llvm.fshl.i32(i32 %181, i32 %181, i32 18)
  %183 = xor i32 %182, %135
  %184 = add i32 %147, %126
  %185 = call i32 @llvm.fshl.i32(i32 %184, i32 %184, i32 7)
  %186 = xor i32 %185, %108
  %187 = add i32 %186, %147
  %188 = call i32 @llvm.fshl.i32(i32 %187, i32 %187, i32 9)
  %189 = xor i32 %188, %117
  %190 = add i32 %189, %186
  %191 = call i32 @llvm.fshl.i32(i32 %190, i32 %190, i32 13)
  %192 = xor i32 %191, %126
  %193 = add i32 %192, %189
  %194 = call i32 @llvm.fshl.i32(i32 %193, i32 %193, i32 18)
  %195 = xor i32 %194, %147
  %196 = add nuw nsw i32 %83, 1
  %197 = icmp eq i32 %196, 10
  br i1 %197, label %34, label %82, !llvm.loop !8
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @salsa20_block(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #0 {
  store i32 1634760805, ptr @salsa20_block.in, align 16, !tbaa !4
  %5 = load i32, ptr %1, align 1
  store i32 %5, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 1), align 4, !tbaa !4
  %6 = getelementptr inbounds i8, ptr %1, i64 4
  %7 = load i32, ptr %6, align 1
  store i32 %7, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 2), align 8, !tbaa !4
  %8 = getelementptr inbounds i8, ptr %1, i64 8
  %9 = load i32, ptr %8, align 1
  store i32 %9, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 3), align 4, !tbaa !4
  %10 = getelementptr inbounds i8, ptr %1, i64 12
  %11 = load i32, ptr %10, align 1
  store i32 %11, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 4), align 16, !tbaa !4
  store i32 857760878, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 5), align 4, !tbaa !4
  %12 = trunc i64 %2 to i32
  store i32 %12, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 6), align 8, !tbaa !4
  %13 = lshr i64 %2, 32
  %14 = trunc i64 %13 to i32
  store i32 %14, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 7), align 4, !tbaa !4
  %15 = trunc i64 %3 to i32
  store i32 %15, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 8), align 16, !tbaa !4
  %16 = lshr i64 %3, 32
  %17 = trunc i64 %16 to i32
  store i32 %17, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 9), align 4, !tbaa !4
  store i32 2036477234, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 10), align 8, !tbaa !4
  %18 = getelementptr inbounds i8, ptr %1, i64 16
  %19 = load i32, ptr %18, align 1
  store i32 %19, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 11), align 4, !tbaa !4
  %20 = getelementptr inbounds i8, ptr %1, i64 20
  %21 = load i32, ptr %20, align 1
  store i32 %21, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 12), align 16, !tbaa !4
  %22 = getelementptr inbounds i8, ptr %1, i64 24
  %23 = load i32, ptr %22, align 1
  store i32 %23, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 13), align 4, !tbaa !4
  %24 = getelementptr inbounds i8, ptr %1, i64 28
  %25 = load i32, ptr %24, align 1
  store i32 %25, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 14), align 8, !tbaa !4
  store i32 1797285236, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 15), align 4, !tbaa !4
  call void @salsa20_words(ptr noundef nonnull @salsa20_block.wordout, ptr noundef nonnull @salsa20_block.in)
  br label %26

26:                                               ; preds = %26, %4
  %27 = phi i64 [ 0, %4 ], [ %49, %26 ]
  %28 = lshr i64 %27, 2
  %29 = and i64 %28, 1073741823
  %30 = getelementptr inbounds [16 x i32], ptr @salsa20_block.wordout, i64 0, i64 %29
  %31 = load i32, ptr %30, align 4, !tbaa !4
  %32 = trunc i64 %27 to i32
  %33 = shl i32 %32, 3
  %34 = and i32 %33, 16
  %35 = lshr i32 %31, %34
  %36 = trunc i32 %35 to i8
  %37 = getelementptr inbounds i8, ptr %0, i64 %27
  store i8 %36, ptr %37, align 1, !tbaa !10
  %38 = or i64 %27, 1
  %39 = lshr i64 %27, 2
  %40 = and i64 %39, 1073741823
  %41 = getelementptr inbounds [16 x i32], ptr @salsa20_block.wordout, i64 0, i64 %40
  %42 = load i32, ptr %41, align 4, !tbaa !4
  %43 = trunc i64 %38 to i32
  %44 = shl i32 %43, 3
  %45 = and i32 %44, 24
  %46 = lshr i32 %42, %45
  %47 = trunc i32 %46 to i8
  %48 = getelementptr inbounds i8, ptr %0, i64 %38
  store i8 %47, ptr %48, align 1, !tbaa !10
  %49 = add nuw nsw i64 %27, 2
  %50 = icmp eq i64 %49, 64
  br i1 %50, label %51, label %26, !llvm.loop !11

51:                                               ; preds = %26
  ret void
}

; Function Attrs: nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @salsa20(ptr nocapture noundef %0, i64 noundef %1, ptr nocapture noundef readonly %2, i64 noundef %3) local_unnamed_addr #1 {
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) @salsa20.block, i8 0, i64 64, i1 false)
  %5 = icmp eq i64 %1, 0
  br i1 %5, label %66, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds i8, ptr %2, i64 4
  %8 = getelementptr inbounds i8, ptr %2, i64 8
  %9 = getelementptr inbounds i8, ptr %2, i64 12
  %10 = trunc i64 %3 to i32
  %11 = lshr i64 %3, 32
  %12 = trunc i64 %11 to i32
  %13 = getelementptr inbounds i8, ptr %2, i64 16
  %14 = getelementptr inbounds i8, ptr %2, i64 20
  %15 = getelementptr inbounds i8, ptr %2, i64 24
  %16 = getelementptr inbounds i8, ptr %2, i64 28
  br label %17

17:                                               ; preds = %6, %57
  %18 = phi i64 [ 0, %6 ], [ %64, %57 ]
  %19 = trunc i64 %18 to i32
  %20 = and i32 %19, 63
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %22, label %57

22:                                               ; preds = %17
  %23 = lshr i32 %19, 6
  store i32 1634760805, ptr @salsa20_block.in, align 16, !tbaa !4
  %24 = load i32, ptr %2, align 1
  store i32 %24, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 1), align 4, !tbaa !4
  %25 = load i32, ptr %7, align 1
  store i32 %25, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 2), align 8, !tbaa !4
  %26 = load i32, ptr %8, align 1
  store i32 %26, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 3), align 4, !tbaa !4
  %27 = load i32, ptr %9, align 1
  store i32 %27, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 4), align 16, !tbaa !4
  store i32 857760878, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 5), align 4, !tbaa !4
  store i32 %10, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 6), align 8, !tbaa !4
  store i32 %12, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 7), align 4, !tbaa !4
  store i32 %23, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 8), align 16, !tbaa !4
  store i32 0, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 9), align 4, !tbaa !4
  store i32 2036477234, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 10), align 8, !tbaa !4
  %28 = load i32, ptr %13, align 1
  store i32 %28, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 11), align 4, !tbaa !4
  %29 = load i32, ptr %14, align 1
  store i32 %29, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 12), align 16, !tbaa !4
  %30 = load i32, ptr %15, align 1
  store i32 %30, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 13), align 4, !tbaa !4
  %31 = load i32, ptr %16, align 1
  store i32 %31, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 14), align 8, !tbaa !4
  store i32 1797285236, ptr getelementptr inbounds ([16 x i32], ptr @salsa20_block.in, i64 0, i64 15), align 4, !tbaa !4
  call void @salsa20_words(ptr noundef nonnull @salsa20_block.wordout, ptr noundef nonnull @salsa20_block.in)
  br label %32

32:                                               ; preds = %32, %22
  %33 = phi i64 [ 0, %22 ], [ %55, %32 ]
  %34 = lshr i64 %33, 2
  %35 = and i64 %34, 1073741823
  %36 = getelementptr inbounds [16 x i32], ptr @salsa20_block.wordout, i64 0, i64 %35
  %37 = load i32, ptr %36, align 4, !tbaa !4
  %38 = trunc i64 %33 to i32
  %39 = shl i32 %38, 3
  %40 = and i32 %39, 16
  %41 = lshr i32 %37, %40
  %42 = trunc i32 %41 to i8
  %43 = getelementptr inbounds i8, ptr @salsa20.block, i64 %33
  store i8 %42, ptr %43, align 2, !tbaa !10
  %44 = or i64 %33, 1
  %45 = lshr i64 %33, 2
  %46 = and i64 %45, 1073741823
  %47 = getelementptr inbounds [16 x i32], ptr @salsa20_block.wordout, i64 0, i64 %46
  %48 = load i32, ptr %47, align 4, !tbaa !4
  %49 = trunc i64 %44 to i32
  %50 = shl i32 %49, 3
  %51 = and i32 %50, 24
  %52 = lshr i32 %48, %51
  %53 = trunc i32 %52 to i8
  %54 = getelementptr inbounds i8, ptr @salsa20.block, i64 %44
  store i8 %53, ptr %54, align 1, !tbaa !10
  %55 = add nuw nsw i64 %33, 2
  %56 = icmp eq i64 %55, 64
  br i1 %56, label %57, label %32, !llvm.loop !11

57:                                               ; preds = %32, %17
  %58 = and i64 %18, 63
  %59 = getelementptr inbounds [64 x i8], ptr @salsa20.block, i64 0, i64 %58
  %60 = load i8, ptr %59, align 1, !tbaa !10
  %61 = getelementptr inbounds i8, ptr %0, i64 %18
  %62 = load i8, ptr %61, align 1, !tbaa !10
  %63 = xor i8 %62, %60
  store i8 %63, ptr %61, align 1, !tbaa !10
  %64 = add nuw i64 %18, 1
  %65 = icmp eq i64 %64, %1
  br i1 %65, label %66, label %17, !llvm.loop !12

66:                                               ; preds = %57, %4
  ret void
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #0 {
  br label %1

1:                                                ; preds = %0, %1
  %2 = phi i32 [ 0, %0 ], [ %7, %1 ]
  %3 = and i32 %2, 15
  %4 = sub nuw nsw i32 128, %3
  %5 = zext i32 %4 to i64
  %6 = load i64, ptr @nonce, align 8, !tbaa !13
  call void @salsa20(ptr noundef nonnull @msg, i64 noundef %5, ptr noundef nonnull @key, i64 noundef %6)
  %7 = add nuw nsw i32 %2, 1
  %8 = icmp eq i32 %7, 100
  br i1 %8, label %9, label %1, !llvm.loop !15

9:                                                ; preds = %1
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #3

attributes #0 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!4 = !{!5, !5, i64 0}
!5 = !{!"int", !6, i64 0}
!6 = !{!"omnipotent char", !7, i64 0}
!7 = !{!"Simple C/C++ TBAA"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!6, !6, i64 0}
!11 = distinct !{!11, !9}
!12 = distinct !{!12, !9}
!13 = !{!14, !14, i64 0}
!14 = !{!"long", !6, i64 0}
!15 = distinct !{!15, !9}

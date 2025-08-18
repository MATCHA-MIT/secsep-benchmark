; ModuleID = 'src/bench/bench_sha512.c'
source_filename = "src/bench/bench_sha512.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.sha512_state_st = type { [8 x i64], i64, i64, [128 x i8], i32, i32 }

@.str = private unnamed_addr constant [27 x i8] c"src/boringssl/crypto/mem.c\00", align 1
@message = dso_local global <{ [128 x i8], [128 x i8] }> <{ [128 x i8] c"\06\E3\14\81\0F\EB`\9B\D9\11\FAX\FEm\E7H\F4\EE\D8|\05\18\FD\E9\89\12\A0\13\E0\EB\B83\F4\EE\D8|\05\18\FD\E9x+`\ADD\D6`\17\D9\11\FAX\FEm\E7H\F4\EE\D8|\05\18\FD\E9\89\12\A0\13\E0\EB\B83<\08\1D\B7\F8\AD\9D\AB\F1\BE\E2\153)\F0\86^\02c\AA\05\B4\F4\E1^\02c\AA\05\B4\F4\E1x+`\ADD\D6`\17\D9\11\FAX\FEm\E7H<\08\1D\B7\F8\AD\9D\AB", [128 x i8] zeroinitializer }>, section ".secsep.secret", align 16
@out = dso_local global [64 x i8] zeroinitializer, section ".secsep.secret", align 16
@K512 = internal unnamed_addr constant [80 x i64] [i64 4794697086780616226, i64 8158064640168781261, i64 -5349999486874862801, i64 -1606136188198331460, i64 4131703408338449720, i64 6480981068601479193, i64 -7908458776815382629, i64 -6116909921290321640, i64 -2880145864133508542, i64 1334009975649890238, i64 2608012711638119052, i64 6128411473006802146, i64 8268148722764581231, i64 -9160688886553864527, i64 -7215885187991268811, i64 -4495734319001033068, i64 -1973867731355612462, i64 -1171420211273849373, i64 1135362057144423861, i64 2597628984639134821, i64 3308224258029322869, i64 5365058923640841347, i64 6679025012923562964, i64 8573033837759648693, i64 -7476448914759557205, i64 -6327057829258317296, i64 -5763719355590565569, i64 -4658551843659510044, i64 -4116276920077217854, i64 -3051310485924567259, i64 489312712824947311, i64 1452737877330783856, i64 2861767655752347644, i64 3322285676063803686, i64 5560940570517711597, i64 5996557281743188959, i64 7280758554555802590, i64 8532644243296465576, i64 -9096487096722542874, i64 -7894198246740708037, i64 -6719396339535248540, i64 -6333637450476146687, i64 -4446306890439682159, i64 -4076793802049405392, i64 -3345356375505022440, i64 -2983346525034927856, i64 -860691631967231958, i64 1182934255886127544, i64 1847814050463011016, i64 2177327727835720531, i64 2830643537854262169, i64 3796741975233480872, i64 4115178125766777443, i64 5681478168544905931, i64 6601373596472566643, i64 7507060721942968483, i64 8399075790359081724, i64 8693463985226723168, i64 -8878714635349349518, i64 -8302665154208450068, i64 -8016688836872298968, i64 -6606660893046293015, i64 -4685533653050689259, i64 -4147400797238176981, i64 -3880063495543823972, i64 -3348786107499101689, i64 -1523767162380948706, i64 -757361751448694408, i64 500013540394364858, i64 748580250866718886, i64 1242879168328830382, i64 1977374033974150939, i64 2944078676154940804, i64 3659926193048069267, i64 4368137639120453308, i64 4836135668995329356, i64 5532061633213252278, i64 6448918945643986474, i64 6902733635092675308, i64 7801388544844847127], section ".secsep.public.ro", align 16

; Function Attrs: nounwind
define dso_local ptr @OPENSSL_malloc(i64 noundef %0) local_unnamed_addr #0 {
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %2, label %7

2:                                                ; preds = %1
  %3 = call ptr @OPENSSL_memory_alloc(i64 noundef %0) #24
  %4 = icmp eq ptr %3, null
  %5 = icmp ne i64 %0, 0
  %6 = and i1 %5, %4
  br i1 %6, label %15, label %16

7:                                                ; preds = %1
  %8 = icmp ugt i64 %0, -9
  br i1 %8, label %15, label %9

9:                                                ; preds = %7
  %10 = add nuw i64 %0, 8
  %11 = call noalias ptr @malloc(i64 noundef %10) #25
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %9
  store i64 %0, ptr %11, align 8, !tbaa !4
  %14 = getelementptr inbounds i8, ptr %11, i64 8
  br label %16

15:                                               ; preds = %2, %9, %7
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %16

16:                                               ; preds = %2, %15, %13
  %17 = phi ptr [ null, %15 ], [ %3, %2 ], [ %14, %13 ]
  ret ptr %17
}

declare extern_weak ptr @OPENSSL_memory_alloc(i64 noundef) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #3

declare void @ERR_put_error(i32 noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nounwind
define dso_local ptr @OPENSSL_zalloc(i64 noundef %0) local_unnamed_addr #0 {
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %2, label %7

2:                                                ; preds = %1
  %3 = call ptr @OPENSSL_memory_alloc(i64 noundef %0) #24
  %4 = icmp eq ptr %3, null
  %5 = icmp ne i64 %0, 0
  %6 = and i1 %5, %4
  br i1 %6, label %15, label %16

7:                                                ; preds = %1
  %8 = icmp ugt i64 %0, -9
  br i1 %8, label %15, label %9

9:                                                ; preds = %7
  %10 = add nuw i64 %0, 8
  %11 = call noalias ptr @malloc(i64 noundef %10) #25
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %9
  store i64 %0, ptr %11, align 8, !tbaa !4
  %14 = getelementptr inbounds i8, ptr %11, i64 8
  br label %17

15:                                               ; preds = %2, %7, %9
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %21

16:                                               ; preds = %2
  br i1 %4, label %21, label %17

17:                                               ; preds = %13, %16
  %18 = phi ptr [ %14, %13 ], [ %3, %16 ]
  %19 = icmp eq i64 %0, 0
  br i1 %19, label %21, label %20

20:                                               ; preds = %17
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %18, i8 0, i64 %0, i1 false)
  br label %21

21:                                               ; preds = %20, %17, %15, %16
  %22 = phi ptr [ null, %15 ], [ null, %16 ], [ %18, %17 ], [ %18, %20 ]
  ret ptr %22
}

; Function Attrs: nounwind
define dso_local ptr @OPENSSL_calloc(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %8, label %4

4:                                                ; preds = %2
  %5 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %1, i64 %0)
  %6 = extractvalue { i64, i1 } %5, 1
  br i1 %6, label %7, label %8

7:                                                ; preds = %4
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 69, ptr noundef nonnull @.str, i32 noundef 267) #24
  br label %29

8:                                                ; preds = %4, %2
  %9 = mul i64 %1, %0
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %10, label %15

10:                                               ; preds = %8
  %11 = call ptr @OPENSSL_memory_alloc(i64 noundef %9) #24
  %12 = icmp eq ptr %11, null
  %13 = icmp ne i64 %9, 0
  %14 = and i1 %13, %12
  br i1 %14, label %23, label %24

15:                                               ; preds = %8
  %16 = icmp ugt i64 %9, -9
  br i1 %16, label %23, label %17

17:                                               ; preds = %15
  %18 = add nuw i64 %9, 8
  %19 = call noalias ptr @malloc(i64 noundef %18) #25
  %20 = icmp eq ptr %19, null
  br i1 %20, label %23, label %21

21:                                               ; preds = %17
  store i64 %9, ptr %19, align 8, !tbaa !4
  %22 = getelementptr inbounds i8, ptr %19, i64 8
  br label %25

23:                                               ; preds = %17, %15, %10
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %29

24:                                               ; preds = %10
  br i1 %12, label %29, label %25

25:                                               ; preds = %24, %21
  %26 = phi ptr [ %22, %21 ], [ %11, %24 ]
  %27 = icmp eq i64 %9, 0
  br i1 %27, label %29, label %28

28:                                               ; preds = %25
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %26, i8 0, i64 %9, i1 false)
  br label %29

29:                                               ; preds = %28, %25, %24, %23, %7
  %30 = phi ptr [ null, %7 ], [ null, %23 ], [ null, %24 ], [ %26, %25 ], [ %26, %28 ]
  ret ptr %30
}

; Function Attrs: nounwind
define dso_local void @OPENSSL_free(ptr noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %14, label %3

3:                                                ; preds = %1
  br i1 icmp ne (ptr @OPENSSL_memory_free, ptr null), label %4, label %5

4:                                                ; preds = %3
  call void @OPENSSL_memory_free(ptr noundef nonnull %0) #24
  br label %14

5:                                                ; preds = %3
  %6 = getelementptr inbounds i8, ptr %0, i64 -8
  %7 = load i64, ptr %6, align 8, !tbaa !4
  %8 = add i64 %7, 8
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %11, label %10

10:                                               ; preds = %5
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %6, i8 0, i64 %8, i1 false)
  br label %11

11:                                               ; preds = %5, %10
  br i1 icmp ne (ptr @sdallocx, ptr null), label %12, label %13

12:                                               ; preds = %11
  call void @sdallocx(ptr noundef nonnull %6, i64 noundef %8, i32 noundef 0) #24
  br label %14

13:                                               ; preds = %11
  call void @free(ptr noundef nonnull %6) #24
  br label %14

14:                                               ; preds = %12, %13, %1, %4
  ret void
}

declare extern_weak void @OPENSSL_memory_free(ptr noundef) #1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(argmem: write)
define dso_local void @OPENSSL_cleanse(ptr nocapture noundef writeonly %0, i64 noundef %1) local_unnamed_addr #4 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %5, label %4

4:                                                ; preds = %2
  call void @llvm.memset.p0.i64(ptr align 1 %0, i8 0, i64 %1, i1 false)
  br label %5

5:                                                ; preds = %2, %4
  ret void
}

declare extern_weak void @sdallocx(ptr noundef, i64 noundef, i32 noundef) #1

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr nocapture noundef) local_unnamed_addr #5

; Function Attrs: nounwind
define dso_local ptr @OPENSSL_realloc(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %4, label %19

4:                                                ; preds = %2
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %5, label %10

5:                                                ; preds = %4
  %6 = call ptr @OPENSSL_memory_alloc(i64 noundef %1) #24
  %7 = icmp eq ptr %6, null
  %8 = icmp ne i64 %1, 0
  %9 = and i1 %8, %7
  br i1 %9, label %18, label %55

10:                                               ; preds = %4
  %11 = icmp ugt i64 %1, -9
  br i1 %11, label %18, label %12

12:                                               ; preds = %10
  %13 = add nuw i64 %1, 8
  %14 = call noalias ptr @malloc(i64 noundef %13) #25
  %15 = icmp eq ptr %14, null
  br i1 %15, label %18, label %16

16:                                               ; preds = %12
  store i64 %1, ptr %14, align 8, !tbaa !4
  %17 = getelementptr inbounds i8, ptr %14, i64 8
  br label %55

18:                                               ; preds = %12, %10, %5
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %55

19:                                               ; preds = %2
  br i1 icmp ne (ptr @OPENSSL_memory_get_size, ptr null), label %20, label %22

20:                                               ; preds = %19
  %21 = call i64 @OPENSSL_memory_get_size(ptr noundef nonnull %0) #24
  br label %25

22:                                               ; preds = %19
  %23 = getelementptr inbounds i8, ptr %0, i64 -8
  %24 = load i64, ptr %23, align 8, !tbaa !4
  br label %25

25:                                               ; preds = %22, %20
  %26 = phi i64 [ %21, %20 ], [ %24, %22 ]
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %27, label %32

27:                                               ; preds = %25
  %28 = call ptr @OPENSSL_memory_alloc(i64 noundef %1) #24
  %29 = icmp eq ptr %28, null
  %30 = icmp ne i64 %1, 0
  %31 = and i1 %30, %29
  br i1 %31, label %40, label %41

32:                                               ; preds = %25
  %33 = icmp ugt i64 %1, -9
  br i1 %33, label %40, label %34

34:                                               ; preds = %32
  %35 = add nuw i64 %1, 8
  %36 = call noalias ptr @malloc(i64 noundef %35) #25
  %37 = icmp eq ptr %36, null
  br i1 %37, label %40, label %38

38:                                               ; preds = %34
  store i64 %1, ptr %36, align 8, !tbaa !4
  %39 = getelementptr inbounds i8, ptr %36, i64 8
  br label %42

40:                                               ; preds = %27, %32, %34
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %55

41:                                               ; preds = %27
  br i1 %29, label %55, label %42

42:                                               ; preds = %41, %38
  %43 = phi ptr [ %39, %38 ], [ %28, %41 ]
  %44 = call i64 @llvm.umin.i64(i64 %26, i64 %1)
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %43, ptr nonnull align 1 %0, i64 %44, i1 false)
  br i1 icmp ne (ptr @OPENSSL_memory_free, ptr null), label %45, label %46

45:                                               ; preds = %42
  call void @OPENSSL_memory_free(ptr noundef nonnull %0) #24
  br label %55

46:                                               ; preds = %42
  %47 = getelementptr inbounds i8, ptr %0, i64 -8
  %48 = load i64, ptr %47, align 8, !tbaa !4
  %49 = add i64 %48, 8
  %50 = icmp eq i64 %49, 0
  br i1 %50, label %52, label %51

51:                                               ; preds = %46
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %47, i8 0, i64 %49, i1 false)
  br label %52

52:                                               ; preds = %51, %46
  br i1 icmp ne (ptr @sdallocx, ptr null), label %53, label %54

53:                                               ; preds = %52
  call void @sdallocx(ptr noundef nonnull %47, i64 noundef %49, i32 noundef 0) #24
  br label %55

54:                                               ; preds = %52
  call void @free(ptr noundef nonnull %47) #24
  br label %55

55:                                               ; preds = %54, %53, %45, %40, %18, %16, %5, %41
  %56 = phi ptr [ null, %41 ], [ null, %18 ], [ %6, %5 ], [ %17, %16 ], [ null, %40 ], [ %43, %45 ], [ %43, %53 ], [ %43, %54 ]
  ret ptr %56
}

declare extern_weak i64 @OPENSSL_memory_get_size(ptr noundef) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

; Function Attrs: nounwind
define dso_local void @OPENSSL_clear_free(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %15, label %4

4:                                                ; preds = %2
  br i1 icmp ne (ptr @OPENSSL_memory_free, ptr null), label %5, label %6

5:                                                ; preds = %4
  call void @OPENSSL_memory_free(ptr noundef nonnull %0) #24
  br label %15

6:                                                ; preds = %4
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !4
  %9 = add i64 %8, 8
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %12, label %11

11:                                               ; preds = %6
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %7, i8 0, i64 %9, i1 false)
  br label %12

12:                                               ; preds = %11, %6
  br i1 icmp ne (ptr @sdallocx, ptr null), label %13, label %14

13:                                               ; preds = %12
  call void @sdallocx(ptr noundef nonnull %7, i64 noundef %9, i32 noundef 0) #24
  br label %15

14:                                               ; preds = %12
  call void @free(ptr noundef nonnull %7) #24
  br label %15

15:                                               ; preds = %2, %5, %13, %14
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @CRYPTO_secure_malloc_init(i64 noundef %0, i64 noundef %1) local_unnamed_addr #7 {
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @CRYPTO_secure_malloc_initialized() local_unnamed_addr #7 {
  ret i32 0
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i64 @CRYPTO_secure_used() local_unnamed_addr #7 {
  ret i64 0
}

; Function Attrs: nounwind
define dso_local ptr @OPENSSL_secure_malloc(i64 noundef %0) local_unnamed_addr #0 {
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %2, label %7

2:                                                ; preds = %1
  %3 = call ptr @OPENSSL_memory_alloc(i64 noundef %0) #24
  %4 = icmp eq ptr %3, null
  %5 = icmp ne i64 %0, 0
  %6 = and i1 %5, %4
  br i1 %6, label %15, label %16

7:                                                ; preds = %1
  %8 = icmp ugt i64 %0, -9
  br i1 %8, label %15, label %9

9:                                                ; preds = %7
  %10 = add nuw i64 %0, 8
  %11 = call noalias ptr @malloc(i64 noundef %10) #25
  %12 = icmp eq ptr %11, null
  br i1 %12, label %15, label %13

13:                                               ; preds = %9
  store i64 %0, ptr %11, align 8, !tbaa !4
  %14 = getelementptr inbounds i8, ptr %11, i64 8
  br label %16

15:                                               ; preds = %9, %7, %2
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %16

16:                                               ; preds = %2, %13, %15
  %17 = phi ptr [ null, %15 ], [ %3, %2 ], [ %14, %13 ]
  ret ptr %17
}

; Function Attrs: nounwind
define dso_local void @OPENSSL_secure_clear_free(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %15, label %4

4:                                                ; preds = %2
  br i1 icmp ne (ptr @OPENSSL_memory_free, ptr null), label %5, label %6

5:                                                ; preds = %4
  call void @OPENSSL_memory_free(ptr noundef nonnull %0) #24
  br label %15

6:                                                ; preds = %4
  %7 = getelementptr inbounds i8, ptr %0, i64 -8
  %8 = load i64, ptr %7, align 8, !tbaa !4
  %9 = add i64 %8, 8
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %12, label %11

11:                                               ; preds = %6
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %7, i8 0, i64 %9, i1 false)
  br label %12

12:                                               ; preds = %11, %6
  br i1 icmp ne (ptr @sdallocx, ptr null), label %13, label %14

13:                                               ; preds = %12
  call void @sdallocx(ptr noundef nonnull %7, i64 noundef %9, i32 noundef 0) #24
  br label %15

14:                                               ; preds = %12
  call void @free(ptr noundef nonnull %7) #24
  br label %15

15:                                               ; preds = %2, %5, %13, %14
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local i32 @CRYPTO_memcmp(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #8 {
  %4 = icmp eq i64 %2, 0
  br i1 %4, label %72, label %5

5:                                                ; preds = %3
  %6 = icmp ult i64 %2, 8
  br i1 %6, label %55, label %7

7:                                                ; preds = %5
  %8 = icmp ult i64 %2, 32
  br i1 %8, label %36, label %9

9:                                                ; preds = %7
  %10 = and i64 %2, -32
  br label %11

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %27, %11 ]
  %13 = phi <16 x i8> [ zeroinitializer, %9 ], [ %25, %11 ]
  %14 = phi <16 x i8> [ zeroinitializer, %9 ], [ %26, %11 ]
  %15 = getelementptr inbounds i8, ptr %0, i64 %12
  %16 = load <16 x i8>, ptr %15, align 1, !tbaa !8
  %17 = getelementptr inbounds i8, ptr %15, i64 16
  %18 = load <16 x i8>, ptr %17, align 1, !tbaa !8
  %19 = getelementptr inbounds i8, ptr %1, i64 %12
  %20 = load <16 x i8>, ptr %19, align 1, !tbaa !8
  %21 = getelementptr inbounds i8, ptr %19, i64 16
  %22 = load <16 x i8>, ptr %21, align 1, !tbaa !8
  %23 = xor <16 x i8> %20, %16
  %24 = xor <16 x i8> %22, %18
  %25 = or <16 x i8> %23, %13
  %26 = or <16 x i8> %24, %14
  %27 = add nuw i64 %12, 32
  %28 = icmp eq i64 %27, %10
  br i1 %28, label %29, label %11, !llvm.loop !9

29:                                               ; preds = %11
  %30 = or <16 x i8> %26, %25
  %31 = call i8 @llvm.vector.reduce.or.v16i8(<16 x i8> %30)
  %32 = icmp eq i64 %10, %2
  br i1 %32, label %69, label %33

33:                                               ; preds = %29
  %34 = and i64 %2, 24
  %35 = icmp eq i64 %34, 0
  br i1 %35, label %55, label %36

36:                                               ; preds = %7, %33
  %37 = phi i8 [ 0, %7 ], [ %31, %33 ]
  %38 = phi i64 [ 0, %7 ], [ %10, %33 ]
  %39 = and i64 %2, -8
  %40 = insertelement <8 x i8> <i8 poison, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0>, i8 %37, i64 0
  br label %41

41:                                               ; preds = %41, %36
  %42 = phi i64 [ %38, %36 ], [ %50, %41 ]
  %43 = phi <8 x i8> [ %40, %36 ], [ %49, %41 ]
  %44 = getelementptr inbounds i8, ptr %0, i64 %42
  %45 = load <8 x i8>, ptr %44, align 1, !tbaa !8
  %46 = getelementptr inbounds i8, ptr %1, i64 %42
  %47 = load <8 x i8>, ptr %46, align 1, !tbaa !8
  %48 = xor <8 x i8> %47, %45
  %49 = or <8 x i8> %48, %43
  %50 = add nuw i64 %42, 8
  %51 = icmp eq i64 %50, %39
  br i1 %51, label %52, label %41, !llvm.loop !13

52:                                               ; preds = %41
  %53 = call i8 @llvm.vector.reduce.or.v8i8(<8 x i8> %49)
  %54 = icmp eq i64 %39, %2
  br i1 %54, label %69, label %55

55:                                               ; preds = %5, %33, %52
  %56 = phi i64 [ 0, %5 ], [ %10, %33 ], [ %39, %52 ]
  %57 = phi i8 [ 0, %5 ], [ %31, %33 ], [ %53, %52 ]
  br label %58

58:                                               ; preds = %55, %58
  %59 = phi i64 [ %67, %58 ], [ %56, %55 ]
  %60 = phi i8 [ %66, %58 ], [ %57, %55 ]
  %61 = getelementptr inbounds i8, ptr %0, i64 %59
  %62 = load i8, ptr %61, align 1, !tbaa !8
  %63 = getelementptr inbounds i8, ptr %1, i64 %59
  %64 = load i8, ptr %63, align 1, !tbaa !8
  %65 = xor i8 %64, %62
  %66 = or i8 %65, %60
  %67 = add nuw i64 %59, 1
  %68 = icmp eq i64 %67, %2
  br i1 %68, label %69, label %58, !llvm.loop !14

69:                                               ; preds = %58, %52, %29
  %70 = phi i8 [ %31, %29 ], [ %53, %52 ], [ %66, %58 ]
  %71 = zext i8 %70 to i32
  br label %72

72:                                               ; preds = %69, %3
  %73 = phi i32 [ 0, %3 ], [ %71, %69 ]
  ret i32 %73
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local i32 @OPENSSL_hash32(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %26, label %4

4:                                                ; preds = %2
  %5 = and i64 %1, 3
  %6 = icmp ult i64 %1, 4
  br i1 %6, label %9, label %7

7:                                                ; preds = %4
  %8 = and i64 %1, -4
  br label %28

9:                                                ; preds = %28, %4
  %10 = phi i32 [ undef, %4 ], [ %54, %28 ]
  %11 = phi i64 [ 0, %4 ], [ %55, %28 ]
  %12 = phi i32 [ -2128831035, %4 ], [ %54, %28 ]
  %13 = icmp eq i64 %5, 0
  br i1 %13, label %26, label %14

14:                                               ; preds = %9, %14
  %15 = phi i64 [ %23, %14 ], [ %11, %9 ]
  %16 = phi i32 [ %22, %14 ], [ %12, %9 ]
  %17 = phi i64 [ %24, %14 ], [ 0, %9 ]
  %18 = getelementptr inbounds i8, ptr %0, i64 %15
  %19 = load i8, ptr %18, align 1, !tbaa !8
  %20 = zext i8 %19 to i32
  %21 = xor i32 %16, %20
  %22 = mul i32 %21, 16777619
  %23 = add nuw i64 %15, 1
  %24 = add i64 %17, 1
  %25 = icmp eq i64 %24, %5
  br i1 %25, label %26, label %14, !llvm.loop !15

26:                                               ; preds = %9, %14, %2
  %27 = phi i32 [ -2128831035, %2 ], [ %10, %9 ], [ %22, %14 ]
  ret i32 %27

28:                                               ; preds = %28, %7
  %29 = phi i64 [ 0, %7 ], [ %55, %28 ]
  %30 = phi i32 [ -2128831035, %7 ], [ %54, %28 ]
  %31 = phi i64 [ 0, %7 ], [ %56, %28 ]
  %32 = getelementptr inbounds i8, ptr %0, i64 %29
  %33 = load i8, ptr %32, align 1, !tbaa !8
  %34 = zext i8 %33 to i32
  %35 = xor i32 %30, %34
  %36 = mul i32 %35, 16777619
  %37 = or i64 %29, 1
  %38 = getelementptr inbounds i8, ptr %0, i64 %37
  %39 = load i8, ptr %38, align 1, !tbaa !8
  %40 = zext i8 %39 to i32
  %41 = xor i32 %36, %40
  %42 = mul i32 %41, 16777619
  %43 = or i64 %29, 2
  %44 = getelementptr inbounds i8, ptr %0, i64 %43
  %45 = load i8, ptr %44, align 1, !tbaa !8
  %46 = zext i8 %45 to i32
  %47 = xor i32 %42, %46
  %48 = mul i32 %47, 16777619
  %49 = or i64 %29, 3
  %50 = getelementptr inbounds i8, ptr %0, i64 %49
  %51 = load i8, ptr %50, align 1, !tbaa !8
  %52 = zext i8 %51 to i32
  %53 = xor i32 %48, %52
  %54 = mul i32 %53, 16777619
  %55 = add nuw i64 %29, 4
  %56 = add i64 %31, 4
  %57 = icmp eq i64 %56, %8
  br i1 %57, label %9, label %28, !llvm.loop !17
}

; Function Attrs: nofree nounwind memory(argmem: read)
define dso_local i32 @OPENSSL_strhash(ptr nocapture noundef readonly %0) local_unnamed_addr #9 {
  %2 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #26
  %3 = icmp eq i64 %2, 0
  br i1 %3, label %56, label %4

4:                                                ; preds = %1
  %5 = and i64 %2, 3
  %6 = icmp ult i64 %2, 4
  br i1 %6, label %39, label %7

7:                                                ; preds = %4
  %8 = and i64 %2, -4
  br label %9

9:                                                ; preds = %9, %7
  %10 = phi i64 [ 0, %7 ], [ %36, %9 ]
  %11 = phi i32 [ -2128831035, %7 ], [ %35, %9 ]
  %12 = phi i64 [ 0, %7 ], [ %37, %9 ]
  %13 = getelementptr inbounds i8, ptr %0, i64 %10
  %14 = load i8, ptr %13, align 1, !tbaa !8
  %15 = zext i8 %14 to i32
  %16 = xor i32 %11, %15
  %17 = mul i32 %16, 16777619
  %18 = or i64 %10, 1
  %19 = getelementptr inbounds i8, ptr %0, i64 %18
  %20 = load i8, ptr %19, align 1, !tbaa !8
  %21 = zext i8 %20 to i32
  %22 = xor i32 %17, %21
  %23 = mul i32 %22, 16777619
  %24 = or i64 %10, 2
  %25 = getelementptr inbounds i8, ptr %0, i64 %24
  %26 = load i8, ptr %25, align 1, !tbaa !8
  %27 = zext i8 %26 to i32
  %28 = xor i32 %23, %27
  %29 = mul i32 %28, 16777619
  %30 = or i64 %10, 3
  %31 = getelementptr inbounds i8, ptr %0, i64 %30
  %32 = load i8, ptr %31, align 1, !tbaa !8
  %33 = zext i8 %32 to i32
  %34 = xor i32 %29, %33
  %35 = mul i32 %34, 16777619
  %36 = add nuw i64 %10, 4
  %37 = add i64 %12, 4
  %38 = icmp eq i64 %37, %8
  br i1 %38, label %39, label %9, !llvm.loop !17

39:                                               ; preds = %9, %4
  %40 = phi i32 [ undef, %4 ], [ %35, %9 ]
  %41 = phi i64 [ 0, %4 ], [ %36, %9 ]
  %42 = phi i32 [ -2128831035, %4 ], [ %35, %9 ]
  %43 = icmp eq i64 %5, 0
  br i1 %43, label %56, label %44

44:                                               ; preds = %39, %44
  %45 = phi i64 [ %53, %44 ], [ %41, %39 ]
  %46 = phi i32 [ %52, %44 ], [ %42, %39 ]
  %47 = phi i64 [ %54, %44 ], [ 0, %39 ]
  %48 = getelementptr inbounds i8, ptr %0, i64 %45
  %49 = load i8, ptr %48, align 1, !tbaa !8
  %50 = zext i8 %49 to i32
  %51 = xor i32 %46, %50
  %52 = mul i32 %51, 16777619
  %53 = add nuw i64 %45, 1
  %54 = add i64 %47, 1
  %55 = icmp eq i64 %54, %5
  br i1 %55, label %56, label %44, !llvm.loop !18

56:                                               ; preds = %39, %44, %1
  %57 = phi i32 [ -2128831035, %1 ], [ %40, %39 ], [ %52, %44 ]
  ret i32 %57
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr nocapture noundef) local_unnamed_addr #10

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local i64 @OPENSSL_strnlen(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #8 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %12, label %4

4:                                                ; preds = %2, %9
  %5 = phi i64 [ %10, %9 ], [ 0, %2 ]
  %6 = getelementptr inbounds i8, ptr %0, i64 %5
  %7 = load i8, ptr %6, align 1, !tbaa !8
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %12, label %9

9:                                                ; preds = %4
  %10 = add nuw i64 %5, 1
  %11 = icmp eq i64 %10, %1
  br i1 %11, label %12, label %4, !llvm.loop !19

12:                                               ; preds = %9, %4, %2
  %13 = phi i64 [ 0, %2 ], [ %5, %4 ], [ %1, %9 ]
  %14 = call i64 @llvm.umin.i64(i64 %13, i64 %1)
  ret i64 %14
}

; Function Attrs: nounwind
define dso_local ptr @OPENSSL_strdup(ptr noundef readonly %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %22, label %3

3:                                                ; preds = %1
  %4 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %0) #26
  %5 = add i64 %4, 1
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %22, label %7

7:                                                ; preds = %3
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %8, label %11

8:                                                ; preds = %7
  %9 = call ptr @OPENSSL_memory_alloc(i64 noundef %5) #24
  %10 = icmp eq ptr %9, null
  br i1 %10, label %19, label %20

11:                                               ; preds = %7
  %12 = icmp ugt i64 %5, -9
  br i1 %12, label %19, label %13

13:                                               ; preds = %11
  %14 = add nuw i64 %4, 9
  %15 = call noalias ptr @malloc(i64 noundef %14) #25
  %16 = icmp eq ptr %15, null
  br i1 %16, label %19, label %17

17:                                               ; preds = %13
  store i64 %5, ptr %15, align 8, !tbaa !4
  %18 = getelementptr inbounds i8, ptr %15, i64 8
  br label %20

19:                                               ; preds = %13, %11, %8
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %22

20:                                               ; preds = %17, %8
  %21 = phi ptr [ %18, %17 ], [ %9, %8 ]
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %21, ptr nonnull align 1 %0, i64 %5, i1 false)
  br label %22

22:                                               ; preds = %20, %19, %3, %1
  %23 = phi ptr [ null, %1 ], [ null, %3 ], [ %21, %20 ], [ null, %19 ]
  ret ptr %23
}

; Function Attrs: nounwind
define dso_local ptr @OPENSSL_memdup(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %19, label %4

4:                                                ; preds = %2
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %5, label %8

5:                                                ; preds = %4
  %6 = call ptr @OPENSSL_memory_alloc(i64 noundef %1) #24
  %7 = icmp eq ptr %6, null
  br i1 %7, label %16, label %17

8:                                                ; preds = %4
  %9 = icmp ugt i64 %1, -9
  br i1 %9, label %16, label %10

10:                                               ; preds = %8
  %11 = add nuw i64 %1, 8
  %12 = call noalias ptr @malloc(i64 noundef %11) #25
  %13 = icmp eq ptr %12, null
  br i1 %13, label %16, label %14

14:                                               ; preds = %10
  store i64 %1, ptr %12, align 8, !tbaa !4
  %15 = getelementptr inbounds i8, ptr %12, i64 8
  br label %17

16:                                               ; preds = %5, %8, %10
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %19

17:                                               ; preds = %5, %14
  %18 = phi ptr [ %15, %14 ], [ %6, %5 ]
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %18, ptr align 1 %0, i64 %1, i1 false)
  br label %19

19:                                               ; preds = %16, %17, %2
  %20 = phi ptr [ null, %2 ], [ %18, %17 ], [ null, %16 ]
  ret ptr %20
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @OPENSSL_isalpha(i32 noundef %0) local_unnamed_addr #7 {
  %2 = and i32 %0, -33
  %3 = add i32 %2, -65
  %4 = icmp ult i32 %3, 26
  %5 = zext i1 %4 to i32
  ret i32 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @OPENSSL_isdigit(i32 noundef %0) local_unnamed_addr #7 {
  %2 = add i32 %0, -48
  %3 = icmp ult i32 %2, 10
  %4 = zext i1 %3 to i32
  ret i32 %4
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @OPENSSL_isxdigit(i32 noundef %0) local_unnamed_addr #7 {
  %2 = add i32 %0, -48
  %3 = icmp ult i32 %2, 10
  %4 = and i32 %0, -33
  %5 = add i32 %4, -65
  %6 = icmp ult i32 %5, 6
  %7 = or i1 %3, %6
  %8 = zext i1 %7 to i32
  ret i32 %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local i32 @OPENSSL_fromxdigit(ptr nocapture noundef writeonly %0, i32 noundef %1) local_unnamed_addr #11 {
  %3 = add i32 %1, -58
  %4 = icmp ult i32 %3, -10
  br i1 %4, label %5, label %11

5:                                                ; preds = %2
  %6 = add i32 %1, -97
  %7 = icmp ult i32 %6, 6
  br i1 %7, label %11, label %8

8:                                                ; preds = %5
  %9 = add i32 %1, -65
  %10 = icmp ult i32 %9, 6
  br i1 %10, label %11, label %15

11:                                               ; preds = %8, %5, %2
  %12 = phi i8 [ -48, %2 ], [ -87, %5 ], [ -55, %8 ]
  %13 = trunc i32 %1 to i8
  %14 = add nsw i8 %12, %13
  store i8 %14, ptr %0, align 1, !tbaa !8
  br label %15

15:                                               ; preds = %11, %8
  %16 = phi i32 [ 0, %8 ], [ 1, %11 ]
  ret i32 %16
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @OPENSSL_isalnum(i32 noundef %0) local_unnamed_addr #7 {
  %2 = and i32 %0, -33
  %3 = add i32 %2, -65
  %4 = icmp ult i32 %3, 26
  %5 = add i32 %0, -48
  %6 = icmp ult i32 %5, 10
  %7 = or i1 %6, %4
  %8 = zext i1 %7 to i32
  ret i32 %8
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @OPENSSL_tolower(i32 noundef %0) local_unnamed_addr #7 {
  %2 = add i32 %0, -65
  %3 = icmp ult i32 %2, 26
  %4 = add nsw i32 %0, 32
  %5 = select i1 %3, i32 %4, i32 %0
  ret i32 %5
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local i32 @OPENSSL_isspace(i32 noundef %0) local_unnamed_addr #7 {
  %2 = add i32 %0, -9
  %3 = icmp ult i32 %2, 5
  %4 = icmp eq i32 %0, 32
  %5 = or i1 %4, %3
  %6 = zext i1 %5 to i32
  ret i32 %6
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local i32 @OPENSSL_strcasecmp(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1) local_unnamed_addr #8 {
  %3 = load i8, ptr %0, align 1, !tbaa !8
  %4 = sext i8 %3 to i32
  %5 = add nsw i32 %4, -65
  %6 = icmp ult i32 %5, 26
  %7 = add nsw i32 %4, 32
  %8 = select i1 %6, i32 %7, i32 %4
  %9 = load i8, ptr %1, align 1, !tbaa !8
  %10 = sext i8 %9 to i32
  %11 = add nsw i32 %10, -65
  %12 = icmp ult i32 %11, 26
  %13 = add nsw i32 %10, 32
  %14 = select i1 %12, i32 %13, i32 %10
  %15 = icmp slt i32 %8, %14
  br i1 %15, label %40, label %33

16:                                               ; preds = %38
  %17 = add i64 %36, 1
  %18 = getelementptr inbounds i8, ptr %0, i64 %17
  %19 = load i8, ptr %18, align 1, !tbaa !8
  %20 = sext i8 %19 to i32
  %21 = add nsw i32 %20, -65
  %22 = icmp ult i32 %21, 26
  %23 = add nsw i32 %20, 32
  %24 = select i1 %22, i32 %23, i32 %20
  %25 = getelementptr inbounds i8, ptr %1, i64 %17
  %26 = load i8, ptr %25, align 1, !tbaa !8
  %27 = sext i8 %26 to i32
  %28 = add nsw i32 %27, -65
  %29 = icmp ult i32 %28, 26
  %30 = add nsw i32 %27, 32
  %31 = select i1 %29, i32 %30, i32 %27
  %32 = icmp slt i32 %24, %31
  br i1 %32, label %40, label %33

33:                                               ; preds = %2, %16
  %34 = phi i32 [ %31, %16 ], [ %14, %2 ]
  %35 = phi i32 [ %24, %16 ], [ %8, %2 ]
  %36 = phi i64 [ %17, %16 ], [ 0, %2 ]
  %37 = icmp sgt i32 %35, %34
  br i1 %37, label %40, label %38

38:                                               ; preds = %33
  %39 = icmp eq i32 %35, 0
  br i1 %39, label %40, label %16

40:                                               ; preds = %38, %16, %33, %2
  %41 = phi i32 [ -1, %2 ], [ 1, %33 ], [ -1, %16 ], [ 0, %38 ]
  ret i32 %41
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local i32 @OPENSSL_strncasecmp(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #8 {
  %4 = icmp eq i64 %2, 0
  br i1 %4, label %29, label %5

5:                                                ; preds = %3, %24
  %6 = phi i64 [ %26, %24 ], [ 0, %3 ]
  %7 = getelementptr inbounds i8, ptr %0, i64 %6
  %8 = load i8, ptr %7, align 1, !tbaa !8
  %9 = sext i8 %8 to i32
  %10 = add nsw i32 %9, -65
  %11 = icmp ult i32 %10, 26
  %12 = add nsw i32 %9, 32
  %13 = select i1 %11, i32 %12, i32 %9
  %14 = getelementptr inbounds i8, ptr %1, i64 %6
  %15 = load i8, ptr %14, align 1, !tbaa !8
  %16 = sext i8 %15 to i32
  %17 = add nsw i32 %16, -65
  %18 = icmp ult i32 %17, 26
  %19 = add nsw i32 %16, 32
  %20 = select i1 %18, i32 %19, i32 %16
  %21 = icmp slt i32 %13, %20
  br i1 %21, label %29, label %22

22:                                               ; preds = %5
  %23 = icmp sgt i32 %13, %20
  br i1 %23, label %29, label %24

24:                                               ; preds = %22
  %25 = icmp eq i32 %13, 0
  %26 = add nuw i64 %6, 1
  %27 = icmp eq i64 %26, %2
  %28 = select i1 %25, i1 true, i1 %27
  br i1 %28, label %29, label %5, !llvm.loop !20

29:                                               ; preds = %24, %5, %22, %3
  %30 = phi i32 [ 0, %3 ], [ 1, %22 ], [ -1, %5 ], [ 0, %24 ]
  ret i32 %30
}

; Function Attrs: nofree nounwind
define dso_local i32 @BIO_snprintf(ptr nocapture noundef %0, i64 noundef %1, ptr nocapture noundef readonly %2, ...) local_unnamed_addr #12 {
  %4 = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4) #24
  call void @llvm.va_start(ptr nonnull %4)
  %5 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef nonnull %4) #24
  call void @llvm.va_end(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #24
  ret i32 %5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #13

; Function Attrs: nofree nounwind
define dso_local i32 @BIO_vsnprintf(ptr nocapture noundef %0, i64 noundef %1, ptr nocapture noundef readonly %2, ptr noundef %3) local_unnamed_addr #12 {
  %5 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #24
  ret i32 %5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #13

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr nocapture noundef, i64 noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #14

; Function Attrs: nounwind
define dso_local i32 @OPENSSL_vasprintf_internal(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = alloca [1 x %struct.__va_list_tag], align 16
  %6 = icmp eq i32 %3, 0
  %7 = select i1 %6, ptr @OPENSSL_malloc, ptr @malloc
  %8 = select i1 %6, ptr @OPENSSL_free, ptr @free
  %9 = select i1 %6, ptr @OPENSSL_realloc, ptr @realloc
  %10 = call ptr %7(i64 noundef 64) #24, !callees !21
  %11 = icmp eq ptr %10, null
  br i1 %11, label %33, label %12

12:                                               ; preds = %4
  call void @llvm.va_copy(ptr nonnull %5, ptr %2)
  %13 = call i32 @vsnprintf(ptr noundef nonnull %10, i64 noundef 64, ptr noundef %1, ptr noundef nonnull %5) #24
  call void @llvm.va_end(ptr nonnull %5)
  %14 = icmp slt i32 %13, 0
  br i1 %14, label %33, label %15

15:                                               ; preds = %12
  %16 = icmp ugt i32 %13, 63
  br i1 %16, label %17, label %24

17:                                               ; preds = %15
  %18 = zext i32 %13 to i64
  %19 = add nuw nsw i64 %18, 1
  %20 = call ptr %9(ptr noundef nonnull %10, i64 noundef %19) #24, !callees !22
  %21 = icmp eq ptr %20, null
  br i1 %21, label %33, label %22

22:                                               ; preds = %17
  %23 = call i32 @vsnprintf(ptr noundef nonnull %20, i64 noundef %19, ptr noundef %1, ptr noundef %2) #24
  br label %24

24:                                               ; preds = %22, %15
  %25 = phi ptr [ %10, %15 ], [ %20, %22 ]
  %26 = phi i64 [ 64, %15 ], [ %19, %22 ]
  %27 = phi i32 [ %13, %15 ], [ %23, %22 ]
  %28 = icmp sgt i32 %27, -1
  %29 = zext i32 %27 to i64
  %30 = icmp ugt i64 %26, %29
  %31 = and i1 %28, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %24
  store ptr %25, ptr %0, align 8, !tbaa !23
  br label %36

33:                                               ; preds = %17, %24, %12, %4
  %34 = phi ptr [ null, %4 ], [ %10, %12 ], [ %25, %24 ], [ %10, %17 ]
  call void %8(ptr noundef %34) #24, !callees !25
  store ptr null, ptr %0, align 8, !tbaa !23
  %35 = call ptr @__errno_location() #27
  store i32 12, ptr %35, align 4, !tbaa !26
  br label %36

36:                                               ; preds = %33, %32
  %37 = phi i32 [ -1, %33 ], [ %27, %32 ]
  ret i32 %37
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite)
declare noalias noundef ptr @realloc(ptr allocptr nocapture noundef, i64 noundef) local_unnamed_addr #15

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_copy(ptr, ptr) #13

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare ptr @__errno_location() local_unnamed_addr #16

; Function Attrs: nounwind
define dso_local i32 @OPENSSL_vasprintf(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr noundef %2) local_unnamed_addr #0 {
  %4 = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4)
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %5, label %8

5:                                                ; preds = %3
  %6 = call ptr @OPENSSL_memory_alloc(i64 noundef 64) #24
  %7 = icmp eq ptr %6, null
  br i1 %7, label %35, label %13

8:                                                ; preds = %3
  %9 = call noalias dereferenceable_or_null(72) ptr @malloc(i64 noundef 72) #25
  %10 = icmp eq ptr %9, null
  br i1 %10, label %35, label %11

11:                                               ; preds = %8
  store i64 64, ptr %9, align 8, !tbaa !4
  %12 = getelementptr inbounds i8, ptr %9, i64 8
  br label %13

13:                                               ; preds = %5, %11
  %14 = phi ptr [ %12, %11 ], [ %6, %5 ]
  call void @llvm.va_copy(ptr nonnull %4, ptr %2)
  %15 = call i32 @vsnprintf(ptr noundef nonnull %14, i64 noundef 64, ptr noundef %1, ptr noundef nonnull %4) #24
  call void @llvm.va_end(ptr nonnull %4)
  %16 = icmp slt i32 %15, 0
  br i1 %16, label %36, label %17

17:                                               ; preds = %13
  %18 = icmp ugt i32 %15, 63
  br i1 %18, label %19, label %26

19:                                               ; preds = %17
  %20 = zext i32 %15 to i64
  %21 = add nuw nsw i64 %20, 1
  %22 = call ptr @OPENSSL_realloc(ptr noundef nonnull %14, i64 noundef %21) #24, !callees !22
  %23 = icmp eq ptr %22, null
  br i1 %23, label %36, label %24

24:                                               ; preds = %19
  %25 = call i32 @vsnprintf(ptr noundef nonnull %22, i64 noundef %21, ptr noundef %1, ptr noundef %2) #24
  br label %26

26:                                               ; preds = %24, %17
  %27 = phi ptr [ %14, %17 ], [ %22, %24 ]
  %28 = phi i64 [ 64, %17 ], [ %21, %24 ]
  %29 = phi i32 [ %15, %17 ], [ %25, %24 ]
  %30 = icmp sgt i32 %29, -1
  %31 = zext i32 %29 to i64
  %32 = icmp ugt i64 %28, %31
  %33 = and i1 %30, %32
  br i1 %33, label %34, label %36

34:                                               ; preds = %26
  store ptr %27, ptr %0, align 8, !tbaa !23
  br label %50

35:                                               ; preds = %8, %5
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %48

36:                                               ; preds = %13, %26, %19
  %37 = phi ptr [ %14, %19 ], [ %27, %26 ], [ %14, %13 ]
  br i1 icmp ne (ptr @OPENSSL_memory_free, ptr null), label %38, label %39

38:                                               ; preds = %36
  call void @OPENSSL_memory_free(ptr noundef nonnull %37) #24
  br label %48

39:                                               ; preds = %36
  %40 = getelementptr inbounds i8, ptr %37, i64 -8
  %41 = load i64, ptr %40, align 8, !tbaa !4
  %42 = add i64 %41, 8
  %43 = icmp eq i64 %42, 0
  br i1 %43, label %45, label %44

44:                                               ; preds = %39
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %40, i8 0, i64 %42, i1 false)
  br label %45

45:                                               ; preds = %44, %39
  br i1 icmp ne (ptr @sdallocx, ptr null), label %46, label %47

46:                                               ; preds = %45
  call void @sdallocx(ptr noundef nonnull %40, i64 noundef %42, i32 noundef 0) #24
  br label %48

47:                                               ; preds = %45
  call void @free(ptr noundef nonnull %40) #24
  br label %48

48:                                               ; preds = %35, %38, %46, %47
  store ptr null, ptr %0, align 8, !tbaa !23
  %49 = call ptr @__errno_location() #27
  store i32 12, ptr %49, align 4, !tbaa !26
  br label %50

50:                                               ; preds = %34, %48
  %51 = phi i32 [ -1, %48 ], [ %29, %34 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4)
  ret i32 %51
}

; Function Attrs: nounwind
define dso_local i32 @OPENSSL_asprintf(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ...) local_unnamed_addr #0 {
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #24
  call void @llvm.va_start(ptr nonnull %3)
  %4 = call i32 @OPENSSL_vasprintf(ptr noundef %0, ptr noundef %1, ptr noundef nonnull %3)
  call void @llvm.va_end(ptr nonnull %3)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #24
  ret i32 %4
}

; Function Attrs: nounwind
define dso_local ptr @OPENSSL_strndup(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq i64 %1, 0
  br i1 %3, label %12, label %4

4:                                                ; preds = %2, %9
  %5 = phi i64 [ %10, %9 ], [ 0, %2 ]
  %6 = getelementptr inbounds i8, ptr %0, i64 %5
  %7 = load i8, ptr %6, align 1, !tbaa !8
  %8 = icmp eq i8 %7, 0
  br i1 %8, label %12, label %9

9:                                                ; preds = %4
  %10 = add nuw i64 %5, 1
  %11 = icmp eq i64 %10, %1
  br i1 %11, label %12, label %4, !llvm.loop !19

12:                                               ; preds = %4, %9, %2
  %13 = phi i64 [ 0, %2 ], [ %1, %9 ], [ %5, %4 ]
  %14 = call i64 @llvm.umin.i64(i64 %13, i64 %1)
  %15 = icmp eq i64 %14, -1
  br i1 %15, label %16, label %17

16:                                               ; preds = %12
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 560) #24
  br label %37

17:                                               ; preds = %12
  %18 = add nuw i64 %14, 1
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %19, label %22

19:                                               ; preds = %17
  %20 = call ptr @OPENSSL_memory_alloc(i64 noundef %18) #24
  %21 = icmp eq ptr %20, null
  br i1 %21, label %30, label %31

22:                                               ; preds = %17
  %23 = icmp ugt i64 %14, -10
  br i1 %23, label %30, label %24

24:                                               ; preds = %22
  %25 = add nuw i64 %14, 9
  %26 = call noalias ptr @malloc(i64 noundef %25) #25
  %27 = icmp eq ptr %26, null
  br i1 %27, label %30, label %28

28:                                               ; preds = %24
  store i64 %18, ptr %26, align 8, !tbaa !4
  %29 = getelementptr inbounds i8, ptr %26, i64 8
  br label %31

30:                                               ; preds = %19, %22, %24
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %37

31:                                               ; preds = %19, %28
  %32 = phi ptr [ %29, %28 ], [ %20, %19 ]
  %33 = icmp eq i64 %14, 0
  br i1 %33, label %35, label %34

34:                                               ; preds = %31
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %32, ptr align 1 %0, i64 %14, i1 false)
  br label %35

35:                                               ; preds = %31, %34
  %36 = getelementptr inbounds i8, ptr %32, i64 %14
  store i8 0, ptr %36, align 1, !tbaa !8
  br label %37

37:                                               ; preds = %30, %35, %16
  %38 = phi ptr [ null, %16 ], [ %32, %35 ], [ null, %30 ]
  ret ptr %38
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i64 @OPENSSL_strlcpy(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #17 {
  %4 = icmp ugt i64 %2, 1
  br i1 %4, label %5, label %18

5:                                                ; preds = %3
  %6 = add i64 %2, -1
  br label %7

7:                                                ; preds = %5, %13
  %8 = phi i64 [ %16, %13 ], [ 0, %5 ]
  %9 = phi ptr [ %14, %13 ], [ %1, %5 ]
  %10 = phi ptr [ %15, %13 ], [ %0, %5 ]
  %11 = load i8, ptr %9, align 1, !tbaa !8
  %12 = icmp eq i8 %11, 0
  br i1 %12, label %20, label %13

13:                                               ; preds = %7
  %14 = getelementptr inbounds i8, ptr %9, i64 1
  %15 = getelementptr inbounds i8, ptr %10, i64 1
  store i8 %11, ptr %10, align 1, !tbaa !8
  %16 = add nuw i64 %8, 1
  %17 = icmp eq i64 %16, %6
  br i1 %17, label %20, label %7, !llvm.loop !28

18:                                               ; preds = %3
  %19 = icmp eq i64 %2, 0
  br i1 %19, label %24, label %20

20:                                               ; preds = %13, %7, %18
  %21 = phi ptr [ %0, %18 ], [ %15, %13 ], [ %10, %7 ]
  %22 = phi ptr [ %1, %18 ], [ %14, %13 ], [ %9, %7 ]
  %23 = phi i64 [ 0, %18 ], [ %6, %13 ], [ %8, %7 ]
  store i8 0, ptr %21, align 1, !tbaa !8
  br label %24

24:                                               ; preds = %20, %18
  %25 = phi ptr [ %22, %20 ], [ %1, %18 ]
  %26 = phi i64 [ %23, %20 ], [ 0, %18 ]
  %27 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %25) #26
  %28 = add i64 %27, %26
  ret i64 %28
}

; Function Attrs: nofree nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i64 @OPENSSL_strlcat(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #17 {
  %4 = icmp eq i64 %2, 0
  br i1 %4, label %35, label %5

5:                                                ; preds = %3, %11
  %6 = phi i64 [ %12, %11 ], [ 0, %3 ]
  %7 = phi i64 [ %13, %11 ], [ %2, %3 ]
  %8 = phi ptr [ %14, %11 ], [ %0, %3 ]
  %9 = load i8, ptr %8, align 1, !tbaa !8
  %10 = icmp eq i8 %9, 0
  br i1 %10, label %16, label %11

11:                                               ; preds = %5
  %12 = add nuw i64 %6, 1
  %13 = add i64 %7, -1
  %14 = getelementptr inbounds i8, ptr %8, i64 1
  %15 = icmp eq i64 %13, 0
  br i1 %15, label %35, label %5, !llvm.loop !29

16:                                               ; preds = %5
  %17 = icmp ugt i64 %7, 1
  br i1 %17, label %18, label %31

18:                                               ; preds = %16
  %19 = add i64 %7, -1
  br label %20

20:                                               ; preds = %26, %18
  %21 = phi i64 [ %29, %26 ], [ 0, %18 ]
  %22 = phi ptr [ %27, %26 ], [ %1, %18 ]
  %23 = phi ptr [ %28, %26 ], [ %8, %18 ]
  %24 = load i8, ptr %22, align 1, !tbaa !8
  %25 = icmp eq i8 %24, 0
  br i1 %25, label %31, label %26

26:                                               ; preds = %20
  %27 = getelementptr inbounds i8, ptr %22, i64 1
  %28 = getelementptr inbounds i8, ptr %23, i64 1
  store i8 %24, ptr %23, align 1, !tbaa !8
  %29 = add nuw i64 %21, 1
  %30 = icmp eq i64 %29, %19
  br i1 %30, label %31, label %20, !llvm.loop !28

31:                                               ; preds = %26, %20, %16
  %32 = phi ptr [ %8, %16 ], [ %23, %20 ], [ %28, %26 ]
  %33 = phi ptr [ %1, %16 ], [ %22, %20 ], [ %27, %26 ]
  %34 = phi i64 [ 0, %16 ], [ %21, %20 ], [ %19, %26 ]
  store i8 0, ptr %32, align 1, !tbaa !8
  br label %35

35:                                               ; preds = %11, %3, %31
  %36 = phi i64 [ %6, %31 ], [ 0, %3 ], [ %2, %11 ]
  %37 = phi ptr [ %33, %31 ], [ %1, %3 ], [ %1, %11 ]
  %38 = phi i64 [ %34, %31 ], [ 0, %3 ], [ 0, %11 ]
  %39 = call i64 @strlen(ptr noundef nonnull dereferenceable(1) %37) #26
  %40 = add i64 %38, %36
  %41 = add i64 %40, %39
  ret i64 %41
}

; Function Attrs: nounwind
define dso_local ptr @CRYPTO_malloc(i64 noundef %0, ptr nocapture noundef readnone %1, i32 noundef %2) local_unnamed_addr #0 {
  br i1 icmp ne (ptr @OPENSSL_memory_alloc, ptr null), label %4, label %9

4:                                                ; preds = %3
  %5 = call ptr @OPENSSL_memory_alloc(i64 noundef %0) #24
  %6 = icmp eq ptr %5, null
  %7 = icmp ne i64 %0, 0
  %8 = and i1 %7, %6
  br i1 %8, label %17, label %18

9:                                                ; preds = %3
  %10 = icmp ugt i64 %0, -9
  br i1 %10, label %17, label %11

11:                                               ; preds = %9
  %12 = add nuw i64 %0, 8
  %13 = call noalias ptr @malloc(i64 noundef %12) #25
  %14 = icmp eq ptr %13, null
  br i1 %14, label %17, label %15

15:                                               ; preds = %11
  store i64 %0, ptr %13, align 8, !tbaa !4
  %16 = getelementptr inbounds i8, ptr %13, i64 8
  br label %18

17:                                               ; preds = %11, %9, %4
  call void @ERR_put_error(i32 noundef 14, i32 noundef 0, i32 noundef 65, ptr noundef nonnull @.str, i32 noundef 253) #24
  br label %18

18:                                               ; preds = %4, %15, %17
  %19 = phi ptr [ null, %17 ], [ %5, %4 ], [ %16, %15 ]
  ret ptr %19
}

; Function Attrs: nounwind
define dso_local ptr @CRYPTO_realloc(ptr noundef %0, i64 noundef %1, ptr nocapture noundef readnone %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = call ptr @OPENSSL_realloc(ptr noundef %0, i64 noundef %1)
  ret ptr %5
}

; Function Attrs: nounwind
define dso_local void @CRYPTO_free(ptr noundef %0, ptr nocapture noundef readnone %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq ptr %0, null
  br i1 %4, label %16, label %5

5:                                                ; preds = %3
  br i1 icmp ne (ptr @OPENSSL_memory_free, ptr null), label %6, label %7

6:                                                ; preds = %5
  call void @OPENSSL_memory_free(ptr noundef nonnull %0) #24
  br label %16

7:                                                ; preds = %5
  %8 = getelementptr inbounds i8, ptr %0, i64 -8
  %9 = load i64, ptr %8, align 8, !tbaa !4
  %10 = add i64 %9, 8
  %11 = icmp eq i64 %10, 0
  br i1 %11, label %13, label %12

12:                                               ; preds = %7
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %8, i8 0, i64 %10, i1 false)
  br label %13

13:                                               ; preds = %12, %7
  br i1 icmp ne (ptr @sdallocx, ptr null), label %14, label %15

14:                                               ; preds = %13
  call void @sdallocx(ptr noundef nonnull %8, i64 noundef %10, i32 noundef 0) #24
  br label %16

15:                                               ; preds = %13
  call void @free(ptr noundef nonnull %8) #24
  br label %16

16:                                               ; preds = %3, %6, %14, %15
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local i32 @SHA384_Init(ptr nocapture noundef writeonly %0) local_unnamed_addr #11 {
  store i64 -3766243637369397544, ptr %0, align 8, !tbaa !4
  %2 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 1
  store i64 7105036623409894663, ptr %2, align 8, !tbaa !4
  %3 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 2
  store i64 -7973340178411365097, ptr %3, align 8, !tbaa !4
  %4 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 3
  store i64 1526699215303891257, ptr %4, align 8, !tbaa !4
  %5 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 4
  store i64 7436329637833083697, ptr %5, align 8, !tbaa !4
  %6 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 5
  store i64 -8163818279084223215, ptr %6, align 8, !tbaa !4
  %7 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 6
  store i64 -2662702644619276377, ptr %7, align 8, !tbaa !4
  %8 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 7
  store i64 5167115440072839076, ptr %8, align 8, !tbaa !4
  %9 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 1
  %10 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 4
  store i32 0, ptr %10, align 8, !tbaa !30
  %11 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 5
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %9, i8 0, i64 16, i1 false)
  store i32 48, ptr %11, align 4, !tbaa !32
  ret i32 1
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local i32 @SHA512_Init(ptr nocapture noundef writeonly %0) local_unnamed_addr #11 {
  store i64 7640891576956012808, ptr %0, align 8, !tbaa !4
  %2 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 1
  store i64 -4942790177534073029, ptr %2, align 8, !tbaa !4
  %3 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 2
  store i64 4354685564936845355, ptr %3, align 8, !tbaa !4
  %4 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 3
  store i64 -6534734903238641935, ptr %4, align 8, !tbaa !4
  %5 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 4
  store i64 5840696475078001361, ptr %5, align 8, !tbaa !4
  %6 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 5
  store i64 -7276294671716946913, ptr %6, align 8, !tbaa !4
  %7 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 6
  store i64 2270897969802886507, ptr %7, align 8, !tbaa !4
  %8 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 7
  store i64 6620516959819538809, ptr %8, align 8, !tbaa !4
  %9 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 1
  %10 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 4
  store i32 0, ptr %10, align 8, !tbaa !30
  %11 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 5
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %9, i8 0, i64 16, i1 false)
  store i32 64, ptr %11, align 4, !tbaa !32
  ret i32 1
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local i32 @SHA512_256_Init(ptr nocapture noundef writeonly %0) local_unnamed_addr #11 {
  store i64 2463787394917988140, ptr %0, align 8, !tbaa !4
  %2 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 1
  store i64 -6965556091613846334, ptr %2, align 8, !tbaa !4
  %3 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 2
  store i64 2563595384472711505, ptr %3, align 8, !tbaa !4
  %4 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 3
  store i64 -7622211418569250115, ptr %4, align 8, !tbaa !4
  %5 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 4
  store i64 -7626776825740460061, ptr %5, align 8, !tbaa !4
  %6 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 5
  store i64 -4729309413028513390, ptr %6, align 8, !tbaa !4
  %7 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 6
  store i64 3098927326965381290, ptr %7, align 8, !tbaa !4
  %8 = getelementptr inbounds [8 x i64], ptr %0, i64 0, i64 7
  store i64 1060366662362279074, ptr %8, align 8, !tbaa !4
  %9 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 1
  %10 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 4
  store i32 0, ptr %10, align 8, !tbaa !30
  %11 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 5
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %9, i8 0, i64 16, i1 false)
  store i32 32, ptr %11, align 4, !tbaa !32
  ret i32 1
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local ptr @SHA384(ptr nocapture noundef readonly %0, i64 noundef %1, ptr noundef returned writeonly %2) local_unnamed_addr #18 {
  %4 = alloca %struct.sha512_state_st, align 8
  call void @llvm.lifetime.start.p0(i64 216, ptr nonnull %4) #24
  store i64 -3766243637369397544, ptr %4, align 8, !tbaa !4
  %5 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 1
  store i64 7105036623409894663, ptr %5, align 8, !tbaa !4
  %6 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 2
  store i64 -7973340178411365097, ptr %6, align 8, !tbaa !4
  %7 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 3
  store i64 1526699215303891257, ptr %7, align 8, !tbaa !4
  %8 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 4
  store i64 7436329637833083697, ptr %8, align 8, !tbaa !4
  %9 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 5
  store i64 -8163818279084223215, ptr %9, align 8, !tbaa !4
  %10 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 6
  store i64 -2662702644619276377, ptr %10, align 8, !tbaa !4
  %11 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 7
  store i64 5167115440072839076, ptr %11, align 8, !tbaa !4
  %12 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 1
  %13 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 4
  store i32 0, ptr %13, align 8, !tbaa !30
  %14 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 5
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %12, i8 0, i64 16, i1 false)
  store i32 48, ptr %14, align 4, !tbaa !32
  %15 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3
  %16 = icmp eq i64 %1, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %3
  store i8 -128, ptr %15, align 8, !tbaa !8
  br label %50

18:                                               ; preds = %3
  %19 = shl i64 %1, 3
  %20 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 2
  %21 = lshr i64 %1, 61
  store i64 %21, ptr %20, align 8, !tbaa !33
  store i64 %19, ptr %12, align 8, !tbaa !34
  %22 = icmp ugt i64 %1, 127
  br i1 %22, label %23, label %32

23:                                               ; preds = %18
  %24 = lshr i64 %1, 7
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef %0, i64 noundef %24)
  %25 = getelementptr inbounds i8, ptr %0, i64 %1
  %26 = and i64 %1, 127
  %27 = sub nsw i64 0, %26
  %28 = getelementptr inbounds i8, ptr %25, i64 %27
  %29 = icmp eq i64 %26, 0
  br i1 %29, label %30, label %32

30:                                               ; preds = %23
  %31 = load i32, ptr %13, align 8, !tbaa !30
  br label %36

32:                                               ; preds = %18, %23
  %33 = phi ptr [ %28, %23 ], [ %0, %18 ]
  %34 = phi i64 [ %26, %23 ], [ %1, %18 ]
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %15, ptr align 1 %33, i64 %34, i1 false)
  %35 = trunc i64 %34 to i32
  store i32 %35, ptr %13, align 8, !tbaa !30
  br label %36

36:                                               ; preds = %30, %32
  %37 = phi i32 [ %35, %32 ], [ %31, %30 ]
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds i8, ptr %15, i64 %38
  store i8 -128, ptr %39, align 1, !tbaa !8
  %40 = add nuw nsw i64 %38, 1
  %41 = icmp ugt i32 %37, 111
  br i1 %41, label %42, label %48

42:                                               ; preds = %36
  %43 = icmp eq i32 %37, 127
  br i1 %43, label %47, label %44

44:                                               ; preds = %42
  %45 = sub nsw i64 127, %38
  %46 = getelementptr inbounds i8, ptr %15, i64 %40
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %46, i8 0, i64 %45, i1 false)
  br label %47

47:                                               ; preds = %44, %42
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef nonnull %15, i64 noundef 1)
  br label %50

48:                                               ; preds = %36
  %49 = icmp eq i64 %40, 112
  br i1 %49, label %54, label %50

50:                                               ; preds = %17, %48, %47
  %51 = phi i64 [ 0, %47 ], [ %40, %48 ], [ 1, %17 ]
  %52 = sub nsw i64 112, %51
  %53 = getelementptr inbounds i8, ptr %15, i64 %51
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %53, i8 0, i64 %52, i1 false)
  br label %54

54:                                               ; preds = %50, %48
  %55 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3, i64 112
  %56 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 2
  %57 = load i64, ptr %56, align 8, !tbaa !33
  %58 = call i64 @llvm.bswap.i64(i64 %57)
  store i64 %58, ptr %55, align 8
  %59 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3, i64 120
  %60 = load i64, ptr %12, align 8, !tbaa !34
  %61 = call i64 @llvm.bswap.i64(i64 %60)
  store i64 %61, ptr %59, align 8
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef nonnull %15, i64 noundef 1)
  %62 = icmp eq ptr %2, null
  br i1 %62, label %81, label %63

63:                                               ; preds = %54
  %64 = load i64, ptr %4, align 8, !tbaa !4
  %65 = call i64 @llvm.bswap.i64(i64 %64)
  store i64 %65, ptr %2, align 1
  %66 = getelementptr inbounds i8, ptr %2, i64 8
  %67 = load i64, ptr %5, align 8, !tbaa !4
  %68 = call i64 @llvm.bswap.i64(i64 %67)
  store i64 %68, ptr %66, align 1
  %69 = getelementptr inbounds i8, ptr %2, i64 16
  %70 = load i64, ptr %6, align 8, !tbaa !4
  %71 = call i64 @llvm.bswap.i64(i64 %70)
  store i64 %71, ptr %69, align 1
  %72 = getelementptr inbounds i8, ptr %2, i64 24
  %73 = load i64, ptr %7, align 8, !tbaa !4
  %74 = call i64 @llvm.bswap.i64(i64 %73)
  store i64 %74, ptr %72, align 1
  %75 = getelementptr inbounds i8, ptr %2, i64 32
  %76 = load i64, ptr %8, align 8, !tbaa !4
  %77 = call i64 @llvm.bswap.i64(i64 %76)
  store i64 %77, ptr %75, align 1
  %78 = getelementptr inbounds i8, ptr %2, i64 40
  %79 = load i64, ptr %9, align 8, !tbaa !4
  %80 = call i64 @llvm.bswap.i64(i64 %79)
  store i64 %80, ptr %78, align 1
  br label %81

81:                                               ; preds = %54, %63
  call void @llvm.lifetime.end.p0(i64 216, ptr nonnull %4) #24
  ret ptr %2
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @SHA384_Update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #18 {
  %4 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 3
  %5 = icmp eq i64 %2, 0
  br i1 %5, label %55, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 1
  %8 = load i64, ptr %7, align 8, !tbaa !34
  %9 = shl i64 %2, 3
  %10 = add i64 %8, %9
  %11 = icmp ult i64 %10, %8
  %12 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 2
  %13 = load i64, ptr %12, align 8, !tbaa !33
  %14 = zext i1 %11 to i64
  %15 = lshr i64 %2, 61
  %16 = add i64 %13, %15
  %17 = add i64 %16, %14
  store i64 %17, ptr %12, align 8, !tbaa !33
  store i64 %10, ptr %7, align 8, !tbaa !34
  %18 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 4
  %19 = load i32, ptr %18, align 8, !tbaa !30
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %37, label %21

21:                                               ; preds = %6
  %22 = zext i32 %19 to i64
  %23 = sub nsw i64 128, %22
  %24 = icmp ugt i64 %23, %2
  br i1 %24, label %25, label %30

25:                                               ; preds = %21
  %26 = getelementptr inbounds i8, ptr %4, i64 %22
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %1, i64 %2, i1 false)
  %27 = trunc i64 %2 to i32
  %28 = load i32, ptr %18, align 8, !tbaa !30
  %29 = add i32 %28, %27
  br label %53

30:                                               ; preds = %21
  %31 = icmp eq i32 %19, 128
  br i1 %31, label %34, label %32

32:                                               ; preds = %30
  %33 = getelementptr inbounds i8, ptr %4, i64 %22
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %33, ptr align 1 %1, i64 %23, i1 false)
  br label %34

34:                                               ; preds = %32, %30
  store i32 0, ptr %18, align 8, !tbaa !30
  %35 = sub i64 %2, %23
  %36 = getelementptr inbounds i8, ptr %1, i64 %23
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %0, ptr noundef nonnull %4, i64 noundef 1)
  br label %37

37:                                               ; preds = %34, %6
  %38 = phi i64 [ %35, %34 ], [ %2, %6 ]
  %39 = phi ptr [ %36, %34 ], [ %1, %6 ]
  %40 = icmp ugt i64 %38, 127
  br i1 %40, label %41, label %47

41:                                               ; preds = %37
  %42 = lshr i64 %38, 7
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %0, ptr noundef %39, i64 noundef %42)
  %43 = getelementptr inbounds i8, ptr %39, i64 %38
  %44 = and i64 %38, 127
  %45 = sub nsw i64 0, %44
  %46 = getelementptr inbounds i8, ptr %43, i64 %45
  br label %47

47:                                               ; preds = %41, %37
  %48 = phi i64 [ %44, %41 ], [ %38, %37 ]
  %49 = phi ptr [ %46, %41 ], [ %39, %37 ]
  %50 = icmp eq i64 %48, 0
  br i1 %50, label %55, label %51

51:                                               ; preds = %47
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %4, ptr align 1 %49, i64 %48, i1 false)
  %52 = trunc i64 %48 to i32
  br label %53

53:                                               ; preds = %51, %25
  %54 = phi i32 [ %29, %25 ], [ %52, %51 ]
  store i32 %54, ptr %18, align 8, !tbaa !30
  br label %55

55:                                               ; preds = %3, %47, %53
  ret i32 1
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @SHA384_Final(ptr noundef writeonly %0, ptr nocapture noundef %1) local_unnamed_addr #18 {
  %3 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3
  %4 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 4
  %5 = load i32, ptr %4, align 8, !tbaa !30
  %6 = zext i32 %5 to i64
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  store i8 -128, ptr %7, align 1, !tbaa !8
  %8 = add nuw nsw i64 %6, 1
  %9 = icmp ugt i32 %5, 111
  br i1 %9, label %10, label %16

10:                                               ; preds = %2
  %11 = icmp eq i32 %5, 127
  br i1 %11, label %15, label %12

12:                                               ; preds = %10
  %13 = sub nsw i64 127, %6
  %14 = getelementptr inbounds i8, ptr %3, i64 %8
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %14, i8 0, i64 %13, i1 false)
  br label %15

15:                                               ; preds = %12, %10
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %1, ptr noundef nonnull %3, i64 noundef 1)
  br label %18

16:                                               ; preds = %2
  %17 = icmp eq i64 %8, 112
  br i1 %17, label %22, label %18

18:                                               ; preds = %16, %15
  %19 = phi i64 [ 0, %15 ], [ %8, %16 ]
  %20 = sub nsw i64 112, %19
  %21 = getelementptr inbounds i8, ptr %3, i64 %19
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %21, i8 0, i64 %20, i1 false)
  br label %22

22:                                               ; preds = %18, %16
  %23 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3, i64 112
  %24 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 2
  %25 = load i64, ptr %24, align 8, !tbaa !33
  %26 = call i64 @llvm.bswap.i64(i64 %25)
  store i64 %26, ptr %23, align 1
  %27 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3, i64 120
  %28 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 1
  %29 = load i64, ptr %28, align 8, !tbaa !34
  %30 = call i64 @llvm.bswap.i64(i64 %29)
  store i64 %30, ptr %27, align 1
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %1, ptr noundef nonnull %3, i64 noundef 1)
  %31 = icmp eq ptr %0, null
  br i1 %31, label %55, label %32

32:                                               ; preds = %22
  %33 = load i64, ptr %1, align 8, !tbaa !4
  %34 = call i64 @llvm.bswap.i64(i64 %33)
  store i64 %34, ptr %0, align 1
  %35 = getelementptr inbounds i8, ptr %0, i64 8
  %36 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 1
  %37 = load i64, ptr %36, align 8, !tbaa !4
  %38 = call i64 @llvm.bswap.i64(i64 %37)
  store i64 %38, ptr %35, align 1
  %39 = getelementptr inbounds i8, ptr %0, i64 16
  %40 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 2
  %41 = load i64, ptr %40, align 8, !tbaa !4
  %42 = call i64 @llvm.bswap.i64(i64 %41)
  store i64 %42, ptr %39, align 1
  %43 = getelementptr inbounds i8, ptr %0, i64 24
  %44 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 3
  %45 = load i64, ptr %44, align 8, !tbaa !4
  %46 = call i64 @llvm.bswap.i64(i64 %45)
  store i64 %46, ptr %43, align 1
  %47 = getelementptr inbounds i8, ptr %0, i64 32
  %48 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 4
  %49 = load i64, ptr %48, align 8, !tbaa !4
  %50 = call i64 @llvm.bswap.i64(i64 %49)
  store i64 %50, ptr %47, align 1
  %51 = getelementptr inbounds i8, ptr %0, i64 40
  %52 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 5
  %53 = load i64, ptr %52, align 8, !tbaa !4
  %54 = call i64 @llvm.bswap.i64(i64 %53)
  store i64 %54, ptr %51, align 1
  br label %55

55:                                               ; preds = %32, %22
  %56 = phi i32 [ 0, %22 ], [ 1, %32 ]
  ret i32 %56
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local ptr @SHA512(ptr nocapture noundef readonly %0, i64 noundef %1, ptr noundef returned writeonly %2) local_unnamed_addr #18 {
  %4 = alloca %struct.sha512_state_st, align 8
  call void @llvm.lifetime.start.p0(i64 216, ptr nonnull %4) #24
  store i64 7640891576956012808, ptr %4, align 8, !tbaa !4
  %5 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 1
  store i64 -4942790177534073029, ptr %5, align 8, !tbaa !4
  %6 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 2
  store i64 4354685564936845355, ptr %6, align 8, !tbaa !4
  %7 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 3
  store i64 -6534734903238641935, ptr %7, align 8, !tbaa !4
  %8 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 4
  store i64 5840696475078001361, ptr %8, align 8, !tbaa !4
  %9 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 5
  store i64 -7276294671716946913, ptr %9, align 8, !tbaa !4
  %10 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 6
  store i64 2270897969802886507, ptr %10, align 8, !tbaa !4
  %11 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 7
  store i64 6620516959819538809, ptr %11, align 8, !tbaa !4
  %12 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 1
  %13 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 4
  store i32 0, ptr %13, align 8, !tbaa !30
  %14 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 5
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %12, i8 0, i64 16, i1 false)
  store i32 64, ptr %14, align 4, !tbaa !32
  %15 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3
  %16 = icmp eq i64 %1, 0
  br i1 %16, label %17, label %19

17:                                               ; preds = %3
  %18 = load i32, ptr %14, align 4, !tbaa !32
  store i8 -128, ptr %15, align 8, !tbaa !8
  br label %52

19:                                               ; preds = %3
  %20 = shl i64 %1, 3
  %21 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 2
  %22 = lshr i64 %1, 61
  store i64 %22, ptr %21, align 8, !tbaa !33
  store i64 %20, ptr %12, align 8, !tbaa !34
  %23 = icmp ugt i64 %1, 127
  br i1 %23, label %24, label %33

24:                                               ; preds = %19
  %25 = lshr i64 %1, 7
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef %0, i64 noundef %25)
  %26 = getelementptr inbounds i8, ptr %0, i64 %1
  %27 = and i64 %1, 127
  %28 = sub nsw i64 0, %27
  %29 = getelementptr inbounds i8, ptr %26, i64 %28
  %30 = icmp eq i64 %27, 0
  br i1 %30, label %31, label %33

31:                                               ; preds = %24
  %32 = load i32, ptr %13, align 8, !tbaa !30
  br label %37

33:                                               ; preds = %19, %24
  %34 = phi ptr [ %29, %24 ], [ %0, %19 ]
  %35 = phi i64 [ %27, %24 ], [ %1, %19 ]
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %15, ptr align 1 %34, i64 %35, i1 false)
  %36 = trunc i64 %35 to i32
  store i32 %36, ptr %13, align 8, !tbaa !30
  br label %37

37:                                               ; preds = %31, %33
  %38 = phi i32 [ %36, %33 ], [ %32, %31 ]
  %39 = load i32, ptr %14, align 4, !tbaa !32
  %40 = zext i32 %38 to i64
  %41 = getelementptr inbounds i8, ptr %15, i64 %40
  store i8 -128, ptr %41, align 1, !tbaa !8
  %42 = add nuw nsw i64 %40, 1
  %43 = icmp ugt i32 %38, 111
  br i1 %43, label %44, label %50

44:                                               ; preds = %37
  %45 = icmp eq i32 %38, 127
  br i1 %45, label %49, label %46

46:                                               ; preds = %44
  %47 = sub nsw i64 127, %40
  %48 = getelementptr inbounds i8, ptr %15, i64 %42
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %48, i8 0, i64 %47, i1 false)
  br label %49

49:                                               ; preds = %46, %44
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef nonnull %15, i64 noundef 1)
  br label %52

50:                                               ; preds = %37
  %51 = icmp eq i64 %42, 112
  br i1 %51, label %57, label %52

52:                                               ; preds = %17, %50, %49
  %53 = phi i32 [ %39, %49 ], [ %39, %50 ], [ %18, %17 ]
  %54 = phi i64 [ 0, %49 ], [ %42, %50 ], [ 1, %17 ]
  %55 = sub nsw i64 112, %54
  %56 = getelementptr inbounds i8, ptr %15, i64 %54
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %56, i8 0, i64 %55, i1 false)
  br label %57

57:                                               ; preds = %52, %50
  %58 = phi i32 [ %53, %52 ], [ %39, %50 ]
  %59 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3, i64 112
  %60 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 2
  %61 = load i64, ptr %60, align 8, !tbaa !33
  %62 = call i64 @llvm.bswap.i64(i64 %61)
  store i64 %62, ptr %59, align 8
  %63 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3, i64 120
  %64 = load i64, ptr %12, align 8, !tbaa !34
  %65 = call i64 @llvm.bswap.i64(i64 %64)
  store i64 %65, ptr %63, align 8
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef nonnull %15, i64 noundef 1)
  %66 = icmp eq ptr %2, null
  %67 = icmp ult i32 %58, 8
  %68 = select i1 %66, i1 true, i1 %67
  br i1 %68, label %118, label %69

69:                                               ; preds = %57
  %70 = lshr i32 %58, 3
  %71 = zext i32 %70 to i64
  %72 = add nsw i64 %71, -1
  %73 = and i64 %71, 3
  %74 = icmp ult i64 %72, 3
  br i1 %74, label %103, label %75

75:                                               ; preds = %69
  %76 = and i64 %71, 536870908
  br label %77

77:                                               ; preds = %77, %75
  %78 = phi i64 [ 0, %75 ], [ %100, %77 ]
  %79 = phi ptr [ %2, %75 ], [ %99, %77 ]
  %80 = phi i64 [ 0, %75 ], [ %101, %77 ]
  %81 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 %78
  %82 = load i64, ptr %81, align 8, !tbaa !4
  %83 = call i64 @llvm.bswap.i64(i64 %82)
  store i64 %83, ptr %79, align 1
  %84 = getelementptr inbounds i8, ptr %79, i64 8
  %85 = or i64 %78, 1
  %86 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 %85
  %87 = load i64, ptr %86, align 8, !tbaa !4
  %88 = call i64 @llvm.bswap.i64(i64 %87)
  store i64 %88, ptr %84, align 1
  %89 = getelementptr inbounds i8, ptr %79, i64 16
  %90 = or i64 %78, 2
  %91 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 %90
  %92 = load i64, ptr %91, align 8, !tbaa !4
  %93 = call i64 @llvm.bswap.i64(i64 %92)
  store i64 %93, ptr %89, align 1
  %94 = getelementptr inbounds i8, ptr %79, i64 24
  %95 = or i64 %78, 3
  %96 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 %95
  %97 = load i64, ptr %96, align 8, !tbaa !4
  %98 = call i64 @llvm.bswap.i64(i64 %97)
  store i64 %98, ptr %94, align 1
  %99 = getelementptr inbounds i8, ptr %79, i64 32
  %100 = add nuw nsw i64 %78, 4
  %101 = add i64 %80, 4
  %102 = icmp eq i64 %101, %76
  br i1 %102, label %103, label %77, !llvm.loop !35

103:                                              ; preds = %77, %69
  %104 = phi i64 [ 0, %69 ], [ %100, %77 ]
  %105 = phi ptr [ %2, %69 ], [ %99, %77 ]
  %106 = icmp eq i64 %73, 0
  br i1 %106, label %118, label %107

107:                                              ; preds = %103, %107
  %108 = phi i64 [ %115, %107 ], [ %104, %103 ]
  %109 = phi ptr [ %114, %107 ], [ %105, %103 ]
  %110 = phi i64 [ %116, %107 ], [ 0, %103 ]
  %111 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 %108
  %112 = load i64, ptr %111, align 8, !tbaa !4
  %113 = call i64 @llvm.bswap.i64(i64 %112)
  store i64 %113, ptr %109, align 1
  %114 = getelementptr inbounds i8, ptr %109, i64 8
  %115 = add nuw nsw i64 %108, 1
  %116 = add i64 %110, 1
  %117 = icmp eq i64 %116, %73
  br i1 %117, label %118, label %107, !llvm.loop !36

118:                                              ; preds = %103, %107, %57
  call void @llvm.lifetime.end.p0(i64 216, ptr nonnull %4) #24
  ret ptr %2
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @SHA512_Update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #18 {
  %4 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 3
  %5 = icmp eq i64 %2, 0
  br i1 %5, label %56, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 1
  %8 = load i64, ptr %7, align 8, !tbaa !34
  %9 = shl i64 %2, 3
  %10 = add i64 %8, %9
  %11 = icmp ult i64 %10, %8
  %12 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 2
  %13 = load i64, ptr %12, align 8, !tbaa !33
  %14 = zext i1 %11 to i64
  %15 = add i64 %13, %14
  %16 = lshr i64 %2, 61
  %17 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 2
  %18 = add i64 %15, %16
  store i64 %18, ptr %17, align 8, !tbaa !33
  store i64 %10, ptr %7, align 8, !tbaa !34
  %19 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 4
  %20 = load i32, ptr %19, align 8, !tbaa !30
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %38, label %22

22:                                               ; preds = %6
  %23 = zext i32 %20 to i64
  %24 = sub nsw i64 128, %23
  %25 = icmp ugt i64 %24, %2
  br i1 %25, label %26, label %31

26:                                               ; preds = %22
  %27 = getelementptr inbounds i8, ptr %4, i64 %23
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %27, ptr align 1 %1, i64 %2, i1 false)
  %28 = trunc i64 %2 to i32
  %29 = load i32, ptr %19, align 8, !tbaa !30
  %30 = add i32 %29, %28
  br label %54

31:                                               ; preds = %22
  %32 = icmp eq i32 %20, 128
  br i1 %32, label %35, label %33

33:                                               ; preds = %31
  %34 = getelementptr inbounds i8, ptr %4, i64 %23
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %34, ptr align 1 %1, i64 %24, i1 false)
  br label %35

35:                                               ; preds = %33, %31
  store i32 0, ptr %19, align 8, !tbaa !30
  %36 = sub i64 %2, %24
  %37 = getelementptr inbounds i8, ptr %1, i64 %24
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %0, ptr noundef nonnull %4, i64 noundef 1)
  br label %38

38:                                               ; preds = %35, %6
  %39 = phi i64 [ %36, %35 ], [ %2, %6 ]
  %40 = phi ptr [ %37, %35 ], [ %1, %6 ]
  %41 = icmp ugt i64 %39, 127
  br i1 %41, label %42, label %48

42:                                               ; preds = %38
  %43 = lshr i64 %39, 7
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %0, ptr noundef %40, i64 noundef %43)
  %44 = getelementptr inbounds i8, ptr %40, i64 %39
  %45 = and i64 %39, 127
  %46 = sub nsw i64 0, %45
  %47 = getelementptr inbounds i8, ptr %44, i64 %46
  br label %48

48:                                               ; preds = %42, %38
  %49 = phi i64 [ %45, %42 ], [ %39, %38 ]
  %50 = phi ptr [ %47, %42 ], [ %40, %38 ]
  %51 = icmp eq i64 %49, 0
  br i1 %51, label %56, label %52

52:                                               ; preds = %48
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %4, ptr align 1 %50, i64 %49, i1 false)
  %53 = trunc i64 %49 to i32
  br label %54

54:                                               ; preds = %52, %26
  %55 = phi i32 [ %30, %26 ], [ %53, %52 ]
  store i32 %55, ptr %19, align 8, !tbaa !30
  br label %56

56:                                               ; preds = %54, %48, %3
  ret i32 1
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @SHA512_Final(ptr noundef writeonly %0, ptr nocapture noundef %1) local_unnamed_addr #18 {
  %3 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 5
  %4 = load i32, ptr %3, align 4, !tbaa !32
  %5 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3
  %6 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 4
  %7 = load i32, ptr %6, align 8, !tbaa !30
  %8 = zext i32 %7 to i64
  %9 = getelementptr inbounds i8, ptr %5, i64 %8
  store i8 -128, ptr %9, align 1, !tbaa !8
  %10 = add nuw nsw i64 %8, 1
  %11 = icmp ugt i32 %7, 111
  br i1 %11, label %12, label %18

12:                                               ; preds = %2
  %13 = icmp eq i32 %7, 127
  br i1 %13, label %17, label %14

14:                                               ; preds = %12
  %15 = sub nsw i64 127, %8
  %16 = getelementptr inbounds i8, ptr %5, i64 %10
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %16, i8 0, i64 %15, i1 false)
  br label %17

17:                                               ; preds = %14, %12
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %1, ptr noundef nonnull %5, i64 noundef 1)
  br label %20

18:                                               ; preds = %2
  %19 = icmp eq i64 %10, 112
  br i1 %19, label %24, label %20

20:                                               ; preds = %18, %17
  %21 = phi i64 [ 0, %17 ], [ %10, %18 ]
  %22 = sub nsw i64 112, %21
  %23 = getelementptr inbounds i8, ptr %5, i64 %21
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %23, i8 0, i64 %22, i1 false)
  br label %24

24:                                               ; preds = %20, %18
  %25 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3, i64 112
  %26 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 2
  %27 = load i64, ptr %26, align 8, !tbaa !33
  %28 = call i64 @llvm.bswap.i64(i64 %27)
  store i64 %28, ptr %25, align 1
  %29 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3, i64 120
  %30 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 1
  %31 = load i64, ptr %30, align 8, !tbaa !34
  %32 = call i64 @llvm.bswap.i64(i64 %31)
  store i64 %32, ptr %29, align 1
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %1, ptr noundef nonnull %5, i64 noundef 1)
  %33 = icmp eq ptr %0, null
  br i1 %33, label %85, label %34

34:                                               ; preds = %24
  %35 = icmp ult i32 %4, 8
  br i1 %35, label %85, label %36

36:                                               ; preds = %34
  %37 = lshr i32 %4, 3
  %38 = zext i32 %37 to i64
  %39 = add nsw i64 %38, -1
  %40 = and i64 %38, 3
  %41 = icmp ult i64 %39, 3
  br i1 %41, label %70, label %42

42:                                               ; preds = %36
  %43 = and i64 %38, 536870908
  br label %44

44:                                               ; preds = %44, %42
  %45 = phi i64 [ 0, %42 ], [ %67, %44 ]
  %46 = phi ptr [ %0, %42 ], [ %66, %44 ]
  %47 = phi i64 [ 0, %42 ], [ %68, %44 ]
  %48 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 %45
  %49 = load i64, ptr %48, align 8, !tbaa !4
  %50 = call i64 @llvm.bswap.i64(i64 %49)
  store i64 %50, ptr %46, align 1
  %51 = getelementptr inbounds i8, ptr %46, i64 8
  %52 = or i64 %45, 1
  %53 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 %52
  %54 = load i64, ptr %53, align 8, !tbaa !4
  %55 = call i64 @llvm.bswap.i64(i64 %54)
  store i64 %55, ptr %51, align 1
  %56 = getelementptr inbounds i8, ptr %46, i64 16
  %57 = or i64 %45, 2
  %58 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 %57
  %59 = load i64, ptr %58, align 8, !tbaa !4
  %60 = call i64 @llvm.bswap.i64(i64 %59)
  store i64 %60, ptr %56, align 1
  %61 = getelementptr inbounds i8, ptr %46, i64 24
  %62 = or i64 %45, 3
  %63 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 %62
  %64 = load i64, ptr %63, align 8, !tbaa !4
  %65 = call i64 @llvm.bswap.i64(i64 %64)
  store i64 %65, ptr %61, align 1
  %66 = getelementptr inbounds i8, ptr %46, i64 32
  %67 = add nuw nsw i64 %45, 4
  %68 = add i64 %47, 4
  %69 = icmp eq i64 %68, %43
  br i1 %69, label %70, label %44, !llvm.loop !35

70:                                               ; preds = %44, %36
  %71 = phi i64 [ 0, %36 ], [ %67, %44 ]
  %72 = phi ptr [ %0, %36 ], [ %66, %44 ]
  %73 = icmp eq i64 %40, 0
  br i1 %73, label %85, label %74

74:                                               ; preds = %70, %74
  %75 = phi i64 [ %82, %74 ], [ %71, %70 ]
  %76 = phi ptr [ %81, %74 ], [ %72, %70 ]
  %77 = phi i64 [ %83, %74 ], [ 0, %70 ]
  %78 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 %75
  %79 = load i64, ptr %78, align 8, !tbaa !4
  %80 = call i64 @llvm.bswap.i64(i64 %79)
  store i64 %80, ptr %76, align 1
  %81 = getelementptr inbounds i8, ptr %76, i64 8
  %82 = add nuw nsw i64 %75, 1
  %83 = add i64 %77, 1
  %84 = icmp eq i64 %83, %40
  br i1 %84, label %85, label %74, !llvm.loop !37

85:                                               ; preds = %70, %74, %24, %34
  %86 = phi i32 [ 0, %24 ], [ 1, %34 ], [ 1, %74 ], [ 1, %70 ]
  ret i32 %86
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local ptr @SHA512_256(ptr nocapture noundef readonly %0, i64 noundef %1, ptr noundef returned writeonly %2) local_unnamed_addr #18 {
  %4 = alloca %struct.sha512_state_st, align 8
  call void @llvm.lifetime.start.p0(i64 216, ptr nonnull %4) #24
  store i64 2463787394917988140, ptr %4, align 8, !tbaa !4
  %5 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 1
  store i64 -6965556091613846334, ptr %5, align 8, !tbaa !4
  %6 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 2
  store i64 2563595384472711505, ptr %6, align 8, !tbaa !4
  %7 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 3
  store i64 -7622211418569250115, ptr %7, align 8, !tbaa !4
  %8 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 4
  store i64 -7626776825740460061, ptr %8, align 8, !tbaa !4
  %9 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 5
  store i64 -4729309413028513390, ptr %9, align 8, !tbaa !4
  %10 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 6
  store i64 3098927326965381290, ptr %10, align 8, !tbaa !4
  %11 = getelementptr inbounds [8 x i64], ptr %4, i64 0, i64 7
  store i64 1060366662362279074, ptr %11, align 8, !tbaa !4
  %12 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 1
  %13 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 4
  store i32 0, ptr %13, align 8, !tbaa !30
  %14 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 5
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %12, i8 0, i64 16, i1 false)
  store i32 32, ptr %14, align 4, !tbaa !32
  %15 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3
  %16 = icmp eq i64 %1, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %3
  store i8 -128, ptr %15, align 8, !tbaa !8
  br label %50

18:                                               ; preds = %3
  %19 = shl i64 %1, 3
  %20 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 2
  %21 = lshr i64 %1, 61
  store i64 %21, ptr %20, align 8, !tbaa !33
  store i64 %19, ptr %12, align 8, !tbaa !34
  %22 = icmp ugt i64 %1, 127
  br i1 %22, label %23, label %32

23:                                               ; preds = %18
  %24 = lshr i64 %1, 7
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef %0, i64 noundef %24)
  %25 = getelementptr inbounds i8, ptr %0, i64 %1
  %26 = and i64 %1, 127
  %27 = sub nsw i64 0, %26
  %28 = getelementptr inbounds i8, ptr %25, i64 %27
  %29 = icmp eq i64 %26, 0
  br i1 %29, label %30, label %32

30:                                               ; preds = %23
  %31 = load i32, ptr %13, align 8, !tbaa !30
  br label %36

32:                                               ; preds = %18, %23
  %33 = phi ptr [ %28, %23 ], [ %0, %18 ]
  %34 = phi i64 [ %26, %23 ], [ %1, %18 ]
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %15, ptr align 1 %33, i64 %34, i1 false)
  %35 = trunc i64 %34 to i32
  store i32 %35, ptr %13, align 8, !tbaa !30
  br label %36

36:                                               ; preds = %30, %32
  %37 = phi i32 [ %35, %32 ], [ %31, %30 ]
  %38 = zext i32 %37 to i64
  %39 = getelementptr inbounds i8, ptr %15, i64 %38
  store i8 -128, ptr %39, align 1, !tbaa !8
  %40 = add nuw nsw i64 %38, 1
  %41 = icmp ugt i32 %37, 111
  br i1 %41, label %42, label %48

42:                                               ; preds = %36
  %43 = icmp eq i32 %37, 127
  br i1 %43, label %47, label %44

44:                                               ; preds = %42
  %45 = sub nsw i64 127, %38
  %46 = getelementptr inbounds i8, ptr %15, i64 %40
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %46, i8 0, i64 %45, i1 false)
  br label %47

47:                                               ; preds = %44, %42
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef nonnull %15, i64 noundef 1)
  br label %50

48:                                               ; preds = %36
  %49 = icmp eq i64 %40, 112
  br i1 %49, label %54, label %50

50:                                               ; preds = %17, %48, %47
  %51 = phi i64 [ 0, %47 ], [ %40, %48 ], [ 1, %17 ]
  %52 = sub nsw i64 112, %51
  %53 = getelementptr inbounds i8, ptr %15, i64 %51
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %53, i8 0, i64 %52, i1 false)
  br label %54

54:                                               ; preds = %50, %48
  %55 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3, i64 112
  %56 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 2
  %57 = load i64, ptr %56, align 8, !tbaa !33
  %58 = call i64 @llvm.bswap.i64(i64 %57)
  store i64 %58, ptr %55, align 8
  %59 = getelementptr inbounds %struct.sha512_state_st, ptr %4, i64 0, i32 3, i64 120
  %60 = load i64, ptr %12, align 8, !tbaa !34
  %61 = call i64 @llvm.bswap.i64(i64 %60)
  store i64 %61, ptr %59, align 8
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %4, ptr noundef nonnull %15, i64 noundef 1)
  %62 = icmp eq ptr %2, null
  br i1 %62, label %75, label %63

63:                                               ; preds = %54
  %64 = load i64, ptr %4, align 8, !tbaa !4
  %65 = call i64 @llvm.bswap.i64(i64 %64)
  store i64 %65, ptr %2, align 1
  %66 = getelementptr inbounds i8, ptr %2, i64 8
  %67 = load i64, ptr %5, align 8, !tbaa !4
  %68 = call i64 @llvm.bswap.i64(i64 %67)
  store i64 %68, ptr %66, align 1
  %69 = getelementptr inbounds i8, ptr %2, i64 16
  %70 = load i64, ptr %6, align 8, !tbaa !4
  %71 = call i64 @llvm.bswap.i64(i64 %70)
  store i64 %71, ptr %69, align 1
  %72 = getelementptr inbounds i8, ptr %2, i64 24
  %73 = load i64, ptr %7, align 8, !tbaa !4
  %74 = call i64 @llvm.bswap.i64(i64 %73)
  store i64 %74, ptr %72, align 1
  br label %75

75:                                               ; preds = %54, %63
  call void @llvm.lifetime.end.p0(i64 216, ptr nonnull %4) #24
  ret ptr %2
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @SHA512_256_Update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #18 {
  %4 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 3
  %5 = icmp eq i64 %2, 0
  br i1 %5, label %55, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 1
  %8 = load i64, ptr %7, align 8, !tbaa !34
  %9 = shl i64 %2, 3
  %10 = add i64 %8, %9
  %11 = icmp ult i64 %10, %8
  %12 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 2
  %13 = load i64, ptr %12, align 8, !tbaa !33
  %14 = zext i1 %11 to i64
  %15 = lshr i64 %2, 61
  %16 = add i64 %13, %15
  %17 = add i64 %16, %14
  store i64 %17, ptr %12, align 8, !tbaa !33
  store i64 %10, ptr %7, align 8, !tbaa !34
  %18 = getelementptr inbounds %struct.sha512_state_st, ptr %0, i64 0, i32 4
  %19 = load i32, ptr %18, align 8, !tbaa !30
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %37, label %21

21:                                               ; preds = %6
  %22 = zext i32 %19 to i64
  %23 = sub nsw i64 128, %22
  %24 = icmp ugt i64 %23, %2
  br i1 %24, label %25, label %30

25:                                               ; preds = %21
  %26 = getelementptr inbounds i8, ptr %4, i64 %22
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %26, ptr align 1 %1, i64 %2, i1 false)
  %27 = trunc i64 %2 to i32
  %28 = load i32, ptr %18, align 8, !tbaa !30
  %29 = add i32 %28, %27
  br label %53

30:                                               ; preds = %21
  %31 = icmp eq i32 %19, 128
  br i1 %31, label %34, label %32

32:                                               ; preds = %30
  %33 = getelementptr inbounds i8, ptr %4, i64 %22
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %33, ptr align 1 %1, i64 %23, i1 false)
  br label %34

34:                                               ; preds = %32, %30
  store i32 0, ptr %18, align 8, !tbaa !30
  %35 = sub i64 %2, %23
  %36 = getelementptr inbounds i8, ptr %1, i64 %23
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %0, ptr noundef nonnull %4, i64 noundef 1)
  br label %37

37:                                               ; preds = %34, %6
  %38 = phi i64 [ %35, %34 ], [ %2, %6 ]
  %39 = phi ptr [ %36, %34 ], [ %1, %6 ]
  %40 = icmp ugt i64 %38, 127
  br i1 %40, label %41, label %47

41:                                               ; preds = %37
  %42 = lshr i64 %38, 7
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %0, ptr noundef %39, i64 noundef %42)
  %43 = getelementptr inbounds i8, ptr %39, i64 %38
  %44 = and i64 %38, 127
  %45 = sub nsw i64 0, %44
  %46 = getelementptr inbounds i8, ptr %43, i64 %45
  br label %47

47:                                               ; preds = %41, %37
  %48 = phi i64 [ %44, %41 ], [ %38, %37 ]
  %49 = phi ptr [ %46, %41 ], [ %39, %37 ]
  %50 = icmp eq i64 %48, 0
  br i1 %50, label %55, label %51

51:                                               ; preds = %47
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 1 %4, ptr align 1 %49, i64 %48, i1 false)
  %52 = trunc i64 %48 to i32
  br label %53

53:                                               ; preds = %51, %25
  %54 = phi i32 [ %29, %25 ], [ %52, %51 ]
  store i32 %54, ptr %18, align 8, !tbaa !30
  br label %55

55:                                               ; preds = %3, %47, %53
  ret i32 1
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @SHA512_256_Final(ptr noundef writeonly %0, ptr nocapture noundef %1) local_unnamed_addr #18 {
  %3 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3
  %4 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 4
  %5 = load i32, ptr %4, align 8, !tbaa !30
  %6 = zext i32 %5 to i64
  %7 = getelementptr inbounds i8, ptr %3, i64 %6
  store i8 -128, ptr %7, align 1, !tbaa !8
  %8 = add nuw nsw i64 %6, 1
  %9 = icmp ugt i32 %5, 111
  br i1 %9, label %10, label %16

10:                                               ; preds = %2
  %11 = icmp eq i32 %5, 127
  br i1 %11, label %15, label %12

12:                                               ; preds = %10
  %13 = sub nsw i64 127, %6
  %14 = getelementptr inbounds i8, ptr %3, i64 %8
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %14, i8 0, i64 %13, i1 false)
  br label %15

15:                                               ; preds = %12, %10
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %1, ptr noundef nonnull %3, i64 noundef 1)
  br label %18

16:                                               ; preds = %2
  %17 = icmp eq i64 %8, 112
  br i1 %17, label %22, label %18

18:                                               ; preds = %16, %15
  %19 = phi i64 [ 0, %15 ], [ %8, %16 ]
  %20 = sub nsw i64 112, %19
  %21 = getelementptr inbounds i8, ptr %3, i64 %19
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %21, i8 0, i64 %20, i1 false)
  br label %22

22:                                               ; preds = %18, %16
  %23 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3, i64 112
  %24 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 2
  %25 = load i64, ptr %24, align 8, !tbaa !33
  %26 = call i64 @llvm.bswap.i64(i64 %25)
  store i64 %26, ptr %23, align 1
  %27 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 3, i64 120
  %28 = getelementptr inbounds %struct.sha512_state_st, ptr %1, i64 0, i32 1
  %29 = load i64, ptr %28, align 8, !tbaa !34
  %30 = call i64 @llvm.bswap.i64(i64 %29)
  store i64 %30, ptr %27, align 1
  call fastcc void @sha512_block_data_order(ptr noundef nonnull %1, ptr noundef nonnull %3, i64 noundef 1)
  %31 = icmp eq ptr %0, null
  br i1 %31, label %47, label %32

32:                                               ; preds = %22
  %33 = load i64, ptr %1, align 8, !tbaa !4
  %34 = call i64 @llvm.bswap.i64(i64 %33)
  store i64 %34, ptr %0, align 1
  %35 = getelementptr inbounds i8, ptr %0, i64 8
  %36 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 1
  %37 = load i64, ptr %36, align 8, !tbaa !4
  %38 = call i64 @llvm.bswap.i64(i64 %37)
  store i64 %38, ptr %35, align 1
  %39 = getelementptr inbounds i8, ptr %0, i64 16
  %40 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 2
  %41 = load i64, ptr %40, align 8, !tbaa !4
  %42 = call i64 @llvm.bswap.i64(i64 %41)
  store i64 %42, ptr %39, align 1
  %43 = getelementptr inbounds i8, ptr %0, i64 24
  %44 = getelementptr inbounds [8 x i64], ptr %1, i64 0, i64 3
  %45 = load i64, ptr %44, align 8, !tbaa !4
  %46 = call i64 @llvm.bswap.i64(i64 %45)
  store i64 %46, ptr %43, align 1
  br label %47

47:                                               ; preds = %32, %22
  %48 = phi i32 [ 0, %22 ], [ 1, %32 ]
  ret i32 %48
}

; Function Attrs: nofree nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none)
define dso_local void @SHA512_Transform(ptr nocapture noundef %0, ptr nocapture noundef readonly %1) local_unnamed_addr #19 {
  call fastcc void @sha512_block_data_order(ptr noundef %0, ptr noundef %1, i64 noundef 1)
  ret void
}

; Function Attrs: nofree nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none)
define internal fastcc void @sha512_block_data_order(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) unnamed_addr #19 {
  %4 = icmp eq i64 %2, 0
  br i1 %4, label %1174, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds i64, ptr %0, i64 1
  %7 = getelementptr inbounds i64, ptr %0, i64 2
  %8 = getelementptr inbounds i64, ptr %0, i64 3
  %9 = getelementptr inbounds i64, ptr %0, i64 4
  %10 = getelementptr inbounds i64, ptr %0, i64 5
  %11 = getelementptr inbounds i64, ptr %0, i64 6
  %12 = getelementptr inbounds i64, ptr %0, i64 7
  %13 = load i64, ptr %0, align 8, !tbaa !4
  %14 = load i64, ptr %6, align 8, !tbaa !4
  %15 = load i64, ptr %7, align 8, !tbaa !4
  %16 = load i64, ptr %8, align 8, !tbaa !4
  %17 = load i64, ptr %9, align 8, !tbaa !4
  %18 = load i64, ptr %10, align 8, !tbaa !4
  %19 = load i64, ptr %11, align 8, !tbaa !4
  %20 = load i64, ptr %12, align 8, !tbaa !4
  br label %21

21:                                               ; preds = %1162, %5
  %22 = phi i64 [ %20, %5 ], [ %1171, %1162 ]
  %23 = phi i64 [ %19, %5 ], [ %1170, %1162 ]
  %24 = phi i64 [ %18, %5 ], [ %1169, %1162 ]
  %25 = phi i64 [ %17, %5 ], [ %1168, %1162 ]
  %26 = phi i64 [ %16, %5 ], [ %1167, %1162 ]
  %27 = phi i64 [ %15, %5 ], [ %1166, %1162 ]
  %28 = phi i64 [ %14, %5 ], [ %1165, %1162 ]
  %29 = phi i64 [ %13, %5 ], [ %1164, %1162 ]
  %30 = phi i64 [ %2, %5 ], [ %1163, %1162 ]
  %31 = phi ptr [ %1, %5 ], [ %1172, %1162 ]
  %32 = load i64, ptr %31, align 1
  %33 = call i64 @llvm.bswap.i64(i64 %32)
  %34 = call i64 @llvm.fshl.i64(i64 %25, i64 %25, i64 50)
  %35 = call i64 @llvm.fshl.i64(i64 %25, i64 %25, i64 46)
  %36 = xor i64 %34, %35
  %37 = call i64 @llvm.fshl.i64(i64 %25, i64 %25, i64 23)
  %38 = xor i64 %36, %37
  %39 = and i64 %25, %24
  %40 = xor i64 %25, -1
  %41 = and i64 %23, %40
  %42 = add i64 %22, 4794697086780616226
  %43 = add i64 %42, %39
  %44 = add i64 %43, %41
  %45 = add i64 %44, %38
  %46 = add i64 %45, %33
  %47 = call i64 @llvm.fshl.i64(i64 %29, i64 %29, i64 36)
  %48 = call i64 @llvm.fshl.i64(i64 %29, i64 %29, i64 30)
  %49 = xor i64 %47, %48
  %50 = call i64 @llvm.fshl.i64(i64 %29, i64 %29, i64 25)
  %51 = xor i64 %49, %50
  %52 = and i64 %29, %28
  %53 = xor i64 %28, %27
  %54 = and i64 %53, %29
  %55 = and i64 %28, %27
  %56 = xor i64 %54, %55
  %57 = add i64 %51, %56
  %58 = add i64 %46, %26
  %59 = add i64 %57, %46
  %60 = getelementptr inbounds i8, ptr %31, i64 8
  %61 = load i64, ptr %60, align 1
  %62 = call i64 @llvm.bswap.i64(i64 %61)
  %63 = call i64 @llvm.fshl.i64(i64 %58, i64 %58, i64 50)
  %64 = call i64 @llvm.fshl.i64(i64 %58, i64 %58, i64 46)
  %65 = xor i64 %63, %64
  %66 = call i64 @llvm.fshl.i64(i64 %58, i64 %58, i64 23)
  %67 = xor i64 %65, %66
  %68 = and i64 %58, %25
  %69 = xor i64 %58, -1
  %70 = and i64 %24, %69
  %71 = add i64 %23, 8158064640168781261
  %72 = add i64 %71, %62
  %73 = add i64 %72, %70
  %74 = add i64 %73, %68
  %75 = add i64 %74, %67
  %76 = call i64 @llvm.fshl.i64(i64 %59, i64 %59, i64 36)
  %77 = call i64 @llvm.fshl.i64(i64 %59, i64 %59, i64 30)
  %78 = xor i64 %76, %77
  %79 = call i64 @llvm.fshl.i64(i64 %59, i64 %59, i64 25)
  %80 = xor i64 %78, %79
  %81 = and i64 %59, %29
  %82 = xor i64 %29, %28
  %83 = and i64 %59, %82
  %84 = xor i64 %83, %52
  %85 = add i64 %80, %84
  %86 = add i64 %75, %27
  %87 = add i64 %85, %75
  %88 = getelementptr inbounds i8, ptr %31, i64 16
  %89 = load i64, ptr %88, align 1
  %90 = call i64 @llvm.bswap.i64(i64 %89)
  %91 = call i64 @llvm.fshl.i64(i64 %86, i64 %86, i64 50)
  %92 = call i64 @llvm.fshl.i64(i64 %86, i64 %86, i64 46)
  %93 = xor i64 %91, %92
  %94 = call i64 @llvm.fshl.i64(i64 %86, i64 %86, i64 23)
  %95 = xor i64 %93, %94
  %96 = and i64 %86, %58
  %97 = xor i64 %86, -1
  %98 = and i64 %25, %97
  %99 = add i64 %24, -5349999486874862801
  %100 = add i64 %99, %90
  %101 = add i64 %100, %98
  %102 = add i64 %101, %96
  %103 = add i64 %102, %95
  %104 = call i64 @llvm.fshl.i64(i64 %87, i64 %87, i64 36)
  %105 = call i64 @llvm.fshl.i64(i64 %87, i64 %87, i64 30)
  %106 = xor i64 %104, %105
  %107 = call i64 @llvm.fshl.i64(i64 %87, i64 %87, i64 25)
  %108 = xor i64 %106, %107
  %109 = and i64 %87, %59
  %110 = xor i64 %59, %29
  %111 = and i64 %87, %110
  %112 = xor i64 %111, %81
  %113 = add i64 %108, %112
  %114 = add i64 %103, %28
  %115 = add i64 %113, %103
  %116 = getelementptr inbounds i8, ptr %31, i64 24
  %117 = load i64, ptr %116, align 1
  %118 = call i64 @llvm.bswap.i64(i64 %117)
  %119 = call i64 @llvm.fshl.i64(i64 %114, i64 %114, i64 50)
  %120 = call i64 @llvm.fshl.i64(i64 %114, i64 %114, i64 46)
  %121 = xor i64 %119, %120
  %122 = call i64 @llvm.fshl.i64(i64 %114, i64 %114, i64 23)
  %123 = xor i64 %121, %122
  %124 = and i64 %114, %86
  %125 = xor i64 %114, -1
  %126 = and i64 %58, %125
  %127 = add i64 %25, -1606136188198331460
  %128 = add i64 %127, %118
  %129 = add i64 %128, %126
  %130 = add i64 %129, %124
  %131 = add i64 %130, %123
  %132 = call i64 @llvm.fshl.i64(i64 %115, i64 %115, i64 36)
  %133 = call i64 @llvm.fshl.i64(i64 %115, i64 %115, i64 30)
  %134 = xor i64 %132, %133
  %135 = call i64 @llvm.fshl.i64(i64 %115, i64 %115, i64 25)
  %136 = xor i64 %134, %135
  %137 = and i64 %115, %87
  %138 = xor i64 %87, %59
  %139 = and i64 %115, %138
  %140 = xor i64 %139, %109
  %141 = add i64 %136, %140
  %142 = add i64 %131, %29
  %143 = add i64 %141, %131
  %144 = getelementptr inbounds i8, ptr %31, i64 32
  %145 = load i64, ptr %144, align 1
  %146 = call i64 @llvm.bswap.i64(i64 %145)
  %147 = call i64 @llvm.fshl.i64(i64 %142, i64 %142, i64 50)
  %148 = call i64 @llvm.fshl.i64(i64 %142, i64 %142, i64 46)
  %149 = xor i64 %147, %148
  %150 = call i64 @llvm.fshl.i64(i64 %142, i64 %142, i64 23)
  %151 = xor i64 %149, %150
  %152 = and i64 %142, %114
  %153 = xor i64 %142, -1
  %154 = and i64 %86, %153
  %155 = add i64 %58, 4131703408338449720
  %156 = add i64 %155, %146
  %157 = add i64 %156, %154
  %158 = add i64 %157, %152
  %159 = add i64 %158, %151
  %160 = call i64 @llvm.fshl.i64(i64 %143, i64 %143, i64 36)
  %161 = call i64 @llvm.fshl.i64(i64 %143, i64 %143, i64 30)
  %162 = xor i64 %160, %161
  %163 = call i64 @llvm.fshl.i64(i64 %143, i64 %143, i64 25)
  %164 = xor i64 %162, %163
  %165 = and i64 %143, %115
  %166 = xor i64 %115, %87
  %167 = and i64 %143, %166
  %168 = xor i64 %167, %137
  %169 = add i64 %164, %168
  %170 = add i64 %159, %59
  %171 = add i64 %169, %159
  %172 = getelementptr inbounds i8, ptr %31, i64 40
  %173 = load i64, ptr %172, align 1
  %174 = call i64 @llvm.bswap.i64(i64 %173)
  %175 = call i64 @llvm.fshl.i64(i64 %170, i64 %170, i64 50)
  %176 = call i64 @llvm.fshl.i64(i64 %170, i64 %170, i64 46)
  %177 = xor i64 %175, %176
  %178 = call i64 @llvm.fshl.i64(i64 %170, i64 %170, i64 23)
  %179 = xor i64 %177, %178
  %180 = and i64 %170, %142
  %181 = xor i64 %170, -1
  %182 = and i64 %114, %181
  %183 = add i64 %174, 6480981068601479193
  %184 = add i64 %183, %86
  %185 = add i64 %184, %182
  %186 = add i64 %185, %180
  %187 = add i64 %186, %179
  %188 = call i64 @llvm.fshl.i64(i64 %171, i64 %171, i64 36)
  %189 = call i64 @llvm.fshl.i64(i64 %171, i64 %171, i64 30)
  %190 = xor i64 %188, %189
  %191 = call i64 @llvm.fshl.i64(i64 %171, i64 %171, i64 25)
  %192 = xor i64 %190, %191
  %193 = and i64 %171, %143
  %194 = xor i64 %143, %115
  %195 = and i64 %171, %194
  %196 = xor i64 %195, %165
  %197 = add i64 %192, %196
  %198 = add i64 %187, %87
  %199 = add i64 %197, %187
  %200 = getelementptr inbounds i8, ptr %31, i64 48
  %201 = load i64, ptr %200, align 1
  %202 = call i64 @llvm.bswap.i64(i64 %201)
  %203 = call i64 @llvm.fshl.i64(i64 %198, i64 %198, i64 50)
  %204 = call i64 @llvm.fshl.i64(i64 %198, i64 %198, i64 46)
  %205 = xor i64 %203, %204
  %206 = call i64 @llvm.fshl.i64(i64 %198, i64 %198, i64 23)
  %207 = xor i64 %205, %206
  %208 = and i64 %198, %170
  %209 = xor i64 %198, -1
  %210 = and i64 %142, %209
  %211 = add i64 %202, -7908458776815382629
  %212 = add i64 %211, %114
  %213 = add i64 %212, %210
  %214 = add i64 %213, %208
  %215 = add i64 %214, %207
  %216 = call i64 @llvm.fshl.i64(i64 %199, i64 %199, i64 36)
  %217 = call i64 @llvm.fshl.i64(i64 %199, i64 %199, i64 30)
  %218 = xor i64 %216, %217
  %219 = call i64 @llvm.fshl.i64(i64 %199, i64 %199, i64 25)
  %220 = xor i64 %218, %219
  %221 = and i64 %199, %171
  %222 = xor i64 %171, %143
  %223 = and i64 %199, %222
  %224 = xor i64 %223, %193
  %225 = add i64 %220, %224
  %226 = add i64 %215, %115
  %227 = add i64 %225, %215
  %228 = getelementptr inbounds i8, ptr %31, i64 56
  %229 = load i64, ptr %228, align 1
  %230 = call i64 @llvm.bswap.i64(i64 %229)
  %231 = call i64 @llvm.fshl.i64(i64 %226, i64 %226, i64 50)
  %232 = call i64 @llvm.fshl.i64(i64 %226, i64 %226, i64 46)
  %233 = xor i64 %231, %232
  %234 = call i64 @llvm.fshl.i64(i64 %226, i64 %226, i64 23)
  %235 = xor i64 %233, %234
  %236 = and i64 %226, %198
  %237 = xor i64 %226, -1
  %238 = and i64 %170, %237
  %239 = add i64 %230, -6116909921290321640
  %240 = add i64 %239, %142
  %241 = add i64 %240, %238
  %242 = add i64 %241, %236
  %243 = add i64 %242, %235
  %244 = call i64 @llvm.fshl.i64(i64 %227, i64 %227, i64 36)
  %245 = call i64 @llvm.fshl.i64(i64 %227, i64 %227, i64 30)
  %246 = xor i64 %244, %245
  %247 = call i64 @llvm.fshl.i64(i64 %227, i64 %227, i64 25)
  %248 = xor i64 %246, %247
  %249 = and i64 %227, %199
  %250 = xor i64 %199, %171
  %251 = and i64 %227, %250
  %252 = xor i64 %251, %221
  %253 = add i64 %248, %252
  %254 = add i64 %243, %143
  %255 = add i64 %253, %243
  %256 = getelementptr inbounds i8, ptr %31, i64 64
  %257 = load i64, ptr %256, align 1
  %258 = call i64 @llvm.bswap.i64(i64 %257)
  %259 = call i64 @llvm.fshl.i64(i64 %254, i64 %254, i64 50)
  %260 = call i64 @llvm.fshl.i64(i64 %254, i64 %254, i64 46)
  %261 = xor i64 %259, %260
  %262 = call i64 @llvm.fshl.i64(i64 %254, i64 %254, i64 23)
  %263 = xor i64 %261, %262
  %264 = and i64 %254, %226
  %265 = xor i64 %254, -1
  %266 = and i64 %198, %265
  %267 = add i64 %258, -2880145864133508542
  %268 = add i64 %267, %170
  %269 = add i64 %268, %266
  %270 = add i64 %269, %264
  %271 = add i64 %270, %263
  %272 = call i64 @llvm.fshl.i64(i64 %255, i64 %255, i64 36)
  %273 = call i64 @llvm.fshl.i64(i64 %255, i64 %255, i64 30)
  %274 = xor i64 %272, %273
  %275 = call i64 @llvm.fshl.i64(i64 %255, i64 %255, i64 25)
  %276 = xor i64 %274, %275
  %277 = and i64 %255, %227
  %278 = xor i64 %227, %199
  %279 = and i64 %255, %278
  %280 = xor i64 %279, %249
  %281 = add i64 %276, %280
  %282 = add i64 %271, %171
  %283 = add i64 %281, %271
  %284 = getelementptr inbounds i8, ptr %31, i64 72
  %285 = load i64, ptr %284, align 1
  %286 = call i64 @llvm.bswap.i64(i64 %285)
  %287 = call i64 @llvm.fshl.i64(i64 %282, i64 %282, i64 50)
  %288 = call i64 @llvm.fshl.i64(i64 %282, i64 %282, i64 46)
  %289 = xor i64 %287, %288
  %290 = call i64 @llvm.fshl.i64(i64 %282, i64 %282, i64 23)
  %291 = xor i64 %289, %290
  %292 = and i64 %282, %254
  %293 = xor i64 %282, -1
  %294 = and i64 %226, %293
  %295 = add i64 %286, 1334009975649890238
  %296 = add i64 %295, %198
  %297 = add i64 %296, %294
  %298 = add i64 %297, %292
  %299 = add i64 %298, %291
  %300 = call i64 @llvm.fshl.i64(i64 %283, i64 %283, i64 36)
  %301 = call i64 @llvm.fshl.i64(i64 %283, i64 %283, i64 30)
  %302 = xor i64 %300, %301
  %303 = call i64 @llvm.fshl.i64(i64 %283, i64 %283, i64 25)
  %304 = xor i64 %302, %303
  %305 = and i64 %283, %255
  %306 = xor i64 %255, %227
  %307 = and i64 %283, %306
  %308 = xor i64 %307, %277
  %309 = add i64 %304, %308
  %310 = add i64 %299, %199
  %311 = add i64 %309, %299
  %312 = getelementptr inbounds i8, ptr %31, i64 80
  %313 = load i64, ptr %312, align 1
  %314 = call i64 @llvm.bswap.i64(i64 %313)
  %315 = call i64 @llvm.fshl.i64(i64 %310, i64 %310, i64 50)
  %316 = call i64 @llvm.fshl.i64(i64 %310, i64 %310, i64 46)
  %317 = xor i64 %315, %316
  %318 = call i64 @llvm.fshl.i64(i64 %310, i64 %310, i64 23)
  %319 = xor i64 %317, %318
  %320 = and i64 %310, %282
  %321 = xor i64 %310, -1
  %322 = and i64 %254, %321
  %323 = add i64 %314, 2608012711638119052
  %324 = add i64 %323, %226
  %325 = add i64 %324, %322
  %326 = add i64 %325, %320
  %327 = add i64 %326, %319
  %328 = call i64 @llvm.fshl.i64(i64 %311, i64 %311, i64 36)
  %329 = call i64 @llvm.fshl.i64(i64 %311, i64 %311, i64 30)
  %330 = xor i64 %328, %329
  %331 = call i64 @llvm.fshl.i64(i64 %311, i64 %311, i64 25)
  %332 = xor i64 %330, %331
  %333 = and i64 %311, %283
  %334 = xor i64 %283, %255
  %335 = and i64 %311, %334
  %336 = xor i64 %335, %305
  %337 = add i64 %332, %336
  %338 = add i64 %327, %227
  %339 = add i64 %337, %327
  %340 = getelementptr inbounds i8, ptr %31, i64 88
  %341 = load i64, ptr %340, align 1
  %342 = call i64 @llvm.bswap.i64(i64 %341)
  %343 = call i64 @llvm.fshl.i64(i64 %338, i64 %338, i64 50)
  %344 = call i64 @llvm.fshl.i64(i64 %338, i64 %338, i64 46)
  %345 = xor i64 %343, %344
  %346 = call i64 @llvm.fshl.i64(i64 %338, i64 %338, i64 23)
  %347 = xor i64 %345, %346
  %348 = and i64 %338, %310
  %349 = xor i64 %338, -1
  %350 = and i64 %282, %349
  %351 = add i64 %342, 6128411473006802146
  %352 = add i64 %351, %254
  %353 = add i64 %352, %350
  %354 = add i64 %353, %348
  %355 = add i64 %354, %347
  %356 = call i64 @llvm.fshl.i64(i64 %339, i64 %339, i64 36)
  %357 = call i64 @llvm.fshl.i64(i64 %339, i64 %339, i64 30)
  %358 = xor i64 %356, %357
  %359 = call i64 @llvm.fshl.i64(i64 %339, i64 %339, i64 25)
  %360 = xor i64 %358, %359
  %361 = and i64 %339, %311
  %362 = xor i64 %311, %283
  %363 = and i64 %339, %362
  %364 = xor i64 %363, %333
  %365 = add i64 %360, %364
  %366 = add i64 %355, %255
  %367 = add i64 %365, %355
  %368 = getelementptr inbounds i8, ptr %31, i64 96
  %369 = load i64, ptr %368, align 1
  %370 = call i64 @llvm.bswap.i64(i64 %369)
  %371 = call i64 @llvm.fshl.i64(i64 %366, i64 %366, i64 50)
  %372 = call i64 @llvm.fshl.i64(i64 %366, i64 %366, i64 46)
  %373 = xor i64 %371, %372
  %374 = call i64 @llvm.fshl.i64(i64 %366, i64 %366, i64 23)
  %375 = xor i64 %373, %374
  %376 = and i64 %366, %338
  %377 = xor i64 %366, -1
  %378 = and i64 %310, %377
  %379 = add i64 %370, 8268148722764581231
  %380 = add i64 %379, %282
  %381 = add i64 %380, %378
  %382 = add i64 %381, %376
  %383 = add i64 %382, %375
  %384 = call i64 @llvm.fshl.i64(i64 %367, i64 %367, i64 36)
  %385 = call i64 @llvm.fshl.i64(i64 %367, i64 %367, i64 30)
  %386 = xor i64 %384, %385
  %387 = call i64 @llvm.fshl.i64(i64 %367, i64 %367, i64 25)
  %388 = xor i64 %386, %387
  %389 = and i64 %367, %339
  %390 = xor i64 %339, %311
  %391 = and i64 %367, %390
  %392 = xor i64 %391, %361
  %393 = add i64 %388, %392
  %394 = add i64 %383, %283
  %395 = add i64 %393, %383
  %396 = getelementptr inbounds i8, ptr %31, i64 104
  %397 = load i64, ptr %396, align 1
  %398 = call i64 @llvm.bswap.i64(i64 %397)
  %399 = call i64 @llvm.fshl.i64(i64 %394, i64 %394, i64 50)
  %400 = call i64 @llvm.fshl.i64(i64 %394, i64 %394, i64 46)
  %401 = xor i64 %399, %400
  %402 = call i64 @llvm.fshl.i64(i64 %394, i64 %394, i64 23)
  %403 = xor i64 %401, %402
  %404 = and i64 %394, %366
  %405 = xor i64 %394, -1
  %406 = and i64 %338, %405
  %407 = add i64 %398, -9160688886553864527
  %408 = add i64 %407, %310
  %409 = add i64 %408, %406
  %410 = add i64 %409, %404
  %411 = add i64 %410, %403
  %412 = call i64 @llvm.fshl.i64(i64 %395, i64 %395, i64 36)
  %413 = call i64 @llvm.fshl.i64(i64 %395, i64 %395, i64 30)
  %414 = xor i64 %412, %413
  %415 = call i64 @llvm.fshl.i64(i64 %395, i64 %395, i64 25)
  %416 = xor i64 %414, %415
  %417 = and i64 %395, %367
  %418 = xor i64 %367, %339
  %419 = and i64 %395, %418
  %420 = xor i64 %419, %389
  %421 = add i64 %416, %420
  %422 = add i64 %411, %311
  %423 = add i64 %421, %411
  %424 = getelementptr inbounds i8, ptr %31, i64 112
  %425 = load i64, ptr %424, align 1
  %426 = call i64 @llvm.bswap.i64(i64 %425)
  %427 = call i64 @llvm.fshl.i64(i64 %422, i64 %422, i64 50)
  %428 = call i64 @llvm.fshl.i64(i64 %422, i64 %422, i64 46)
  %429 = xor i64 %427, %428
  %430 = call i64 @llvm.fshl.i64(i64 %422, i64 %422, i64 23)
  %431 = xor i64 %429, %430
  %432 = and i64 %422, %394
  %433 = xor i64 %422, -1
  %434 = and i64 %366, %433
  %435 = add i64 %426, -7215885187991268811
  %436 = add i64 %435, %338
  %437 = add i64 %436, %434
  %438 = add i64 %437, %432
  %439 = add i64 %438, %431
  %440 = call i64 @llvm.fshl.i64(i64 %423, i64 %423, i64 36)
  %441 = call i64 @llvm.fshl.i64(i64 %423, i64 %423, i64 30)
  %442 = xor i64 %440, %441
  %443 = call i64 @llvm.fshl.i64(i64 %423, i64 %423, i64 25)
  %444 = xor i64 %442, %443
  %445 = and i64 %423, %395
  %446 = xor i64 %395, %367
  %447 = and i64 %423, %446
  %448 = xor i64 %447, %417
  %449 = add i64 %444, %448
  %450 = add i64 %439, %339
  %451 = add i64 %449, %439
  %452 = getelementptr inbounds i8, ptr %31, i64 120
  %453 = load i64, ptr %452, align 1
  %454 = call i64 @llvm.bswap.i64(i64 %453)
  %455 = call i64 @llvm.fshl.i64(i64 %450, i64 %450, i64 50)
  %456 = call i64 @llvm.fshl.i64(i64 %450, i64 %450, i64 46)
  %457 = xor i64 %455, %456
  %458 = call i64 @llvm.fshl.i64(i64 %450, i64 %450, i64 23)
  %459 = xor i64 %457, %458
  %460 = and i64 %450, %422
  %461 = xor i64 %450, -1
  %462 = and i64 %394, %461
  %463 = add i64 %454, -4495734319001033068
  %464 = add i64 %463, %366
  %465 = add i64 %464, %462
  %466 = add i64 %465, %460
  %467 = add i64 %466, %459
  %468 = call i64 @llvm.fshl.i64(i64 %451, i64 %451, i64 36)
  %469 = call i64 @llvm.fshl.i64(i64 %451, i64 %451, i64 30)
  %470 = xor i64 %468, %469
  %471 = call i64 @llvm.fshl.i64(i64 %451, i64 %451, i64 25)
  %472 = xor i64 %470, %471
  %473 = xor i64 %423, %395
  %474 = and i64 %451, %473
  %475 = xor i64 %474, %445
  %476 = add i64 %472, %475
  %477 = add i64 %467, %367
  %478 = add i64 %476, %467
  br label %479

479:                                              ; preds = %479, %21
  %480 = phi i64 [ 16, %21 ], [ %1160, %479 ]
  %481 = phi i64 [ %33, %21 ], [ %517, %479 ]
  %482 = phi i64 [ %62, %21 ], [ %558, %479 ]
  %483 = phi i64 [ %90, %21 ], [ %599, %479 ]
  %484 = phi i64 [ %118, %21 ], [ %640, %479 ]
  %485 = phi i64 [ %146, %21 ], [ %681, %479 ]
  %486 = phi i64 [ %174, %21 ], [ %722, %479 ]
  %487 = phi i64 [ %202, %21 ], [ %763, %479 ]
  %488 = phi i64 [ %230, %21 ], [ %804, %479 ]
  %489 = phi i64 [ %258, %21 ], [ %845, %479 ]
  %490 = phi i64 [ %286, %21 ], [ %886, %479 ]
  %491 = phi i64 [ %314, %21 ], [ %927, %479 ]
  %492 = phi i64 [ %342, %21 ], [ %968, %479 ]
  %493 = phi i64 [ %370, %21 ], [ %1009, %479 ]
  %494 = phi i64 [ %398, %21 ], [ %1050, %479 ]
  %495 = phi i64 [ %426, %21 ], [ %1091, %479 ]
  %496 = phi i64 [ %454, %21 ], [ %1132, %479 ]
  %497 = phi i64 [ %394, %21 ], [ %1036, %479 ]
  %498 = phi i64 [ %422, %21 ], [ %1077, %479 ]
  %499 = phi i64 [ %450, %21 ], [ %1118, %479 ]
  %500 = phi i64 [ %477, %21 ], [ %1158, %479 ]
  %501 = phi i64 [ %395, %21 ], [ %1037, %479 ]
  %502 = phi i64 [ %423, %21 ], [ %1078, %479 ]
  %503 = phi i64 [ %451, %21 ], [ %1119, %479 ]
  %504 = phi i64 [ %478, %21 ], [ %1159, %479 ]
  %505 = call i64 @llvm.fshl.i64(i64 %482, i64 %482, i64 63)
  %506 = call i64 @llvm.fshl.i64(i64 %482, i64 %482, i64 56)
  %507 = xor i64 %505, %506
  %508 = lshr i64 %482, 7
  %509 = xor i64 %507, %508
  %510 = call i64 @llvm.fshl.i64(i64 %495, i64 %495, i64 45)
  %511 = call i64 @llvm.fshl.i64(i64 %495, i64 %495, i64 3)
  %512 = xor i64 %510, %511
  %513 = lshr i64 %495, 6
  %514 = xor i64 %512, %513
  %515 = add i64 %509, %481
  %516 = add i64 %515, %490
  %517 = add i64 %516, %514
  %518 = call i64 @llvm.fshl.i64(i64 %500, i64 %500, i64 50)
  %519 = call i64 @llvm.fshl.i64(i64 %500, i64 %500, i64 46)
  %520 = xor i64 %518, %519
  %521 = call i64 @llvm.fshl.i64(i64 %500, i64 %500, i64 23)
  %522 = xor i64 %520, %521
  %523 = and i64 %500, %499
  %524 = xor i64 %500, -1
  %525 = and i64 %498, %524
  %526 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %480
  %527 = load i64, ptr %526, align 16, !tbaa !4
  %528 = add i64 %523, %497
  %529 = add i64 %528, %525
  %530 = add i64 %529, %517
  %531 = add i64 %530, %522
  %532 = add i64 %531, %527
  %533 = call i64 @llvm.fshl.i64(i64 %504, i64 %504, i64 36)
  %534 = call i64 @llvm.fshl.i64(i64 %504, i64 %504, i64 30)
  %535 = xor i64 %533, %534
  %536 = call i64 @llvm.fshl.i64(i64 %504, i64 %504, i64 25)
  %537 = xor i64 %535, %536
  %538 = and i64 %504, %503
  %539 = xor i64 %503, %502
  %540 = and i64 %539, %504
  %541 = and i64 %503, %502
  %542 = xor i64 %540, %541
  %543 = add i64 %537, %542
  %544 = add i64 %532, %501
  %545 = add i64 %543, %532
  %546 = call i64 @llvm.fshl.i64(i64 %483, i64 %483, i64 63)
  %547 = call i64 @llvm.fshl.i64(i64 %483, i64 %483, i64 56)
  %548 = xor i64 %546, %547
  %549 = lshr i64 %483, 7
  %550 = xor i64 %548, %549
  %551 = call i64 @llvm.fshl.i64(i64 %496, i64 %496, i64 45)
  %552 = call i64 @llvm.fshl.i64(i64 %496, i64 %496, i64 3)
  %553 = xor i64 %551, %552
  %554 = lshr i64 %496, 6
  %555 = xor i64 %553, %554
  %556 = add i64 %550, %482
  %557 = add i64 %556, %491
  %558 = add i64 %557, %555
  %559 = call i64 @llvm.fshl.i64(i64 %544, i64 %544, i64 50)
  %560 = call i64 @llvm.fshl.i64(i64 %544, i64 %544, i64 46)
  %561 = xor i64 %559, %560
  %562 = call i64 @llvm.fshl.i64(i64 %544, i64 %544, i64 23)
  %563 = xor i64 %561, %562
  %564 = and i64 %544, %500
  %565 = xor i64 %544, -1
  %566 = and i64 %499, %565
  %567 = or i64 %480, 1
  %568 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %567
  %569 = load i64, ptr %568, align 8, !tbaa !4
  %570 = add i64 %558, %498
  %571 = add i64 %570, %569
  %572 = add i64 %571, %566
  %573 = add i64 %572, %564
  %574 = add i64 %573, %563
  %575 = call i64 @llvm.fshl.i64(i64 %545, i64 %545, i64 36)
  %576 = call i64 @llvm.fshl.i64(i64 %545, i64 %545, i64 30)
  %577 = xor i64 %575, %576
  %578 = call i64 @llvm.fshl.i64(i64 %545, i64 %545, i64 25)
  %579 = xor i64 %577, %578
  %580 = and i64 %545, %504
  %581 = xor i64 %504, %503
  %582 = and i64 %545, %581
  %583 = xor i64 %582, %538
  %584 = add i64 %579, %583
  %585 = add i64 %574, %502
  %586 = add i64 %584, %574
  %587 = call i64 @llvm.fshl.i64(i64 %484, i64 %484, i64 63)
  %588 = call i64 @llvm.fshl.i64(i64 %484, i64 %484, i64 56)
  %589 = xor i64 %587, %588
  %590 = lshr i64 %484, 7
  %591 = xor i64 %589, %590
  %592 = call i64 @llvm.fshl.i64(i64 %517, i64 %517, i64 45)
  %593 = call i64 @llvm.fshl.i64(i64 %517, i64 %517, i64 3)
  %594 = xor i64 %592, %593
  %595 = lshr i64 %517, 6
  %596 = xor i64 %594, %595
  %597 = add i64 %591, %483
  %598 = add i64 %597, %492
  %599 = add i64 %598, %596
  %600 = call i64 @llvm.fshl.i64(i64 %585, i64 %585, i64 50)
  %601 = call i64 @llvm.fshl.i64(i64 %585, i64 %585, i64 46)
  %602 = xor i64 %600, %601
  %603 = call i64 @llvm.fshl.i64(i64 %585, i64 %585, i64 23)
  %604 = xor i64 %602, %603
  %605 = and i64 %585, %544
  %606 = xor i64 %585, -1
  %607 = and i64 %500, %606
  %608 = or i64 %480, 2
  %609 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %608
  %610 = load i64, ptr %609, align 16, !tbaa !4
  %611 = add i64 %599, %499
  %612 = add i64 %611, %610
  %613 = add i64 %612, %607
  %614 = add i64 %613, %605
  %615 = add i64 %614, %604
  %616 = call i64 @llvm.fshl.i64(i64 %586, i64 %586, i64 36)
  %617 = call i64 @llvm.fshl.i64(i64 %586, i64 %586, i64 30)
  %618 = xor i64 %616, %617
  %619 = call i64 @llvm.fshl.i64(i64 %586, i64 %586, i64 25)
  %620 = xor i64 %618, %619
  %621 = and i64 %586, %545
  %622 = xor i64 %545, %504
  %623 = and i64 %586, %622
  %624 = xor i64 %623, %580
  %625 = add i64 %620, %624
  %626 = add i64 %615, %503
  %627 = add i64 %625, %615
  %628 = call i64 @llvm.fshl.i64(i64 %485, i64 %485, i64 63)
  %629 = call i64 @llvm.fshl.i64(i64 %485, i64 %485, i64 56)
  %630 = xor i64 %628, %629
  %631 = lshr i64 %485, 7
  %632 = xor i64 %630, %631
  %633 = call i64 @llvm.fshl.i64(i64 %558, i64 %558, i64 45)
  %634 = call i64 @llvm.fshl.i64(i64 %558, i64 %558, i64 3)
  %635 = xor i64 %633, %634
  %636 = lshr i64 %558, 6
  %637 = xor i64 %635, %636
  %638 = add i64 %632, %484
  %639 = add i64 %638, %493
  %640 = add i64 %639, %637
  %641 = call i64 @llvm.fshl.i64(i64 %626, i64 %626, i64 50)
  %642 = call i64 @llvm.fshl.i64(i64 %626, i64 %626, i64 46)
  %643 = xor i64 %641, %642
  %644 = call i64 @llvm.fshl.i64(i64 %626, i64 %626, i64 23)
  %645 = xor i64 %643, %644
  %646 = and i64 %626, %585
  %647 = xor i64 %626, -1
  %648 = and i64 %544, %647
  %649 = or i64 %480, 3
  %650 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %649
  %651 = load i64, ptr %650, align 8, !tbaa !4
  %652 = add i64 %640, %500
  %653 = add i64 %652, %651
  %654 = add i64 %653, %648
  %655 = add i64 %654, %646
  %656 = add i64 %655, %645
  %657 = call i64 @llvm.fshl.i64(i64 %627, i64 %627, i64 36)
  %658 = call i64 @llvm.fshl.i64(i64 %627, i64 %627, i64 30)
  %659 = xor i64 %657, %658
  %660 = call i64 @llvm.fshl.i64(i64 %627, i64 %627, i64 25)
  %661 = xor i64 %659, %660
  %662 = and i64 %627, %586
  %663 = xor i64 %586, %545
  %664 = and i64 %627, %663
  %665 = xor i64 %664, %621
  %666 = add i64 %661, %665
  %667 = add i64 %656, %504
  %668 = add i64 %666, %656
  %669 = call i64 @llvm.fshl.i64(i64 %486, i64 %486, i64 63)
  %670 = call i64 @llvm.fshl.i64(i64 %486, i64 %486, i64 56)
  %671 = xor i64 %669, %670
  %672 = lshr i64 %486, 7
  %673 = xor i64 %671, %672
  %674 = call i64 @llvm.fshl.i64(i64 %599, i64 %599, i64 45)
  %675 = call i64 @llvm.fshl.i64(i64 %599, i64 %599, i64 3)
  %676 = xor i64 %674, %675
  %677 = lshr i64 %599, 6
  %678 = xor i64 %676, %677
  %679 = add i64 %673, %485
  %680 = add i64 %679, %494
  %681 = add i64 %680, %678
  %682 = call i64 @llvm.fshl.i64(i64 %667, i64 %667, i64 50)
  %683 = call i64 @llvm.fshl.i64(i64 %667, i64 %667, i64 46)
  %684 = xor i64 %682, %683
  %685 = call i64 @llvm.fshl.i64(i64 %667, i64 %667, i64 23)
  %686 = xor i64 %684, %685
  %687 = and i64 %667, %626
  %688 = xor i64 %667, -1
  %689 = and i64 %585, %688
  %690 = or i64 %480, 4
  %691 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %690
  %692 = load i64, ptr %691, align 16, !tbaa !4
  %693 = add i64 %544, %681
  %694 = add i64 %693, %692
  %695 = add i64 %694, %689
  %696 = add i64 %695, %687
  %697 = add i64 %696, %686
  %698 = call i64 @llvm.fshl.i64(i64 %668, i64 %668, i64 36)
  %699 = call i64 @llvm.fshl.i64(i64 %668, i64 %668, i64 30)
  %700 = xor i64 %698, %699
  %701 = call i64 @llvm.fshl.i64(i64 %668, i64 %668, i64 25)
  %702 = xor i64 %700, %701
  %703 = and i64 %668, %627
  %704 = xor i64 %627, %586
  %705 = and i64 %668, %704
  %706 = xor i64 %705, %662
  %707 = add i64 %702, %706
  %708 = add i64 %697, %545
  %709 = add i64 %707, %697
  %710 = call i64 @llvm.fshl.i64(i64 %487, i64 %487, i64 63)
  %711 = call i64 @llvm.fshl.i64(i64 %487, i64 %487, i64 56)
  %712 = xor i64 %710, %711
  %713 = lshr i64 %487, 7
  %714 = xor i64 %712, %713
  %715 = call i64 @llvm.fshl.i64(i64 %640, i64 %640, i64 45)
  %716 = call i64 @llvm.fshl.i64(i64 %640, i64 %640, i64 3)
  %717 = xor i64 %715, %716
  %718 = lshr i64 %640, 6
  %719 = xor i64 %717, %718
  %720 = add i64 %714, %486
  %721 = add i64 %720, %495
  %722 = add i64 %721, %719
  %723 = call i64 @llvm.fshl.i64(i64 %708, i64 %708, i64 50)
  %724 = call i64 @llvm.fshl.i64(i64 %708, i64 %708, i64 46)
  %725 = xor i64 %723, %724
  %726 = call i64 @llvm.fshl.i64(i64 %708, i64 %708, i64 23)
  %727 = xor i64 %725, %726
  %728 = and i64 %708, %667
  %729 = xor i64 %708, -1
  %730 = and i64 %626, %729
  %731 = or i64 %480, 5
  %732 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %731
  %733 = load i64, ptr %732, align 8, !tbaa !4
  %734 = add i64 %733, %722
  %735 = add i64 %734, %585
  %736 = add i64 %735, %730
  %737 = add i64 %736, %728
  %738 = add i64 %737, %727
  %739 = call i64 @llvm.fshl.i64(i64 %709, i64 %709, i64 36)
  %740 = call i64 @llvm.fshl.i64(i64 %709, i64 %709, i64 30)
  %741 = xor i64 %739, %740
  %742 = call i64 @llvm.fshl.i64(i64 %709, i64 %709, i64 25)
  %743 = xor i64 %741, %742
  %744 = and i64 %709, %668
  %745 = xor i64 %668, %627
  %746 = and i64 %709, %745
  %747 = xor i64 %746, %703
  %748 = add i64 %743, %747
  %749 = add i64 %738, %586
  %750 = add i64 %748, %738
  %751 = call i64 @llvm.fshl.i64(i64 %488, i64 %488, i64 63)
  %752 = call i64 @llvm.fshl.i64(i64 %488, i64 %488, i64 56)
  %753 = xor i64 %751, %752
  %754 = lshr i64 %488, 7
  %755 = xor i64 %753, %754
  %756 = call i64 @llvm.fshl.i64(i64 %681, i64 %681, i64 45)
  %757 = call i64 @llvm.fshl.i64(i64 %681, i64 %681, i64 3)
  %758 = xor i64 %756, %757
  %759 = lshr i64 %681, 6
  %760 = xor i64 %758, %759
  %761 = add i64 %755, %487
  %762 = add i64 %761, %496
  %763 = add i64 %762, %760
  %764 = call i64 @llvm.fshl.i64(i64 %749, i64 %749, i64 50)
  %765 = call i64 @llvm.fshl.i64(i64 %749, i64 %749, i64 46)
  %766 = xor i64 %764, %765
  %767 = call i64 @llvm.fshl.i64(i64 %749, i64 %749, i64 23)
  %768 = xor i64 %766, %767
  %769 = and i64 %749, %708
  %770 = xor i64 %749, -1
  %771 = and i64 %667, %770
  %772 = or i64 %480, 6
  %773 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %772
  %774 = load i64, ptr %773, align 16, !tbaa !4
  %775 = add i64 %763, %774
  %776 = add i64 %775, %626
  %777 = add i64 %776, %771
  %778 = add i64 %777, %769
  %779 = add i64 %778, %768
  %780 = call i64 @llvm.fshl.i64(i64 %750, i64 %750, i64 36)
  %781 = call i64 @llvm.fshl.i64(i64 %750, i64 %750, i64 30)
  %782 = xor i64 %780, %781
  %783 = call i64 @llvm.fshl.i64(i64 %750, i64 %750, i64 25)
  %784 = xor i64 %782, %783
  %785 = and i64 %750, %709
  %786 = xor i64 %709, %668
  %787 = and i64 %750, %786
  %788 = xor i64 %787, %744
  %789 = add i64 %784, %788
  %790 = add i64 %779, %627
  %791 = add i64 %789, %779
  %792 = call i64 @llvm.fshl.i64(i64 %489, i64 %489, i64 63)
  %793 = call i64 @llvm.fshl.i64(i64 %489, i64 %489, i64 56)
  %794 = xor i64 %792, %793
  %795 = lshr i64 %489, 7
  %796 = xor i64 %794, %795
  %797 = call i64 @llvm.fshl.i64(i64 %722, i64 %722, i64 45)
  %798 = call i64 @llvm.fshl.i64(i64 %722, i64 %722, i64 3)
  %799 = xor i64 %797, %798
  %800 = lshr i64 %722, 6
  %801 = xor i64 %799, %800
  %802 = add i64 %796, %488
  %803 = add i64 %802, %517
  %804 = add i64 %803, %801
  %805 = call i64 @llvm.fshl.i64(i64 %790, i64 %790, i64 50)
  %806 = call i64 @llvm.fshl.i64(i64 %790, i64 %790, i64 46)
  %807 = xor i64 %805, %806
  %808 = call i64 @llvm.fshl.i64(i64 %790, i64 %790, i64 23)
  %809 = xor i64 %807, %808
  %810 = and i64 %790, %749
  %811 = xor i64 %790, -1
  %812 = and i64 %708, %811
  %813 = or i64 %480, 7
  %814 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %813
  %815 = load i64, ptr %814, align 8, !tbaa !4
  %816 = add i64 %804, %815
  %817 = add i64 %816, %667
  %818 = add i64 %817, %812
  %819 = add i64 %818, %810
  %820 = add i64 %819, %809
  %821 = call i64 @llvm.fshl.i64(i64 %791, i64 %791, i64 36)
  %822 = call i64 @llvm.fshl.i64(i64 %791, i64 %791, i64 30)
  %823 = xor i64 %821, %822
  %824 = call i64 @llvm.fshl.i64(i64 %791, i64 %791, i64 25)
  %825 = xor i64 %823, %824
  %826 = and i64 %791, %750
  %827 = xor i64 %750, %709
  %828 = and i64 %791, %827
  %829 = xor i64 %828, %785
  %830 = add i64 %825, %829
  %831 = add i64 %820, %668
  %832 = add i64 %830, %820
  %833 = call i64 @llvm.fshl.i64(i64 %490, i64 %490, i64 63)
  %834 = call i64 @llvm.fshl.i64(i64 %490, i64 %490, i64 56)
  %835 = xor i64 %833, %834
  %836 = lshr i64 %490, 7
  %837 = xor i64 %835, %836
  %838 = call i64 @llvm.fshl.i64(i64 %763, i64 %763, i64 45)
  %839 = call i64 @llvm.fshl.i64(i64 %763, i64 %763, i64 3)
  %840 = xor i64 %838, %839
  %841 = lshr i64 %763, 6
  %842 = xor i64 %840, %841
  %843 = add i64 %837, %489
  %844 = add i64 %843, %558
  %845 = add i64 %844, %842
  %846 = call i64 @llvm.fshl.i64(i64 %831, i64 %831, i64 50)
  %847 = call i64 @llvm.fshl.i64(i64 %831, i64 %831, i64 46)
  %848 = xor i64 %846, %847
  %849 = call i64 @llvm.fshl.i64(i64 %831, i64 %831, i64 23)
  %850 = xor i64 %848, %849
  %851 = and i64 %831, %790
  %852 = xor i64 %831, -1
  %853 = and i64 %749, %852
  %854 = or i64 %480, 8
  %855 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %854
  %856 = load i64, ptr %855, align 16, !tbaa !4
  %857 = add i64 %845, %856
  %858 = add i64 %857, %708
  %859 = add i64 %858, %853
  %860 = add i64 %859, %851
  %861 = add i64 %860, %850
  %862 = call i64 @llvm.fshl.i64(i64 %832, i64 %832, i64 36)
  %863 = call i64 @llvm.fshl.i64(i64 %832, i64 %832, i64 30)
  %864 = xor i64 %862, %863
  %865 = call i64 @llvm.fshl.i64(i64 %832, i64 %832, i64 25)
  %866 = xor i64 %864, %865
  %867 = and i64 %832, %791
  %868 = xor i64 %791, %750
  %869 = and i64 %832, %868
  %870 = xor i64 %869, %826
  %871 = add i64 %866, %870
  %872 = add i64 %861, %709
  %873 = add i64 %871, %861
  %874 = call i64 @llvm.fshl.i64(i64 %491, i64 %491, i64 63)
  %875 = call i64 @llvm.fshl.i64(i64 %491, i64 %491, i64 56)
  %876 = xor i64 %874, %875
  %877 = lshr i64 %491, 7
  %878 = xor i64 %876, %877
  %879 = call i64 @llvm.fshl.i64(i64 %804, i64 %804, i64 45)
  %880 = call i64 @llvm.fshl.i64(i64 %804, i64 %804, i64 3)
  %881 = xor i64 %879, %880
  %882 = lshr i64 %804, 6
  %883 = xor i64 %881, %882
  %884 = add i64 %878, %490
  %885 = add i64 %884, %599
  %886 = add i64 %885, %883
  %887 = call i64 @llvm.fshl.i64(i64 %872, i64 %872, i64 50)
  %888 = call i64 @llvm.fshl.i64(i64 %872, i64 %872, i64 46)
  %889 = xor i64 %887, %888
  %890 = call i64 @llvm.fshl.i64(i64 %872, i64 %872, i64 23)
  %891 = xor i64 %889, %890
  %892 = and i64 %872, %831
  %893 = xor i64 %872, -1
  %894 = and i64 %790, %893
  %895 = or i64 %480, 9
  %896 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %895
  %897 = load i64, ptr %896, align 8, !tbaa !4
  %898 = add i64 %886, %897
  %899 = add i64 %898, %749
  %900 = add i64 %899, %894
  %901 = add i64 %900, %892
  %902 = add i64 %901, %891
  %903 = call i64 @llvm.fshl.i64(i64 %873, i64 %873, i64 36)
  %904 = call i64 @llvm.fshl.i64(i64 %873, i64 %873, i64 30)
  %905 = xor i64 %903, %904
  %906 = call i64 @llvm.fshl.i64(i64 %873, i64 %873, i64 25)
  %907 = xor i64 %905, %906
  %908 = and i64 %873, %832
  %909 = xor i64 %832, %791
  %910 = and i64 %873, %909
  %911 = xor i64 %910, %867
  %912 = add i64 %907, %911
  %913 = add i64 %902, %750
  %914 = add i64 %912, %902
  %915 = call i64 @llvm.fshl.i64(i64 %492, i64 %492, i64 63)
  %916 = call i64 @llvm.fshl.i64(i64 %492, i64 %492, i64 56)
  %917 = xor i64 %915, %916
  %918 = lshr i64 %492, 7
  %919 = xor i64 %917, %918
  %920 = call i64 @llvm.fshl.i64(i64 %845, i64 %845, i64 45)
  %921 = call i64 @llvm.fshl.i64(i64 %845, i64 %845, i64 3)
  %922 = xor i64 %920, %921
  %923 = lshr i64 %845, 6
  %924 = xor i64 %922, %923
  %925 = add i64 %919, %491
  %926 = add i64 %925, %640
  %927 = add i64 %926, %924
  %928 = call i64 @llvm.fshl.i64(i64 %913, i64 %913, i64 50)
  %929 = call i64 @llvm.fshl.i64(i64 %913, i64 %913, i64 46)
  %930 = xor i64 %928, %929
  %931 = call i64 @llvm.fshl.i64(i64 %913, i64 %913, i64 23)
  %932 = xor i64 %930, %931
  %933 = and i64 %913, %872
  %934 = xor i64 %913, -1
  %935 = and i64 %831, %934
  %936 = or i64 %480, 10
  %937 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %936
  %938 = load i64, ptr %937, align 16, !tbaa !4
  %939 = add i64 %927, %938
  %940 = add i64 %939, %790
  %941 = add i64 %940, %935
  %942 = add i64 %941, %933
  %943 = add i64 %942, %932
  %944 = call i64 @llvm.fshl.i64(i64 %914, i64 %914, i64 36)
  %945 = call i64 @llvm.fshl.i64(i64 %914, i64 %914, i64 30)
  %946 = xor i64 %944, %945
  %947 = call i64 @llvm.fshl.i64(i64 %914, i64 %914, i64 25)
  %948 = xor i64 %946, %947
  %949 = and i64 %914, %873
  %950 = xor i64 %873, %832
  %951 = and i64 %914, %950
  %952 = xor i64 %951, %908
  %953 = add i64 %948, %952
  %954 = add i64 %943, %791
  %955 = add i64 %953, %943
  %956 = call i64 @llvm.fshl.i64(i64 %493, i64 %493, i64 63)
  %957 = call i64 @llvm.fshl.i64(i64 %493, i64 %493, i64 56)
  %958 = xor i64 %956, %957
  %959 = lshr i64 %493, 7
  %960 = xor i64 %958, %959
  %961 = call i64 @llvm.fshl.i64(i64 %886, i64 %886, i64 45)
  %962 = call i64 @llvm.fshl.i64(i64 %886, i64 %886, i64 3)
  %963 = xor i64 %961, %962
  %964 = lshr i64 %886, 6
  %965 = xor i64 %963, %964
  %966 = add i64 %960, %492
  %967 = add i64 %966, %681
  %968 = add i64 %967, %965
  %969 = call i64 @llvm.fshl.i64(i64 %954, i64 %954, i64 50)
  %970 = call i64 @llvm.fshl.i64(i64 %954, i64 %954, i64 46)
  %971 = xor i64 %969, %970
  %972 = call i64 @llvm.fshl.i64(i64 %954, i64 %954, i64 23)
  %973 = xor i64 %971, %972
  %974 = and i64 %954, %913
  %975 = xor i64 %954, -1
  %976 = and i64 %872, %975
  %977 = or i64 %480, 11
  %978 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %977
  %979 = load i64, ptr %978, align 8, !tbaa !4
  %980 = add i64 %968, %979
  %981 = add i64 %980, %831
  %982 = add i64 %981, %976
  %983 = add i64 %982, %974
  %984 = add i64 %983, %973
  %985 = call i64 @llvm.fshl.i64(i64 %955, i64 %955, i64 36)
  %986 = call i64 @llvm.fshl.i64(i64 %955, i64 %955, i64 30)
  %987 = xor i64 %985, %986
  %988 = call i64 @llvm.fshl.i64(i64 %955, i64 %955, i64 25)
  %989 = xor i64 %987, %988
  %990 = and i64 %955, %914
  %991 = xor i64 %914, %873
  %992 = and i64 %955, %991
  %993 = xor i64 %992, %949
  %994 = add i64 %989, %993
  %995 = add i64 %984, %832
  %996 = add i64 %994, %984
  %997 = call i64 @llvm.fshl.i64(i64 %494, i64 %494, i64 63)
  %998 = call i64 @llvm.fshl.i64(i64 %494, i64 %494, i64 56)
  %999 = xor i64 %997, %998
  %1000 = lshr i64 %494, 7
  %1001 = xor i64 %999, %1000
  %1002 = call i64 @llvm.fshl.i64(i64 %927, i64 %927, i64 45)
  %1003 = call i64 @llvm.fshl.i64(i64 %927, i64 %927, i64 3)
  %1004 = xor i64 %1002, %1003
  %1005 = lshr i64 %927, 6
  %1006 = xor i64 %1004, %1005
  %1007 = add i64 %1001, %493
  %1008 = add i64 %1007, %722
  %1009 = add i64 %1008, %1006
  %1010 = call i64 @llvm.fshl.i64(i64 %995, i64 %995, i64 50)
  %1011 = call i64 @llvm.fshl.i64(i64 %995, i64 %995, i64 46)
  %1012 = xor i64 %1010, %1011
  %1013 = call i64 @llvm.fshl.i64(i64 %995, i64 %995, i64 23)
  %1014 = xor i64 %1012, %1013
  %1015 = and i64 %995, %954
  %1016 = xor i64 %995, -1
  %1017 = and i64 %913, %1016
  %1018 = or i64 %480, 12
  %1019 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %1018
  %1020 = load i64, ptr %1019, align 16, !tbaa !4
  %1021 = add i64 %1009, %1020
  %1022 = add i64 %1021, %872
  %1023 = add i64 %1022, %1017
  %1024 = add i64 %1023, %1015
  %1025 = add i64 %1024, %1014
  %1026 = call i64 @llvm.fshl.i64(i64 %996, i64 %996, i64 36)
  %1027 = call i64 @llvm.fshl.i64(i64 %996, i64 %996, i64 30)
  %1028 = xor i64 %1026, %1027
  %1029 = call i64 @llvm.fshl.i64(i64 %996, i64 %996, i64 25)
  %1030 = xor i64 %1028, %1029
  %1031 = and i64 %996, %955
  %1032 = xor i64 %955, %914
  %1033 = and i64 %996, %1032
  %1034 = xor i64 %1033, %990
  %1035 = add i64 %1030, %1034
  %1036 = add i64 %1025, %873
  %1037 = add i64 %1035, %1025
  %1038 = call i64 @llvm.fshl.i64(i64 %495, i64 %495, i64 63)
  %1039 = call i64 @llvm.fshl.i64(i64 %495, i64 %495, i64 56)
  %1040 = xor i64 %1038, %1039
  %1041 = lshr i64 %495, 7
  %1042 = xor i64 %1040, %1041
  %1043 = call i64 @llvm.fshl.i64(i64 %968, i64 %968, i64 45)
  %1044 = call i64 @llvm.fshl.i64(i64 %968, i64 %968, i64 3)
  %1045 = xor i64 %1043, %1044
  %1046 = lshr i64 %968, 6
  %1047 = xor i64 %1045, %1046
  %1048 = add i64 %1042, %494
  %1049 = add i64 %1048, %763
  %1050 = add i64 %1049, %1047
  %1051 = call i64 @llvm.fshl.i64(i64 %1036, i64 %1036, i64 50)
  %1052 = call i64 @llvm.fshl.i64(i64 %1036, i64 %1036, i64 46)
  %1053 = xor i64 %1051, %1052
  %1054 = call i64 @llvm.fshl.i64(i64 %1036, i64 %1036, i64 23)
  %1055 = xor i64 %1053, %1054
  %1056 = and i64 %1036, %995
  %1057 = xor i64 %1036, -1
  %1058 = and i64 %954, %1057
  %1059 = or i64 %480, 13
  %1060 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %1059
  %1061 = load i64, ptr %1060, align 8, !tbaa !4
  %1062 = add i64 %1050, %1061
  %1063 = add i64 %1062, %913
  %1064 = add i64 %1063, %1058
  %1065 = add i64 %1064, %1056
  %1066 = add i64 %1065, %1055
  %1067 = call i64 @llvm.fshl.i64(i64 %1037, i64 %1037, i64 36)
  %1068 = call i64 @llvm.fshl.i64(i64 %1037, i64 %1037, i64 30)
  %1069 = xor i64 %1067, %1068
  %1070 = call i64 @llvm.fshl.i64(i64 %1037, i64 %1037, i64 25)
  %1071 = xor i64 %1069, %1070
  %1072 = and i64 %1037, %996
  %1073 = xor i64 %996, %955
  %1074 = and i64 %1037, %1073
  %1075 = xor i64 %1074, %1031
  %1076 = add i64 %1071, %1075
  %1077 = add i64 %1066, %914
  %1078 = add i64 %1076, %1066
  %1079 = call i64 @llvm.fshl.i64(i64 %496, i64 %496, i64 63)
  %1080 = call i64 @llvm.fshl.i64(i64 %496, i64 %496, i64 56)
  %1081 = xor i64 %1079, %1080
  %1082 = lshr i64 %496, 7
  %1083 = xor i64 %1081, %1082
  %1084 = call i64 @llvm.fshl.i64(i64 %1009, i64 %1009, i64 45)
  %1085 = call i64 @llvm.fshl.i64(i64 %1009, i64 %1009, i64 3)
  %1086 = xor i64 %1084, %1085
  %1087 = lshr i64 %1009, 6
  %1088 = xor i64 %1086, %1087
  %1089 = add i64 %1083, %495
  %1090 = add i64 %1089, %804
  %1091 = add i64 %1090, %1088
  %1092 = call i64 @llvm.fshl.i64(i64 %1077, i64 %1077, i64 50)
  %1093 = call i64 @llvm.fshl.i64(i64 %1077, i64 %1077, i64 46)
  %1094 = xor i64 %1092, %1093
  %1095 = call i64 @llvm.fshl.i64(i64 %1077, i64 %1077, i64 23)
  %1096 = xor i64 %1094, %1095
  %1097 = and i64 %1077, %1036
  %1098 = xor i64 %1077, -1
  %1099 = and i64 %995, %1098
  %1100 = or i64 %480, 14
  %1101 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %1100
  %1102 = load i64, ptr %1101, align 16, !tbaa !4
  %1103 = add i64 %1091, %1102
  %1104 = add i64 %1103, %954
  %1105 = add i64 %1104, %1099
  %1106 = add i64 %1105, %1097
  %1107 = add i64 %1106, %1096
  %1108 = call i64 @llvm.fshl.i64(i64 %1078, i64 %1078, i64 36)
  %1109 = call i64 @llvm.fshl.i64(i64 %1078, i64 %1078, i64 30)
  %1110 = xor i64 %1108, %1109
  %1111 = call i64 @llvm.fshl.i64(i64 %1078, i64 %1078, i64 25)
  %1112 = xor i64 %1110, %1111
  %1113 = and i64 %1078, %1037
  %1114 = xor i64 %1037, %996
  %1115 = and i64 %1078, %1114
  %1116 = xor i64 %1115, %1072
  %1117 = add i64 %1112, %1116
  %1118 = add i64 %1107, %955
  %1119 = add i64 %1117, %1107
  %1120 = call i64 @llvm.fshl.i64(i64 %517, i64 %517, i64 63)
  %1121 = call i64 @llvm.fshl.i64(i64 %517, i64 %517, i64 56)
  %1122 = xor i64 %1120, %1121
  %1123 = lshr i64 %517, 7
  %1124 = xor i64 %1122, %1123
  %1125 = call i64 @llvm.fshl.i64(i64 %1050, i64 %1050, i64 45)
  %1126 = call i64 @llvm.fshl.i64(i64 %1050, i64 %1050, i64 3)
  %1127 = xor i64 %1125, %1126
  %1128 = lshr i64 %1050, 6
  %1129 = xor i64 %1127, %1128
  %1130 = add i64 %1124, %496
  %1131 = add i64 %1130, %845
  %1132 = add i64 %1131, %1129
  %1133 = call i64 @llvm.fshl.i64(i64 %1118, i64 %1118, i64 50)
  %1134 = call i64 @llvm.fshl.i64(i64 %1118, i64 %1118, i64 46)
  %1135 = xor i64 %1133, %1134
  %1136 = call i64 @llvm.fshl.i64(i64 %1118, i64 %1118, i64 23)
  %1137 = xor i64 %1135, %1136
  %1138 = and i64 %1118, %1077
  %1139 = xor i64 %1118, -1
  %1140 = and i64 %1036, %1139
  %1141 = or i64 %480, 15
  %1142 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %1141
  %1143 = load i64, ptr %1142, align 8, !tbaa !4
  %1144 = add i64 %1132, %1143
  %1145 = add i64 %1144, %995
  %1146 = add i64 %1145, %1140
  %1147 = add i64 %1146, %1138
  %1148 = add i64 %1147, %1137
  %1149 = call i64 @llvm.fshl.i64(i64 %1119, i64 %1119, i64 36)
  %1150 = call i64 @llvm.fshl.i64(i64 %1119, i64 %1119, i64 30)
  %1151 = xor i64 %1149, %1150
  %1152 = call i64 @llvm.fshl.i64(i64 %1119, i64 %1119, i64 25)
  %1153 = xor i64 %1151, %1152
  %1154 = xor i64 %1078, %1037
  %1155 = and i64 %1119, %1154
  %1156 = xor i64 %1155, %1113
  %1157 = add i64 %1153, %1156
  %1158 = add i64 %1148, %996
  %1159 = add i64 %1157, %1148
  %1160 = add nuw nsw i64 %480, 16
  %1161 = icmp ult i64 %480, 64
  br i1 %1161, label %479, label %1162, !llvm.loop !38

1162:                                             ; preds = %479
  %1163 = add i64 %30, -1
  %1164 = add i64 %1159, %29
  store i64 %1164, ptr %0, align 8, !tbaa !4
  %1165 = add i64 %1119, %28
  store i64 %1165, ptr %6, align 8, !tbaa !4
  %1166 = add i64 %1078, %27
  store i64 %1166, ptr %7, align 8, !tbaa !4
  %1167 = add i64 %1037, %26
  store i64 %1167, ptr %8, align 8, !tbaa !4
  %1168 = add i64 %1158, %25
  store i64 %1168, ptr %9, align 8, !tbaa !4
  %1169 = add i64 %1118, %24
  store i64 %1169, ptr %10, align 8, !tbaa !4
  %1170 = add i64 %1077, %23
  store i64 %1170, ptr %11, align 8, !tbaa !4
  %1171 = add i64 %1036, %22
  store i64 %1171, ptr %12, align 8, !tbaa !4
  %1172 = getelementptr inbounds i8, ptr %31, i64 128
  %1173 = icmp eq i64 %1163, 0
  br i1 %1173, label %1174, label %21, !llvm.loop !39

1174:                                             ; preds = %1162, %3
  ret void
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #18 {
  br label %1

1:                                                ; preds = %0, %1
  %2 = phi i32 [ 0, %0 ], [ %7, %1 ]
  %3 = and i32 %2, 15
  %4 = sub nuw nsw i32 256, %3
  %5 = zext i32 %4 to i64
  %6 = call ptr @SHA512(ptr noundef nonnull @message, i64 noundef %5, ptr noundef nonnull @out)
  %7 = add nuw nsw i32 %2, 1
  %8 = icmp eq i32 %7, 100
  br i1 %8, label %9, label %1, !llvm.loop !40

9:                                                ; preds = %1
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #20

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.bswap.i64(i64) #21

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #22

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #22

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #22

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v16i8(<16 x i8>) #23

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i8 @llvm.vector.reduce.or.v8i8(<8 x i8>) #23

attributes #0 = { nounwind "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite) "alloc-family"="malloc" "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(argmem: write) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree norecurse nosync nounwind memory(argmem: read) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nofree nounwind memory(argmem: read) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree nounwind willreturn memory(argmem: read) "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { nofree nounwind "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #14 = { nofree nounwind "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #15 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #16 = { mustprogress nofree nosync nounwind willreturn memory(none) "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #17 = { nofree nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #18 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #19 = { nofree nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #20 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #21 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #22 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #23 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #24 = { nounwind }
attributes #25 = { nounwind allocsize(0) }
attributes #26 = { nounwind willreturn memory(read) }
attributes #27 = { nounwind willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!4 = !{!5, !5, i64 0}
!5 = !{!"long", !6, i64 0}
!6 = !{!"omnipotent char", !7, i64 0}
!7 = !{!"Simple C/C++ TBAA"}
!8 = !{!6, !6, i64 0}
!9 = distinct !{!9, !10, !11, !12}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!"llvm.loop.isvectorized", i32 1}
!12 = !{!"llvm.loop.unroll.runtime.disable"}
!13 = distinct !{!13, !10, !11, !12}
!14 = distinct !{!14, !10, !12, !11}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
!17 = distinct !{!17, !10}
!18 = distinct !{!18, !16}
!19 = distinct !{!19, !10}
!20 = distinct !{!20, !10}
!21 = !{ptr @OPENSSL_malloc, ptr @malloc}
!22 = !{ptr @OPENSSL_realloc, ptr @realloc}
!23 = !{!24, !24, i64 0}
!24 = !{!"any pointer", !6, i64 0}
!25 = !{ptr @OPENSSL_free, ptr @free}
!26 = !{!27, !27, i64 0}
!27 = !{!"int", !6, i64 0}
!28 = distinct !{!28, !10}
!29 = distinct !{!29, !10}
!30 = !{!31, !27, i64 208}
!31 = !{!"sha512_state_st", !6, i64 0, !5, i64 64, !5, i64 72, !6, i64 80, !27, i64 208, !27, i64 212}
!32 = !{!31, !27, i64 212}
!33 = !{!31, !5, i64 72}
!34 = !{!31, !5, i64 64}
!35 = distinct !{!35, !10}
!36 = distinct !{!36, !16}
!37 = distinct !{!37, !16}
!38 = distinct !{!38, !10}
!39 = distinct !{!39, !10}
!40 = distinct !{!40, !10}

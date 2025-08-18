; ModuleID = 'src/bench/bench_sha512.c'
source_filename = "src/bench/bench_sha512.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.sha512_state_st = type { [8 x i64], i64, i64, [128 x i8], i32, i32 }
%struct.__va_list_tag = type { i32, i32, ptr, ptr }

@.str = private unnamed_addr constant [27 x i8] c"src/boringssl/crypto/mem.c\00", align 1
@SHA512.ctx = internal global %struct.sha512_state_st zeroinitializer, section ".secsep.secret", align 8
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

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none)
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
  %25 = or <16 x i8> %13, %23
  %26 = or <16 x i8> %14, %24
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
  %49 = or <8 x i8> %43, %48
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
  %66 = or i8 %60, %65
  %67 = add nuw i64 %59, 1
  %68 = icmp eq i64 %67, %2
  br i1 %68, label %69, label %58, !llvm.loop !14

69:                                               ; preds = %58, %52, %29
  %70 = phi i8 [ %31, %29 ], [ %53, %52 ], [ %66, %58 ]
  %71 = zext i8 %70 to i32
  br label %72

72:                                               ; preds = %69, %3
  %73 = phi i32 [ %71, %69 ], [ 0, %3 ]
  ret i32 %73
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local i32 @OPENSSL_hash32(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #9 {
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
define dso_local i32 @OPENSSL_strhash(ptr nocapture noundef readonly %0) local_unnamed_addr #10 {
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
declare i64 @strlen(ptr nocapture noundef) local_unnamed_addr #11

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local i64 @OPENSSL_strnlen(ptr nocapture noundef readonly %0, i64 noundef %1) local_unnamed_addr #9 {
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
define dso_local i32 @OPENSSL_fromxdigit(ptr nocapture noundef writeonly %0, i32 noundef %1) local_unnamed_addr #12 {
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
define dso_local i32 @OPENSSL_strcasecmp(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1) local_unnamed_addr #9 {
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
define dso_local i32 @OPENSSL_strncasecmp(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #9 {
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
define dso_local i32 @BIO_snprintf(ptr nocapture noundef %0, i64 noundef %1, ptr nocapture noundef readonly %2, ...) local_unnamed_addr #13 {
  %4 = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4) #24
  call void @llvm.va_start(ptr nonnull %4)
  %5 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef nonnull %4) #24
  call void @llvm.va_end(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4) #24
  ret i32 %5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #14

; Function Attrs: nofree nounwind
define dso_local i32 @BIO_vsnprintf(ptr nocapture noundef %0, i64 noundef %1, ptr nocapture noundef readonly %2, ptr noundef %3) local_unnamed_addr #13 {
  %5 = call i32 @vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef %2, ptr noundef %3) #24
  ret i32 %5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #14

; Function Attrs: nofree nounwind
declare noundef i32 @vsnprintf(ptr nocapture noundef, i64 noundef, ptr nocapture noundef readonly, ptr noundef) local_unnamed_addr #15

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
declare noalias noundef ptr @realloc(ptr allocptr nocapture noundef, i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_copy(ptr, ptr) #14

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare ptr @__errno_location() local_unnamed_addr #17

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
define dso_local i64 @OPENSSL_strlcpy(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #18 {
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
define dso_local i64 @OPENSSL_strlcat(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #18 {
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
define dso_local i32 @SHA384_Init(ptr nocapture noundef writeonly %0) local_unnamed_addr #12 {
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
define dso_local i32 @SHA512_Init(ptr nocapture noundef writeonly %0) local_unnamed_addr #12 {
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
define dso_local i32 @SHA512_256_Init(ptr nocapture noundef writeonly %0) local_unnamed_addr #12 {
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
define dso_local ptr @SHA384(ptr nocapture noundef readonly %0, i64 noundef %1, ptr noundef returned writeonly %2) local_unnamed_addr #19 {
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
define dso_local i32 @SHA384_Update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #19 {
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
define dso_local i32 @SHA384_Final(ptr noundef writeonly %0, ptr nocapture noundef %1) local_unnamed_addr #19 {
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
define dso_local ptr @SHA512(ptr nocapture noundef readonly %0, i64 noundef %1, ptr noundef returned writeonly %2) local_unnamed_addr #19 {
  store i64 7640891576956012808, ptr @SHA512.ctx, align 8, !tbaa !4
  store i64 -4942790177534073029, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 0, i64 1), align 8, !tbaa !4
  store i64 4354685564936845355, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 0, i64 2), align 8, !tbaa !4
  store i64 -6534734903238641935, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 0, i64 3), align 8, !tbaa !4
  store i64 5840696475078001361, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 0, i64 4), align 8, !tbaa !4
  store i64 -7276294671716946913, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 0, i64 5), align 8, !tbaa !4
  store i64 2270897969802886507, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 0, i64 6), align 8, !tbaa !4
  store i64 6620516959819538809, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 0, i64 7), align 8, !tbaa !4
  store i32 0, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 4), align 8, !tbaa !30
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 1), i8 0, i64 16, i1 false)
  store i32 64, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 5), align 4, !tbaa !32
  %4 = icmp eq i64 %1, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  store i8 -128, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3), align 8, !tbaa !8
  br label %38

6:                                                ; preds = %3
  %7 = shl i64 %1, 3
  %8 = lshr i64 %1, 61
  store i64 %8, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 2), align 8, !tbaa !33
  store i64 %7, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 1), align 8, !tbaa !34
  %9 = icmp ugt i64 %1, 127
  br i1 %9, label %10, label %17

10:                                               ; preds = %6
  %11 = lshr i64 %1, 7
  call fastcc void @sha512_block_data_order(ptr noundef nonnull @SHA512.ctx, ptr noundef %0, i64 noundef %11)
  %12 = getelementptr inbounds i8, ptr %0, i64 %1
  %13 = and i64 %1, 127
  %14 = sub nsw i64 0, %13
  %15 = getelementptr inbounds i8, ptr %12, i64 %14
  %16 = icmp eq i64 %13, 0
  br i1 %16, label %21, label %17

17:                                               ; preds = %6, %10
  %18 = phi ptr [ %15, %10 ], [ %0, %6 ]
  %19 = phi i64 [ %13, %10 ], [ %1, %6 ]
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3), ptr align 1 %18, i64 %19, i1 false)
  %20 = trunc i64 %19 to i32
  store i32 %20, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 4), align 8, !tbaa !30
  br label %23

21:                                               ; preds = %10
  %22 = load i32, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 4), align 8, !tbaa !30
  br label %23

23:                                               ; preds = %21, %17
  %24 = phi i32 [ %22, %21 ], [ %20, %17 ]
  %25 = load i32, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 5), align 4, !tbaa !32
  %26 = zext i32 %24 to i64
  %27 = getelementptr inbounds i8, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3), i64 %26
  store i8 -128, ptr %27, align 1, !tbaa !8
  %28 = add nuw nsw i64 %26, 1
  %29 = icmp ugt i32 %24, 111
  br i1 %29, label %30, label %36

30:                                               ; preds = %23
  %31 = icmp eq i32 %24, 127
  br i1 %31, label %35, label %32

32:                                               ; preds = %30
  %33 = sub nsw i64 127, %26
  %34 = getelementptr inbounds i8, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3), i64 %28
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %34, i8 0, i64 %33, i1 false)
  br label %35

35:                                               ; preds = %32, %30
  call fastcc void @sha512_block_data_order(ptr noundef nonnull @SHA512.ctx, ptr noundef nonnull getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3), i64 noundef 1)
  br label %38

36:                                               ; preds = %23
  %37 = icmp eq i64 %28, 112
  br i1 %37, label %43, label %38

38:                                               ; preds = %5, %36, %35
  %39 = phi i32 [ %25, %35 ], [ %25, %36 ], [ 64, %5 ]
  %40 = phi i64 [ 0, %35 ], [ %28, %36 ], [ 1, %5 ]
  %41 = sub nsw i64 112, %40
  %42 = getelementptr inbounds i8, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3), i64 %40
  call void @llvm.memset.p0.i64(ptr nonnull align 1 %42, i8 0, i64 %41, i1 false)
  br label %43

43:                                               ; preds = %38, %36
  %44 = phi i32 [ %39, %38 ], [ %25, %36 ]
  %45 = load i64, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 2), align 8, !tbaa !33
  %46 = call i64 @llvm.bswap.i64(i64 %45)
  store i64 %46, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3, i64 112), align 8
  %47 = load i64, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 1), align 8, !tbaa !34
  %48 = call i64 @llvm.bswap.i64(i64 %47)
  store i64 %48, ptr getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3, i64 120), align 8
  call fastcc void @sha512_block_data_order(ptr noundef nonnull @SHA512.ctx, ptr noundef nonnull getelementptr inbounds (%struct.sha512_state_st, ptr @SHA512.ctx, i64 0, i32 3), i64 noundef 1)
  %49 = icmp eq ptr %2, null
  %50 = icmp ult i32 %44, 8
  %51 = select i1 %49, i1 true, i1 %50
  br i1 %51, label %101, label %52

52:                                               ; preds = %43
  %53 = lshr i32 %44, 3
  %54 = zext i32 %53 to i64
  %55 = add nsw i64 %54, -1
  %56 = and i64 %54, 3
  %57 = icmp ult i64 %55, 3
  br i1 %57, label %86, label %58

58:                                               ; preds = %52
  %59 = and i64 %54, 536870908
  br label %60

60:                                               ; preds = %60, %58
  %61 = phi i64 [ 0, %58 ], [ %83, %60 ]
  %62 = phi ptr [ %2, %58 ], [ %82, %60 ]
  %63 = phi i64 [ 0, %58 ], [ %84, %60 ]
  %64 = getelementptr inbounds [8 x i64], ptr @SHA512.ctx, i64 0, i64 %61
  %65 = load i64, ptr %64, align 8, !tbaa !4
  %66 = call i64 @llvm.bswap.i64(i64 %65)
  store i64 %66, ptr %62, align 1
  %67 = getelementptr inbounds i8, ptr %62, i64 8
  %68 = or i64 %61, 1
  %69 = getelementptr inbounds [8 x i64], ptr @SHA512.ctx, i64 0, i64 %68
  %70 = load i64, ptr %69, align 8, !tbaa !4
  %71 = call i64 @llvm.bswap.i64(i64 %70)
  store i64 %71, ptr %67, align 1
  %72 = getelementptr inbounds i8, ptr %62, i64 16
  %73 = or i64 %61, 2
  %74 = getelementptr inbounds [8 x i64], ptr @SHA512.ctx, i64 0, i64 %73
  %75 = load i64, ptr %74, align 8, !tbaa !4
  %76 = call i64 @llvm.bswap.i64(i64 %75)
  store i64 %76, ptr %72, align 1
  %77 = getelementptr inbounds i8, ptr %62, i64 24
  %78 = or i64 %61, 3
  %79 = getelementptr inbounds [8 x i64], ptr @SHA512.ctx, i64 0, i64 %78
  %80 = load i64, ptr %79, align 8, !tbaa !4
  %81 = call i64 @llvm.bswap.i64(i64 %80)
  store i64 %81, ptr %77, align 1
  %82 = getelementptr inbounds i8, ptr %62, i64 32
  %83 = add nuw nsw i64 %61, 4
  %84 = add i64 %63, 4
  %85 = icmp eq i64 %84, %59
  br i1 %85, label %86, label %60, !llvm.loop !35

86:                                               ; preds = %60, %52
  %87 = phi i64 [ 0, %52 ], [ %83, %60 ]
  %88 = phi ptr [ %2, %52 ], [ %82, %60 ]
  %89 = icmp eq i64 %56, 0
  br i1 %89, label %101, label %90

90:                                               ; preds = %86, %90
  %91 = phi i64 [ %98, %90 ], [ %87, %86 ]
  %92 = phi ptr [ %97, %90 ], [ %88, %86 ]
  %93 = phi i64 [ %99, %90 ], [ 0, %86 ]
  %94 = getelementptr inbounds [8 x i64], ptr @SHA512.ctx, i64 0, i64 %91
  %95 = load i64, ptr %94, align 8, !tbaa !4
  %96 = call i64 @llvm.bswap.i64(i64 %95)
  store i64 %96, ptr %92, align 1
  %97 = getelementptr inbounds i8, ptr %92, i64 8
  %98 = add nuw nsw i64 %91, 1
  %99 = add i64 %93, 1
  %100 = icmp eq i64 %99, %56
  br i1 %100, label %101, label %90, !llvm.loop !36

101:                                              ; preds = %86, %90, %43
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(216) @SHA512.ctx, i8 0, i64 216, i1 false)
  ret ptr %2
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @SHA512_Update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #19 {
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
define dso_local i32 @SHA512_Final(ptr noundef writeonly %0, ptr nocapture noundef %1) local_unnamed_addr #19 {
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
define dso_local ptr @SHA512_256(ptr nocapture noundef readonly %0, i64 noundef %1, ptr noundef returned writeonly %2) local_unnamed_addr #19 {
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
define dso_local i32 @SHA512_256_Update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #19 {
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
define dso_local i32 @SHA512_256_Final(ptr noundef writeonly %0, ptr nocapture noundef %1) local_unnamed_addr #19 {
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

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @SHA512_Transform(ptr nocapture noundef %0, ptr nocapture noundef readonly %1) local_unnamed_addr #19 {
  call fastcc void @sha512_block_data_order(ptr noundef %0, ptr noundef %1, i64 noundef 1)
  ret void
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define internal fastcc void @sha512_block_data_order(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) unnamed_addr #19 {
  %4 = icmp eq i64 %2, 0
  br i1 %4, label %1176, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds i64, ptr %0, i64 1
  %7 = getelementptr inbounds i64, ptr %0, i64 2
  %8 = getelementptr inbounds i64, ptr %0, i64 3
  %9 = getelementptr inbounds i64, ptr %0, i64 4
  %10 = getelementptr inbounds i64, ptr %0, i64 5
  %11 = getelementptr inbounds i64, ptr %0, i64 6
  %12 = getelementptr inbounds i64, ptr %0, i64 7
  %13 = load i64, ptr %6, align 8, !tbaa !4
  %14 = load i64, ptr %7, align 8, !tbaa !4
  %15 = load i64, ptr %8, align 8, !tbaa !4
  %16 = load i64, ptr %9, align 8, !tbaa !4
  %17 = load i64, ptr %10, align 8, !tbaa !4
  %18 = load i64, ptr %11, align 8, !tbaa !4
  %19 = load i64, ptr %12, align 8, !tbaa !4
  %20 = load i64, ptr %0, align 8, !tbaa !4
  %21 = load i64, ptr %0, align 8, !tbaa !4
  br label %22

22:                                               ; preds = %1164, %5
  %23 = phi i64 [ %21, %5 ], [ %1166, %1164 ]
  %24 = phi i64 [ %20, %5 ], [ %1166, %1164 ]
  %25 = phi i64 [ %19, %5 ], [ %1173, %1164 ]
  %26 = phi i64 [ %18, %5 ], [ %1172, %1164 ]
  %27 = phi i64 [ %17, %5 ], [ %1171, %1164 ]
  %28 = phi i64 [ %16, %5 ], [ %1170, %1164 ]
  %29 = phi i64 [ %15, %5 ], [ %1169, %1164 ]
  %30 = phi i64 [ %14, %5 ], [ %1168, %1164 ]
  %31 = phi i64 [ %13, %5 ], [ %1167, %1164 ]
  %32 = phi i64 [ %2, %5 ], [ %1165, %1164 ]
  %33 = phi ptr [ %1, %5 ], [ %1174, %1164 ]
  %34 = load i64, ptr %33, align 1
  %35 = call i64 @llvm.bswap.i64(i64 %34)
  %36 = call i64 @llvm.fshl.i64(i64 %28, i64 %28, i64 50)
  %37 = call i64 @llvm.fshl.i64(i64 %28, i64 %28, i64 46)
  %38 = xor i64 %36, %37
  %39 = call i64 @llvm.fshl.i64(i64 %28, i64 %28, i64 23)
  %40 = xor i64 %38, %39
  %41 = and i64 %28, %27
  %42 = xor i64 %28, -1
  %43 = and i64 %26, %42
  %44 = add i64 %25, 4794697086780616226
  %45 = add i64 %44, %41
  %46 = add i64 %45, %43
  %47 = add i64 %46, %40
  %48 = add i64 %47, %35
  %49 = call i64 @llvm.fshl.i64(i64 %24, i64 %24, i64 36)
  %50 = call i64 @llvm.fshl.i64(i64 %24, i64 %24, i64 30)
  %51 = xor i64 %49, %50
  %52 = call i64 @llvm.fshl.i64(i64 %24, i64 %24, i64 25)
  %53 = xor i64 %51, %52
  %54 = xor i64 %31, %30
  %55 = and i64 %54, %24
  %56 = and i64 %31, %30
  %57 = xor i64 %55, %56
  %58 = add i64 %57, %53
  %59 = add i64 %48, %29
  %60 = add i64 %58, %48
  %61 = getelementptr inbounds i8, ptr %33, i64 8
  %62 = load i64, ptr %61, align 1
  %63 = call i64 @llvm.bswap.i64(i64 %62)
  %64 = call i64 @llvm.fshl.i64(i64 %59, i64 %59, i64 50)
  %65 = call i64 @llvm.fshl.i64(i64 %59, i64 %59, i64 46)
  %66 = xor i64 %64, %65
  %67 = call i64 @llvm.fshl.i64(i64 %59, i64 %59, i64 23)
  %68 = xor i64 %66, %67
  %69 = and i64 %59, %28
  %70 = xor i64 %59, -1
  %71 = and i64 %27, %70
  %72 = add i64 %26, 8158064640168781261
  %73 = add i64 %72, %63
  %74 = add i64 %73, %71
  %75 = add i64 %74, %69
  %76 = add i64 %75, %68
  %77 = call i64 @llvm.fshl.i64(i64 %60, i64 %60, i64 36)
  %78 = call i64 @llvm.fshl.i64(i64 %60, i64 %60, i64 30)
  %79 = xor i64 %77, %78
  %80 = call i64 @llvm.fshl.i64(i64 %60, i64 %60, i64 25)
  %81 = xor i64 %79, %80
  %82 = xor i64 %31, %24
  %83 = and i64 %60, %82
  %84 = and i64 %31, %24
  %85 = xor i64 %83, %84
  %86 = add i64 %81, %85
  %87 = add i64 %76, %30
  %88 = add i64 %86, %76
  %89 = getelementptr inbounds i8, ptr %33, i64 16
  %90 = load i64, ptr %89, align 1
  %91 = call i64 @llvm.bswap.i64(i64 %90)
  %92 = call i64 @llvm.fshl.i64(i64 %87, i64 %87, i64 50)
  %93 = call i64 @llvm.fshl.i64(i64 %87, i64 %87, i64 46)
  %94 = xor i64 %92, %93
  %95 = call i64 @llvm.fshl.i64(i64 %87, i64 %87, i64 23)
  %96 = xor i64 %94, %95
  %97 = and i64 %87, %59
  %98 = xor i64 %87, -1
  %99 = and i64 %28, %98
  %100 = add i64 %27, -5349999486874862801
  %101 = add i64 %100, %91
  %102 = add i64 %101, %99
  %103 = add i64 %102, %97
  %104 = add i64 %103, %96
  %105 = call i64 @llvm.fshl.i64(i64 %88, i64 %88, i64 36)
  %106 = call i64 @llvm.fshl.i64(i64 %88, i64 %88, i64 30)
  %107 = xor i64 %105, %106
  %108 = call i64 @llvm.fshl.i64(i64 %88, i64 %88, i64 25)
  %109 = xor i64 %107, %108
  %110 = xor i64 %60, %24
  %111 = and i64 %88, %110
  %112 = and i64 %60, %24
  %113 = xor i64 %111, %112
  %114 = add i64 %109, %113
  %115 = add i64 %104, %31
  %116 = add i64 %114, %104
  %117 = getelementptr inbounds i8, ptr %33, i64 24
  %118 = load i64, ptr %117, align 1
  %119 = call i64 @llvm.bswap.i64(i64 %118)
  %120 = call i64 @llvm.fshl.i64(i64 %115, i64 %115, i64 50)
  %121 = call i64 @llvm.fshl.i64(i64 %115, i64 %115, i64 46)
  %122 = xor i64 %120, %121
  %123 = call i64 @llvm.fshl.i64(i64 %115, i64 %115, i64 23)
  %124 = xor i64 %122, %123
  %125 = and i64 %115, %87
  %126 = xor i64 %115, -1
  %127 = and i64 %59, %126
  %128 = add i64 %28, -1606136188198331460
  %129 = add i64 %128, %119
  %130 = add i64 %129, %127
  %131 = add i64 %130, %125
  %132 = add i64 %131, %124
  %133 = call i64 @llvm.fshl.i64(i64 %116, i64 %116, i64 36)
  %134 = call i64 @llvm.fshl.i64(i64 %116, i64 %116, i64 30)
  %135 = xor i64 %133, %134
  %136 = call i64 @llvm.fshl.i64(i64 %116, i64 %116, i64 25)
  %137 = xor i64 %135, %136
  %138 = xor i64 %88, %60
  %139 = and i64 %116, %138
  %140 = and i64 %88, %60
  %141 = xor i64 %139, %140
  %142 = add i64 %137, %141
  %143 = add i64 %132, %24
  %144 = add i64 %142, %132
  %145 = getelementptr inbounds i8, ptr %33, i64 32
  %146 = load i64, ptr %145, align 1
  %147 = call i64 @llvm.bswap.i64(i64 %146)
  %148 = call i64 @llvm.fshl.i64(i64 %143, i64 %143, i64 50)
  %149 = call i64 @llvm.fshl.i64(i64 %143, i64 %143, i64 46)
  %150 = xor i64 %148, %149
  %151 = call i64 @llvm.fshl.i64(i64 %143, i64 %143, i64 23)
  %152 = xor i64 %150, %151
  %153 = and i64 %143, %115
  %154 = xor i64 %143, -1
  %155 = and i64 %87, %154
  %156 = add i64 %59, 4131703408338449720
  %157 = add i64 %156, %147
  %158 = add i64 %157, %155
  %159 = add i64 %158, %153
  %160 = add i64 %159, %152
  %161 = call i64 @llvm.fshl.i64(i64 %144, i64 %144, i64 36)
  %162 = call i64 @llvm.fshl.i64(i64 %144, i64 %144, i64 30)
  %163 = xor i64 %161, %162
  %164 = call i64 @llvm.fshl.i64(i64 %144, i64 %144, i64 25)
  %165 = xor i64 %163, %164
  %166 = xor i64 %116, %88
  %167 = and i64 %144, %166
  %168 = and i64 %116, %88
  %169 = xor i64 %167, %168
  %170 = add i64 %165, %169
  %171 = add i64 %160, %60
  %172 = add i64 %170, %160
  %173 = getelementptr inbounds i8, ptr %33, i64 40
  %174 = load i64, ptr %173, align 1
  %175 = call i64 @llvm.bswap.i64(i64 %174)
  %176 = call i64 @llvm.fshl.i64(i64 %171, i64 %171, i64 50)
  %177 = call i64 @llvm.fshl.i64(i64 %171, i64 %171, i64 46)
  %178 = xor i64 %176, %177
  %179 = call i64 @llvm.fshl.i64(i64 %171, i64 %171, i64 23)
  %180 = xor i64 %178, %179
  %181 = and i64 %171, %143
  %182 = xor i64 %171, -1
  %183 = and i64 %115, %182
  %184 = add i64 %175, 6480981068601479193
  %185 = add i64 %184, %87
  %186 = add i64 %185, %183
  %187 = add i64 %186, %181
  %188 = add i64 %187, %180
  %189 = call i64 @llvm.fshl.i64(i64 %172, i64 %172, i64 36)
  %190 = call i64 @llvm.fshl.i64(i64 %172, i64 %172, i64 30)
  %191 = xor i64 %189, %190
  %192 = call i64 @llvm.fshl.i64(i64 %172, i64 %172, i64 25)
  %193 = xor i64 %191, %192
  %194 = xor i64 %144, %116
  %195 = and i64 %172, %194
  %196 = and i64 %144, %116
  %197 = xor i64 %195, %196
  %198 = add i64 %193, %197
  %199 = add i64 %188, %88
  %200 = add i64 %198, %188
  %201 = getelementptr inbounds i8, ptr %33, i64 48
  %202 = load i64, ptr %201, align 1
  %203 = call i64 @llvm.bswap.i64(i64 %202)
  %204 = call i64 @llvm.fshl.i64(i64 %199, i64 %199, i64 50)
  %205 = call i64 @llvm.fshl.i64(i64 %199, i64 %199, i64 46)
  %206 = xor i64 %204, %205
  %207 = call i64 @llvm.fshl.i64(i64 %199, i64 %199, i64 23)
  %208 = xor i64 %206, %207
  %209 = and i64 %199, %171
  %210 = xor i64 %199, -1
  %211 = and i64 %143, %210
  %212 = add i64 %203, -7908458776815382629
  %213 = add i64 %212, %115
  %214 = add i64 %213, %211
  %215 = add i64 %214, %209
  %216 = add i64 %215, %208
  %217 = call i64 @llvm.fshl.i64(i64 %200, i64 %200, i64 36)
  %218 = call i64 @llvm.fshl.i64(i64 %200, i64 %200, i64 30)
  %219 = xor i64 %217, %218
  %220 = call i64 @llvm.fshl.i64(i64 %200, i64 %200, i64 25)
  %221 = xor i64 %219, %220
  %222 = xor i64 %172, %144
  %223 = and i64 %200, %222
  %224 = and i64 %172, %144
  %225 = xor i64 %223, %224
  %226 = add i64 %221, %225
  %227 = add i64 %216, %116
  %228 = add i64 %226, %216
  %229 = getelementptr inbounds i8, ptr %33, i64 56
  %230 = load i64, ptr %229, align 1
  %231 = call i64 @llvm.bswap.i64(i64 %230)
  %232 = call i64 @llvm.fshl.i64(i64 %227, i64 %227, i64 50)
  %233 = call i64 @llvm.fshl.i64(i64 %227, i64 %227, i64 46)
  %234 = xor i64 %232, %233
  %235 = call i64 @llvm.fshl.i64(i64 %227, i64 %227, i64 23)
  %236 = xor i64 %234, %235
  %237 = and i64 %227, %199
  %238 = xor i64 %227, -1
  %239 = and i64 %171, %238
  %240 = add i64 %231, -6116909921290321640
  %241 = add i64 %240, %143
  %242 = add i64 %241, %239
  %243 = add i64 %242, %237
  %244 = add i64 %243, %236
  %245 = call i64 @llvm.fshl.i64(i64 %228, i64 %228, i64 36)
  %246 = call i64 @llvm.fshl.i64(i64 %228, i64 %228, i64 30)
  %247 = xor i64 %245, %246
  %248 = call i64 @llvm.fshl.i64(i64 %228, i64 %228, i64 25)
  %249 = xor i64 %247, %248
  %250 = xor i64 %200, %172
  %251 = and i64 %228, %250
  %252 = and i64 %200, %172
  %253 = xor i64 %251, %252
  %254 = add i64 %249, %253
  %255 = add i64 %244, %144
  %256 = add i64 %254, %244
  %257 = getelementptr inbounds i8, ptr %33, i64 64
  %258 = load i64, ptr %257, align 1
  %259 = call i64 @llvm.bswap.i64(i64 %258)
  %260 = call i64 @llvm.fshl.i64(i64 %255, i64 %255, i64 50)
  %261 = call i64 @llvm.fshl.i64(i64 %255, i64 %255, i64 46)
  %262 = xor i64 %260, %261
  %263 = call i64 @llvm.fshl.i64(i64 %255, i64 %255, i64 23)
  %264 = xor i64 %262, %263
  %265 = and i64 %255, %227
  %266 = xor i64 %255, -1
  %267 = and i64 %199, %266
  %268 = add i64 %259, -2880145864133508542
  %269 = add i64 %268, %171
  %270 = add i64 %269, %267
  %271 = add i64 %270, %265
  %272 = add i64 %271, %264
  %273 = call i64 @llvm.fshl.i64(i64 %256, i64 %256, i64 36)
  %274 = call i64 @llvm.fshl.i64(i64 %256, i64 %256, i64 30)
  %275 = xor i64 %273, %274
  %276 = call i64 @llvm.fshl.i64(i64 %256, i64 %256, i64 25)
  %277 = xor i64 %275, %276
  %278 = xor i64 %228, %200
  %279 = and i64 %256, %278
  %280 = and i64 %228, %200
  %281 = xor i64 %279, %280
  %282 = add i64 %277, %281
  %283 = add i64 %272, %172
  %284 = add i64 %282, %272
  %285 = getelementptr inbounds i8, ptr %33, i64 72
  %286 = load i64, ptr %285, align 1
  %287 = call i64 @llvm.bswap.i64(i64 %286)
  %288 = call i64 @llvm.fshl.i64(i64 %283, i64 %283, i64 50)
  %289 = call i64 @llvm.fshl.i64(i64 %283, i64 %283, i64 46)
  %290 = xor i64 %288, %289
  %291 = call i64 @llvm.fshl.i64(i64 %283, i64 %283, i64 23)
  %292 = xor i64 %290, %291
  %293 = and i64 %283, %255
  %294 = xor i64 %283, -1
  %295 = and i64 %227, %294
  %296 = add i64 %287, 1334009975649890238
  %297 = add i64 %296, %199
  %298 = add i64 %297, %295
  %299 = add i64 %298, %293
  %300 = add i64 %299, %292
  %301 = call i64 @llvm.fshl.i64(i64 %284, i64 %284, i64 36)
  %302 = call i64 @llvm.fshl.i64(i64 %284, i64 %284, i64 30)
  %303 = xor i64 %301, %302
  %304 = call i64 @llvm.fshl.i64(i64 %284, i64 %284, i64 25)
  %305 = xor i64 %303, %304
  %306 = xor i64 %256, %228
  %307 = and i64 %284, %306
  %308 = and i64 %256, %228
  %309 = xor i64 %307, %308
  %310 = add i64 %305, %309
  %311 = add i64 %300, %200
  %312 = add i64 %310, %300
  %313 = getelementptr inbounds i8, ptr %33, i64 80
  %314 = load i64, ptr %313, align 1
  %315 = call i64 @llvm.bswap.i64(i64 %314)
  %316 = call i64 @llvm.fshl.i64(i64 %311, i64 %311, i64 50)
  %317 = call i64 @llvm.fshl.i64(i64 %311, i64 %311, i64 46)
  %318 = xor i64 %316, %317
  %319 = call i64 @llvm.fshl.i64(i64 %311, i64 %311, i64 23)
  %320 = xor i64 %318, %319
  %321 = and i64 %311, %283
  %322 = xor i64 %311, -1
  %323 = and i64 %255, %322
  %324 = add i64 %315, 2608012711638119052
  %325 = add i64 %324, %227
  %326 = add i64 %325, %323
  %327 = add i64 %326, %321
  %328 = add i64 %327, %320
  %329 = call i64 @llvm.fshl.i64(i64 %312, i64 %312, i64 36)
  %330 = call i64 @llvm.fshl.i64(i64 %312, i64 %312, i64 30)
  %331 = xor i64 %329, %330
  %332 = call i64 @llvm.fshl.i64(i64 %312, i64 %312, i64 25)
  %333 = xor i64 %331, %332
  %334 = xor i64 %284, %256
  %335 = and i64 %312, %334
  %336 = and i64 %284, %256
  %337 = xor i64 %335, %336
  %338 = add i64 %333, %337
  %339 = add i64 %328, %228
  %340 = add i64 %338, %328
  %341 = getelementptr inbounds i8, ptr %33, i64 88
  %342 = load i64, ptr %341, align 1
  %343 = call i64 @llvm.bswap.i64(i64 %342)
  %344 = call i64 @llvm.fshl.i64(i64 %339, i64 %339, i64 50)
  %345 = call i64 @llvm.fshl.i64(i64 %339, i64 %339, i64 46)
  %346 = xor i64 %344, %345
  %347 = call i64 @llvm.fshl.i64(i64 %339, i64 %339, i64 23)
  %348 = xor i64 %346, %347
  %349 = and i64 %339, %311
  %350 = xor i64 %339, -1
  %351 = and i64 %283, %350
  %352 = add i64 %343, 6128411473006802146
  %353 = add i64 %352, %255
  %354 = add i64 %353, %351
  %355 = add i64 %354, %349
  %356 = add i64 %355, %348
  %357 = call i64 @llvm.fshl.i64(i64 %340, i64 %340, i64 36)
  %358 = call i64 @llvm.fshl.i64(i64 %340, i64 %340, i64 30)
  %359 = xor i64 %357, %358
  %360 = call i64 @llvm.fshl.i64(i64 %340, i64 %340, i64 25)
  %361 = xor i64 %359, %360
  %362 = xor i64 %312, %284
  %363 = and i64 %340, %362
  %364 = and i64 %312, %284
  %365 = xor i64 %363, %364
  %366 = add i64 %361, %365
  %367 = add i64 %356, %256
  %368 = add i64 %366, %356
  %369 = getelementptr inbounds i8, ptr %33, i64 96
  %370 = load i64, ptr %369, align 1
  %371 = call i64 @llvm.bswap.i64(i64 %370)
  %372 = call i64 @llvm.fshl.i64(i64 %367, i64 %367, i64 50)
  %373 = call i64 @llvm.fshl.i64(i64 %367, i64 %367, i64 46)
  %374 = xor i64 %372, %373
  %375 = call i64 @llvm.fshl.i64(i64 %367, i64 %367, i64 23)
  %376 = xor i64 %374, %375
  %377 = and i64 %367, %339
  %378 = xor i64 %367, -1
  %379 = and i64 %311, %378
  %380 = add i64 %371, 8268148722764581231
  %381 = add i64 %380, %283
  %382 = add i64 %381, %379
  %383 = add i64 %382, %377
  %384 = add i64 %383, %376
  %385 = call i64 @llvm.fshl.i64(i64 %368, i64 %368, i64 36)
  %386 = call i64 @llvm.fshl.i64(i64 %368, i64 %368, i64 30)
  %387 = xor i64 %385, %386
  %388 = call i64 @llvm.fshl.i64(i64 %368, i64 %368, i64 25)
  %389 = xor i64 %387, %388
  %390 = xor i64 %340, %312
  %391 = and i64 %368, %390
  %392 = and i64 %340, %312
  %393 = xor i64 %391, %392
  %394 = add i64 %389, %393
  %395 = add i64 %384, %284
  %396 = add i64 %394, %384
  %397 = getelementptr inbounds i8, ptr %33, i64 104
  %398 = load i64, ptr %397, align 1
  %399 = call i64 @llvm.bswap.i64(i64 %398)
  %400 = call i64 @llvm.fshl.i64(i64 %395, i64 %395, i64 50)
  %401 = call i64 @llvm.fshl.i64(i64 %395, i64 %395, i64 46)
  %402 = xor i64 %400, %401
  %403 = call i64 @llvm.fshl.i64(i64 %395, i64 %395, i64 23)
  %404 = xor i64 %402, %403
  %405 = and i64 %395, %367
  %406 = xor i64 %395, -1
  %407 = and i64 %339, %406
  %408 = add i64 %399, -9160688886553864527
  %409 = add i64 %408, %311
  %410 = add i64 %409, %407
  %411 = add i64 %410, %405
  %412 = add i64 %411, %404
  %413 = call i64 @llvm.fshl.i64(i64 %396, i64 %396, i64 36)
  %414 = call i64 @llvm.fshl.i64(i64 %396, i64 %396, i64 30)
  %415 = xor i64 %413, %414
  %416 = call i64 @llvm.fshl.i64(i64 %396, i64 %396, i64 25)
  %417 = xor i64 %415, %416
  %418 = xor i64 %368, %340
  %419 = and i64 %396, %418
  %420 = and i64 %368, %340
  %421 = xor i64 %419, %420
  %422 = add i64 %417, %421
  %423 = add i64 %412, %312
  %424 = add i64 %422, %412
  %425 = getelementptr inbounds i8, ptr %33, i64 112
  %426 = load i64, ptr %425, align 1
  %427 = call i64 @llvm.bswap.i64(i64 %426)
  %428 = call i64 @llvm.fshl.i64(i64 %423, i64 %423, i64 50)
  %429 = call i64 @llvm.fshl.i64(i64 %423, i64 %423, i64 46)
  %430 = xor i64 %428, %429
  %431 = call i64 @llvm.fshl.i64(i64 %423, i64 %423, i64 23)
  %432 = xor i64 %430, %431
  %433 = and i64 %423, %395
  %434 = xor i64 %423, -1
  %435 = and i64 %367, %434
  %436 = add i64 %427, -7215885187991268811
  %437 = add i64 %436, %339
  %438 = add i64 %437, %435
  %439 = add i64 %438, %433
  %440 = add i64 %439, %432
  %441 = call i64 @llvm.fshl.i64(i64 %424, i64 %424, i64 36)
  %442 = call i64 @llvm.fshl.i64(i64 %424, i64 %424, i64 30)
  %443 = xor i64 %441, %442
  %444 = call i64 @llvm.fshl.i64(i64 %424, i64 %424, i64 25)
  %445 = xor i64 %443, %444
  %446 = xor i64 %396, %368
  %447 = and i64 %424, %446
  %448 = and i64 %396, %368
  %449 = xor i64 %447, %448
  %450 = add i64 %445, %449
  %451 = add i64 %440, %340
  %452 = add i64 %450, %440
  %453 = getelementptr inbounds i8, ptr %33, i64 120
  %454 = load i64, ptr %453, align 1
  %455 = call i64 @llvm.bswap.i64(i64 %454)
  %456 = call i64 @llvm.fshl.i64(i64 %451, i64 %451, i64 50)
  %457 = call i64 @llvm.fshl.i64(i64 %451, i64 %451, i64 46)
  %458 = xor i64 %456, %457
  %459 = call i64 @llvm.fshl.i64(i64 %451, i64 %451, i64 23)
  %460 = xor i64 %458, %459
  %461 = and i64 %451, %423
  %462 = xor i64 %451, -1
  %463 = and i64 %395, %462
  %464 = add i64 %455, -4495734319001033068
  %465 = add i64 %464, %367
  %466 = add i64 %465, %463
  %467 = add i64 %466, %461
  %468 = add i64 %467, %460
  %469 = call i64 @llvm.fshl.i64(i64 %452, i64 %452, i64 36)
  %470 = call i64 @llvm.fshl.i64(i64 %452, i64 %452, i64 30)
  %471 = xor i64 %469, %470
  %472 = call i64 @llvm.fshl.i64(i64 %452, i64 %452, i64 25)
  %473 = xor i64 %471, %472
  %474 = xor i64 %424, %396
  %475 = and i64 %452, %474
  %476 = and i64 %424, %396
  %477 = xor i64 %475, %476
  %478 = add i64 %473, %477
  %479 = add i64 %468, %368
  %480 = add i64 %478, %468
  br label %481

481:                                              ; preds = %481, %22
  %482 = phi i64 [ 16, %22 ], [ %1162, %481 ]
  %483 = phi i64 [ %63, %22 ], [ %559, %481 ]
  %484 = phi i64 [ %427, %22 ], [ %1092, %481 ]
  %485 = phi i64 [ %287, %22 ], [ %887, %481 ]
  %486 = phi i64 [ %35, %22 ], [ %519, %481 ]
  %487 = phi i64 [ %395, %22 ], [ %1037, %481 ]
  %488 = phi i64 [ %479, %22 ], [ %1160, %481 ]
  %489 = phi i64 [ %451, %22 ], [ %1119, %481 ]
  %490 = phi i64 [ %423, %22 ], [ %1078, %481 ]
  %491 = phi i64 [ %480, %22 ], [ %1161, %481 ]
  %492 = phi i64 [ %452, %22 ], [ %1120, %481 ]
  %493 = phi i64 [ %424, %22 ], [ %1079, %481 ]
  %494 = phi i64 [ %396, %22 ], [ %1038, %481 ]
  %495 = phi i64 [ %91, %22 ], [ %600, %481 ]
  %496 = phi i64 [ %455, %22 ], [ %1133, %481 ]
  %497 = phi i64 [ %315, %22 ], [ %928, %481 ]
  %498 = phi i64 [ %119, %22 ], [ %641, %481 ]
  %499 = phi i64 [ %343, %22 ], [ %969, %481 ]
  %500 = phi i64 [ %147, %22 ], [ %682, %481 ]
  %501 = phi i64 [ %371, %22 ], [ %1010, %481 ]
  %502 = phi i64 [ %175, %22 ], [ %723, %481 ]
  %503 = phi i64 [ %399, %22 ], [ %1051, %481 ]
  %504 = phi i64 [ %203, %22 ], [ %764, %481 ]
  %505 = phi i64 [ %231, %22 ], [ %805, %481 ]
  %506 = phi i64 [ %259, %22 ], [ %846, %481 ]
  %507 = call i64 @llvm.fshl.i64(i64 %483, i64 %483, i64 63)
  %508 = call i64 @llvm.fshl.i64(i64 %483, i64 %483, i64 56)
  %509 = xor i64 %507, %508
  %510 = lshr i64 %483, 7
  %511 = xor i64 %509, %510
  %512 = call i64 @llvm.fshl.i64(i64 %484, i64 %484, i64 45)
  %513 = call i64 @llvm.fshl.i64(i64 %484, i64 %484, i64 3)
  %514 = xor i64 %512, %513
  %515 = lshr i64 %484, 6
  %516 = xor i64 %514, %515
  %517 = add i64 %511, %485
  %518 = add i64 %517, %486
  %519 = add i64 %518, %516
  %520 = call i64 @llvm.fshl.i64(i64 %488, i64 %488, i64 50)
  %521 = call i64 @llvm.fshl.i64(i64 %488, i64 %488, i64 46)
  %522 = xor i64 %520, %521
  %523 = call i64 @llvm.fshl.i64(i64 %488, i64 %488, i64 23)
  %524 = xor i64 %522, %523
  %525 = and i64 %489, %488
  %526 = xor i64 %488, -1
  %527 = and i64 %490, %526
  %528 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %482
  %529 = load i64, ptr %528, align 16, !tbaa !4
  %530 = add i64 %519, %487
  %531 = add i64 %530, %525
  %532 = add i64 %531, %524
  %533 = add i64 %532, %527
  %534 = add i64 %533, %529
  %535 = call i64 @llvm.fshl.i64(i64 %491, i64 %491, i64 36)
  %536 = call i64 @llvm.fshl.i64(i64 %491, i64 %491, i64 30)
  %537 = xor i64 %535, %536
  %538 = call i64 @llvm.fshl.i64(i64 %491, i64 %491, i64 25)
  %539 = xor i64 %537, %538
  %540 = xor i64 %493, %492
  %541 = and i64 %540, %491
  %542 = and i64 %493, %492
  %543 = xor i64 %541, %542
  %544 = add i64 %543, %539
  %545 = add i64 %534, %494
  %546 = add i64 %544, %534
  %547 = call i64 @llvm.fshl.i64(i64 %495, i64 %495, i64 63)
  %548 = call i64 @llvm.fshl.i64(i64 %495, i64 %495, i64 56)
  %549 = xor i64 %547, %548
  %550 = lshr i64 %495, 7
  %551 = xor i64 %549, %550
  %552 = call i64 @llvm.fshl.i64(i64 %496, i64 %496, i64 45)
  %553 = call i64 @llvm.fshl.i64(i64 %496, i64 %496, i64 3)
  %554 = xor i64 %552, %553
  %555 = lshr i64 %496, 6
  %556 = xor i64 %554, %555
  %557 = add i64 %497, %483
  %558 = add i64 %557, %551
  %559 = add i64 %558, %556
  %560 = call i64 @llvm.fshl.i64(i64 %545, i64 %545, i64 50)
  %561 = call i64 @llvm.fshl.i64(i64 %545, i64 %545, i64 46)
  %562 = xor i64 %560, %561
  %563 = call i64 @llvm.fshl.i64(i64 %545, i64 %545, i64 23)
  %564 = xor i64 %562, %563
  %565 = and i64 %545, %488
  %566 = xor i64 %545, -1
  %567 = and i64 %489, %566
  %568 = or i64 %482, 1
  %569 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %568
  %570 = load i64, ptr %569, align 8, !tbaa !4
  %571 = add i64 %559, %490
  %572 = add i64 %571, %570
  %573 = add i64 %572, %567
  %574 = add i64 %573, %565
  %575 = add i64 %574, %564
  %576 = call i64 @llvm.fshl.i64(i64 %546, i64 %546, i64 36)
  %577 = call i64 @llvm.fshl.i64(i64 %546, i64 %546, i64 30)
  %578 = xor i64 %576, %577
  %579 = call i64 @llvm.fshl.i64(i64 %546, i64 %546, i64 25)
  %580 = xor i64 %578, %579
  %581 = xor i64 %492, %491
  %582 = and i64 %546, %581
  %583 = and i64 %492, %491
  %584 = xor i64 %582, %583
  %585 = add i64 %580, %584
  %586 = add i64 %575, %493
  %587 = add i64 %585, %575
  %588 = call i64 @llvm.fshl.i64(i64 %498, i64 %498, i64 63)
  %589 = call i64 @llvm.fshl.i64(i64 %498, i64 %498, i64 56)
  %590 = xor i64 %588, %589
  %591 = lshr i64 %498, 7
  %592 = xor i64 %590, %591
  %593 = call i64 @llvm.fshl.i64(i64 %519, i64 %519, i64 45)
  %594 = call i64 @llvm.fshl.i64(i64 %519, i64 %519, i64 3)
  %595 = xor i64 %593, %594
  %596 = lshr i64 %519, 6
  %597 = xor i64 %595, %596
  %598 = add i64 %495, %597
  %599 = add i64 %598, %499
  %600 = add i64 %599, %592
  %601 = call i64 @llvm.fshl.i64(i64 %586, i64 %586, i64 50)
  %602 = call i64 @llvm.fshl.i64(i64 %586, i64 %586, i64 46)
  %603 = xor i64 %601, %602
  %604 = call i64 @llvm.fshl.i64(i64 %586, i64 %586, i64 23)
  %605 = xor i64 %603, %604
  %606 = and i64 %586, %545
  %607 = xor i64 %586, -1
  %608 = and i64 %488, %607
  %609 = or i64 %482, 2
  %610 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %609
  %611 = load i64, ptr %610, align 16, !tbaa !4
  %612 = add i64 %600, %489
  %613 = add i64 %612, %611
  %614 = add i64 %613, %608
  %615 = add i64 %614, %606
  %616 = add i64 %615, %605
  %617 = call i64 @llvm.fshl.i64(i64 %587, i64 %587, i64 36)
  %618 = call i64 @llvm.fshl.i64(i64 %587, i64 %587, i64 30)
  %619 = xor i64 %617, %618
  %620 = call i64 @llvm.fshl.i64(i64 %587, i64 %587, i64 25)
  %621 = xor i64 %619, %620
  %622 = xor i64 %546, %491
  %623 = and i64 %587, %622
  %624 = and i64 %546, %491
  %625 = xor i64 %623, %624
  %626 = add i64 %621, %625
  %627 = add i64 %616, %492
  %628 = add i64 %626, %616
  %629 = call i64 @llvm.fshl.i64(i64 %500, i64 %500, i64 63)
  %630 = call i64 @llvm.fshl.i64(i64 %500, i64 %500, i64 56)
  %631 = xor i64 %629, %630
  %632 = lshr i64 %500, 7
  %633 = xor i64 %631, %632
  %634 = call i64 @llvm.fshl.i64(i64 %559, i64 %559, i64 45)
  %635 = call i64 @llvm.fshl.i64(i64 %559, i64 %559, i64 3)
  %636 = xor i64 %634, %635
  %637 = lshr i64 %559, 6
  %638 = xor i64 %636, %637
  %639 = add i64 %501, %498
  %640 = add i64 %639, %633
  %641 = add i64 %640, %638
  %642 = call i64 @llvm.fshl.i64(i64 %627, i64 %627, i64 50)
  %643 = call i64 @llvm.fshl.i64(i64 %627, i64 %627, i64 46)
  %644 = xor i64 %642, %643
  %645 = call i64 @llvm.fshl.i64(i64 %627, i64 %627, i64 23)
  %646 = xor i64 %644, %645
  %647 = and i64 %627, %586
  %648 = xor i64 %627, -1
  %649 = and i64 %545, %648
  %650 = or i64 %482, 3
  %651 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %650
  %652 = load i64, ptr %651, align 8, !tbaa !4
  %653 = add i64 %641, %488
  %654 = add i64 %653, %652
  %655 = add i64 %654, %649
  %656 = add i64 %655, %647
  %657 = add i64 %656, %646
  %658 = call i64 @llvm.fshl.i64(i64 %628, i64 %628, i64 36)
  %659 = call i64 @llvm.fshl.i64(i64 %628, i64 %628, i64 30)
  %660 = xor i64 %658, %659
  %661 = call i64 @llvm.fshl.i64(i64 %628, i64 %628, i64 25)
  %662 = xor i64 %660, %661
  %663 = xor i64 %587, %546
  %664 = and i64 %628, %663
  %665 = and i64 %587, %546
  %666 = xor i64 %664, %665
  %667 = add i64 %662, %666
  %668 = add i64 %657, %491
  %669 = add i64 %667, %657
  %670 = call i64 @llvm.fshl.i64(i64 %502, i64 %502, i64 63)
  %671 = call i64 @llvm.fshl.i64(i64 %502, i64 %502, i64 56)
  %672 = xor i64 %670, %671
  %673 = lshr i64 %502, 7
  %674 = xor i64 %672, %673
  %675 = call i64 @llvm.fshl.i64(i64 %600, i64 %600, i64 45)
  %676 = call i64 @llvm.fshl.i64(i64 %600, i64 %600, i64 3)
  %677 = xor i64 %675, %676
  %678 = lshr i64 %600, 6
  %679 = xor i64 %677, %678
  %680 = add i64 %503, %500
  %681 = add i64 %680, %674
  %682 = add i64 %681, %679
  %683 = call i64 @llvm.fshl.i64(i64 %668, i64 %668, i64 50)
  %684 = call i64 @llvm.fshl.i64(i64 %668, i64 %668, i64 46)
  %685 = xor i64 %683, %684
  %686 = call i64 @llvm.fshl.i64(i64 %668, i64 %668, i64 23)
  %687 = xor i64 %685, %686
  %688 = and i64 %668, %627
  %689 = xor i64 %668, -1
  %690 = and i64 %586, %689
  %691 = or i64 %482, 4
  %692 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %691
  %693 = load i64, ptr %692, align 16, !tbaa !4
  %694 = add i64 %682, %545
  %695 = add i64 %694, %693
  %696 = add i64 %695, %690
  %697 = add i64 %696, %688
  %698 = add i64 %697, %687
  %699 = call i64 @llvm.fshl.i64(i64 %669, i64 %669, i64 36)
  %700 = call i64 @llvm.fshl.i64(i64 %669, i64 %669, i64 30)
  %701 = xor i64 %699, %700
  %702 = call i64 @llvm.fshl.i64(i64 %669, i64 %669, i64 25)
  %703 = xor i64 %701, %702
  %704 = xor i64 %628, %587
  %705 = and i64 %669, %704
  %706 = and i64 %628, %587
  %707 = xor i64 %705, %706
  %708 = add i64 %703, %707
  %709 = add i64 %698, %546
  %710 = add i64 %708, %698
  %711 = call i64 @llvm.fshl.i64(i64 %504, i64 %504, i64 63)
  %712 = call i64 @llvm.fshl.i64(i64 %504, i64 %504, i64 56)
  %713 = xor i64 %711, %712
  %714 = lshr i64 %504, 7
  %715 = xor i64 %713, %714
  %716 = call i64 @llvm.fshl.i64(i64 %641, i64 %641, i64 45)
  %717 = call i64 @llvm.fshl.i64(i64 %641, i64 %641, i64 3)
  %718 = xor i64 %716, %717
  %719 = lshr i64 %641, 6
  %720 = xor i64 %718, %719
  %721 = add i64 %502, %484
  %722 = add i64 %721, %715
  %723 = add i64 %722, %720
  %724 = call i64 @llvm.fshl.i64(i64 %709, i64 %709, i64 50)
  %725 = call i64 @llvm.fshl.i64(i64 %709, i64 %709, i64 46)
  %726 = xor i64 %724, %725
  %727 = call i64 @llvm.fshl.i64(i64 %709, i64 %709, i64 23)
  %728 = xor i64 %726, %727
  %729 = and i64 %709, %668
  %730 = xor i64 %709, -1
  %731 = and i64 %627, %730
  %732 = or i64 %482, 5
  %733 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %732
  %734 = load i64, ptr %733, align 8, !tbaa !4
  %735 = add i64 %723, %734
  %736 = add i64 %735, %586
  %737 = add i64 %736, %731
  %738 = add i64 %737, %729
  %739 = add i64 %738, %728
  %740 = call i64 @llvm.fshl.i64(i64 %710, i64 %710, i64 36)
  %741 = call i64 @llvm.fshl.i64(i64 %710, i64 %710, i64 30)
  %742 = xor i64 %740, %741
  %743 = call i64 @llvm.fshl.i64(i64 %710, i64 %710, i64 25)
  %744 = xor i64 %742, %743
  %745 = xor i64 %669, %628
  %746 = and i64 %710, %745
  %747 = and i64 %669, %628
  %748 = xor i64 %746, %747
  %749 = add i64 %744, %748
  %750 = add i64 %739, %587
  %751 = add i64 %749, %739
  %752 = call i64 @llvm.fshl.i64(i64 %505, i64 %505, i64 63)
  %753 = call i64 @llvm.fshl.i64(i64 %505, i64 %505, i64 56)
  %754 = xor i64 %752, %753
  %755 = lshr i64 %505, 7
  %756 = xor i64 %754, %755
  %757 = call i64 @llvm.fshl.i64(i64 %682, i64 %682, i64 45)
  %758 = call i64 @llvm.fshl.i64(i64 %682, i64 %682, i64 3)
  %759 = xor i64 %757, %758
  %760 = lshr i64 %682, 6
  %761 = xor i64 %759, %760
  %762 = add i64 %504, %496
  %763 = add i64 %762, %756
  %764 = add i64 %763, %761
  %765 = call i64 @llvm.fshl.i64(i64 %750, i64 %750, i64 50)
  %766 = call i64 @llvm.fshl.i64(i64 %750, i64 %750, i64 46)
  %767 = xor i64 %765, %766
  %768 = call i64 @llvm.fshl.i64(i64 %750, i64 %750, i64 23)
  %769 = xor i64 %767, %768
  %770 = and i64 %750, %709
  %771 = xor i64 %750, -1
  %772 = and i64 %668, %771
  %773 = or i64 %482, 6
  %774 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %773
  %775 = load i64, ptr %774, align 16, !tbaa !4
  %776 = add i64 %764, %775
  %777 = add i64 %776, %627
  %778 = add i64 %777, %772
  %779 = add i64 %778, %770
  %780 = add i64 %779, %769
  %781 = call i64 @llvm.fshl.i64(i64 %751, i64 %751, i64 36)
  %782 = call i64 @llvm.fshl.i64(i64 %751, i64 %751, i64 30)
  %783 = xor i64 %781, %782
  %784 = call i64 @llvm.fshl.i64(i64 %751, i64 %751, i64 25)
  %785 = xor i64 %783, %784
  %786 = xor i64 %710, %669
  %787 = and i64 %751, %786
  %788 = and i64 %710, %669
  %789 = xor i64 %787, %788
  %790 = add i64 %785, %789
  %791 = add i64 %780, %628
  %792 = add i64 %790, %780
  %793 = call i64 @llvm.fshl.i64(i64 %506, i64 %506, i64 63)
  %794 = call i64 @llvm.fshl.i64(i64 %506, i64 %506, i64 56)
  %795 = xor i64 %793, %794
  %796 = lshr i64 %506, 7
  %797 = xor i64 %795, %796
  %798 = call i64 @llvm.fshl.i64(i64 %723, i64 %723, i64 45)
  %799 = call i64 @llvm.fshl.i64(i64 %723, i64 %723, i64 3)
  %800 = xor i64 %798, %799
  %801 = lshr i64 %723, 6
  %802 = xor i64 %800, %801
  %803 = add i64 %505, %519
  %804 = add i64 %803, %797
  %805 = add i64 %804, %802
  %806 = call i64 @llvm.fshl.i64(i64 %791, i64 %791, i64 50)
  %807 = call i64 @llvm.fshl.i64(i64 %791, i64 %791, i64 46)
  %808 = xor i64 %806, %807
  %809 = call i64 @llvm.fshl.i64(i64 %791, i64 %791, i64 23)
  %810 = xor i64 %808, %809
  %811 = and i64 %791, %750
  %812 = xor i64 %791, -1
  %813 = and i64 %709, %812
  %814 = or i64 %482, 7
  %815 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %814
  %816 = load i64, ptr %815, align 8, !tbaa !4
  %817 = add i64 %805, %816
  %818 = add i64 %817, %668
  %819 = add i64 %818, %813
  %820 = add i64 %819, %811
  %821 = add i64 %820, %810
  %822 = call i64 @llvm.fshl.i64(i64 %792, i64 %792, i64 36)
  %823 = call i64 @llvm.fshl.i64(i64 %792, i64 %792, i64 30)
  %824 = xor i64 %822, %823
  %825 = call i64 @llvm.fshl.i64(i64 %792, i64 %792, i64 25)
  %826 = xor i64 %824, %825
  %827 = xor i64 %751, %710
  %828 = and i64 %792, %827
  %829 = and i64 %751, %710
  %830 = xor i64 %828, %829
  %831 = add i64 %826, %830
  %832 = add i64 %821, %669
  %833 = add i64 %831, %821
  %834 = call i64 @llvm.fshl.i64(i64 %485, i64 %485, i64 63)
  %835 = call i64 @llvm.fshl.i64(i64 %485, i64 %485, i64 56)
  %836 = xor i64 %834, %835
  %837 = lshr i64 %485, 7
  %838 = xor i64 %836, %837
  %839 = call i64 @llvm.fshl.i64(i64 %764, i64 %764, i64 45)
  %840 = call i64 @llvm.fshl.i64(i64 %764, i64 %764, i64 3)
  %841 = xor i64 %839, %840
  %842 = lshr i64 %764, 6
  %843 = xor i64 %841, %842
  %844 = add i64 %559, %838
  %845 = add i64 %844, %506
  %846 = add i64 %845, %843
  %847 = call i64 @llvm.fshl.i64(i64 %832, i64 %832, i64 50)
  %848 = call i64 @llvm.fshl.i64(i64 %832, i64 %832, i64 46)
  %849 = xor i64 %847, %848
  %850 = call i64 @llvm.fshl.i64(i64 %832, i64 %832, i64 23)
  %851 = xor i64 %849, %850
  %852 = and i64 %832, %791
  %853 = xor i64 %832, -1
  %854 = and i64 %750, %853
  %855 = or i64 %482, 8
  %856 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %855
  %857 = load i64, ptr %856, align 16, !tbaa !4
  %858 = add i64 %846, %857
  %859 = add i64 %858, %709
  %860 = add i64 %859, %854
  %861 = add i64 %860, %852
  %862 = add i64 %861, %851
  %863 = call i64 @llvm.fshl.i64(i64 %833, i64 %833, i64 36)
  %864 = call i64 @llvm.fshl.i64(i64 %833, i64 %833, i64 30)
  %865 = xor i64 %863, %864
  %866 = call i64 @llvm.fshl.i64(i64 %833, i64 %833, i64 25)
  %867 = xor i64 %865, %866
  %868 = xor i64 %792, %751
  %869 = and i64 %833, %868
  %870 = and i64 %792, %751
  %871 = xor i64 %869, %870
  %872 = add i64 %867, %871
  %873 = add i64 %862, %710
  %874 = add i64 %872, %862
  %875 = call i64 @llvm.fshl.i64(i64 %497, i64 %497, i64 63)
  %876 = call i64 @llvm.fshl.i64(i64 %497, i64 %497, i64 56)
  %877 = xor i64 %875, %876
  %878 = lshr i64 %497, 7
  %879 = xor i64 %877, %878
  %880 = call i64 @llvm.fshl.i64(i64 %805, i64 %805, i64 45)
  %881 = call i64 @llvm.fshl.i64(i64 %805, i64 %805, i64 3)
  %882 = xor i64 %880, %881
  %883 = lshr i64 %805, 6
  %884 = xor i64 %882, %883
  %885 = add i64 %879, %485
  %886 = add i64 %885, %600
  %887 = add i64 %886, %884
  %888 = call i64 @llvm.fshl.i64(i64 %873, i64 %873, i64 50)
  %889 = call i64 @llvm.fshl.i64(i64 %873, i64 %873, i64 46)
  %890 = xor i64 %888, %889
  %891 = call i64 @llvm.fshl.i64(i64 %873, i64 %873, i64 23)
  %892 = xor i64 %890, %891
  %893 = and i64 %873, %832
  %894 = xor i64 %873, -1
  %895 = and i64 %791, %894
  %896 = or i64 %482, 9
  %897 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %896
  %898 = load i64, ptr %897, align 8, !tbaa !4
  %899 = add i64 %887, %898
  %900 = add i64 %899, %750
  %901 = add i64 %900, %895
  %902 = add i64 %901, %893
  %903 = add i64 %902, %892
  %904 = call i64 @llvm.fshl.i64(i64 %874, i64 %874, i64 36)
  %905 = call i64 @llvm.fshl.i64(i64 %874, i64 %874, i64 30)
  %906 = xor i64 %904, %905
  %907 = call i64 @llvm.fshl.i64(i64 %874, i64 %874, i64 25)
  %908 = xor i64 %906, %907
  %909 = xor i64 %833, %792
  %910 = and i64 %874, %909
  %911 = and i64 %833, %792
  %912 = xor i64 %910, %911
  %913 = add i64 %908, %912
  %914 = add i64 %903, %751
  %915 = add i64 %913, %903
  %916 = call i64 @llvm.fshl.i64(i64 %499, i64 %499, i64 63)
  %917 = call i64 @llvm.fshl.i64(i64 %499, i64 %499, i64 56)
  %918 = xor i64 %916, %917
  %919 = lshr i64 %499, 7
  %920 = xor i64 %918, %919
  %921 = call i64 @llvm.fshl.i64(i64 %846, i64 %846, i64 45)
  %922 = call i64 @llvm.fshl.i64(i64 %846, i64 %846, i64 3)
  %923 = xor i64 %921, %922
  %924 = lshr i64 %846, 6
  %925 = xor i64 %923, %924
  %926 = add i64 %920, %497
  %927 = add i64 %926, %641
  %928 = add i64 %927, %925
  %929 = call i64 @llvm.fshl.i64(i64 %914, i64 %914, i64 50)
  %930 = call i64 @llvm.fshl.i64(i64 %914, i64 %914, i64 46)
  %931 = xor i64 %929, %930
  %932 = call i64 @llvm.fshl.i64(i64 %914, i64 %914, i64 23)
  %933 = xor i64 %931, %932
  %934 = and i64 %914, %873
  %935 = xor i64 %914, -1
  %936 = and i64 %832, %935
  %937 = or i64 %482, 10
  %938 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %937
  %939 = load i64, ptr %938, align 16, !tbaa !4
  %940 = add i64 %928, %939
  %941 = add i64 %940, %791
  %942 = add i64 %941, %936
  %943 = add i64 %942, %934
  %944 = add i64 %943, %933
  %945 = call i64 @llvm.fshl.i64(i64 %915, i64 %915, i64 36)
  %946 = call i64 @llvm.fshl.i64(i64 %915, i64 %915, i64 30)
  %947 = xor i64 %945, %946
  %948 = call i64 @llvm.fshl.i64(i64 %915, i64 %915, i64 25)
  %949 = xor i64 %947, %948
  %950 = xor i64 %874, %833
  %951 = and i64 %915, %950
  %952 = and i64 %874, %833
  %953 = xor i64 %951, %952
  %954 = add i64 %949, %953
  %955 = add i64 %944, %792
  %956 = add i64 %954, %944
  %957 = call i64 @llvm.fshl.i64(i64 %501, i64 %501, i64 63)
  %958 = call i64 @llvm.fshl.i64(i64 %501, i64 %501, i64 56)
  %959 = xor i64 %957, %958
  %960 = lshr i64 %501, 7
  %961 = xor i64 %959, %960
  %962 = call i64 @llvm.fshl.i64(i64 %887, i64 %887, i64 45)
  %963 = call i64 @llvm.fshl.i64(i64 %887, i64 %887, i64 3)
  %964 = xor i64 %962, %963
  %965 = lshr i64 %887, 6
  %966 = xor i64 %964, %965
  %967 = add i64 %961, %499
  %968 = add i64 %967, %682
  %969 = add i64 %968, %966
  %970 = call i64 @llvm.fshl.i64(i64 %955, i64 %955, i64 50)
  %971 = call i64 @llvm.fshl.i64(i64 %955, i64 %955, i64 46)
  %972 = xor i64 %970, %971
  %973 = call i64 @llvm.fshl.i64(i64 %955, i64 %955, i64 23)
  %974 = xor i64 %972, %973
  %975 = and i64 %955, %914
  %976 = xor i64 %955, -1
  %977 = and i64 %873, %976
  %978 = or i64 %482, 11
  %979 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %978
  %980 = load i64, ptr %979, align 8, !tbaa !4
  %981 = add i64 %969, %980
  %982 = add i64 %981, %832
  %983 = add i64 %982, %977
  %984 = add i64 %983, %975
  %985 = add i64 %984, %974
  %986 = call i64 @llvm.fshl.i64(i64 %956, i64 %956, i64 36)
  %987 = call i64 @llvm.fshl.i64(i64 %956, i64 %956, i64 30)
  %988 = xor i64 %986, %987
  %989 = call i64 @llvm.fshl.i64(i64 %956, i64 %956, i64 25)
  %990 = xor i64 %988, %989
  %991 = xor i64 %915, %874
  %992 = and i64 %956, %991
  %993 = and i64 %915, %874
  %994 = xor i64 %992, %993
  %995 = add i64 %990, %994
  %996 = add i64 %985, %833
  %997 = add i64 %995, %985
  %998 = call i64 @llvm.fshl.i64(i64 %503, i64 %503, i64 63)
  %999 = call i64 @llvm.fshl.i64(i64 %503, i64 %503, i64 56)
  %1000 = xor i64 %998, %999
  %1001 = lshr i64 %503, 7
  %1002 = xor i64 %1000, %1001
  %1003 = call i64 @llvm.fshl.i64(i64 %928, i64 %928, i64 45)
  %1004 = call i64 @llvm.fshl.i64(i64 %928, i64 %928, i64 3)
  %1005 = xor i64 %1003, %1004
  %1006 = lshr i64 %928, 6
  %1007 = xor i64 %1005, %1006
  %1008 = add i64 %1002, %501
  %1009 = add i64 %1008, %723
  %1010 = add i64 %1009, %1007
  %1011 = call i64 @llvm.fshl.i64(i64 %996, i64 %996, i64 50)
  %1012 = call i64 @llvm.fshl.i64(i64 %996, i64 %996, i64 46)
  %1013 = xor i64 %1011, %1012
  %1014 = call i64 @llvm.fshl.i64(i64 %996, i64 %996, i64 23)
  %1015 = xor i64 %1013, %1014
  %1016 = and i64 %996, %955
  %1017 = xor i64 %996, -1
  %1018 = and i64 %914, %1017
  %1019 = or i64 %482, 12
  %1020 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %1019
  %1021 = load i64, ptr %1020, align 16, !tbaa !4
  %1022 = add i64 %1010, %1021
  %1023 = add i64 %1022, %873
  %1024 = add i64 %1023, %1018
  %1025 = add i64 %1024, %1016
  %1026 = add i64 %1025, %1015
  %1027 = call i64 @llvm.fshl.i64(i64 %997, i64 %997, i64 36)
  %1028 = call i64 @llvm.fshl.i64(i64 %997, i64 %997, i64 30)
  %1029 = xor i64 %1027, %1028
  %1030 = call i64 @llvm.fshl.i64(i64 %997, i64 %997, i64 25)
  %1031 = xor i64 %1029, %1030
  %1032 = xor i64 %956, %915
  %1033 = and i64 %997, %1032
  %1034 = and i64 %956, %915
  %1035 = xor i64 %1033, %1034
  %1036 = add i64 %1031, %1035
  %1037 = add i64 %1026, %874
  %1038 = add i64 %1036, %1026
  %1039 = call i64 @llvm.fshl.i64(i64 %484, i64 %484, i64 63)
  %1040 = call i64 @llvm.fshl.i64(i64 %484, i64 %484, i64 56)
  %1041 = xor i64 %1039, %1040
  %1042 = lshr i64 %484, 7
  %1043 = xor i64 %1041, %1042
  %1044 = call i64 @llvm.fshl.i64(i64 %969, i64 %969, i64 45)
  %1045 = call i64 @llvm.fshl.i64(i64 %969, i64 %969, i64 3)
  %1046 = xor i64 %1044, %1045
  %1047 = lshr i64 %969, 6
  %1048 = xor i64 %1046, %1047
  %1049 = add i64 %503, %1043
  %1050 = add i64 %1049, %764
  %1051 = add i64 %1050, %1048
  %1052 = call i64 @llvm.fshl.i64(i64 %1037, i64 %1037, i64 50)
  %1053 = call i64 @llvm.fshl.i64(i64 %1037, i64 %1037, i64 46)
  %1054 = xor i64 %1052, %1053
  %1055 = call i64 @llvm.fshl.i64(i64 %1037, i64 %1037, i64 23)
  %1056 = xor i64 %1054, %1055
  %1057 = and i64 %1037, %996
  %1058 = xor i64 %1037, -1
  %1059 = and i64 %955, %1058
  %1060 = or i64 %482, 13
  %1061 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %1060
  %1062 = load i64, ptr %1061, align 8, !tbaa !4
  %1063 = add i64 %1051, %1062
  %1064 = add i64 %1063, %914
  %1065 = add i64 %1064, %1057
  %1066 = add i64 %1065, %1059
  %1067 = add i64 %1066, %1056
  %1068 = call i64 @llvm.fshl.i64(i64 %1038, i64 %1038, i64 36)
  %1069 = call i64 @llvm.fshl.i64(i64 %1038, i64 %1038, i64 30)
  %1070 = xor i64 %1068, %1069
  %1071 = call i64 @llvm.fshl.i64(i64 %1038, i64 %1038, i64 25)
  %1072 = xor i64 %1070, %1071
  %1073 = xor i64 %997, %956
  %1074 = and i64 %1038, %1073
  %1075 = and i64 %997, %956
  %1076 = xor i64 %1074, %1075
  %1077 = add i64 %1072, %1076
  %1078 = add i64 %1067, %915
  %1079 = add i64 %1077, %1067
  %1080 = call i64 @llvm.fshl.i64(i64 %496, i64 %496, i64 63)
  %1081 = call i64 @llvm.fshl.i64(i64 %496, i64 %496, i64 56)
  %1082 = xor i64 %1080, %1081
  %1083 = lshr i64 %496, 7
  %1084 = xor i64 %1082, %1083
  %1085 = call i64 @llvm.fshl.i64(i64 %1010, i64 %1010, i64 45)
  %1086 = call i64 @llvm.fshl.i64(i64 %1010, i64 %1010, i64 3)
  %1087 = xor i64 %1085, %1086
  %1088 = lshr i64 %1010, 6
  %1089 = xor i64 %1087, %1088
  %1090 = add i64 %1084, %484
  %1091 = add i64 %1090, %805
  %1092 = add i64 %1091, %1089
  %1093 = call i64 @llvm.fshl.i64(i64 %1078, i64 %1078, i64 50)
  %1094 = call i64 @llvm.fshl.i64(i64 %1078, i64 %1078, i64 46)
  %1095 = xor i64 %1093, %1094
  %1096 = call i64 @llvm.fshl.i64(i64 %1078, i64 %1078, i64 23)
  %1097 = xor i64 %1095, %1096
  %1098 = and i64 %1078, %1037
  %1099 = xor i64 %1078, -1
  %1100 = and i64 %996, %1099
  %1101 = or i64 %482, 14
  %1102 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %1101
  %1103 = load i64, ptr %1102, align 16, !tbaa !4
  %1104 = add i64 %1092, %1103
  %1105 = add i64 %1104, %955
  %1106 = add i64 %1105, %1098
  %1107 = add i64 %1106, %1100
  %1108 = add i64 %1107, %1097
  %1109 = call i64 @llvm.fshl.i64(i64 %1079, i64 %1079, i64 36)
  %1110 = call i64 @llvm.fshl.i64(i64 %1079, i64 %1079, i64 30)
  %1111 = xor i64 %1109, %1110
  %1112 = call i64 @llvm.fshl.i64(i64 %1079, i64 %1079, i64 25)
  %1113 = xor i64 %1111, %1112
  %1114 = xor i64 %1038, %997
  %1115 = and i64 %1079, %1114
  %1116 = and i64 %1038, %997
  %1117 = xor i64 %1115, %1116
  %1118 = add i64 %1113, %1117
  %1119 = add i64 %1108, %956
  %1120 = add i64 %1118, %1108
  %1121 = call i64 @llvm.fshl.i64(i64 %519, i64 %519, i64 63)
  %1122 = call i64 @llvm.fshl.i64(i64 %519, i64 %519, i64 56)
  %1123 = xor i64 %1121, %1122
  %1124 = lshr i64 %519, 7
  %1125 = xor i64 %1123, %1124
  %1126 = call i64 @llvm.fshl.i64(i64 %1051, i64 %1051, i64 45)
  %1127 = call i64 @llvm.fshl.i64(i64 %1051, i64 %1051, i64 3)
  %1128 = xor i64 %1126, %1127
  %1129 = lshr i64 %1051, 6
  %1130 = xor i64 %1128, %1129
  %1131 = add i64 %496, %1125
  %1132 = add i64 %1131, %846
  %1133 = add i64 %1132, %1130
  %1134 = call i64 @llvm.fshl.i64(i64 %1119, i64 %1119, i64 50)
  %1135 = call i64 @llvm.fshl.i64(i64 %1119, i64 %1119, i64 46)
  %1136 = xor i64 %1134, %1135
  %1137 = call i64 @llvm.fshl.i64(i64 %1119, i64 %1119, i64 23)
  %1138 = xor i64 %1136, %1137
  %1139 = and i64 %1119, %1078
  %1140 = xor i64 %1119, -1
  %1141 = and i64 %1037, %1140
  %1142 = or i64 %482, 15
  %1143 = getelementptr inbounds [80 x i64], ptr @K512, i64 0, i64 %1142
  %1144 = load i64, ptr %1143, align 8, !tbaa !4
  %1145 = add i64 %1133, %1144
  %1146 = add i64 %1145, %996
  %1147 = add i64 %1146, %1139
  %1148 = add i64 %1147, %1141
  %1149 = add i64 %1148, %1138
  %1150 = call i64 @llvm.fshl.i64(i64 %1120, i64 %1120, i64 36)
  %1151 = call i64 @llvm.fshl.i64(i64 %1120, i64 %1120, i64 30)
  %1152 = xor i64 %1150, %1151
  %1153 = call i64 @llvm.fshl.i64(i64 %1120, i64 %1120, i64 25)
  %1154 = xor i64 %1152, %1153
  %1155 = xor i64 %1079, %1038
  %1156 = and i64 %1120, %1155
  %1157 = and i64 %1079, %1038
  %1158 = xor i64 %1156, %1157
  %1159 = add i64 %1154, %1158
  %1160 = add i64 %1149, %997
  %1161 = add i64 %1159, %1149
  %1162 = add nuw nsw i64 %482, 16
  %1163 = icmp ult i64 %482, 64
  br i1 %1163, label %481, label %1164, !llvm.loop !38

1164:                                             ; preds = %481
  %1165 = add i64 %32, -1
  %1166 = add i64 %23, %1161
  store i64 %1166, ptr %0, align 8, !tbaa !4
  %1167 = add i64 %1120, %31
  store i64 %1167, ptr %6, align 8, !tbaa !4
  %1168 = add i64 %1079, %30
  store i64 %1168, ptr %7, align 8, !tbaa !4
  %1169 = add i64 %1038, %29
  store i64 %1169, ptr %8, align 8, !tbaa !4
  %1170 = add i64 %1160, %28
  store i64 %1170, ptr %9, align 8, !tbaa !4
  %1171 = add i64 %1119, %27
  store i64 %1171, ptr %10, align 8, !tbaa !4
  %1172 = add i64 %1078, %26
  store i64 %1172, ptr %11, align 8, !tbaa !4
  %1173 = add i64 %1037, %25
  store i64 %1173, ptr %12, align 8, !tbaa !4
  %1174 = getelementptr inbounds i8, ptr %33, i64 128
  %1175 = icmp eq i64 %1165, 0
  br i1 %1175, label %1176, label %22, !llvm.loop !39

1176:                                             ; preds = %1164, %3
  ret void
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #19 {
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
attributes #8 = { nofree norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nofree norecurse nosync nounwind memory(argmem: read) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree nounwind memory(argmem: read) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nofree nounwind willreturn memory(argmem: read) "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #13 = { nofree nounwind "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #14 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #15 = { nofree nounwind "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #16 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #17 = { mustprogress nofree nosync nounwind willreturn memory(none) "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #18 = { nofree nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #19 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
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

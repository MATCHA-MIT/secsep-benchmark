; ModuleID = 'src/bench/bench_poly1305_clean.c'
source_filename = "src/bench/bench_poly1305_clean.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.poly1305_state_st = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [16 x i8], i64, [16 x i8] }

@key = dso_local local_unnamed_addr global [32 x i8] c"\00\01\02\03\04\05\06\07\08\09\0A\0B\0C\0D\0E\0F\10\11\12\13\14\15\16\17\18\19\1A\1B\1C\1D\1E\1F", section "secret", align 16
@message = dso_local local_unnamed_addr global [2048 x i8] c"$\8A\C3\10\85\B6\C2\AD\AA\A3\82Y\A0\D7\19,\\5\D1\BBN\F3\9A\D9L8\D1\C8$y\E2\DD!Y\A0w\02K\05\89\BC\8A \10\1BPo\0A\1A\D0\BB\ABv\E8:\83\F1\B9K\E6\BE\AEt\E8t\CA\B6\92\C5\96:uCkwa!\EC\9Fb9\9A>f\B2\D2'\07\DA\E8\193\B6'\7F<\85\16\BC\BE&\DB\BD\86\F3s\10=|\F4\CA\D1\88\8C\95!\18\FB\FB\D0\D7\B4\BE\DCJ\E4\93j\FF\91\15~z\A4|TD.\A7\8Dj\C2Q\D3$\A0\FB\E4\9D\89\CC5!\B6m\16\E9\C6j7\09\89NN\B0\A4\EE\DCJ\E1\94h\E6k\81\F2q5\1B\1D\92\1E\A5Q\04z\BC\C6\B8z\90\1F\DE}\B7\9F\A1\81\8C\113m\BC\07$J@\EB\14\CFw\BD\E3^x\AE\9A\D7\D3\F5~\D7\E7\F29&\C9\17/\82\D7v\84\EA^\D7\D7N\BCo\14+\99p6\BC\B7\CC\E8\DF\1B\BC\0D[5\A4e\09\C9T\FC\94i\D2\14\D6#\8F\16l\BF\87!V\B4\C4\1Dz\ACYB\CF\FB\17P#\07\82R\A3\F3n1\\]L\E0\E3\99(\A0\18%(b\BE\CA\CE\F9j\19\F0;\DC\F4muXB\99\D1\F8\B0<\01i\E9\E4\07\D97\14[^P$\13\9Ep\22\A1\97\8F\11O$\CD\FA#x\0A\11\975\C4\1D\A8\FBu\9B\BB?\02\\n\C3\0Eln\9B\CE\86\15\BEh\E3\92\FC\E5\9F\D2j\8Ejl\C5\C6\06\E3\84\81\16\E4\D0\1D)VZ\1F\AC\FBRKm)d;\82n\EE\1EB\86\9F\C7m\F2)\DDy\B3\9A+\1D\F2\8B\B35\C3\A5\F1Z\85]\01!\E4\A6\DA4\B5\E4\D5\B7\B5\D5tj\03\EC\FFp\81\1E\15\16\FC\EC\1B\F7F.\88v\A2\D2\17\10\AA\16\8Cx\F4Zj\15\01YP\E2!\DA\85\D3\EC\82*\D6\D0\A6\93\1B%\A0k{\B5\F3\C1\0B\B3l\D4\D6G\F9V\19\82\FD\E9\81\8D\E5\D4\BF\8D\B7\F8lS\B4\FF\14\92\8A\C1_y\02;a\86\1Es\E4B\16T\0B\B3\02\157p\DA%3\DE\97\95%*\B5\FBw\AD\92L\938\C8\14L#\D4\C9\0D\AB\9A\18\FE\AC\1A\15t\D4T^\145\EB@^lLC\9F\C7$\FC\E9\92\AE\85\BA\DF4[\AD\16\D8_\BD3\8F\04C7\03aGT\D0\E7\E5LL\CD\E2g\05\87\D5.\CF\B5\A7\0A\14\A5\01\BA\CCrw\22d\991\D8Q[\13\D0 \A7\8EQ\1F\E16\D4_\BF\97\F9\C7\F6\89\FC\C6w\CF\B3h7#\87\83P\FF\E9\D0\810\CCnV{ay\E0\1B~\B2\B3\BB\CF\08s\E10\8E\EC\01\8E\DE\B8\CC\E9F3\8E\15\D5\BFh\C7\19\16\A8:\995\809\EF\07\1E\00\95F\A2\DF\93hy\DF\FB\BA9z\93\92]\22\9AF\9F\D1}q\B7\F5$\E0:0\DAn\E9'T/\8B6\9B\EDG4\FE%\DB\D6=$\FF\D2\A2\22\F5\F8Ou\D8X\AB\98\9B\E9%\AFW\0A\D6\D4[\D2\8C\E6\1BQ9\E1\DD/\0Bw\95\FE\07.n\83\AC\BB^{wzp\C6A\E4\CA\B2\AF@\EE\D6\9A\BC3L\D2p<2s O\ACX\0Cj=f\80B~_}\05\1E\83\80\A5?\93\A1\80\F4Un\CE\A4S\0B\9A-YH\DA\D6=A[ht\F6\B9\0Ev}m&[\E8cQ\B5;\A6\90x\0B\B5|!\B5t\18\C5\B9uY\E8@\C6\82W\F89\E7X:K\F7\C7d\\Y\87\D4\0C\C1\BAy\A2\18\C3^\DF\AC\DA\BEX\1D\95\0EK\B7\A4\81\EB\E6Ma\D0\0Eu\B1\F2_\1C\E5\F5F#4\A5\B9\03\8Aiz\A0\93z?\80\17\E0],\9C\05\DC\B0\\\0B\02P\8D\EAa\9B\13\7FTD\B6\F0\88\EB<\B2\C6g\88\F8\8A\FD\FB\BA\8F\AA\1CI\04\85bL\88\AE\11\E5sG\A6v\90.uS\F0V\18\84\93 \9B\DB\B3\0A\CCc\C9\E4\1E\16\A9\D6\C0\09AkR\0Av\BA8\F5v(\17\0CCbk\\\B4ay\DC[\F6]\E8e\08_\84\BFt\1C\22?\BEGM-\19\D8\F49\14\FB\D6XcQ\08\9Es\BA\BF4O\98\8Byc\FEDR\84W\D7\AA\D3\C5d\F6\BC\BD\0Dw*L\9F\D3(\E6\02-\1C|\9F\86ro\8DZ#y}0\9C\0Fe:\B1\AChx3\EB'\00\F1V)`b\A8\B3w\07\8FE\F6\B6\8C=\07\CA\E1\91;\A8\D5\A6\F9\BFu%\A3C\9E\B92\D4\CE\FCK\F8\E1\B0{H\CA\13\EC\E3f\CB\C3\E08\89\15\91]\17WGQ\03\A9\E9EN~cU\DE-j\CB\F4q\0F\9Ac\E4\F6\D3\CDp\C2\D6\FC\A8\8D\D8\A1DH\FD\B6<\E95\0F\DA\AF\BE\0B\8B\D1\C5\D3\07\DA\E7m\FE\D7\99\AE\F2\D8\F2=V\08\D3}\130\DD8\B9H`\90]\BE\EB\F7\8D{s\18\B7\D4*\ED@\D3\F9\89\9E\9FB\0C\BD\92\A6\EE\AE0&\F7rV\94\E0\E4\BE\E0\16\BA4o\ED,!\17+\DBJF\1C\EB\E0\CF\E3\8EvdR&\AC\12z%\9C\192d\D75\CE\8C\8AW\E1}\D3\F0W\9E.\86\DC)Z\D1\F4[\A2\D8]\B3PD\DAa\F7\D4\01'K1\EE\FB\EB4\E8\D2\AEYn\9BEA\AA\E1\17\BD\AC^\D0\B3$\C2\059\C2|\07\A4\11\D5(\8B\0B_o\A1n\9A}\F8]\C3\19\FAkq\CD\08\A8Y\C0j?{\02\89\E1u\0A\DB\F1\82\F9u\0F\EA\96\FE\A5\ABz\A3G3@`|\D7\ED,boS\82I\1C&\D5\D5\BE\A6\14\01\DE\E71\9C\94\D4\18\F2\97\E6\1C\EA\C8\F2X\EE\8C#\83\1B\DA\08\15\91\F5\A9\18\E9hUwM\DE\DF\FCQ\E5\B1\80\F1\97\18\06\D4/\C33\02\0BsJ\EBE\AD\B0\BCG2]\0C\EA_g\13\A7\86U\80\22\AF\C3\9DW8\92\AA65\EF\BF\D8\BC\B1\1CW\F3\06\C7!F\AF\E8\B4S\88\12\\\B7\BF\9E\CF\96Z{\A4\F7h\C7{\E3fG\0D\CD\CF!K\7FjZ\94`\EDO\E4J\E5Y\D8^/\DC \94\DE\83\FF\F1.\A8\80M\B1!\\L\A8e\87\1B\DD\7F\8E\F3*\B7\99\BF\92?\FB\02\C1\DE\D7\D1)\BE\AD\ADF\C5\ED\A3\1A\B1\A6\F4=\A0^\A0\8B\FF\7F\FA\88\D8\96cS\D0\180U\8C9\B90\B0\1D\17^Cq$\D8\ED\D0\D2i\8F\D8\93/+,\9B\14tnR\87\9CW\A3\95S\81P\F3\90&O\00\E6\0DG\07\11 /A\94I\9F\F7\907\CA\98\85\DC\8Di_}\91z0\86\CA\88\E8\F8\D0$>\FE\E0\93\02\CF9\E09\EB|\C8\DD\19\D2\81 \D5\FES;W'\CD9\131\81\C7)\CAo\90\A0\15\ED0\BEvh\D5\CB^\CC3\A5>\E6\9B\F7\D1\A5\EC\BD\B1S\807C\C6\AD\AA\AB\D3k\F8N[\E3\8D?\04\A5\D5\DB\FDg\BD\CD;\17ne\BD\13\91\AD\E7u\CC2\CEC\A8G\FBlg*?\E9z]@\81\C4\98iY\EC_\B8\98\F4*\93\97\BA+>\C2\C1\01\8F\8Dv\D0W\F26k\D0\E4FU\14\ADe`\C5\99fO\B8V!\FEw\1E\00\F4=9\B5\91\B2\A6\A3!\10\0FM\1E\F2:7mZ\E3\EE\ED\BF\E2=\A7=\FF\0E\E4\D1k4\EB\DD\D8\F5\F0S\DB\98$\10_\C70\0D\BE\E7\EAj\F5k\11#\19\E3\E2\15\A0\FCy\AE\94okR'E>\C7\FC\AF\17\CFvQ\F7\14\99\A5\0D\81\22\14\04\D5\F1)\ACP\EAu(\FF\0E\00i\ECJ\B8\AC\B7\91\9D\81t\9A\B3z\87\0C^\F2\CCZ\15\CF\96p\9D<e\B4\AD\DCw\E7AhG\16\0B\CA\BB\94\EA67~\0E\F7\1B\E8\0B\\\C5>\FF\D5DH\88\04J55t\C7,\92K\BA*\8BN\83T\18\8E\BF\ED", section "public", align 16
@mac = dso_local global [16 x i8] zeroinitializer, section "public", align 16

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @CRYPTO_poly1305_init(ptr noundef %0, ptr nocapture noundef readonly %1) local_unnamed_addr #0 {
  %3 = ptrtoint ptr %0 to i64
  %4 = sub i64 0, %3
  %5 = and i64 %4, 63
  %6 = getelementptr inbounds i8, ptr %0, i64 %5
  %7 = load i32, ptr %1, align 1
  %8 = getelementptr inbounds i8, ptr %1, i64 4
  %9 = load i32, ptr %8, align 1
  %10 = getelementptr inbounds i8, ptr %1, i64 8
  %11 = load i32, ptr %10, align 1
  %12 = getelementptr inbounds i8, ptr %1, i64 12
  %13 = load i32, ptr %12, align 1
  %14 = and i32 %7, 67108863
  store i32 %14, ptr %6, align 8, !tbaa !4
  %15 = call i32 @llvm.fshl.i32(i32 %9, i32 %7, i32 6)
  %16 = and i32 %15, 67108611
  %17 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 1
  store i32 %16, ptr %17, align 4, !tbaa !10
  %18 = call i32 @llvm.fshl.i32(i32 %11, i32 %9, i32 12)
  %19 = and i32 %18, 67092735
  %20 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 2
  store i32 %19, ptr %20, align 8, !tbaa !11
  %21 = call i32 @llvm.fshl.i32(i32 %13, i32 %11, i32 18)
  %22 = and i32 %21, 66076671
  %23 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 3
  store i32 %22, ptr %23, align 4, !tbaa !12
  %24 = lshr i32 %13, 8
  %25 = and i32 %24, 1048575
  %26 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 4
  store i32 %25, ptr %26, align 8, !tbaa !13
  %27 = mul nuw nsw i32 %16, 5
  %28 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 5
  store i32 %27, ptr %28, align 4, !tbaa !14
  %29 = mul nuw nsw i32 %19, 5
  %30 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 6
  store i32 %29, ptr %30, align 8, !tbaa !15
  %31 = mul nuw nsw i32 %22, 5
  %32 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 7
  store i32 %31, ptr %32, align 4, !tbaa !16
  %33 = mul nuw nsw i32 %25, 5
  %34 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 8
  store i32 %33, ptr %34, align 8, !tbaa !17
  %35 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 9
  %36 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 15
  store i64 0, ptr %36, align 8, !tbaa !18
  %37 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 16
  %38 = getelementptr inbounds i8, ptr %1, i64 16
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %35, i8 0, i64 20, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %37, ptr noundef nonnull align 1 dereferenceable(16) %38, i64 16, i1 false)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_poly1305_update(ptr noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #2 {
  %4 = ptrtoint ptr %0 to i64
  %5 = sub i64 0, %4
  %6 = and i64 %5, 63
  %7 = getelementptr inbounds i8, ptr %0, i64 %6
  %8 = icmp eq i64 %2, 0
  br i1 %8, label %126, label %9

9:                                                ; preds = %3
  %10 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 15
  %11 = load i64, ptr %10, align 8, !tbaa !18
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %75, label %13

13:                                               ; preds = %9
  %14 = sub i64 16, %11
  %15 = call i64 @llvm.umin.i64(i64 %14, i64 %2)
  %16 = icmp eq i64 %15, 0
  br i1 %16, label %38, label %17

17:                                               ; preds = %13
  %18 = and i64 %15, 3
  %19 = icmp ult i64 %15, 4
  br i1 %19, label %22, label %20

20:                                               ; preds = %17
  %21 = and i64 %15, -4
  br label %44

22:                                               ; preds = %44, %17
  %23 = phi i64 [ 0, %17 ], [ %70, %44 ]
  %24 = icmp eq i64 %18, 0
  br i1 %24, label %36, label %25

25:                                               ; preds = %22, %25
  %26 = phi i64 [ %33, %25 ], [ %23, %22 ]
  %27 = phi i64 [ %34, %25 ], [ 0, %22 ]
  %28 = getelementptr inbounds i8, ptr %1, i64 %26
  %29 = load i8, ptr %28, align 1, !tbaa !19
  %30 = load i64, ptr %10, align 8, !tbaa !18
  %31 = add i64 %30, %26
  %32 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %31
  store i8 %29, ptr %32, align 1, !tbaa !19
  %33 = add nuw i64 %26, 1
  %34 = add i64 %27, 1
  %35 = icmp eq i64 %34, %18
  br i1 %35, label %36, label %25, !llvm.loop !20

36:                                               ; preds = %25, %22
  %37 = load i64, ptr %10, align 8, !tbaa !18
  br label %38

38:                                               ; preds = %36, %13
  %39 = phi i64 [ %37, %36 ], [ %11, %13 ]
  %40 = add i64 %39, %15
  store i64 %40, ptr %10, align 8, !tbaa !18
  %41 = sub i64 %2, %15
  %42 = getelementptr inbounds i8, ptr %1, i64 %15
  %43 = icmp eq i64 %40, 16
  br i1 %43, label %73, label %75

44:                                               ; preds = %44, %20
  %45 = phi i64 [ 0, %20 ], [ %70, %44 ]
  %46 = phi i64 [ 0, %20 ], [ %71, %44 ]
  %47 = getelementptr inbounds i8, ptr %1, i64 %45
  %48 = load i8, ptr %47, align 1, !tbaa !19
  %49 = load i64, ptr %10, align 8, !tbaa !18
  %50 = add i64 %49, %45
  %51 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %50
  store i8 %48, ptr %51, align 1, !tbaa !19
  %52 = or i64 %45, 1
  %53 = getelementptr inbounds i8, ptr %1, i64 %52
  %54 = load i8, ptr %53, align 1, !tbaa !19
  %55 = load i64, ptr %10, align 8, !tbaa !18
  %56 = add i64 %55, %52
  %57 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %56
  store i8 %54, ptr %57, align 1, !tbaa !19
  %58 = or i64 %45, 2
  %59 = getelementptr inbounds i8, ptr %1, i64 %58
  %60 = load i8, ptr %59, align 1, !tbaa !19
  %61 = load i64, ptr %10, align 8, !tbaa !18
  %62 = add i64 %61, %58
  %63 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %62
  store i8 %60, ptr %63, align 1, !tbaa !19
  %64 = or i64 %45, 3
  %65 = getelementptr inbounds i8, ptr %1, i64 %64
  %66 = load i8, ptr %65, align 1, !tbaa !19
  %67 = load i64, ptr %10, align 8, !tbaa !18
  %68 = add i64 %67, %64
  %69 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %68
  store i8 %66, ptr %69, align 1, !tbaa !19
  %70 = add nuw i64 %45, 4
  %71 = add i64 %46, 4
  %72 = icmp eq i64 %71, %21
  br i1 %72, label %22, label %44, !llvm.loop !22

73:                                               ; preds = %38
  %74 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14
  call fastcc void @poly1305_update(ptr noundef nonnull %7, ptr noundef nonnull %74, i64 noundef 16)
  store i64 0, ptr %10, align 8, !tbaa !18
  br label %75

75:                                               ; preds = %38, %73, %9
  %76 = phi i64 [ %2, %9 ], [ %41, %73 ], [ %41, %38 ]
  %77 = phi ptr [ %1, %9 ], [ %42, %73 ], [ %42, %38 ]
  %78 = icmp ugt i64 %76, 15
  br i1 %78, label %79, label %83

79:                                               ; preds = %75
  %80 = and i64 %76, -16
  call fastcc void @poly1305_update(ptr noundef nonnull %7, ptr noundef %77, i64 noundef %80)
  %81 = getelementptr inbounds i8, ptr %77, i64 %80
  %82 = and i64 %76, 15
  br label %83

83:                                               ; preds = %79, %75
  %84 = phi i64 [ %82, %79 ], [ %76, %75 ]
  %85 = phi ptr [ %81, %79 ], [ %77, %75 ]
  %86 = icmp eq i64 %84, 0
  br i1 %86, label %126, label %87

87:                                               ; preds = %83
  %88 = and i64 %84, 3
  %89 = icmp ult i64 %84, 4
  br i1 %89, label %92, label %90

90:                                               ; preds = %87
  %91 = and i64 %84, 12
  br label %105

92:                                               ; preds = %105, %87
  %93 = phi i64 [ 0, %87 ], [ %123, %105 ]
  %94 = icmp eq i64 %88, 0
  br i1 %94, label %104, label %95

95:                                               ; preds = %92, %95
  %96 = phi i64 [ %101, %95 ], [ %93, %92 ]
  %97 = phi i64 [ %102, %95 ], [ 0, %92 ]
  %98 = getelementptr inbounds i8, ptr %85, i64 %96
  %99 = load i8, ptr %98, align 1, !tbaa !19
  %100 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %96
  store i8 %99, ptr %100, align 1, !tbaa !19
  %101 = add nuw nsw i64 %96, 1
  %102 = add i64 %97, 1
  %103 = icmp eq i64 %102, %88
  br i1 %103, label %104, label %95, !llvm.loop !24

104:                                              ; preds = %95, %92
  store i64 %84, ptr %10, align 8, !tbaa !18
  br label %126

105:                                              ; preds = %105, %90
  %106 = phi i64 [ 0, %90 ], [ %123, %105 ]
  %107 = phi i64 [ 0, %90 ], [ %124, %105 ]
  %108 = getelementptr inbounds i8, ptr %85, i64 %106
  %109 = load i8, ptr %108, align 1, !tbaa !19
  %110 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %106
  store i8 %109, ptr %110, align 1, !tbaa !19
  %111 = or i64 %106, 1
  %112 = getelementptr inbounds i8, ptr %85, i64 %111
  %113 = load i8, ptr %112, align 1, !tbaa !19
  %114 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %111
  store i8 %113, ptr %114, align 1, !tbaa !19
  %115 = or i64 %106, 2
  %116 = getelementptr inbounds i8, ptr %85, i64 %115
  %117 = load i8, ptr %116, align 1, !tbaa !19
  %118 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %115
  store i8 %117, ptr %118, align 1, !tbaa !19
  %119 = or i64 %106, 3
  %120 = getelementptr inbounds i8, ptr %85, i64 %119
  %121 = load i8, ptr %120, align 1, !tbaa !19
  %122 = getelementptr inbounds %struct.poly1305_state_st, ptr %7, i64 0, i32 14, i64 %119
  store i8 %121, ptr %122, align 1, !tbaa !19
  %123 = add nuw nsw i64 %106, 4
  %124 = add i64 %107, 4
  %125 = icmp eq i64 %124, %91
  br i1 %125, label %92, label %105, !llvm.loop !25

126:                                              ; preds = %83, %104, %3
  ret void
}

; Function Attrs: nofree nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none)
define internal fastcc void @poly1305_update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) unnamed_addr #3 {
  %4 = alloca [16 x i8], align 16
  %5 = ptrtoint ptr %4 to i64
  %6 = icmp ugt i64 %2, 15
  br i1 %6, label %7, label %50

7:                                                ; preds = %3
  %8 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %9 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  br label %10

10:                                               ; preds = %7, %10
  %11 = phi i64 [ %2, %7 ], [ %21, %10 ]
  %12 = phi ptr [ %1, %7 ], [ %20, %10 ]
  %13 = load i32, ptr %12, align 1
  %14 = getelementptr inbounds i8, ptr %12, i64 4
  %15 = load i32, ptr %14, align 1
  %16 = getelementptr inbounds i8, ptr %12, i64 8
  %17 = load i32, ptr %16, align 1
  %18 = getelementptr inbounds i8, ptr %12, i64 12
  %19 = load i32, ptr %18, align 1
  %20 = getelementptr inbounds i8, ptr %12, i64 16
  %21 = add i64 %11, -16
  %22 = zext i32 %15 to i64
  %23 = shl nuw i64 %22, 32
  %24 = zext i32 %13 to i64
  %25 = or i64 %23, %24
  %26 = lshr i64 %25, 26
  %27 = trunc i64 %26 to i32
  %28 = zext i32 %17 to i64
  %29 = shl nuw i64 %28, 32
  %30 = or i64 %29, %22
  %31 = lshr i64 %30, 20
  %32 = trunc i64 %31 to i32
  %33 = zext i32 %19 to i64
  %34 = shl nuw i64 %33, 32
  %35 = or i64 %34, %28
  %36 = lshr i64 %35, 14
  %37 = trunc i64 %36 to i32
  %38 = load <4 x i32>, ptr %8, align 4, !tbaa !26
  %39 = insertelement <4 x i32> poison, i32 %13, i64 0
  %40 = insertelement <4 x i32> %39, i32 %27, i64 1
  %41 = insertelement <4 x i32> %40, i32 %32, i64 2
  %42 = insertelement <4 x i32> %41, i32 %37, i64 3
  %43 = and <4 x i32> %42, <i32 67108863, i32 67108863, i32 67108863, i32 67108863>
  %44 = add <4 x i32> %43, %38
  store <4 x i32> %44, ptr %8, align 4, !tbaa !26
  %45 = lshr i32 %19, 8
  %46 = or i32 %45, 16777216
  %47 = load i32, ptr %9, align 4, !tbaa !27
  %48 = add i32 %46, %47
  store i32 %48, ptr %9, align 4, !tbaa !27
  call fastcc void @poly1305_donna_mul(ptr noundef %0)
  %49 = icmp ugt i64 %21, 15
  br i1 %49, label %10, label %50, !llvm.loop !28

50:                                               ; preds = %10, %3
  %51 = phi ptr [ %1, %3 ], [ %20, %10 ]
  %52 = phi i64 [ %2, %3 ], [ %21, %10 ]
  %53 = icmp eq i64 %52, 0
  br i1 %53, label %151, label %54

54:                                               ; preds = %50
  %55 = ptrtoint ptr %51 to i64
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %4) #8
  %56 = icmp ult i64 %52, 8
  %57 = sub i64 %5, %55
  %58 = icmp ult i64 %57, 32
  %59 = select i1 %56, i1 true, i1 %58
  br i1 %59, label %71, label %60

60:                                               ; preds = %54
  %61 = and i64 %52, 8
  br label %62

62:                                               ; preds = %62, %60
  %63 = phi i64 [ 0, %60 ], [ %67, %62 ]
  %64 = getelementptr inbounds i8, ptr %51, i64 %63
  %65 = load <8 x i8>, ptr %64, align 1, !tbaa !19
  %66 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %63
  store <8 x i8> %65, ptr %66, align 8, !tbaa !19
  %67 = add nuw i64 %63, 8
  %68 = icmp eq i64 %67, %61
  br i1 %68, label %69, label %62, !llvm.loop !29

69:                                               ; preds = %62
  %70 = icmp eq i64 %52, %61
  br i1 %70, label %108, label %71

71:                                               ; preds = %54, %69
  %72 = phi i64 [ 0, %54 ], [ %61, %69 ]
  %73 = xor i64 %72, -1
  %74 = add i64 %52, %73
  %75 = and i64 %52, 3
  %76 = icmp eq i64 %75, 0
  br i1 %76, label %86, label %77

77:                                               ; preds = %71, %77
  %78 = phi i64 [ %83, %77 ], [ %72, %71 ]
  %79 = phi i64 [ %84, %77 ], [ 0, %71 ]
  %80 = getelementptr inbounds i8, ptr %51, i64 %78
  %81 = load i8, ptr %80, align 1, !tbaa !19
  %82 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %78
  store i8 %81, ptr %82, align 1, !tbaa !19
  %83 = add nuw i64 %78, 1
  %84 = add i64 %79, 1
  %85 = icmp eq i64 %84, %75
  br i1 %85, label %86, label %77, !llvm.loop !32

86:                                               ; preds = %77, %71
  %87 = phi i64 [ %72, %71 ], [ %83, %77 ]
  %88 = icmp ult i64 %74, 3
  br i1 %88, label %108, label %89

89:                                               ; preds = %86, %89
  %90 = phi i64 [ %106, %89 ], [ %87, %86 ]
  %91 = getelementptr inbounds i8, ptr %51, i64 %90
  %92 = load i8, ptr %91, align 1, !tbaa !19
  %93 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %90
  store i8 %92, ptr %93, align 1, !tbaa !19
  %94 = add nuw i64 %90, 1
  %95 = getelementptr inbounds i8, ptr %51, i64 %94
  %96 = load i8, ptr %95, align 1, !tbaa !19
  %97 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %94
  store i8 %96, ptr %97, align 1, !tbaa !19
  %98 = add nuw i64 %90, 2
  %99 = getelementptr inbounds i8, ptr %51, i64 %98
  %100 = load i8, ptr %99, align 1, !tbaa !19
  %101 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %98
  store i8 %100, ptr %101, align 1, !tbaa !19
  %102 = add nuw i64 %90, 3
  %103 = getelementptr inbounds i8, ptr %51, i64 %102
  %104 = load i8, ptr %103, align 1, !tbaa !19
  %105 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %102
  store i8 %104, ptr %105, align 1, !tbaa !19
  %106 = add nuw i64 %90, 4
  %107 = icmp eq i64 %106, %52
  br i1 %107, label %108, label %89, !llvm.loop !33

108:                                              ; preds = %86, %89, %69
  %109 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %52
  store i8 1, ptr %109, align 1, !tbaa !19
  %110 = icmp eq i64 %52, 15
  br i1 %110, label %115, label %111

111:                                              ; preds = %108
  %112 = add nuw nsw i64 %52, 1
  %113 = getelementptr i8, ptr %4, i64 %112
  %114 = xor i64 %52, 15
  call void @llvm.memset.p0.i64(ptr align 1 %113, i8 0, i64 %114, i1 false), !tbaa !19
  br label %115

115:                                              ; preds = %111, %108
  %116 = load i32, ptr %4, align 16
  %117 = getelementptr inbounds i8, ptr %4, i64 4
  %118 = load i32, ptr %117, align 4
  %119 = getelementptr inbounds i8, ptr %4, i64 8
  %120 = load i32, ptr %119, align 8
  %121 = getelementptr inbounds i8, ptr %4, i64 12
  %122 = load i32, ptr %121, align 4
  %123 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %124 = zext i32 %118 to i64
  %125 = shl nuw i64 %124, 32
  %126 = zext i32 %116 to i64
  %127 = or i64 %125, %126
  %128 = lshr i64 %127, 26
  %129 = trunc i64 %128 to i32
  %130 = zext i32 %120 to i64
  %131 = shl nuw i64 %130, 32
  %132 = or i64 %131, %124
  %133 = lshr i64 %132, 20
  %134 = trunc i64 %133 to i32
  %135 = zext i32 %122 to i64
  %136 = shl nuw i64 %135, 32
  %137 = or i64 %136, %130
  %138 = lshr i64 %137, 14
  %139 = trunc i64 %138 to i32
  %140 = load <4 x i32>, ptr %123, align 4, !tbaa !26
  %141 = insertelement <4 x i32> poison, i32 %116, i64 0
  %142 = insertelement <4 x i32> %141, i32 %129, i64 1
  %143 = insertelement <4 x i32> %142, i32 %134, i64 2
  %144 = insertelement <4 x i32> %143, i32 %139, i64 3
  %145 = and <4 x i32> %144, <i32 67108863, i32 67108863, i32 67108863, i32 67108863>
  %146 = add <4 x i32> %145, %140
  store <4 x i32> %146, ptr %123, align 4, !tbaa !26
  %147 = lshr i32 %122, 8
  %148 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  %149 = load i32, ptr %148, align 4, !tbaa !27
  %150 = add i32 %149, %147
  store i32 %150, ptr %148, align 4, !tbaa !27
  call fastcc void @poly1305_donna_mul(ptr noundef %0)
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %4) #8
  br label %151

151:                                              ; preds = %50, %115
  ret void
}

; Function Attrs: nofree nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_poly1305_finish(ptr noundef %0, ptr nocapture noundef writeonly %1) local_unnamed_addr #3 {
  %3 = ptrtoint ptr %0 to i64
  %4 = sub i64 0, %3
  %5 = and i64 %4, 63
  %6 = getelementptr inbounds i8, ptr %0, i64 %5
  %7 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 15
  %8 = load i64, ptr %7, align 8, !tbaa !18
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %2
  %11 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 14
  call fastcc void @poly1305_update(ptr noundef nonnull %6, ptr noundef nonnull %11, i64 noundef %8)
  br label %12

12:                                               ; preds = %10, %2
  %13 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 9
  %14 = load i32, ptr %13, align 4, !tbaa !34
  %15 = lshr i32 %14, 26
  %16 = and i32 %14, 67108863
  %17 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 10
  %18 = load i32, ptr %17, align 8, !tbaa !35
  %19 = add i32 %18, %15
  %20 = lshr i32 %19, 26
  %21 = and i32 %19, 67108863
  %22 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 11
  %23 = load i32, ptr %22, align 4, !tbaa !36
  %24 = add i32 %23, %20
  %25 = lshr i32 %24, 26
  %26 = and i32 %24, 67108863
  %27 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 12
  %28 = load i32, ptr %27, align 8, !tbaa !37
  %29 = add i32 %28, %25
  %30 = lshr i32 %29, 26
  %31 = and i32 %29, 67108863
  %32 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 13
  %33 = load i32, ptr %32, align 4, !tbaa !27
  %34 = add i32 %33, %30
  %35 = lshr i32 %34, 26
  %36 = and i32 %34, 67108863
  %37 = mul nuw nsw i32 %35, 5
  %38 = add nuw nsw i32 %37, %16
  %39 = add nuw nsw i32 %38, 5
  %40 = lshr i32 %39, 26
  %41 = add nuw nsw i32 %40, %21
  %42 = lshr i32 %41, 26
  %43 = add nuw nsw i32 %42, %26
  %44 = lshr i32 %43, 26
  %45 = add nuw nsw i32 %44, %31
  %46 = lshr i32 %45, 26
  %47 = or i32 %34, -67108864
  %48 = add nsw i32 %47, %46
  %49 = ashr i32 %48, 31
  %50 = lshr i32 %48, 31
  %51 = add nsw i32 %50, -1
  %52 = and i32 %49, %38
  %53 = and i32 %51, 67108863
  %54 = and i32 %53, %39
  %55 = or i32 %52, %54
  store i32 %55, ptr %13, align 4, !tbaa !34
  %56 = and i32 %49, %21
  %57 = and i32 %53, %41
  %58 = or i32 %56, %57
  store i32 %58, ptr %17, align 8, !tbaa !35
  %59 = and i32 %49, %26
  %60 = and i32 %53, %43
  %61 = or i32 %59, %60
  store i32 %61, ptr %22, align 4, !tbaa !36
  %62 = and i32 %49, %31
  %63 = and i32 %53, %45
  %64 = or i32 %62, %63
  store i32 %64, ptr %27, align 8, !tbaa !37
  %65 = and i32 %49, %36
  %66 = and i32 %51, %48
  %67 = or i32 %66, %65
  store i32 %67, ptr %32, align 4, !tbaa !27
  %68 = shl i32 %58, 26
  %69 = or i32 %68, %55
  %70 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 16
  %71 = load i32, ptr %70, align 1
  %72 = add i32 %69, %71
  %73 = icmp ult i32 %72, %69
  %74 = lshr i32 %58, 6
  %75 = shl i32 %61, 20
  %76 = or i32 %74, %75
  %77 = zext i32 %76 to i64
  %78 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 16, i64 4
  %79 = load i32, ptr %78, align 1
  %80 = zext i32 %79 to i64
  %81 = add nuw nsw i64 %77, %80
  %82 = lshr i32 %61, 12
  %83 = shl i32 %64, 14
  %84 = or i32 %82, %83
  %85 = zext i32 %84 to i64
  %86 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 16, i64 8
  %87 = load i32, ptr %86, align 1
  %88 = zext i32 %87 to i64
  %89 = add nuw nsw i64 %85, %88
  %90 = lshr i32 %64, 18
  %91 = shl i32 %67, 8
  %92 = or i32 %91, %90
  %93 = zext i32 %92 to i64
  %94 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 16, i64 12
  %95 = load i32, ptr %94, align 1
  %96 = zext i32 %95 to i64
  %97 = add nuw nsw i64 %93, %96
  store i32 %72, ptr %1, align 1
  %98 = zext i1 %73 to i64
  %99 = add nuw nsw i64 %81, %98
  %100 = getelementptr inbounds i8, ptr %1, i64 4
  %101 = trunc i64 %99 to i32
  store i32 %101, ptr %100, align 1
  %102 = lshr i64 %99, 32
  %103 = add nuw nsw i64 %89, %102
  %104 = getelementptr inbounds i8, ptr %1, i64 8
  %105 = trunc i64 %103 to i32
  store i32 %105, ptr %104, align 1
  %106 = lshr i64 %103, 32
  %107 = add nuw nsw i64 %97, %106
  %108 = getelementptr inbounds i8, ptr %1, i64 12
  %109 = trunc i64 %107 to i32
  store i32 %109, ptr %108, align 1
  ret void
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #2 {
  %1 = alloca [512 x i8], align 16
  call void @llvm.lifetime.start.p0(i64 512, ptr nonnull %1) #8
  %2 = ptrtoint ptr %1 to i64
  %3 = sub i64 0, %2
  %4 = and i64 %3, 48
  %5 = getelementptr inbounds i8, ptr %1, i64 %4
  %6 = load i32, ptr @key, align 16
  %7 = load i32, ptr getelementptr inbounds ([32 x i8], ptr @key, i64 0, i64 4), align 4
  %8 = load i32, ptr getelementptr inbounds ([32 x i8], ptr @key, i64 0, i64 8), align 8
  %9 = load i32, ptr getelementptr inbounds ([32 x i8], ptr @key, i64 0, i64 12), align 4
  %10 = and i32 %6, 67108863
  store i32 %10, ptr %5, align 16, !tbaa !4
  %11 = call i32 @llvm.fshl.i32(i32 %7, i32 %6, i32 6)
  %12 = and i32 %11, 67108611
  %13 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 1
  store i32 %12, ptr %13, align 4, !tbaa !10
  %14 = call i32 @llvm.fshl.i32(i32 %8, i32 %7, i32 12)
  %15 = and i32 %14, 67092735
  %16 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 2
  store i32 %15, ptr %16, align 8, !tbaa !11
  %17 = call i32 @llvm.fshl.i32(i32 %9, i32 %8, i32 18)
  %18 = and i32 %17, 66076671
  %19 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 3
  store i32 %18, ptr %19, align 4, !tbaa !12
  %20 = lshr i32 %9, 8
  %21 = and i32 %20, 1048575
  %22 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 4
  store i32 %21, ptr %22, align 16, !tbaa !13
  %23 = mul nuw nsw i32 %12, 5
  %24 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 5
  store i32 %23, ptr %24, align 4, !tbaa !14
  %25 = mul nuw nsw i32 %15, 5
  %26 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 6
  store i32 %25, ptr %26, align 8, !tbaa !15
  %27 = mul nuw nsw i32 %18, 5
  %28 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 7
  store i32 %27, ptr %28, align 4, !tbaa !16
  %29 = mul nuw nsw i32 %21, 5
  %30 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 8
  store i32 %29, ptr %30, align 16, !tbaa !17
  %31 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 9
  %32 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 15
  store i64 0, ptr %32, align 8, !tbaa !18
  %33 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 16
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %31, i8 0, i64 20, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %33, ptr noundef nonnull align 16 dereferenceable(16) getelementptr inbounds ([32 x i8], ptr @key, i64 0, i64 16), i64 16, i1 false)
  %34 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 14
  %35 = add nuw nsw i64 %4, 56
  %36 = getelementptr i8, ptr %1, i64 %35
  br label %38

37:                                               ; preds = %54
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull %1, ptr noundef nonnull @mac)
  call void @llvm.lifetime.end.p0(i64 512, ptr nonnull %1) #8
  ret i32 0

38:                                               ; preds = %0, %54
  %39 = phi i64 [ 0, %0 ], [ %55, %54 ]
  %40 = phi i64 [ 0, %0 ], [ %56, %54 ]
  %41 = getelementptr inbounds [2048 x i8], ptr @message, i64 0, i64 %40
  %42 = icmp eq i64 %39, 0
  %43 = load i8, ptr %41, align 1, !tbaa !19
  br i1 %42, label %51, label %44

44:                                               ; preds = %38
  %45 = load i64, ptr %32, align 8, !tbaa !18
  %46 = getelementptr inbounds %struct.poly1305_state_st, ptr %5, i64 0, i32 14, i64 %45
  store i8 %43, ptr %46, align 1, !tbaa !19
  %47 = load i64, ptr %32, align 8, !tbaa !18
  %48 = add i64 %47, 1
  store i64 %48, ptr %32, align 8, !tbaa !18
  %49 = icmp eq i64 %48, 16
  br i1 %49, label %50, label %54

50:                                               ; preds = %44
  call fastcc void @poly1305_update(ptr noundef nonnull %5, ptr noundef nonnull %34, i64 noundef 16)
  br label %52

51:                                               ; preds = %38
  store i8 %43, ptr %36, align 8, !tbaa !19
  br label %52

52:                                               ; preds = %51, %50
  %53 = phi i64 [ 0, %50 ], [ 1, %51 ]
  store i64 %53, ptr %32, align 8, !tbaa !18
  br label %54

54:                                               ; preds = %52, %44
  %55 = phi i64 [ %48, %44 ], [ %53, %52 ]
  %56 = add nuw nsw i64 %40, 1
  %57 = icmp eq i64 %56, 16
  br i1 %57, label %37, label %38, !llvm.loop !38
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define internal fastcc void @poly1305_donna_mul(ptr nocapture noundef %0) unnamed_addr #5 {
  %2 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %3 = load i32, ptr %2, align 4, !tbaa !34
  %4 = load i32, ptr %0, align 8, !tbaa !4
  %5 = zext i32 %3 to i64
  %6 = zext i32 %4 to i64
  %7 = mul nuw i64 %6, %5
  %8 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 10
  %9 = load i32, ptr %8, align 8, !tbaa !35
  %10 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 8
  %11 = load i32, ptr %10, align 8, !tbaa !17
  %12 = zext i32 %9 to i64
  %13 = zext i32 %11 to i64
  %14 = mul nuw i64 %13, %12
  %15 = add i64 %14, %7
  %16 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 11
  %17 = load i32, ptr %16, align 4, !tbaa !36
  %18 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 7
  %19 = load i32, ptr %18, align 4, !tbaa !16
  %20 = zext i32 %17 to i64
  %21 = zext i32 %19 to i64
  %22 = mul nuw i64 %21, %20
  %23 = add i64 %15, %22
  %24 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 12
  %25 = load i32, ptr %24, align 8, !tbaa !37
  %26 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 6
  %27 = load i32, ptr %26, align 8, !tbaa !15
  %28 = zext i32 %25 to i64
  %29 = zext i32 %27 to i64
  %30 = mul nuw i64 %29, %28
  %31 = add i64 %23, %30
  %32 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  %33 = load i32, ptr %32, align 4, !tbaa !27
  %34 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 5
  %35 = load i32, ptr %34, align 4, !tbaa !14
  %36 = zext i32 %33 to i64
  %37 = zext i32 %35 to i64
  %38 = mul nuw i64 %37, %36
  %39 = add i64 %31, %38
  %40 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 1
  %41 = load i32, ptr %40, align 4, !tbaa !10
  %42 = zext i32 %41 to i64
  %43 = mul nuw i64 %42, %5
  %44 = mul nuw i64 %12, %6
  %45 = mul nuw i64 %20, %13
  %46 = mul nuw i64 %28, %21
  %47 = mul nuw i64 %36, %29
  %48 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 2
  %49 = load i32, ptr %48, align 8, !tbaa !11
  %50 = zext i32 %49 to i64
  %51 = mul nuw i64 %50, %5
  %52 = mul nuw i64 %42, %12
  %53 = mul nuw i64 %20, %6
  %54 = mul nuw i64 %28, %13
  %55 = mul nuw i64 %36, %21
  %56 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 3
  %57 = load i32, ptr %56, align 4, !tbaa !12
  %58 = zext i32 %57 to i64
  %59 = mul nuw i64 %58, %5
  %60 = mul nuw i64 %50, %12
  %61 = mul nuw i64 %42, %20
  %62 = mul nuw i64 %28, %6
  %63 = mul nuw i64 %36, %13
  %64 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 4
  %65 = load i32, ptr %64, align 8, !tbaa !13
  %66 = zext i32 %65 to i64
  %67 = mul nuw i64 %66, %5
  %68 = mul nuw i64 %58, %12
  %69 = mul nuw i64 %50, %20
  %70 = mul nuw i64 %42, %28
  %71 = mul nuw i64 %36, %6
  %72 = trunc i64 %39 to i32
  %73 = and i32 %72, 67108863
  %74 = lshr i64 %39, 26
  %75 = add i64 %45, %44
  %76 = add i64 %75, %46
  %77 = add i64 %76, %47
  %78 = add i64 %77, %43
  %79 = add i64 %78, %74
  %80 = trunc i64 %79 to i32
  %81 = and i32 %80, 67108863
  store i32 %81, ptr %8, align 8, !tbaa !35
  %82 = lshr i64 %79, 26
  %83 = and i64 %82, 4294967295
  %84 = add i64 %54, %53
  %85 = add i64 %84, %55
  %86 = add i64 %85, %52
  %87 = add i64 %86, %51
  %88 = add i64 %87, %83
  %89 = trunc i64 %88 to i32
  %90 = and i32 %89, 67108863
  store i32 %90, ptr %16, align 4, !tbaa !36
  %91 = lshr i64 %88, 26
  %92 = and i64 %91, 4294967295
  %93 = add i64 %63, %62
  %94 = add i64 %93, %61
  %95 = add i64 %94, %60
  %96 = add i64 %95, %59
  %97 = add i64 %96, %92
  %98 = trunc i64 %97 to i32
  %99 = and i32 %98, 67108863
  store i32 %99, ptr %24, align 8, !tbaa !37
  %100 = lshr i64 %97, 26
  %101 = and i64 %100, 4294967295
  %102 = add i64 %70, %71
  %103 = add i64 %102, %69
  %104 = add i64 %103, %68
  %105 = add i64 %104, %67
  %106 = add i64 %105, %101
  %107 = trunc i64 %106 to i32
  %108 = and i32 %107, 67108863
  store i32 %108, ptr %32, align 4, !tbaa !27
  %109 = lshr i64 %106, 26
  %110 = trunc i64 %109 to i32
  %111 = mul i32 %110, 5
  %112 = add i32 %111, %73
  store i32 %112, ptr %2, align 4, !tbaa !34
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #6

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #6

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #8 = { nounwind }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{!"Ubuntu clang version 16.0.6 (23ubuntu4)"}
!4 = !{!5, !6, i64 0}
!5 = !{!"poly1305_state_st", !6, i64 0, !6, i64 4, !6, i64 8, !6, i64 12, !6, i64 16, !6, i64 20, !6, i64 24, !6, i64 28, !6, i64 32, !6, i64 36, !6, i64 40, !6, i64 44, !6, i64 48, !6, i64 52, !7, i64 56, !9, i64 72, !7, i64 80}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = !{!"long", !7, i64 0}
!10 = !{!5, !6, i64 4}
!11 = !{!5, !6, i64 8}
!12 = !{!5, !6, i64 12}
!13 = !{!5, !6, i64 16}
!14 = !{!5, !6, i64 20}
!15 = !{!5, !6, i64 24}
!16 = !{!5, !6, i64 28}
!17 = !{!5, !6, i64 32}
!18 = !{!5, !9, i64 72}
!19 = !{!7, !7, i64 0}
!20 = distinct !{!20, !21}
!21 = !{!"llvm.loop.unroll.disable"}
!22 = distinct !{!22, !23}
!23 = !{!"llvm.loop.mustprogress"}
!24 = distinct !{!24, !21}
!25 = distinct !{!25, !23}
!26 = !{!6, !6, i64 0}
!27 = !{!5, !6, i64 52}
!28 = distinct !{!28, !23}
!29 = distinct !{!29, !23, !30, !31}
!30 = !{!"llvm.loop.isvectorized", i32 1}
!31 = !{!"llvm.loop.unroll.runtime.disable"}
!32 = distinct !{!32, !21}
!33 = distinct !{!33, !23, !30}
!34 = !{!5, !6, i64 36}
!35 = !{!5, !6, i64 40}
!36 = !{!5, !6, i64 44}
!37 = !{!5, !6, i64 48}
!38 = distinct !{!38, !23}

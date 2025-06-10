; ModuleID = 'src/bench/bench_poly1305.c'
source_filename = "src/bench/bench_poly1305.c"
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
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %4) #7
  %5 = icmp ult i64 %2, 16
  br i1 %5, label %181, label %6

6:                                                ; preds = %3
  %7 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %8 = load i32, ptr %7, align 4, !tbaa !26
  %9 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 10
  %10 = load i32, ptr %9, align 8, !tbaa !27
  %11 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 11
  %12 = load i32, ptr %11, align 4, !tbaa !28
  %13 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 12
  %14 = load i32, ptr %13, align 8, !tbaa !29
  %15 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  %16 = load i32, ptr %15, align 4, !tbaa !30
  br label %17

17:                                               ; preds = %6, %66
  %18 = phi i32 [ %175, %66 ], [ %16, %6 ]
  %19 = phi i32 [ %166, %66 ], [ %14, %6 ]
  %20 = phi i32 [ %157, %66 ], [ %12, %6 ]
  %21 = phi i32 [ %148, %66 ], [ %10, %6 ]
  %22 = phi i32 [ %179, %66 ], [ %8, %6 ]
  %23 = phi i64 [ %72, %66 ], [ %2, %6 ]
  %24 = phi ptr [ %73, %66 ], [ %1, %6 ]
  %25 = load i32, ptr %24, align 1
  %26 = getelementptr inbounds i8, ptr %24, i64 4
  %27 = load i32, ptr %26, align 1
  %28 = getelementptr inbounds i8, ptr %24, i64 8
  %29 = load i32, ptr %28, align 1
  %30 = getelementptr inbounds i8, ptr %24, i64 12
  %31 = load i32, ptr %30, align 1
  %32 = getelementptr inbounds i8, ptr %24, i64 16
  %33 = add i64 %23, -16
  %34 = and i32 %25, 67108863
  %35 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %36 = add i32 %22, %34
  store i32 %36, ptr %35, align 4, !tbaa !26
  %37 = zext i32 %27 to i64
  %38 = shl nuw i64 %37, 32
  %39 = zext i32 %25 to i64
  %40 = or i64 %38, %39
  %41 = lshr i64 %40, 26
  %42 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 10
  %43 = trunc i64 %41 to i32
  %44 = and i32 %43, 67108863
  %45 = add i32 %44, %21
  store i32 %45, ptr %42, align 8, !tbaa !27
  %46 = zext i32 %29 to i64
  %47 = shl nuw i64 %46, 32
  %48 = or i64 %47, %37
  %49 = lshr i64 %48, 20
  %50 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 11
  %51 = trunc i64 %49 to i32
  %52 = and i32 %51, 67108863
  %53 = add i32 %52, %20
  store i32 %53, ptr %50, align 4, !tbaa !28
  %54 = zext i32 %31 to i64
  %55 = shl nuw i64 %54, 32
  %56 = or i64 %55, %46
  %57 = lshr i64 %56, 14
  %58 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 12
  %59 = trunc i64 %57 to i32
  %60 = and i32 %59, 67108863
  %61 = add i32 %19, %60
  store i32 %61, ptr %58, align 8, !tbaa !29
  %62 = lshr i32 %31, 8
  %63 = or i32 %62, 16777216
  %64 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  %65 = add i32 %63, %18
  store i32 %65, ptr %64, align 4, !tbaa !30
  br label %66

66:                                               ; preds = %231, %17
  %67 = phi i32 [ %274, %231 ], [ %65, %17 ]
  %68 = phi i32 [ %270, %231 ], [ %61, %17 ]
  %69 = phi i32 [ %261, %231 ], [ %53, %17 ]
  %70 = phi i32 [ %252, %231 ], [ %45, %17 ]
  %71 = phi i32 [ %242, %231 ], [ %36, %17 ]
  %72 = phi i64 [ 0, %231 ], [ %33, %17 ]
  %73 = phi ptr [ %183, %231 ], [ %32, %17 ]
  %74 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %75 = load i32, ptr %0, align 8, !tbaa !4
  %76 = zext i32 %71 to i64
  %77 = zext i32 %75 to i64
  %78 = mul nuw i64 %77, %76
  %79 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 10
  %80 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 8
  %81 = load i32, ptr %80, align 8, !tbaa !17
  %82 = zext i32 %70 to i64
  %83 = zext i32 %81 to i64
  %84 = mul nuw i64 %83, %82
  %85 = add i64 %84, %78
  %86 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 11
  %87 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 7
  %88 = load i32, ptr %87, align 4, !tbaa !16
  %89 = zext i32 %69 to i64
  %90 = zext i32 %88 to i64
  %91 = mul nuw i64 %90, %89
  %92 = add i64 %85, %91
  %93 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 12
  %94 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 6
  %95 = load i32, ptr %94, align 8, !tbaa !15
  %96 = zext i32 %68 to i64
  %97 = zext i32 %95 to i64
  %98 = mul nuw i64 %97, %96
  %99 = add i64 %92, %98
  %100 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  %101 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 5
  %102 = load i32, ptr %101, align 4, !tbaa !14
  %103 = zext i32 %67 to i64
  %104 = zext i32 %102 to i64
  %105 = mul nuw i64 %104, %103
  %106 = add i64 %99, %105
  %107 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 1
  %108 = load i32, ptr %107, align 4, !tbaa !10
  %109 = zext i32 %108 to i64
  %110 = mul nuw i64 %109, %76
  %111 = mul nuw i64 %82, %77
  %112 = mul nuw i64 %89, %83
  %113 = mul nuw i64 %96, %90
  %114 = mul nuw i64 %103, %97
  %115 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 2
  %116 = load i32, ptr %115, align 8, !tbaa !11
  %117 = zext i32 %116 to i64
  %118 = mul nuw i64 %117, %76
  %119 = mul nuw i64 %109, %82
  %120 = mul nuw i64 %89, %77
  %121 = mul nuw i64 %96, %83
  %122 = mul nuw i64 %103, %90
  %123 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 3
  %124 = load i32, ptr %123, align 4, !tbaa !12
  %125 = zext i32 %124 to i64
  %126 = mul nuw i64 %125, %76
  %127 = mul nuw i64 %117, %82
  %128 = mul nuw i64 %109, %89
  %129 = mul nuw i64 %96, %77
  %130 = mul nuw i64 %103, %83
  %131 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 4
  %132 = load i32, ptr %131, align 8, !tbaa !13
  %133 = zext i32 %132 to i64
  %134 = mul nuw i64 %133, %76
  %135 = mul nuw i64 %125, %82
  %136 = mul nuw i64 %117, %89
  %137 = mul nuw i64 %109, %96
  %138 = mul nuw i64 %103, %77
  %139 = trunc i64 %106 to i32
  %140 = and i32 %139, 67108863
  %141 = lshr i64 %106, 26
  %142 = add i64 %112, %111
  %143 = add i64 %142, %113
  %144 = add i64 %143, %114
  %145 = add i64 %144, %110
  %146 = add i64 %145, %141
  %147 = trunc i64 %146 to i32
  %148 = and i32 %147, 67108863
  store i32 %148, ptr %79, align 8, !tbaa !27
  %149 = lshr i64 %146, 26
  %150 = and i64 %149, 4294967295
  %151 = add i64 %121, %120
  %152 = add i64 %151, %122
  %153 = add i64 %152, %119
  %154 = add i64 %153, %118
  %155 = add i64 %154, %150
  %156 = trunc i64 %155 to i32
  %157 = and i32 %156, 67108863
  store i32 %157, ptr %86, align 4, !tbaa !28
  %158 = lshr i64 %155, 26
  %159 = and i64 %158, 4294967295
  %160 = add i64 %130, %129
  %161 = add i64 %160, %128
  %162 = add i64 %161, %127
  %163 = add i64 %162, %126
  %164 = add i64 %163, %159
  %165 = trunc i64 %164 to i32
  %166 = and i32 %165, 67108863
  store i32 %166, ptr %93, align 8, !tbaa !29
  %167 = lshr i64 %164, 26
  %168 = and i64 %167, 4294967295
  %169 = add i64 %137, %138
  %170 = add i64 %169, %136
  %171 = add i64 %170, %135
  %172 = add i64 %171, %134
  %173 = add i64 %172, %168
  %174 = trunc i64 %173 to i32
  %175 = and i32 %174, 67108863
  store i32 %175, ptr %100, align 4, !tbaa !30
  %176 = lshr i64 %173, 26
  %177 = trunc i64 %176 to i32
  %178 = mul i32 %177, 5
  %179 = add i32 %178, %140
  store i32 %179, ptr %74, align 4, !tbaa !26
  %180 = icmp ugt i64 %72, 15
  br i1 %180, label %17, label %181

181:                                              ; preds = %66, %3
  %182 = phi i64 [ %2, %3 ], [ %72, %66 ]
  %183 = phi ptr [ %1, %3 ], [ %73, %66 ]
  %184 = icmp eq i64 %182, 0
  br i1 %184, label %190, label %185

185:                                              ; preds = %181
  %186 = and i64 %182, 3
  %187 = icmp ult i64 %182, 4
  br i1 %187, label %212, label %188

188:                                              ; preds = %185
  %189 = and i64 %182, 12
  br label %191

190:                                              ; preds = %181
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %4) #7
  ret void

191:                                              ; preds = %191, %188
  %192 = phi i64 [ 0, %188 ], [ %209, %191 ]
  %193 = phi i64 [ 0, %188 ], [ %210, %191 ]
  %194 = getelementptr inbounds i8, ptr %183, i64 %192
  %195 = load i8, ptr %194, align 1, !tbaa !19
  %196 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %192
  store i8 %195, ptr %196, align 4, !tbaa !19
  %197 = or i64 %192, 1
  %198 = getelementptr inbounds i8, ptr %183, i64 %197
  %199 = load i8, ptr %198, align 1, !tbaa !19
  %200 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %197
  store i8 %199, ptr %200, align 1, !tbaa !19
  %201 = or i64 %192, 2
  %202 = getelementptr inbounds i8, ptr %183, i64 %201
  %203 = load i8, ptr %202, align 1, !tbaa !19
  %204 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %201
  store i8 %203, ptr %204, align 2, !tbaa !19
  %205 = or i64 %192, 3
  %206 = getelementptr inbounds i8, ptr %183, i64 %205
  %207 = load i8, ptr %206, align 1, !tbaa !19
  %208 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %205
  store i8 %207, ptr %208, align 1, !tbaa !19
  %209 = add nuw nsw i64 %192, 4
  %210 = add i64 %193, 4
  %211 = icmp eq i64 %210, %189
  br i1 %211, label %212, label %191, !llvm.loop !31

212:                                              ; preds = %191, %185
  %213 = phi i64 [ 0, %185 ], [ %209, %191 ]
  %214 = icmp eq i64 %186, 0
  br i1 %214, label %224, label %215

215:                                              ; preds = %212, %215
  %216 = phi i64 [ %221, %215 ], [ %213, %212 ]
  %217 = phi i64 [ %222, %215 ], [ 0, %212 ]
  %218 = getelementptr inbounds i8, ptr %183, i64 %216
  %219 = load i8, ptr %218, align 1, !tbaa !19
  %220 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %216
  store i8 %219, ptr %220, align 1, !tbaa !19
  %221 = add nuw nsw i64 %216, 1
  %222 = add i64 %217, 1
  %223 = icmp eq i64 %222, %186
  br i1 %223, label %224, label %215, !llvm.loop !32

224:                                              ; preds = %215, %212
  %225 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 %182
  store i8 1, ptr %225, align 1, !tbaa !19
  %226 = icmp eq i64 %182, 15
  br i1 %226, label %231, label %227

227:                                              ; preds = %224
  %228 = add nuw nsw i64 %182, 1
  %229 = getelementptr i8, ptr %4, i64 %228
  %230 = xor i64 %182, 15
  call void @llvm.memset.p0.i64(ptr align 1 %229, i8 0, i64 %230, i1 false), !tbaa !19
  br label %231

231:                                              ; preds = %227, %224
  %232 = load i32, ptr %4, align 16
  %233 = getelementptr inbounds i8, ptr %4, i64 4
  %234 = load i32, ptr %233, align 4
  %235 = getelementptr inbounds i8, ptr %4, i64 8
  %236 = load i32, ptr %235, align 8
  %237 = getelementptr inbounds i8, ptr %4, i64 12
  %238 = load i32, ptr %237, align 4
  %239 = and i32 %232, 67108863
  %240 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %241 = load i32, ptr %240, align 4, !tbaa !26
  %242 = add i32 %241, %239
  %243 = zext i32 %234 to i64
  %244 = shl nuw i64 %243, 32
  %245 = zext i32 %232 to i64
  %246 = or i64 %244, %245
  %247 = lshr i64 %246, 26
  %248 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 10
  %249 = load i32, ptr %248, align 8, !tbaa !27
  %250 = trunc i64 %247 to i32
  %251 = and i32 %250, 67108863
  %252 = add i32 %251, %249
  %253 = zext i32 %236 to i64
  %254 = shl nuw i64 %253, 32
  %255 = or i64 %254, %243
  %256 = lshr i64 %255, 20
  %257 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 11
  %258 = load i32, ptr %257, align 4, !tbaa !28
  %259 = trunc i64 %256 to i32
  %260 = and i32 %259, 67108863
  %261 = add i32 %260, %258
  %262 = zext i32 %238 to i64
  %263 = shl nuw i64 %262, 32
  %264 = or i64 %263, %253
  %265 = lshr i64 %264, 14
  %266 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 12
  %267 = load i32, ptr %266, align 8, !tbaa !29
  %268 = trunc i64 %265 to i32
  %269 = and i32 %268, 67108863
  %270 = add i32 %267, %269
  %271 = lshr i32 %238, 8
  %272 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  %273 = load i32, ptr %272, align 4, !tbaa !30
  %274 = add i32 %273, %271
  br label %66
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
  %14 = load i32, ptr %13, align 4, !tbaa !26
  %15 = lshr i32 %14, 26
  %16 = and i32 %14, 67108863
  %17 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 10
  %18 = load i32, ptr %17, align 8, !tbaa !27
  %19 = add i32 %18, %15
  %20 = lshr i32 %19, 26
  %21 = and i32 %19, 67108863
  %22 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 11
  %23 = load i32, ptr %22, align 4, !tbaa !28
  %24 = add i32 %23, %20
  %25 = lshr i32 %24, 26
  %26 = and i32 %24, 67108863
  %27 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 12
  %28 = load i32, ptr %27, align 8, !tbaa !29
  %29 = add i32 %28, %25
  %30 = lshr i32 %29, 26
  %31 = and i32 %29, 67108863
  %32 = getelementptr inbounds %struct.poly1305_state_st, ptr %6, i64 0, i32 13
  %33 = load i32, ptr %32, align 4, !tbaa !30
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
  store i32 %55, ptr %13, align 4, !tbaa !26
  %56 = and i32 %49, %21
  %57 = and i32 %53, %41
  %58 = or i32 %56, %57
  store i32 %58, ptr %17, align 8, !tbaa !27
  %59 = and i32 %49, %26
  %60 = and i32 %53, %43
  %61 = or i32 %59, %60
  store i32 %61, ptr %22, align 4, !tbaa !28
  %62 = and i32 %49, %31
  %63 = and i32 %53, %45
  %64 = or i32 %62, %63
  store i32 %64, ptr %27, align 8, !tbaa !29
  %65 = and i32 %49, %36
  %66 = and i32 %51, %48
  %67 = or i32 %66, %65
  store i32 %67, ptr %32, align 4, !tbaa !30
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
  call void @llvm.lifetime.start.p0(i64 512, ptr nonnull %1) #7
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
  call void @llvm.lifetime.end.p0(i64 512, ptr nonnull %1) #7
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
  br i1 %57, label %37, label %38, !llvm.loop !33
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #5

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #5

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #7 = { nounwind }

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
!26 = !{!5, !6, i64 36}
!27 = !{!5, !6, i64 40}
!28 = !{!5, !6, i64 44}
!29 = !{!5, !6, i64 48}
!30 = !{!5, !6, i64 52}
!31 = distinct !{!31, !23}
!32 = distinct !{!32, !21}
!33 = distinct !{!33, !23}

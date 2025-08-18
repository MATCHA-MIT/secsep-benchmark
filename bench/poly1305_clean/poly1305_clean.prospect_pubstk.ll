; ModuleID = 'src/bench/bench_poly1305_clean.c'
source_filename = "src/bench/bench_poly1305_clean.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.poly1305_state_st = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [16 x i8], i64, [16 x i8] }

@key = dso_local global [32 x i8] c"\00\01\02\03\04\05\06\07\08\09\0A\0B\0C\0D\0E\0F\10\11\12\13\14\15\16\17\18\19\1A\1B\1C\1D\1E\1F", section ".secsep.secret", align 16
@message = dso_local global [2048 x i8] c"$\8A\C3\10\85\B6\C2\AD\AA\A3\82Y\A0\D7\19,\\5\D1\BBN\F3\9A\D9L8\D1\C8$y\E2\DD!Y\A0w\02K\05\89\BC\8A \10\1BPo\0A\1A\D0\BB\ABv\E8:\83\F1\B9K\E6\BE\AEt\E8t\CA\B6\92\C5\96:uCkwa!\EC\9Fb9\9A>f\B2\D2'\07\DA\E8\193\B6'\7F<\85\16\BC\BE&\DB\BD\86\F3s\10=|\F4\CA\D1\88\8C\95!\18\FB\FB\D0\D7\B4\BE\DCJ\E4\93j\FF\91\15~z\A4|TD.\A7\8Dj\C2Q\D3$\A0\FB\E4\9D\89\CC5!\B6m\16\E9\C6j7\09\89NN\B0\A4\EE\DCJ\E1\94h\E6k\81\F2q5\1B\1D\92\1E\A5Q\04z\BC\C6\B8z\90\1F\DE}\B7\9F\A1\81\8C\113m\BC\07$J@\EB\14\CFw\BD\E3^x\AE\9A\D7\D3\F5~\D7\E7\F29&\C9\17/\82\D7v\84\EA^\D7\D7N\BCo\14+\99p6\BC\B7\CC\E8\DF\1B\BC\0D[5\A4e\09\C9T\FC\94i\D2\14\D6#\8F\16l\BF\87!V\B4\C4\1Dz\ACYB\CF\FB\17P#\07\82R\A3\F3n1\\]L\E0\E3\99(\A0\18%(b\BE\CA\CE\F9j\19\F0;\DC\F4muXB\99\D1\F8\B0<\01i\E9\E4\07\D97\14[^P$\13\9Ep\22\A1\97\8F\11O$\CD\FA#x\0A\11\975\C4\1D\A8\FBu\9B\BB?\02\\n\C3\0Eln\9B\CE\86\15\BEh\E3\92\FC\E5\9F\D2j\8Ejl\C5\C6\06\E3\84\81\16\E4\D0\1D)VZ\1F\AC\FBRKm)d;\82n\EE\1EB\86\9F\C7m\F2)\DDy\B3\9A+\1D\F2\8B\B35\C3\A5\F1Z\85]\01!\E4\A6\DA4\B5\E4\D5\B7\B5\D5tj\03\EC\FFp\81\1E\15\16\FC\EC\1B\F7F.\88v\A2\D2\17\10\AA\16\8Cx\F4Zj\15\01YP\E2!\DA\85\D3\EC\82*\D6\D0\A6\93\1B%\A0k{\B5\F3\C1\0B\B3l\D4\D6G\F9V\19\82\FD\E9\81\8D\E5\D4\BF\8D\B7\F8lS\B4\FF\14\92\8A\C1_y\02;a\86\1Es\E4B\16T\0B\B3\02\157p\DA%3\DE\97\95%*\B5\FBw\AD\92L\938\C8\14L#\D4\C9\0D\AB\9A\18\FE\AC\1A\15t\D4T^\145\EB@^lLC\9F\C7$\FC\E9\92\AE\85\BA\DF4[\AD\16\D8_\BD3\8F\04C7\03aGT\D0\E7\E5LL\CD\E2g\05\87\D5.\CF\B5\A7\0A\14\A5\01\BA\CCrw\22d\991\D8Q[\13\D0 \A7\8EQ\1F\E16\D4_\BF\97\F9\C7\F6\89\FC\C6w\CF\B3h7#\87\83P\FF\E9\D0\810\CCnV{ay\E0\1B~\B2\B3\BB\CF\08s\E10\8E\EC\01\8E\DE\B8\CC\E9F3\8E\15\D5\BFh\C7\19\16\A8:\995\809\EF\07\1E\00\95F\A2\DF\93hy\DF\FB\BA9z\93\92]\22\9AF\9F\D1}q\B7\F5$\E0:0\DAn\E9'T/\8B6\9B\EDG4\FE%\DB\D6=$\FF\D2\A2\22\F5\F8Ou\D8X\AB\98\9B\E9%\AFW\0A\D6\D4[\D2\8C\E6\1BQ9\E1\DD/\0Bw\95\FE\07.n\83\AC\BB^{wzp\C6A\E4\CA\B2\AF@\EE\D6\9A\BC3L\D2p<2s O\ACX\0Cj=f\80B~_}\05\1E\83\80\A5?\93\A1\80\F4Un\CE\A4S\0B\9A-YH\DA\D6=A[ht\F6\B9\0Ev}m&[\E8cQ\B5;\A6\90x\0B\B5|!\B5t\18\C5\B9uY\E8@\C6\82W\F89\E7X:K\F7\C7d\\Y\87\D4\0C\C1\BAy\A2\18\C3^\DF\AC\DA\BEX\1D\95\0EK\B7\A4\81\EB\E6Ma\D0\0Eu\B1\F2_\1C\E5\F5F#4\A5\B9\03\8Aiz\A0\93z?\80\17\E0],\9C\05\DC\B0\\\0B\02P\8D\EAa\9B\13\7FTD\B6\F0\88\EB<\B2\C6g\88\F8\8A\FD\FB\BA\8F\AA\1CI\04\85bL\88\AE\11\E5sG\A6v\90.uS\F0V\18\84\93 \9B\DB\B3\0A\CCc\C9\E4\1E\16\A9\D6\C0\09AkR\0Av\BA8\F5v(\17\0CCbk\\\B4ay\DC[\F6]\E8e\08_\84\BFt\1C\22?\BEGM-\19\D8\F49\14\FB\D6XcQ\08\9Es\BA\BF4O\98\8Byc\FEDR\84W\D7\AA\D3\C5d\F6\BC\BD\0Dw*L\9F\D3(\E6\02-\1C|\9F\86ro\8DZ#y}0\9C\0Fe:\B1\AChx3\EB'\00\F1V)`b\A8\B3w\07\8FE\F6\B6\8C=\07\CA\E1\91;\A8\D5\A6\F9\BFu%\A3C\9E\B92\D4\CE\FCK\F8\E1\B0{H\CA\13\EC\E3f\CB\C3\E08\89\15\91]\17WGQ\03\A9\E9EN~cU\DE-j\CB\F4q\0F\9Ac\E4\F6\D3\CDp\C2\D6\FC\A8\8D\D8\A1DH\FD\B6<\E95\0F\DA\AF\BE\0B\8B\D1\C5\D3\07\DA\E7m\FE\D7\99\AE\F2\D8\F2=V\08\D3}\130\DD8\B9H`\90]\BE\EB\F7\8D{s\18\B7\D4*\ED@\D3\F9\89\9E\9FB\0C\BD\92\A6\EE\AE0&\F7rV\94\E0\E4\BE\E0\16\BA4o\ED,!\17+\DBJF\1C\EB\E0\CF\E3\8EvdR&\AC\12z%\9C\192d\D75\CE\8C\8AW\E1}\D3\F0W\9E.\86\DC)Z\D1\F4[\A2\D8]\B3PD\DAa\F7\D4\01'K1\EE\FB\EB4\E8\D2\AEYn\9BEA\AA\E1\17\BD\AC^\D0\B3$\C2\059\C2|\07\A4\11\D5(\8B\0B_o\A1n\9A}\F8]\C3\19\FAkq\CD\08\A8Y\C0j?{\02\89\E1u\0A\DB\F1\82\F9u\0F\EA\96\FE\A5\ABz\A3G3@`|\D7\ED,boS\82I\1C&\D5\D5\BE\A6\14\01\DE\E71\9C\94\D4\18\F2\97\E6\1C\EA\C8\F2X\EE\8C#\83\1B\DA\08\15\91\F5\A9\18\E9hUwM\DE\DF\FCQ\E5\B1\80\F1\97\18\06\D4/\C33\02\0BsJ\EBE\AD\B0\BCG2]\0C\EA_g\13\A7\86U\80\22\AF\C3\9DW8\92\AA65\EF\BF\D8\BC\B1\1CW\F3\06\C7!F\AF\E8\B4S\88\12\\\B7\BF\9E\CF\96Z{\A4\F7h\C7{\E3fG\0D\CD\CF!K\7FjZ\94`\EDO\E4J\E5Y\D8^/\DC \94\DE\83\FF\F1.\A8\80M\B1!\\L\A8e\87\1B\DD\7F\8E\F3*\B7\99\BF\92?\FB\02\C1\DE\D7\D1)\BE\AD\ADF\C5\ED\A3\1A\B1\A6\F4=\A0^\A0\8B\FF\7F\FA\88\D8\96cS\D0\180U\8C9\B90\B0\1D\17^Cq$\D8\ED\D0\D2i\8F\D8\93/+,\9B\14tnR\87\9CW\A3\95S\81P\F3\90&O\00\E6\0DG\07\11 /A\94I\9F\F7\907\CA\98\85\DC\8Di_}\91z0\86\CA\88\E8\F8\D0$>\FE\E0\93\02\CF9\E09\EB|\C8\DD\19\D2\81 \D5\FES;W'\CD9\131\81\C7)\CAo\90\A0\15\ED0\BEvh\D5\CB^\CC3\A5>\E6\9B\F7\D1\A5\EC\BD\B1S\807C\C6\AD\AA\AB\D3k\F8N[\E3\8D?\04\A5\D5\DB\FDg\BD\CD;\17ne\BD\13\91\AD\E7u\CC2\CEC\A8G\FBlg*?\E9z]@\81\C4\98iY\EC_\B8\98\F4*\93\97\BA+>\C2\C1\01\8F\8Dv\D0W\F26k\D0\E4FU\14\ADe`\C5\99fO\B8V!\FEw\1E\00\F4=9\B5\91\B2\A6\A3!\10\0FM\1E\F2:7mZ\E3\EE\ED\BF\E2=\A7=\FF\0E\E4\D1k4\EB\DD\D8\F5\F0S\DB\98$\10_\C70\0D\BE\E7\EAj\F5k\11#\19\E3\E2\15\A0\FCy\AE\94okR'E>\C7\FC\AF\17\CFvQ\F7\14\99\A5\0D\81\22\14\04\D5\F1)\ACP\EAu(\FF\0E\00i\ECJ\B8\AC\B7\91\9D\81t\9A\B3z\87\0C^\F2\CCZ\15\CF\96p\9D<e\B4\AD\DCw\E7AhG\16\0B\CA\BB\94\EA67~\0E\F7\1B\E8\0B\\\C5>\FF\D5DH\88\04J55t\C7,\92K\BA*\8BN\83T\18\8E\BF\ED", section ".secsep.secret", align 16
@benchmark.state = internal global %struct.poly1305_state_st zeroinitializer, section ".secsep.secret", align 8
@benchmark.out = internal global [16 x i8] zeroinitializer, section ".secsep.secret", align 16
@poly1305_update.mp = internal unnamed_addr global [16 x i8] zeroinitializer, section ".secsep.secret", align 16

; Function Attrs: mustprogress nofree noinline nosync nounwind willreturn memory(readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_poly1305_init(ptr nocapture noundef %0, ptr nocapture noundef readonly %1) local_unnamed_addr #0 {
  %3 = load i32, ptr %1, align 1
  %4 = getelementptr inbounds i8, ptr %1, i64 4
  %5 = load i32, ptr %4, align 1
  %6 = getelementptr inbounds i8, ptr %1, i64 8
  %7 = load i32, ptr %6, align 1
  %8 = getelementptr inbounds i8, ptr %1, i64 12
  %9 = load i32, ptr %8, align 1
  %10 = and i32 %3, 67108863
  store i32 %10, ptr %0, align 8, !tbaa !4
  %11 = call i32 @llvm.fshl.i32(i32 %5, i32 %3, i32 6)
  %12 = and i32 %11, 67108611
  %13 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 1
  store i32 %12, ptr %13, align 4, !tbaa !10
  %14 = call i32 @llvm.fshl.i32(i32 %7, i32 %5, i32 12)
  %15 = and i32 %14, 67092735
  %16 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 2
  store i32 %15, ptr %16, align 8, !tbaa !11
  %17 = call i32 @llvm.fshl.i32(i32 %9, i32 %7, i32 18)
  %18 = and i32 %17, 66076671
  %19 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 3
  store i32 %18, ptr %19, align 4, !tbaa !12
  %20 = lshr i32 %9, 8
  %21 = and i32 %20, 1048575
  %22 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 4
  store i32 %21, ptr %22, align 8, !tbaa !13
  %23 = mul nuw nsw i32 %12, 5
  %24 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 5
  store i32 %23, ptr %24, align 4, !tbaa !14
  %25 = mul nuw nsw i32 %15, 5
  %26 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 6
  store i32 %25, ptr %26, align 8, !tbaa !15
  %27 = mul nuw nsw i32 %18, 5
  %28 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 7
  store i32 %27, ptr %28, align 4, !tbaa !16
  %29 = mul nuw nsw i32 %21, 5
  %30 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 8
  store i32 %29, ptr %30, align 8, !tbaa !17
  %31 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %32 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 15
  store i64 0, ptr %32, align 8, !tbaa !18
  %33 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16
  %34 = getelementptr inbounds i8, ptr %1, i64 16
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %31, i8 0, i64 20, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %33, ptr noundef nonnull align 1 dereferenceable(16) %34, i64 16, i1 false)
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_poly1305_update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #1 {
  %4 = icmp eq i64 %2, 0
  br i1 %4, label %122, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 15
  %7 = load i64, ptr %6, align 8, !tbaa !18
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %71, label %9

9:                                                ; preds = %5
  %10 = sub i64 16, %7
  %11 = call i64 @llvm.umin.i64(i64 %10, i64 %2)
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %63, label %13

13:                                               ; preds = %9
  %14 = and i64 %11, 3
  %15 = icmp ult i64 %11, 4
  br i1 %15, label %47, label %16

16:                                               ; preds = %13
  %17 = and i64 %11, -4
  br label %18

18:                                               ; preds = %18, %16
  %19 = phi i64 [ 0, %16 ], [ %44, %18 ]
  %20 = phi i64 [ 0, %16 ], [ %45, %18 ]
  %21 = getelementptr inbounds i8, ptr %1, i64 %19
  %22 = load i8, ptr %21, align 1, !tbaa !19
  %23 = load i64, ptr %6, align 8, !tbaa !18
  %24 = add i64 %23, %19
  %25 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %24
  store i8 %22, ptr %25, align 1, !tbaa !19
  %26 = or i64 %19, 1
  %27 = getelementptr inbounds i8, ptr %1, i64 %26
  %28 = load i8, ptr %27, align 1, !tbaa !19
  %29 = load i64, ptr %6, align 8, !tbaa !18
  %30 = add i64 %29, %26
  %31 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %30
  store i8 %28, ptr %31, align 1, !tbaa !19
  %32 = or i64 %19, 2
  %33 = getelementptr inbounds i8, ptr %1, i64 %32
  %34 = load i8, ptr %33, align 1, !tbaa !19
  %35 = load i64, ptr %6, align 8, !tbaa !18
  %36 = add i64 %35, %32
  %37 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %36
  store i8 %34, ptr %37, align 1, !tbaa !19
  %38 = or i64 %19, 3
  %39 = getelementptr inbounds i8, ptr %1, i64 %38
  %40 = load i8, ptr %39, align 1, !tbaa !19
  %41 = load i64, ptr %6, align 8, !tbaa !18
  %42 = add i64 %41, %38
  %43 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %42
  store i8 %40, ptr %43, align 1, !tbaa !19
  %44 = add nuw i64 %19, 4
  %45 = add i64 %20, 4
  %46 = icmp eq i64 %45, %17
  br i1 %46, label %47, label %18, !llvm.loop !20

47:                                               ; preds = %18, %13
  %48 = phi i64 [ 0, %13 ], [ %44, %18 ]
  %49 = icmp eq i64 %14, 0
  br i1 %49, label %61, label %50

50:                                               ; preds = %47, %50
  %51 = phi i64 [ %58, %50 ], [ %48, %47 ]
  %52 = phi i64 [ %59, %50 ], [ 0, %47 ]
  %53 = getelementptr inbounds i8, ptr %1, i64 %51
  %54 = load i8, ptr %53, align 1, !tbaa !19
  %55 = load i64, ptr %6, align 8, !tbaa !18
  %56 = add i64 %55, %51
  %57 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %56
  store i8 %54, ptr %57, align 1, !tbaa !19
  %58 = add nuw i64 %51, 1
  %59 = add i64 %52, 1
  %60 = icmp eq i64 %59, %14
  br i1 %60, label %61, label %50, !llvm.loop !22

61:                                               ; preds = %50, %47
  %62 = load i64, ptr %6, align 8, !tbaa !18
  br label %63

63:                                               ; preds = %61, %9
  %64 = phi i64 [ %62, %61 ], [ %7, %9 ]
  %65 = add i64 %64, %11
  store i64 %65, ptr %6, align 8, !tbaa !18
  %66 = sub i64 %2, %11
  %67 = getelementptr inbounds i8, ptr %1, i64 %11
  %68 = icmp eq i64 %65, 16
  br i1 %68, label %69, label %71

69:                                               ; preds = %63
  %70 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14
  call fastcc void @poly1305_update(ptr noundef nonnull %0, ptr noundef nonnull %70, i64 noundef 16)
  store i64 0, ptr %6, align 8, !tbaa !18
  br label %71

71:                                               ; preds = %63, %69, %5
  %72 = phi i64 [ %2, %5 ], [ %66, %69 ], [ %66, %63 ]
  %73 = phi ptr [ %1, %5 ], [ %67, %69 ], [ %67, %63 ]
  %74 = icmp ugt i64 %72, 15
  br i1 %74, label %75, label %79

75:                                               ; preds = %71
  %76 = and i64 %72, -16
  call fastcc void @poly1305_update(ptr noundef nonnull %0, ptr noundef %73, i64 noundef %76)
  %77 = getelementptr inbounds i8, ptr %73, i64 %76
  %78 = and i64 %72, 15
  br label %79

79:                                               ; preds = %75, %71
  %80 = phi i64 [ %78, %75 ], [ %72, %71 ]
  %81 = phi ptr [ %77, %75 ], [ %73, %71 ]
  %82 = icmp eq i64 %80, 0
  br i1 %82, label %122, label %83

83:                                               ; preds = %79
  %84 = and i64 %80, 3
  %85 = icmp ult i64 %80, 4
  br i1 %85, label %109, label %86

86:                                               ; preds = %83
  %87 = and i64 %80, 12
  br label %88

88:                                               ; preds = %88, %86
  %89 = phi i64 [ 0, %86 ], [ %106, %88 ]
  %90 = phi i64 [ 0, %86 ], [ %107, %88 ]
  %91 = getelementptr inbounds i8, ptr %81, i64 %89
  %92 = load i8, ptr %91, align 1, !tbaa !19
  %93 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %89
  store i8 %92, ptr %93, align 1, !tbaa !19
  %94 = or i64 %89, 1
  %95 = getelementptr inbounds i8, ptr %81, i64 %94
  %96 = load i8, ptr %95, align 1, !tbaa !19
  %97 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %94
  store i8 %96, ptr %97, align 1, !tbaa !19
  %98 = or i64 %89, 2
  %99 = getelementptr inbounds i8, ptr %81, i64 %98
  %100 = load i8, ptr %99, align 1, !tbaa !19
  %101 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %98
  store i8 %100, ptr %101, align 1, !tbaa !19
  %102 = or i64 %89, 3
  %103 = getelementptr inbounds i8, ptr %81, i64 %102
  %104 = load i8, ptr %103, align 1, !tbaa !19
  %105 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %102
  store i8 %104, ptr %105, align 1, !tbaa !19
  %106 = add nuw nsw i64 %89, 4
  %107 = add i64 %90, 4
  %108 = icmp eq i64 %107, %87
  br i1 %108, label %109, label %88, !llvm.loop !24

109:                                              ; preds = %88, %83
  %110 = phi i64 [ 0, %83 ], [ %106, %88 ]
  %111 = icmp eq i64 %84, 0
  br i1 %111, label %121, label %112

112:                                              ; preds = %109, %112
  %113 = phi i64 [ %118, %112 ], [ %110, %109 ]
  %114 = phi i64 [ %119, %112 ], [ 0, %109 ]
  %115 = getelementptr inbounds i8, ptr %81, i64 %113
  %116 = load i8, ptr %115, align 1, !tbaa !19
  %117 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14, i64 %113
  store i8 %116, ptr %117, align 1, !tbaa !19
  %118 = add nuw nsw i64 %113, 1
  %119 = add i64 %114, 1
  %120 = icmp eq i64 %119, %84
  br i1 %120, label %121, label %112, !llvm.loop !25

121:                                              ; preds = %112, %109
  store i64 %80, ptr %6, align 8, !tbaa !18
  br label %122

122:                                              ; preds = %3, %121, %79
  ret void
}

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define internal fastcc void @poly1305_update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) unnamed_addr #2 {
  %4 = icmp ugt i64 %2, 15
  br i1 %4, label %5, label %48

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %7 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  br label %8

8:                                                ; preds = %5, %8
  %9 = phi i64 [ %2, %5 ], [ %19, %8 ]
  %10 = phi ptr [ %1, %5 ], [ %18, %8 ]
  %11 = load i32, ptr %10, align 1
  %12 = getelementptr inbounds i8, ptr %10, i64 4
  %13 = load i32, ptr %12, align 1
  %14 = getelementptr inbounds i8, ptr %10, i64 8
  %15 = load i32, ptr %14, align 1
  %16 = getelementptr inbounds i8, ptr %10, i64 12
  %17 = load i32, ptr %16, align 1
  %18 = getelementptr inbounds i8, ptr %10, i64 16
  %19 = add i64 %9, -16
  %20 = zext i32 %13 to i64
  %21 = shl nuw i64 %20, 32
  %22 = zext i32 %11 to i64
  %23 = or i64 %21, %22
  %24 = lshr i64 %23, 26
  %25 = trunc i64 %24 to i32
  %26 = zext i32 %15 to i64
  %27 = shl nuw i64 %26, 32
  %28 = or i64 %27, %20
  %29 = lshr i64 %28, 20
  %30 = trunc i64 %29 to i32
  %31 = zext i32 %17 to i64
  %32 = shl nuw i64 %31, 32
  %33 = or i64 %32, %26
  %34 = lshr i64 %33, 14
  %35 = trunc i64 %34 to i32
  %36 = load <4 x i32>, ptr %6, align 4, !tbaa !26
  %37 = insertelement <4 x i32> poison, i32 %11, i64 0
  %38 = insertelement <4 x i32> %37, i32 %25, i64 1
  %39 = insertelement <4 x i32> %38, i32 %30, i64 2
  %40 = insertelement <4 x i32> %39, i32 %35, i64 3
  %41 = and <4 x i32> %40, <i32 67108863, i32 67108863, i32 67108863, i32 67108863>
  %42 = add <4 x i32> %36, %41
  store <4 x i32> %42, ptr %6, align 4, !tbaa !26
  %43 = lshr i32 %17, 8
  %44 = or i32 %43, 16777216
  %45 = load i32, ptr %7, align 4, !tbaa !27
  %46 = add i32 %44, %45
  store i32 %46, ptr %7, align 4, !tbaa !27
  call fastcc void @poly1305_donna_mul(ptr noundef %0)
  %47 = icmp ugt i64 %19, 15
  br i1 %47, label %8, label %48, !llvm.loop !28

48:                                               ; preds = %8, %3
  %49 = phi ptr [ %1, %3 ], [ %18, %8 ]
  %50 = phi i64 [ %2, %3 ], [ %19, %8 ]
  %51 = icmp eq i64 %50, 0
  br i1 %51, label %114, label %52

52:                                               ; preds = %48
  %53 = icmp ult i64 %50, 8
  br i1 %53, label %65, label %54

54:                                               ; preds = %52
  %55 = and i64 %50, 8
  br label %56

56:                                               ; preds = %56, %54
  %57 = phi i64 [ 0, %54 ], [ %61, %56 ]
  %58 = getelementptr inbounds i8, ptr %49, i64 %57
  %59 = load <8 x i8>, ptr %58, align 1, !tbaa !19
  %60 = getelementptr inbounds [16 x i8], ptr @poly1305_update.mp, i64 0, i64 %57
  store <8 x i8> %59, ptr %60, align 8, !tbaa !19
  %61 = add nuw i64 %57, 8
  %62 = icmp eq i64 %61, %55
  br i1 %62, label %63, label %56, !llvm.loop !29

63:                                               ; preds = %56
  %64 = icmp eq i64 %50, %55
  br i1 %64, label %74, label %65

65:                                               ; preds = %52, %63
  %66 = phi i64 [ 0, %52 ], [ %55, %63 ]
  br label %67

67:                                               ; preds = %65, %67
  %68 = phi i64 [ %72, %67 ], [ %66, %65 ]
  %69 = getelementptr inbounds i8, ptr %49, i64 %68
  %70 = load i8, ptr %69, align 1, !tbaa !19
  %71 = getelementptr inbounds [16 x i8], ptr @poly1305_update.mp, i64 0, i64 %68
  store i8 %70, ptr %71, align 1, !tbaa !19
  %72 = add nuw i64 %68, 1
  %73 = icmp eq i64 %72, %50
  br i1 %73, label %74, label %67, !llvm.loop !32

74:                                               ; preds = %67, %63
  %75 = getelementptr inbounds [16 x i8], ptr @poly1305_update.mp, i64 0, i64 %50
  store i8 1, ptr %75, align 1, !tbaa !19
  %76 = icmp eq i64 %50, 15
  br i1 %76, label %81, label %77

77:                                               ; preds = %74
  %78 = add nuw nsw i64 %50, 1
  %79 = getelementptr i8, ptr @poly1305_update.mp, i64 %78
  %80 = xor i64 %50, 15
  call void @llvm.memset.p0.i64(ptr align 1 %79, i8 0, i64 %80, i1 false), !tbaa !19
  br label %81

81:                                               ; preds = %77, %74
  %82 = load i32, ptr @poly1305_update.mp, align 16
  %83 = load i32, ptr getelementptr inbounds ([16 x i8], ptr @poly1305_update.mp, i64 0, i64 4), align 4
  %84 = load i32, ptr getelementptr inbounds ([16 x i8], ptr @poly1305_update.mp, i64 0, i64 8), align 8
  %85 = load i32, ptr getelementptr inbounds ([16 x i8], ptr @poly1305_update.mp, i64 0, i64 12), align 4
  %86 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %87 = zext i32 %83 to i64
  %88 = shl nuw i64 %87, 32
  %89 = zext i32 %82 to i64
  %90 = or i64 %88, %89
  %91 = lshr i64 %90, 26
  %92 = trunc i64 %91 to i32
  %93 = zext i32 %84 to i64
  %94 = shl nuw i64 %93, 32
  %95 = or i64 %94, %87
  %96 = lshr i64 %95, 20
  %97 = trunc i64 %96 to i32
  %98 = zext i32 %85 to i64
  %99 = shl nuw i64 %98, 32
  %100 = or i64 %99, %93
  %101 = lshr i64 %100, 14
  %102 = trunc i64 %101 to i32
  %103 = load <4 x i32>, ptr %86, align 4, !tbaa !26
  %104 = insertelement <4 x i32> poison, i32 %82, i64 0
  %105 = insertelement <4 x i32> %104, i32 %92, i64 1
  %106 = insertelement <4 x i32> %105, i32 %97, i64 2
  %107 = insertelement <4 x i32> %106, i32 %102, i64 3
  %108 = and <4 x i32> %107, <i32 67108863, i32 67108863, i32 67108863, i32 67108863>
  %109 = add <4 x i32> %103, %108
  store <4 x i32> %109, ptr %86, align 4, !tbaa !26
  %110 = lshr i32 %85, 8
  %111 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  %112 = load i32, ptr %111, align 4, !tbaa !27
  %113 = add i32 %112, %110
  store i32 %113, ptr %111, align 4, !tbaa !27
  call fastcc void @poly1305_donna_mul(ptr noundef %0)
  br label %114

114:                                              ; preds = %48, %81
  ret void
}

; Function Attrs: nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_poly1305_finish(ptr nocapture noundef %0, ptr nocapture noundef writeonly %1) local_unnamed_addr #1 {
  %3 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 15
  %4 = load i64, ptr %3, align 8, !tbaa !18
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %8, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 14
  call fastcc void @poly1305_update(ptr noundef nonnull %0, ptr noundef nonnull %7, i64 noundef %4)
  br label %8

8:                                                ; preds = %6, %2
  %9 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %10 = load i32, ptr %9, align 4, !tbaa !33
  %11 = lshr i32 %10, 26
  %12 = and i32 %10, 67108863
  %13 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 10
  %14 = load i32, ptr %13, align 8, !tbaa !34
  %15 = add i32 %14, %11
  %16 = lshr i32 %15, 26
  %17 = and i32 %15, 67108863
  %18 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 11
  %19 = load i32, ptr %18, align 4, !tbaa !35
  %20 = add i32 %19, %16
  %21 = lshr i32 %20, 26
  %22 = and i32 %20, 67108863
  %23 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 12
  %24 = load i32, ptr %23, align 8, !tbaa !36
  %25 = add i32 %24, %21
  %26 = lshr i32 %25, 26
  %27 = and i32 %25, 67108863
  %28 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 13
  %29 = load i32, ptr %28, align 4, !tbaa !27
  %30 = add i32 %29, %26
  %31 = lshr i32 %30, 26
  %32 = and i32 %30, 67108863
  %33 = mul nuw nsw i32 %31, 5
  %34 = add nuw nsw i32 %33, %12
  %35 = add nuw nsw i32 %34, 5
  %36 = lshr i32 %35, 26
  %37 = and i32 %35, 67108863
  %38 = add nuw nsw i32 %36, %17
  %39 = lshr i32 %38, 26
  %40 = and i32 %38, 67108863
  %41 = add nuw nsw i32 %39, %22
  %42 = lshr i32 %41, 26
  %43 = and i32 %41, 67108863
  %44 = add nuw nsw i32 %42, %27
  %45 = lshr i32 %44, 26
  %46 = and i32 %44, 67108863
  %47 = or i32 %30, -67108864
  %48 = add nsw i32 %47, %45
  %49 = ashr i32 %48, 31
  %50 = lshr i32 %48, 31
  %51 = add nsw i32 %50, -1
  %52 = and i32 %49, %34
  %53 = and i32 %51, %37
  %54 = or i32 %53, %52
  store i32 %54, ptr %9, align 4, !tbaa !33
  %55 = and i32 %49, %17
  %56 = and i32 %51, %40
  %57 = or i32 %56, %55
  store i32 %57, ptr %13, align 8, !tbaa !34
  %58 = and i32 %49, %22
  %59 = and i32 %51, %43
  %60 = or i32 %59, %58
  store i32 %60, ptr %18, align 4, !tbaa !35
  %61 = and i32 %49, %27
  %62 = and i32 %51, %46
  %63 = or i32 %62, %61
  store i32 %63, ptr %23, align 8, !tbaa !36
  %64 = and i32 %49, %32
  %65 = and i32 %51, %48
  %66 = or i32 %65, %64
  store i32 %66, ptr %28, align 4, !tbaa !27
  %67 = shl i32 %57, 26
  %68 = or i32 %67, %54
  %69 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16
  %70 = load i32, ptr %69, align 1
  %71 = add i32 %70, %68
  %72 = icmp ult i32 %71, %70
  %73 = lshr i32 %57, 6
  %74 = shl i32 %60, 20
  %75 = or i32 %73, %74
  %76 = zext i32 %75 to i64
  %77 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16, i64 4
  %78 = load i32, ptr %77, align 1
  %79 = zext i32 %78 to i64
  %80 = add nuw nsw i64 %79, %76
  %81 = lshr i32 %60, 12
  %82 = shl i32 %63, 14
  %83 = or i32 %81, %82
  %84 = zext i32 %83 to i64
  %85 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16, i64 8
  %86 = load i32, ptr %85, align 1
  %87 = zext i32 %86 to i64
  %88 = add nuw nsw i64 %87, %84
  %89 = lshr i32 %63, 18
  %90 = shl i32 %66, 8
  %91 = or i32 %89, %90
  %92 = zext i32 %91 to i64
  %93 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16, i64 12
  %94 = load i32, ptr %93, align 1
  %95 = zext i32 %94 to i64
  %96 = add nuw nsw i64 %95, %92
  store i32 %71, ptr %1, align 1
  %97 = zext i1 %72 to i64
  %98 = add nuw nsw i64 %80, %97
  %99 = getelementptr inbounds i8, ptr %1, i64 4
  %100 = trunc i64 %98 to i32
  store i32 %100, ptr %99, align 1
  %101 = lshr i64 %98, 32
  %102 = add nuw nsw i64 %88, %101
  %103 = getelementptr inbounds i8, ptr %1, i64 8
  %104 = trunc i64 %102 to i32
  store i32 %104, ptr %103, align 1
  %105 = lshr i64 %102, 32
  %106 = add nuw nsw i64 %96, %105
  %107 = getelementptr inbounds i8, ptr %1, i64 12
  %108 = trunc i64 %106 to i32
  store i32 %108, ptr %107, align 1
  ret void
}

; Function Attrs: nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @benchmark() local_unnamed_addr #3 {
  call void @CRYPTO_poly1305_init(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @message, i64 noundef 13)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @benchmark.out)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @message, i64 noundef 17)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @benchmark.out)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @message, i64 noundef 16)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @benchmark.out)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @message, i64 noundef 32)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @benchmark.out)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @message, i64 noundef 2048)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @benchmark.out)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @message, i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 1), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 2), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 3), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 4), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 5), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 6), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 7), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 8), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 9), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 10), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 11), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 12), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 13), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 14), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull @benchmark.state, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 15), i64 noundef 1)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull @benchmark.state, ptr noundef nonnull @benchmark.out)
  ret void
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #4 {
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  call void @benchmark()
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #5

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none)
define internal fastcc void @poly1305_donna_mul(ptr nocapture noundef %0) unnamed_addr #6 {
  %2 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 9
  %3 = load i32, ptr %2, align 4, !tbaa !33
  %4 = load i32, ptr %0, align 8, !tbaa !4
  %5 = zext i32 %3 to i64
  %6 = zext i32 %4 to i64
  %7 = mul nuw i64 %6, %5
  %8 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 10
  %9 = load i32, ptr %8, align 8, !tbaa !34
  %10 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 8
  %11 = load i32, ptr %10, align 8, !tbaa !17
  %12 = zext i32 %9 to i64
  %13 = zext i32 %11 to i64
  %14 = mul nuw i64 %13, %12
  %15 = add i64 %14, %7
  %16 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 11
  %17 = load i32, ptr %16, align 4, !tbaa !35
  %18 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 7
  %19 = load i32, ptr %18, align 4, !tbaa !16
  %20 = zext i32 %17 to i64
  %21 = zext i32 %19 to i64
  %22 = mul nuw i64 %21, %20
  %23 = add i64 %15, %22
  %24 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 12
  %25 = load i32, ptr %24, align 8, !tbaa !36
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
  %48 = add i64 %45, %44
  %49 = add i64 %48, %46
  %50 = add i64 %49, %47
  %51 = add i64 %50, %43
  %52 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 2
  %53 = load i32, ptr %52, align 8, !tbaa !11
  %54 = zext i32 %53 to i64
  %55 = mul nuw i64 %54, %5
  %56 = mul nuw i64 %42, %12
  %57 = mul nuw i64 %20, %6
  %58 = mul nuw i64 %28, %13
  %59 = mul nuw i64 %36, %21
  %60 = add i64 %58, %57
  %61 = add i64 %60, %59
  %62 = add i64 %61, %56
  %63 = add i64 %62, %55
  %64 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 3
  %65 = load i32, ptr %64, align 4, !tbaa !12
  %66 = zext i32 %65 to i64
  %67 = mul nuw i64 %66, %5
  %68 = mul nuw i64 %54, %12
  %69 = mul nuw i64 %42, %20
  %70 = mul nuw i64 %28, %6
  %71 = mul nuw i64 %36, %13
  %72 = add i64 %71, %70
  %73 = add i64 %72, %69
  %74 = add i64 %73, %68
  %75 = add i64 %74, %67
  %76 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 4
  %77 = load i32, ptr %76, align 8, !tbaa !13
  %78 = zext i32 %77 to i64
  %79 = mul nuw i64 %78, %5
  %80 = mul nuw i64 %66, %12
  %81 = mul nuw i64 %54, %20
  %82 = mul nuw i64 %42, %28
  %83 = mul nuw i64 %36, %6
  %84 = add i64 %82, %83
  %85 = add i64 %84, %81
  %86 = add i64 %85, %80
  %87 = add i64 %86, %79
  %88 = trunc i64 %39 to i32
  %89 = and i32 %88, 67108863
  %90 = lshr i64 %39, 26
  %91 = add i64 %51, %90
  %92 = trunc i64 %91 to i32
  %93 = and i32 %92, 67108863
  store i32 %93, ptr %8, align 8, !tbaa !34
  %94 = lshr i64 %91, 26
  %95 = and i64 %94, 4294967295
  %96 = add i64 %95, %63
  %97 = trunc i64 %96 to i32
  %98 = and i32 %97, 67108863
  store i32 %98, ptr %16, align 4, !tbaa !35
  %99 = lshr i64 %96, 26
  %100 = and i64 %99, 4294967295
  %101 = add i64 %100, %75
  %102 = trunc i64 %101 to i32
  %103 = and i32 %102, 67108863
  store i32 %103, ptr %24, align 8, !tbaa !36
  %104 = lshr i64 %101, 26
  %105 = and i64 %104, 4294967295
  %106 = add i64 %105, %87
  %107 = trunc i64 %106 to i32
  %108 = and i32 %107, 67108863
  store i32 %108, ptr %32, align 4, !tbaa !27
  %109 = lshr i64 %106, 26
  %110 = trunc i64 %109 to i32
  %111 = mul i32 %110, 5
  %112 = add i32 %111, %89
  store i32 %112, ptr %2, align 4, !tbaa !33
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #7

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #7

attributes #0 = { mustprogress nofree noinline nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree noinline norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: write) }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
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
!21 = !{!"llvm.loop.mustprogress"}
!22 = distinct !{!22, !23}
!23 = !{!"llvm.loop.unroll.disable"}
!24 = distinct !{!24, !21}
!25 = distinct !{!25, !23}
!26 = !{!6, !6, i64 0}
!27 = !{!5, !6, i64 52}
!28 = distinct !{!28, !21}
!29 = distinct !{!29, !21, !30, !31}
!30 = !{!"llvm.loop.isvectorized", i32 1}
!31 = !{!"llvm.loop.unroll.runtime.disable"}
!32 = distinct !{!32, !21, !31, !30}
!33 = !{!5, !6, i64 36}
!34 = !{!5, !6, i64 40}
!35 = !{!5, !6, i64 44}
!36 = !{!5, !6, i64 48}

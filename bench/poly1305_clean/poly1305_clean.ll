; ModuleID = 'src/bench/bench_poly1305_clean.c'
source_filename = "src/bench/bench_poly1305_clean.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.poly1305_state_st = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [16 x i8], i64, [16 x i8] }

@key = dso_local global [32 x i8] c"\00\01\02\03\04\05\06\07\08\09\0A\0B\0C\0D\0E\0F\10\11\12\13\14\15\16\17\18\19\1A\1B\1C\1D\1E\1F", section ".secsep.secret", align 16
@message = dso_local global [2048 x i8] c"$\8A\C3\10\85\B6\C2\AD\AA\A3\82Y\A0\D7\19,\\5\D1\BBN\F3\9A\D9L8\D1\C8$y\E2\DD!Y\A0w\02K\05\89\BC\8A \10\1BPo\0A\1A\D0\BB\ABv\E8:\83\F1\B9K\E6\BE\AEt\E8t\CA\B6\92\C5\96:uCkwa!\EC\9Fb9\9A>f\B2\D2'\07\DA\E8\193\B6'\7F<\85\16\BC\BE&\DB\BD\86\F3s\10=|\F4\CA\D1\88\8C\95!\18\FB\FB\D0\D7\B4\BE\DCJ\E4\93j\FF\91\15~z\A4|TD.\A7\8Dj\C2Q\D3$\A0\FB\E4\9D\89\CC5!\B6m\16\E9\C6j7\09\89NN\B0\A4\EE\DCJ\E1\94h\E6k\81\F2q5\1B\1D\92\1E\A5Q\04z\BC\C6\B8z\90\1F\DE}\B7\9F\A1\81\8C\113m\BC\07$J@\EB\14\CFw\BD\E3^x\AE\9A\D7\D3\F5~\D7\E7\F29&\C9\17/\82\D7v\84\EA^\D7\D7N\BCo\14+\99p6\BC\B7\CC\E8\DF\1B\BC\0D[5\A4e\09\C9T\FC\94i\D2\14\D6#\8F\16l\BF\87!V\B4\C4\1Dz\ACYB\CF\FB\17P#\07\82R\A3\F3n1\\]L\E0\E3\99(\A0\18%(b\BE\CA\CE\F9j\19\F0;\DC\F4muXB\99\D1\F8\B0<\01i\E9\E4\07\D97\14[^P$\13\9Ep\22\A1\97\8F\11O$\CD\FA#x\0A\11\975\C4\1D\A8\FBu\9B\BB?\02\\n\C3\0Eln\9B\CE\86\15\BEh\E3\92\FC\E5\9F\D2j\8Ejl\C5\C6\06\E3\84\81\16\E4\D0\1D)VZ\1F\AC\FBRKm)d;\82n\EE\1EB\86\9F\C7m\F2)\DDy\B3\9A+\1D\F2\8B\B35\C3\A5\F1Z\85]\01!\E4\A6\DA4\B5\E4\D5\B7\B5\D5tj\03\EC\FFp\81\1E\15\16\FC\EC\1B\F7F.\88v\A2\D2\17\10\AA\16\8Cx\F4Zj\15\01YP\E2!\DA\85\D3\EC\82*\D6\D0\A6\93\1B%\A0k{\B5\F3\C1\0B\B3l\D4\D6G\F9V\19\82\FD\E9\81\8D\E5\D4\BF\8D\B7\F8lS\B4\FF\14\92\8A\C1_y\02;a\86\1Es\E4B\16T\0B\B3\02\157p\DA%3\DE\97\95%*\B5\FBw\AD\92L\938\C8\14L#\D4\C9\0D\AB\9A\18\FE\AC\1A\15t\D4T^\145\EB@^lLC\9F\C7$\FC\E9\92\AE\85\BA\DF4[\AD\16\D8_\BD3\8F\04C7\03aGT\D0\E7\E5LL\CD\E2g\05\87\D5.\CF\B5\A7\0A\14\A5\01\BA\CCrw\22d\991\D8Q[\13\D0 \A7\8EQ\1F\E16\D4_\BF\97\F9\C7\F6\89\FC\C6w\CF\B3h7#\87\83P\FF\E9\D0\810\CCnV{ay\E0\1B~\B2\B3\BB\CF\08s\E10\8E\EC\01\8E\DE\B8\CC\E9F3\8E\15\D5\BFh\C7\19\16\A8:\995\809\EF\07\1E\00\95F\A2\DF\93hy\DF\FB\BA9z\93\92]\22\9AF\9F\D1}q\B7\F5$\E0:0\DAn\E9'T/\8B6\9B\EDG4\FE%\DB\D6=$\FF\D2\A2\22\F5\F8Ou\D8X\AB\98\9B\E9%\AFW\0A\D6\D4[\D2\8C\E6\1BQ9\E1\DD/\0Bw\95\FE\07.n\83\AC\BB^{wzp\C6A\E4\CA\B2\AF@\EE\D6\9A\BC3L\D2p<2s O\ACX\0Cj=f\80B~_}\05\1E\83\80\A5?\93\A1\80\F4Un\CE\A4S\0B\9A-YH\DA\D6=A[ht\F6\B9\0Ev}m&[\E8cQ\B5;\A6\90x\0B\B5|!\B5t\18\C5\B9uY\E8@\C6\82W\F89\E7X:K\F7\C7d\\Y\87\D4\0C\C1\BAy\A2\18\C3^\DF\AC\DA\BEX\1D\95\0EK\B7\A4\81\EB\E6Ma\D0\0Eu\B1\F2_\1C\E5\F5F#4\A5\B9\03\8Aiz\A0\93z?\80\17\E0],\9C\05\DC\B0\\\0B\02P\8D\EAa\9B\13\7FTD\B6\F0\88\EB<\B2\C6g\88\F8\8A\FD\FB\BA\8F\AA\1CI\04\85bL\88\AE\11\E5sG\A6v\90.uS\F0V\18\84\93 \9B\DB\B3\0A\CCc\C9\E4\1E\16\A9\D6\C0\09AkR\0Av\BA8\F5v(\17\0CCbk\\\B4ay\DC[\F6]\E8e\08_\84\BFt\1C\22?\BEGM-\19\D8\F49\14\FB\D6XcQ\08\9Es\BA\BF4O\98\8Byc\FEDR\84W\D7\AA\D3\C5d\F6\BC\BD\0Dw*L\9F\D3(\E6\02-\1C|\9F\86ro\8DZ#y}0\9C\0Fe:\B1\AChx3\EB'\00\F1V)`b\A8\B3w\07\8FE\F6\B6\8C=\07\CA\E1\91;\A8\D5\A6\F9\BFu%\A3C\9E\B92\D4\CE\FCK\F8\E1\B0{H\CA\13\EC\E3f\CB\C3\E08\89\15\91]\17WGQ\03\A9\E9EN~cU\DE-j\CB\F4q\0F\9Ac\E4\F6\D3\CDp\C2\D6\FC\A8\8D\D8\A1DH\FD\B6<\E95\0F\DA\AF\BE\0B\8B\D1\C5\D3\07\DA\E7m\FE\D7\99\AE\F2\D8\F2=V\08\D3}\130\DD8\B9H`\90]\BE\EB\F7\8D{s\18\B7\D4*\ED@\D3\F9\89\9E\9FB\0C\BD\92\A6\EE\AE0&\F7rV\94\E0\E4\BE\E0\16\BA4o\ED,!\17+\DBJF\1C\EB\E0\CF\E3\8EvdR&\AC\12z%\9C\192d\D75\CE\8C\8AW\E1}\D3\F0W\9E.\86\DC)Z\D1\F4[\A2\D8]\B3PD\DAa\F7\D4\01'K1\EE\FB\EB4\E8\D2\AEYn\9BEA\AA\E1\17\BD\AC^\D0\B3$\C2\059\C2|\07\A4\11\D5(\8B\0B_o\A1n\9A}\F8]\C3\19\FAkq\CD\08\A8Y\C0j?{\02\89\E1u\0A\DB\F1\82\F9u\0F\EA\96\FE\A5\ABz\A3G3@`|\D7\ED,boS\82I\1C&\D5\D5\BE\A6\14\01\DE\E71\9C\94\D4\18\F2\97\E6\1C\EA\C8\F2X\EE\8C#\83\1B\DA\08\15\91\F5\A9\18\E9hUwM\DE\DF\FCQ\E5\B1\80\F1\97\18\06\D4/\C33\02\0BsJ\EBE\AD\B0\BCG2]\0C\EA_g\13\A7\86U\80\22\AF\C3\9DW8\92\AA65\EF\BF\D8\BC\B1\1CW\F3\06\C7!F\AF\E8\B4S\88\12\\\B7\BF\9E\CF\96Z{\A4\F7h\C7{\E3fG\0D\CD\CF!K\7FjZ\94`\EDO\E4J\E5Y\D8^/\DC \94\DE\83\FF\F1.\A8\80M\B1!\\L\A8e\87\1B\DD\7F\8E\F3*\B7\99\BF\92?\FB\02\C1\DE\D7\D1)\BE\AD\ADF\C5\ED\A3\1A\B1\A6\F4=\A0^\A0\8B\FF\7F\FA\88\D8\96cS\D0\180U\8C9\B90\B0\1D\17^Cq$\D8\ED\D0\D2i\8F\D8\93/+,\9B\14tnR\87\9CW\A3\95S\81P\F3\90&O\00\E6\0DG\07\11 /A\94I\9F\F7\907\CA\98\85\DC\8Di_}\91z0\86\CA\88\E8\F8\D0$>\FE\E0\93\02\CF9\E09\EB|\C8\DD\19\D2\81 \D5\FES;W'\CD9\131\81\C7)\CAo\90\A0\15\ED0\BEvh\D5\CB^\CC3\A5>\E6\9B\F7\D1\A5\EC\BD\B1S\807C\C6\AD\AA\AB\D3k\F8N[\E3\8D?\04\A5\D5\DB\FDg\BD\CD;\17ne\BD\13\91\AD\E7u\CC2\CEC\A8G\FBlg*?\E9z]@\81\C4\98iY\EC_\B8\98\F4*\93\97\BA+>\C2\C1\01\8F\8Dv\D0W\F26k\D0\E4FU\14\ADe`\C5\99fO\B8V!\FEw\1E\00\F4=9\B5\91\B2\A6\A3!\10\0FM\1E\F2:7mZ\E3\EE\ED\BF\E2=\A7=\FF\0E\E4\D1k4\EB\DD\D8\F5\F0S\DB\98$\10_\C70\0D\BE\E7\EAj\F5k\11#\19\E3\E2\15\A0\FCy\AE\94okR'E>\C7\FC\AF\17\CFvQ\F7\14\99\A5\0D\81\22\14\04\D5\F1)\ACP\EAu(\FF\0E\00i\ECJ\B8\AC\B7\91\9D\81t\9A\B3z\87\0C^\F2\CCZ\15\CF\96p\9D<e\B4\AD\DCw\E7AhG\16\0B\CA\BB\94\EA67~\0E\F7\1B\E8\0B\\\C5>\FF\D5DH\88\04J55t\C7,\92K\BA*\8BN\83T\18\8E\BF\ED", section ".secsep.secret", align 16

; Function Attrs: mustprogress nofree noinline nosync nounwind willreturn memory(argmem: readwrite)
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

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_poly1305_update(ptr nocapture noundef %0, ptr nocapture noundef readonly %1, i64 noundef %2) local_unnamed_addr #2 {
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
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %4) #10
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
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %4) #10
  br label %151

151:                                              ; preds = %50, %115
  ret void
}

; Function Attrs: nofree noinline nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_poly1305_finish(ptr nocapture noundef %0, ptr nocapture noundef writeonly %1) local_unnamed_addr #4 {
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
  %10 = load i32, ptr %9, align 4, !tbaa !34
  %11 = lshr i32 %10, 26
  %12 = and i32 %10, 67108863
  %13 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 10
  %14 = load i32, ptr %13, align 8, !tbaa !35
  %15 = add i32 %14, %11
  %16 = lshr i32 %15, 26
  %17 = and i32 %15, 67108863
  %18 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 11
  %19 = load i32, ptr %18, align 4, !tbaa !36
  %20 = add i32 %19, %16
  %21 = lshr i32 %20, 26
  %22 = and i32 %20, 67108863
  %23 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 12
  %24 = load i32, ptr %23, align 8, !tbaa !37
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
  %37 = add nuw nsw i32 %36, %17
  %38 = lshr i32 %37, 26
  %39 = add nuw nsw i32 %38, %22
  %40 = lshr i32 %39, 26
  %41 = add nuw nsw i32 %40, %27
  %42 = lshr i32 %41, 26
  %43 = or i32 %30, -67108864
  %44 = add nsw i32 %43, %42
  %45 = ashr i32 %44, 31
  %46 = lshr i32 %44, 31
  %47 = add nsw i32 %46, -1
  %48 = and i32 %45, %34
  %49 = and i32 %47, 67108863
  %50 = and i32 %49, %35
  %51 = or i32 %48, %50
  store i32 %51, ptr %9, align 4, !tbaa !34
  %52 = and i32 %45, %17
  %53 = and i32 %49, %37
  %54 = or i32 %52, %53
  store i32 %54, ptr %13, align 8, !tbaa !35
  %55 = and i32 %45, %22
  %56 = and i32 %49, %39
  %57 = or i32 %55, %56
  store i32 %57, ptr %18, align 4, !tbaa !36
  %58 = and i32 %45, %27
  %59 = and i32 %49, %41
  %60 = or i32 %58, %59
  store i32 %60, ptr %23, align 8, !tbaa !37
  %61 = and i32 %45, %32
  %62 = and i32 %47, %44
  %63 = or i32 %62, %61
  store i32 %63, ptr %28, align 4, !tbaa !27
  %64 = shl i32 %54, 26
  %65 = or i32 %64, %51
  %66 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16
  %67 = load i32, ptr %66, align 1
  %68 = add i32 %65, %67
  %69 = icmp ult i32 %68, %65
  %70 = lshr i32 %54, 6
  %71 = shl i32 %57, 20
  %72 = or i32 %70, %71
  %73 = zext i32 %72 to i64
  %74 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16, i64 4
  %75 = load i32, ptr %74, align 1
  %76 = zext i32 %75 to i64
  %77 = add nuw nsw i64 %73, %76
  %78 = lshr i32 %57, 12
  %79 = shl i32 %60, 14
  %80 = or i32 %78, %79
  %81 = zext i32 %80 to i64
  %82 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16, i64 8
  %83 = load i32, ptr %82, align 1
  %84 = zext i32 %83 to i64
  %85 = add nuw nsw i64 %81, %84
  %86 = lshr i32 %60, 18
  %87 = shl i32 %63, 8
  %88 = or i32 %87, %86
  %89 = zext i32 %88 to i64
  %90 = getelementptr inbounds %struct.poly1305_state_st, ptr %0, i64 0, i32 16, i64 12
  %91 = load i32, ptr %90, align 1
  %92 = zext i32 %91 to i64
  %93 = add nuw nsw i64 %89, %92
  store i32 %68, ptr %1, align 1
  %94 = zext i1 %69 to i64
  %95 = add nuw nsw i64 %77, %94
  %96 = getelementptr inbounds i8, ptr %1, i64 4
  %97 = trunc i64 %95 to i32
  store i32 %97, ptr %96, align 1
  %98 = lshr i64 %95, 32
  %99 = add nuw nsw i64 %85, %98
  %100 = getelementptr inbounds i8, ptr %1, i64 8
  %101 = trunc i64 %99 to i32
  store i32 %101, ptr %100, align 1
  %102 = lshr i64 %99, 32
  %103 = add nuw nsw i64 %93, %102
  %104 = getelementptr inbounds i8, ptr %1, i64 12
  %105 = trunc i64 %103 to i32
  store i32 %105, ptr %104, align 1
  ret void
}

; Function Attrs: nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @benchmark() local_unnamed_addr #2 {
  %1 = alloca %struct.poly1305_state_st, align 8
  %2 = alloca [16 x i8], align 16
  call void @llvm.lifetime.start.p0(i64 96, ptr nonnull %1) #10
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %2) #10
  call void @CRYPTO_poly1305_init(ptr noundef nonnull %1, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull @message, i64 noundef 13)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull %1, ptr noundef nonnull %2)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull %1, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull @message, i64 noundef 17)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull %1, ptr noundef nonnull %2)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull %1, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull @message, i64 noundef 16)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull %1, ptr noundef nonnull %2)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull %1, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull @message, i64 noundef 32)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull %1, ptr noundef nonnull %2)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull %1, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull @message, i64 noundef 2048)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull %1, ptr noundef nonnull %2)
  call void @CRYPTO_poly1305_init(ptr noundef nonnull %1, ptr noundef nonnull @key)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull @message, i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 1), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 2), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 3), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 4), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 5), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 6), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 7), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 8), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 9), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 10), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 11), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 12), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 13), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 14), i64 noundef 1)
  call void @CRYPTO_poly1305_update(ptr noundef nonnull %1, ptr noundef nonnull getelementptr inbounds ([2048 x i8], ptr @message, i64 0, i64 15), i64 noundef 1)
  call void @CRYPTO_poly1305_finish(ptr noundef nonnull %1, ptr noundef nonnull %2)
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #10
  call void @llvm.lifetime.end.p0(i64 96, ptr nonnull %1) #10
  ret void
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #5 {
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
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite)
define internal fastcc void @poly1305_donna_mul(ptr nocapture noundef %0) unnamed_addr #7 {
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
declare i32 @llvm.fshl.i32(i32, i32, i32) #8

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #8

attributes #0 = { mustprogress nofree noinline nosync nounwind willreturn memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree noinline nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #10 = { nounwind }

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
!32 = distinct !{!32, !23}
!33 = distinct !{!33, !21, !30}
!34 = !{!5, !6, i64 36}
!35 = !{!5, !6, i64 40}
!36 = !{!5, !6, i64 44}
!37 = !{!5, !6, i64 48}

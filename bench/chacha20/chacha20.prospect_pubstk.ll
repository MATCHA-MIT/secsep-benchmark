; ModuleID = 'src/bench/bench_chacha20.c'
source_filename = "src/bench/bench_chacha20.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@CRYPTO_chacha_20.input = internal unnamed_addr global [16 x i32] zeroinitializer, section ".secsep.secret", align 16
@CRYPTO_chacha_20.buf = internal unnamed_addr global [64 x i8] zeroinitializer, section ".secsep.secret", align 16
@key = dso_local global [32 x i8] c"\98\BE\F1F\9B\E7&\987\A4[\FB\C9*Zj\C7bP|\F9dC\BF3\B9k\1B\D4\C6\F8\F6", section ".secsep.secret", align 16
@nonce = dso_local global [12 x i8] c"D\E7\92\D635\AB\B1X.\92S", section ".secsep.secret", align 1
@counter = dso_local local_unnamed_addr global i32 42, section ".secsep.secret", align 4
@input = dso_local global [1024 x i8] c"X(\D506,`U)\F8\E1\8C\AE\15\15&\F2:s\A0\F3\12\A3\88_+t#=\C9\05#\C6TI\1ED\88\14\D9\DA7\15\DC\B7\E4#\B3\9D~\16h5\FC\02m\CC\8A\E5\DD_\E4\D2Vo\12\9C\9C}j8H\BD\DF\D9\AC\1B\A2M\C5C\04<\D7\99\E1\A7\13\9CQ\C2m\F9\CF\07;\E4\BF\93\A3\A9\B4\C5\F0\1A\E4\8D_\C6\C4|iz\DE\1A\C1\C9\CF\C2Nz%,2\E9\17\BAh\F17]b\84F\F5\80\7F\1Aq\F7\BErK\B8\1C\FE>\BD\AE\0Ds\0D\87J1\C3=Fo\B3\D7k\E3\B8p\17\8Ezj\0E\BF\A8\BC+\DB\FAO\B6& \EEc\F0m&\ACj\187nY\81\D1`\E6@\D5mh\BA\8BeJ\F9\F1\AEV$\8F\E3\8E\E7~o\CF\92\DF\A9u:\D6.\1C\AF\F2\D6\8B9\AD\D2]\FB\D7\DF\05W\0D\F7\F6\8F-\14\B0N\1A<w\04\CD<\\XR\10o\CF\\\03\C8_\85+\05\82`\DA\CC\CD\D6\88\BF\C0\10\B3oTTB\BCKw!M\EE\87E\06L`8\D2~\1D0lU\F08\80\1C\DE=\EAh>\F6>Y\CF\0D\08\AE\8C\02\0B\C1rj\B4m\F3\F7\B3\EF:\B1\06\F2\F4\D6i{>\A2\1611y\B63\A9\CA\8A\A8\BE\F3\E98(\D1\E1;N.G5\A4a\14\1EB,IU\EA\E3\B3\CE9\D3\B3\EFJMxI\BD\F6|\0A,\D3&\CB\D9j\ADc\93\A7)\92\DC\1F\AFa\82\80t\B2\9CJ\86sP\D8\D1\FF\EE\1A\E2\DD\A2a\BD\10\C3_g\9F)\E4\D3p\E5g:\D2 \00\CC%\15\96TE\85\ED\82\88;\9F;\C3\04\D4#\B1\0D\DC\C8&\9D(\B3%MR\E53\F3\ED,\B8\1A\CF\C3R\B4/\C7y\96\14}r'r\85\EAmA\A0\22\13m\06\83\A4\DD\0Fi\D2\01\CD\C6\B8d\\,y\D1\C7\D31\DB,\FF\DA\D0i1\AD\83_\EDj\97\E4\00C\B0.\97\AE\00_\\\B9\E89\80\10\CA\0C\FA\F0\B5\CD\AA'\11`\D9!\86\93\91\9F-\1A\8E\DE\0B\B5\CB\05$0EM\11u\FD\E5\A0\A9N:\8C;RZ7\18\05Jz\09j\E6\D5\A9\A6qGLP\E1>\8A!+O\0E\E3\CBr\C5(>Z3\ECH\92.\A1$W\09\0F\01\85;49~\C7\90b\E2\DC]\0A,Q&\95:\95\92\A59\8F\0C\83\0B\9D8\AB\98*\C4\01\C4\0Dw\13\CB\CA\F1(1Ru',\F0\04\86\C8\F3=\F2\9D\8FUR@?\AA\22\7F\E7i;\EED\09\DE\FF\B0i:\AEt\E9\9D3\AE\8Bm`\04\FFS?\88\E9c\9B\B1m,\22\15Z\15\D9\E5\CB\03x<\CAY\8C\C8\C2\86\FF\D2y\D6\C6\EC[\BB\A0\AE\01 \09.8]\DA]\E0YN\E5\8B\84\8F\B6\E0V\9F!\A1\CF\B2\0F,\93\F8\CF7\C1\9F2\98!eRfn\D3q\98U\B9F\9F\1A5\C4GibpKw\9E\E4!\E62Z&\05\BAWS\D7\9BU<\BBSy`\9C\C8M\F7\F5\1DT\02\91h\0E\AA\CAZx\0C(\9A\C3\ACI\C0\F4\85\EEYv~(N\F1\\c\F7\CE\0E,!\A0X\E9\01\FD\EB\D1\AF\E6\EF\93\B3\95Q`\A2t@\15\E5\F4\0A\CAm\9A7BMZXI\0F\E9\02\FCw\D8Y\DE\DD\ADK\99.ds\ADB/\F3,\0DI\E4.l\A4su\18\14\85\BBd\B4\A1\B0n\01\C0\CF\17\9C\C5(\C3-l\17*=\06\\\F3\B4Iu\AD\17i\D4\CAe\AEDq\A5\F6\0D\0F\8E7\C7C\CEk\08\E9\D14H\8F\C9\FC\F3]-\ECb\D3\F0\B3\FE.@UvT\C7\B4a\16\CC|\1C\19$\E6M\D4\C3wg\1F<ty\A1\F8\85\88\1Do\A4~,!\9FI\F5\AAN\F3J\FA\9D\BE\F6\CE\DA\B5\AB9\BD\16A\A9J\AC\09\01\CA", section ".secsep.secret", align 16
@output = dso_local global [1024 x i8] zeroinitializer, section ".secsep.secret", align 16
@chacha_core.x = internal unnamed_addr global [16 x i32] zeroinitializer, section ".secsep.secret", align 16

; Function Attrs: nofree nosync nounwind memory(argmem: readwrite)
define dso_local void @CRYPTO_hchacha20(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2) local_unnamed_addr #0 {
  %4 = load i32, ptr %1, align 1
  %5 = getelementptr inbounds i8, ptr %1, i64 4
  %6 = load i32, ptr %5, align 1
  %7 = getelementptr inbounds i8, ptr %1, i64 8
  %8 = load i32, ptr %7, align 1
  %9 = getelementptr inbounds i8, ptr %1, i64 12
  %10 = load i32, ptr %9, align 1
  %11 = getelementptr inbounds i8, ptr %1, i64 16
  %12 = load i32, ptr %11, align 1
  %13 = getelementptr inbounds i8, ptr %1, i64 20
  %14 = load i32, ptr %13, align 1
  %15 = getelementptr inbounds i8, ptr %1, i64 24
  %16 = load i32, ptr %15, align 1
  %17 = getelementptr inbounds i8, ptr %1, i64 28
  %18 = load i32, ptr %17, align 1
  %19 = load i32, ptr %2, align 1
  %20 = getelementptr inbounds i8, ptr %2, i64 4
  %21 = load i32, ptr %20, align 1
  %22 = getelementptr inbounds i8, ptr %2, i64 8
  %23 = load i32, ptr %22, align 1
  %24 = getelementptr inbounds i8, ptr %2, i64 12
  %25 = load i32, ptr %24, align 1
  br label %34

26:                                               ; preds = %34
  store i32 %106, ptr %0, align 1
  %27 = getelementptr inbounds i8, ptr %0, i64 4
  store i32 %118, ptr %27, align 1
  %28 = getelementptr inbounds i8, ptr %0, i64 8
  store i32 %130, ptr %28, align 1
  %29 = getelementptr inbounds i8, ptr %0, i64 12
  store i32 %142, ptr %29, align 1
  %30 = getelementptr inbounds i8, ptr %0, i64 16
  store i32 %120, ptr %30, align 1
  %31 = getelementptr inbounds i8, ptr %0, i64 20
  store i32 %132, ptr %31, align 1
  %32 = getelementptr inbounds i8, ptr %0, i64 24
  store i32 %144, ptr %32, align 1
  %33 = getelementptr inbounds i8, ptr %0, i64 28
  store i32 %108, ptr %33, align 1
  ret void

34:                                               ; preds = %3, %34
  %35 = phi i64 [ 0, %3 ], [ %148, %34 ]
  %36 = phi i32 [ 1634760805, %3 ], [ %106, %34 ]
  %37 = phi i32 [ 857760878, %3 ], [ %118, %34 ]
  %38 = phi i32 [ 2036477234, %3 ], [ %130, %34 ]
  %39 = phi i32 [ 1797285236, %3 ], [ %142, %34 ]
  %40 = phi i32 [ %4, %3 ], [ %147, %34 ]
  %41 = phi i32 [ %6, %3 ], [ %111, %34 ]
  %42 = phi i32 [ %8, %3 ], [ %123, %34 ]
  %43 = phi i32 [ %10, %3 ], [ %135, %34 ]
  %44 = phi i32 [ %12, %3 ], [ %133, %34 ]
  %45 = phi i32 [ %14, %3 ], [ %145, %34 ]
  %46 = phi i32 [ %16, %3 ], [ %109, %34 ]
  %47 = phi i32 [ %18, %3 ], [ %121, %34 ]
  %48 = phi i32 [ %19, %3 ], [ %120, %34 ]
  %49 = phi i32 [ %21, %3 ], [ %132, %34 ]
  %50 = phi i32 [ %23, %3 ], [ %144, %34 ]
  %51 = phi i32 [ %25, %3 ], [ %108, %34 ]
  %52 = add i32 %36, %40
  %53 = xor i32 %52, %48
  %54 = call i32 @llvm.fshl.i32(i32 %53, i32 %53, i32 16)
  %55 = add i32 %54, %44
  %56 = xor i32 %55, %40
  %57 = call i32 @llvm.fshl.i32(i32 %56, i32 %56, i32 12)
  %58 = add i32 %57, %52
  %59 = xor i32 %58, %54
  %60 = call i32 @llvm.fshl.i32(i32 %59, i32 %59, i32 8)
  %61 = add i32 %60, %55
  %62 = xor i32 %61, %57
  %63 = call i32 @llvm.fshl.i32(i32 %62, i32 %62, i32 7)
  %64 = add i32 %37, %41
  %65 = xor i32 %64, %49
  %66 = call i32 @llvm.fshl.i32(i32 %65, i32 %65, i32 16)
  %67 = add i32 %66, %45
  %68 = xor i32 %67, %41
  %69 = call i32 @llvm.fshl.i32(i32 %68, i32 %68, i32 12)
  %70 = add i32 %69, %64
  %71 = xor i32 %70, %66
  %72 = call i32 @llvm.fshl.i32(i32 %71, i32 %71, i32 8)
  %73 = add i32 %72, %67
  %74 = xor i32 %73, %69
  %75 = call i32 @llvm.fshl.i32(i32 %74, i32 %74, i32 7)
  %76 = add i32 %38, %42
  %77 = xor i32 %76, %50
  %78 = call i32 @llvm.fshl.i32(i32 %77, i32 %77, i32 16)
  %79 = add i32 %78, %46
  %80 = xor i32 %79, %42
  %81 = call i32 @llvm.fshl.i32(i32 %80, i32 %80, i32 12)
  %82 = add i32 %81, %76
  %83 = xor i32 %82, %78
  %84 = call i32 @llvm.fshl.i32(i32 %83, i32 %83, i32 8)
  %85 = add i32 %84, %79
  %86 = xor i32 %85, %81
  %87 = call i32 @llvm.fshl.i32(i32 %86, i32 %86, i32 7)
  %88 = add i32 %39, %43
  %89 = xor i32 %88, %51
  %90 = call i32 @llvm.fshl.i32(i32 %89, i32 %89, i32 16)
  %91 = add i32 %90, %47
  %92 = xor i32 %91, %43
  %93 = call i32 @llvm.fshl.i32(i32 %92, i32 %92, i32 12)
  %94 = add i32 %93, %88
  %95 = xor i32 %94, %90
  %96 = call i32 @llvm.fshl.i32(i32 %95, i32 %95, i32 8)
  %97 = add i32 %96, %91
  %98 = xor i32 %97, %93
  %99 = call i32 @llvm.fshl.i32(i32 %98, i32 %98, i32 7)
  %100 = add i32 %75, %58
  %101 = xor i32 %100, %96
  %102 = call i32 @llvm.fshl.i32(i32 %101, i32 %101, i32 16)
  %103 = add i32 %102, %85
  %104 = xor i32 %103, %75
  %105 = call i32 @llvm.fshl.i32(i32 %104, i32 %104, i32 12)
  %106 = add i32 %105, %100
  %107 = xor i32 %106, %102
  %108 = call i32 @llvm.fshl.i32(i32 %107, i32 %107, i32 8)
  %109 = add i32 %108, %103
  %110 = xor i32 %109, %105
  %111 = call i32 @llvm.fshl.i32(i32 %110, i32 %110, i32 7)
  %112 = add i32 %87, %70
  %113 = xor i32 %112, %60
  %114 = call i32 @llvm.fshl.i32(i32 %113, i32 %113, i32 16)
  %115 = add i32 %114, %97
  %116 = xor i32 %115, %87
  %117 = call i32 @llvm.fshl.i32(i32 %116, i32 %116, i32 12)
  %118 = add i32 %117, %112
  %119 = xor i32 %118, %114
  %120 = call i32 @llvm.fshl.i32(i32 %119, i32 %119, i32 8)
  %121 = add i32 %120, %115
  %122 = xor i32 %121, %117
  %123 = call i32 @llvm.fshl.i32(i32 %122, i32 %122, i32 7)
  %124 = add i32 %99, %82
  %125 = xor i32 %124, %72
  %126 = call i32 @llvm.fshl.i32(i32 %125, i32 %125, i32 16)
  %127 = add i32 %126, %61
  %128 = xor i32 %127, %99
  %129 = call i32 @llvm.fshl.i32(i32 %128, i32 %128, i32 12)
  %130 = add i32 %129, %124
  %131 = xor i32 %130, %126
  %132 = call i32 @llvm.fshl.i32(i32 %131, i32 %131, i32 8)
  %133 = add i32 %132, %127
  %134 = xor i32 %133, %129
  %135 = call i32 @llvm.fshl.i32(i32 %134, i32 %134, i32 7)
  %136 = add i32 %63, %94
  %137 = xor i32 %136, %84
  %138 = call i32 @llvm.fshl.i32(i32 %137, i32 %137, i32 16)
  %139 = add i32 %138, %73
  %140 = xor i32 %139, %63
  %141 = call i32 @llvm.fshl.i32(i32 %140, i32 %140, i32 12)
  %142 = add i32 %141, %136
  %143 = xor i32 %142, %138
  %144 = call i32 @llvm.fshl.i32(i32 %143, i32 %143, i32 8)
  %145 = add i32 %144, %139
  %146 = xor i32 %145, %141
  %147 = call i32 @llvm.fshl.i32(i32 %146, i32 %146, i32 7)
  %148 = add nuw nsw i64 %35, 2
  %149 = icmp ult i64 %35, 18
  br i1 %149, label %34, label %26, !llvm.loop !4
}

; Function Attrs: nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_chacha_20(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i64 noundef %2, ptr nocapture noundef readonly %3, ptr nocapture noundef readonly %4, i32 noundef %5) local_unnamed_addr #1 {
  store <4 x i32> <i32 1634760805, i32 857760878, i32 2036477234, i32 1797285236>, ptr @CRYPTO_chacha_20.input, align 16, !tbaa !6
  %7 = load <4 x i32>, ptr %3, align 1
  store <4 x i32> %7, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 4), align 16, !tbaa !6
  %8 = getelementptr inbounds i8, ptr %3, i64 16
  %9 = load <4 x i32>, ptr %8, align 1
  store <4 x i32> %9, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 8), align 16, !tbaa !6
  store i32 %5, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 12), align 16, !tbaa !6
  %10 = load <2 x i32>, ptr %4, align 1
  store <2 x i32> %10, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 13), align 4, !tbaa !6
  %11 = getelementptr inbounds i8, ptr %4, i64 8
  %12 = load i32, ptr %11, align 1
  store i32 %12, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 15), align 4, !tbaa !6
  %13 = icmp eq i64 %2, 0
  br i1 %13, label %124, label %14

14:                                               ; preds = %6, %117
  %15 = phi ptr [ %118, %117 ], [ %0, %6 ]
  %16 = phi ptr [ %119, %117 ], [ %1, %6 ]
  %17 = phi i64 [ %120, %117 ], [ %2, %6 ]
  %18 = call i64 @llvm.umin.i64(i64 %17, i64 64)
  call fastcc void @chacha_core()
  %19 = icmp ult i64 %18, 8
  %20 = ptrtoint ptr %16 to i64
  %21 = ptrtoint ptr %15 to i64
  %22 = sub i64 %21, %20
  %23 = icmp ult i64 %22, 32
  %24 = select i1 %19, i1 true, i1 %23
  br i1 %24, label %65, label %25

25:                                               ; preds = %14
  %26 = icmp ult i64 %18, 32
  br i1 %26, label %50, label %27

27:                                               ; preds = %25
  %28 = and i64 %18, 96
  br label %29

29:                                               ; preds = %29, %27
  %30 = phi i64 [ 0, %27 ], [ %43, %29 ]
  %31 = getelementptr inbounds i8, ptr %16, i64 %30
  %32 = load <16 x i8>, ptr %31, align 1, !tbaa !10
  %33 = getelementptr inbounds i8, ptr %31, i64 16
  %34 = load <16 x i8>, ptr %33, align 1, !tbaa !10
  %35 = getelementptr inbounds [64 x i8], ptr @CRYPTO_chacha_20.buf, i64 0, i64 %30
  %36 = load <16 x i8>, ptr %35, align 16, !tbaa !10
  %37 = getelementptr inbounds i8, ptr %35, i64 16
  %38 = load <16 x i8>, ptr %37, align 16, !tbaa !10
  %39 = xor <16 x i8> %36, %32
  %40 = xor <16 x i8> %38, %34
  %41 = getelementptr inbounds i8, ptr %15, i64 %30
  store <16 x i8> %39, ptr %41, align 1, !tbaa !10
  %42 = getelementptr inbounds i8, ptr %41, i64 16
  store <16 x i8> %40, ptr %42, align 1, !tbaa !10
  %43 = add nuw i64 %30, 32
  %44 = icmp eq i64 %43, %28
  br i1 %44, label %45, label %29, !llvm.loop !11

45:                                               ; preds = %29
  %46 = icmp eq i64 %18, %28
  br i1 %46, label %117, label %47

47:                                               ; preds = %45
  %48 = and i64 %18, 24
  %49 = icmp eq i64 %48, 0
  br i1 %49, label %65, label %50

50:                                               ; preds = %25, %47
  %51 = phi i64 [ %28, %47 ], [ 0, %25 ]
  %52 = and i64 %18, 120
  br label %53

53:                                               ; preds = %53, %50
  %54 = phi i64 [ %51, %50 ], [ %61, %53 ]
  %55 = getelementptr inbounds i8, ptr %16, i64 %54
  %56 = load <8 x i8>, ptr %55, align 1, !tbaa !10
  %57 = getelementptr inbounds [64 x i8], ptr @CRYPTO_chacha_20.buf, i64 0, i64 %54
  %58 = load <8 x i8>, ptr %57, align 8, !tbaa !10
  %59 = xor <8 x i8> %58, %56
  %60 = getelementptr inbounds i8, ptr %15, i64 %54
  store <8 x i8> %59, ptr %60, align 1, !tbaa !10
  %61 = add nuw i64 %54, 8
  %62 = icmp eq i64 %61, %52
  br i1 %62, label %63, label %53, !llvm.loop !14

63:                                               ; preds = %53
  %64 = icmp eq i64 %18, %52
  br i1 %64, label %117, label %65

65:                                               ; preds = %14, %47, %63
  %66 = phi i64 [ 0, %14 ], [ %28, %47 ], [ %52, %63 ]
  %67 = xor i64 %66, -1
  %68 = add nsw i64 %18, %67
  %69 = and i64 %18, 3
  %70 = icmp eq i64 %69, 0
  br i1 %70, label %83, label %71

71:                                               ; preds = %65, %71
  %72 = phi i64 [ %80, %71 ], [ %66, %65 ]
  %73 = phi i64 [ %81, %71 ], [ 0, %65 ]
  %74 = getelementptr inbounds i8, ptr %16, i64 %72
  %75 = load i8, ptr %74, align 1, !tbaa !10
  %76 = getelementptr inbounds [64 x i8], ptr @CRYPTO_chacha_20.buf, i64 0, i64 %72
  %77 = load i8, ptr %76, align 1, !tbaa !10
  %78 = xor i8 %77, %75
  %79 = getelementptr inbounds i8, ptr %15, i64 %72
  store i8 %78, ptr %79, align 1, !tbaa !10
  %80 = add nuw nsw i64 %72, 1
  %81 = add i64 %73, 1
  %82 = icmp eq i64 %81, %69
  br i1 %82, label %83, label %71, !llvm.loop !15

83:                                               ; preds = %71, %65
  %84 = phi i64 [ %66, %65 ], [ %80, %71 ]
  %85 = icmp ult i64 %68, 3
  br i1 %85, label %117, label %86

86:                                               ; preds = %83, %86
  %87 = phi i64 [ %115, %86 ], [ %84, %83 ]
  %88 = getelementptr inbounds i8, ptr %16, i64 %87
  %89 = load i8, ptr %88, align 1, !tbaa !10
  %90 = getelementptr inbounds [64 x i8], ptr @CRYPTO_chacha_20.buf, i64 0, i64 %87
  %91 = load i8, ptr %90, align 1, !tbaa !10
  %92 = xor i8 %91, %89
  %93 = getelementptr inbounds i8, ptr %15, i64 %87
  store i8 %92, ptr %93, align 1, !tbaa !10
  %94 = add nuw nsw i64 %87, 1
  %95 = getelementptr inbounds i8, ptr %16, i64 %94
  %96 = load i8, ptr %95, align 1, !tbaa !10
  %97 = getelementptr inbounds [64 x i8], ptr @CRYPTO_chacha_20.buf, i64 0, i64 %94
  %98 = load i8, ptr %97, align 1, !tbaa !10
  %99 = xor i8 %98, %96
  %100 = getelementptr inbounds i8, ptr %15, i64 %94
  store i8 %99, ptr %100, align 1, !tbaa !10
  %101 = add nuw nsw i64 %87, 2
  %102 = getelementptr inbounds i8, ptr %16, i64 %101
  %103 = load i8, ptr %102, align 1, !tbaa !10
  %104 = getelementptr inbounds [64 x i8], ptr @CRYPTO_chacha_20.buf, i64 0, i64 %101
  %105 = load i8, ptr %104, align 1, !tbaa !10
  %106 = xor i8 %105, %103
  %107 = getelementptr inbounds i8, ptr %15, i64 %101
  store i8 %106, ptr %107, align 1, !tbaa !10
  %108 = add nuw nsw i64 %87, 3
  %109 = getelementptr inbounds i8, ptr %16, i64 %108
  %110 = load i8, ptr %109, align 1, !tbaa !10
  %111 = getelementptr inbounds [64 x i8], ptr @CRYPTO_chacha_20.buf, i64 0, i64 %108
  %112 = load i8, ptr %111, align 1, !tbaa !10
  %113 = xor i8 %112, %110
  %114 = getelementptr inbounds i8, ptr %15, i64 %108
  store i8 %113, ptr %114, align 1, !tbaa !10
  %115 = add nuw nsw i64 %87, 4
  %116 = icmp eq i64 %115, %18
  br i1 %116, label %117, label %86, !llvm.loop !17

117:                                              ; preds = %83, %86, %63, %45
  %118 = getelementptr inbounds i8, ptr %15, i64 %18
  %119 = getelementptr inbounds i8, ptr %16, i64 %18
  %120 = sub i64 %17, %18
  %121 = load i32, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 12), align 16, !tbaa !6
  %122 = add i32 %121, 1
  store i32 %122, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 12), align 16, !tbaa !6
  %123 = icmp eq i64 %120, 0
  br i1 %123, label %124, label %14, !llvm.loop !18

124:                                              ; preds = %117, %6
  ret void
}

; Function Attrs: nofree noinline nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none)
define internal fastcc void @chacha_core() unnamed_addr #2 {
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) @chacha_core.x, ptr noundef nonnull align 16 dereferenceable(64) @CRYPTO_chacha_20.input, i64 64, i1 false)
  %1 = load <4 x i32>, ptr getelementptr inbounds ([16 x i32], ptr @chacha_core.x, i64 0, i64 4), align 16, !tbaa !6
  %2 = load <4 x i32>, ptr @chacha_core.x, align 16, !tbaa !6
  %3 = load <4 x i32>, ptr getelementptr inbounds ([16 x i32], ptr @chacha_core.x, i64 0, i64 12), align 16, !tbaa !6
  %4 = load <4 x i32>, ptr getelementptr inbounds ([16 x i32], ptr @chacha_core.x, i64 0, i64 8), align 16, !tbaa !6
  br label %16

5:                                                ; preds = %16
  %6 = load <4 x i32>, ptr @CRYPTO_chacha_20.input, align 16, !tbaa !6
  %7 = shufflevector <4 x i32> %6, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  %8 = add <4 x i32> %43, %7
  %9 = shufflevector <4 x i32> %8, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  store <4 x i32> %9, ptr @chacha_core.x, align 16, !tbaa !6
  %10 = load <4 x i32>, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 4), align 16, !tbaa !6
  %11 = add <4 x i32> %49, %10
  store <4 x i32> %11, ptr getelementptr inbounds ([16 x i32], ptr @chacha_core.x, i64 0, i64 4), align 16, !tbaa !6
  %12 = load <4 x i32>, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 8), align 16, !tbaa !6
  %13 = add <4 x i32> %46, %12
  store <4 x i32> %13, ptr getelementptr inbounds ([16 x i32], ptr @chacha_core.x, i64 0, i64 8), align 16, !tbaa !6
  %14 = load <4 x i32>, ptr getelementptr inbounds ([16 x i32], ptr @CRYPTO_chacha_20.input, i64 0, i64 12), align 16, !tbaa !6
  %15 = add <4 x i32> %52, %14
  store <4 x i32> %15, ptr getelementptr inbounds ([16 x i32], ptr @chacha_core.x, i64 0, i64 12), align 16, !tbaa !6
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) @CRYPTO_chacha_20.buf, ptr noundef nonnull align 16 dereferenceable(64) @chacha_core.x, i64 64, i1 false)
  ret void

16:                                               ; preds = %0, %16
  %17 = phi i32 [ 20, %0 ], [ %50, %16 ]
  %18 = phi <4 x i32> [ %4, %0 ], [ %46, %16 ]
  %19 = phi <4 x i32> [ %3, %0 ], [ %52, %16 ]
  %20 = phi <4 x i32> [ %2, %0 ], [ %53, %16 ]
  %21 = phi <4 x i32> [ %1, %0 ], [ %49, %16 ]
  %22 = add <4 x i32> %20, %21
  %23 = xor <4 x i32> %19, %22
  %24 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %23, <4 x i32> %23, <4 x i32> <i32 16, i32 16, i32 16, i32 16>)
  %25 = add <4 x i32> %18, %24
  %26 = xor <4 x i32> %25, %21
  %27 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %26, <4 x i32> %26, <4 x i32> <i32 12, i32 12, i32 12, i32 12>)
  %28 = add <4 x i32> %27, %22
  %29 = xor <4 x i32> %28, %24
  %30 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %29, <4 x i32> %29, <4 x i32> <i32 8, i32 8, i32 8, i32 8>)
  %31 = add <4 x i32> %30, %25
  %32 = xor <4 x i32> %31, %27
  %33 = shufflevector <4 x i32> %32, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %34 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %33, <4 x i32> %33, <4 x i32> <i32 7, i32 7, i32 7, i32 7>)
  %35 = shufflevector <4 x i32> %28, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  %36 = add <4 x i32> %35, %34
  %37 = shufflevector <4 x i32> %30, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  %38 = xor <4 x i32> %37, %36
  %39 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %38, <4 x i32> %38, <4 x i32> <i32 16, i32 16, i32 16, i32 16>)
  %40 = add <4 x i32> %31, %39
  %41 = xor <4 x i32> %40, %34
  %42 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %41, <4 x i32> %41, <4 x i32> <i32 12, i32 12, i32 12, i32 12>)
  %43 = add <4 x i32> %42, %36
  %44 = xor <4 x i32> %43, %39
  %45 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %44, <4 x i32> %44, <4 x i32> <i32 8, i32 8, i32 8, i32 8>)
  %46 = add <4 x i32> %45, %40
  %47 = xor <4 x i32> %46, %42
  %48 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %47, <4 x i32> %47, <4 x i32> <i32 7, i32 7, i32 7, i32 7>)
  %49 = shufflevector <4 x i32> %48, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  %50 = add nsw i32 %17, -2
  %51 = icmp ugt i32 %17, 2
  %52 = shufflevector <4 x i32> %45, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %53 = shufflevector <4 x i32> %43, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  br i1 %51, label %16, label %5, !llvm.loop !19
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #3 {
  br label %1

1:                                                ; preds = %0, %1
  %2 = phi i32 [ 0, %0 ], [ %7, %1 ]
  %3 = and i32 %2, 15
  %4 = sub nuw nsw i32 1024, %3
  %5 = zext i32 %4 to i64
  %6 = load i32, ptr @counter, align 4, !tbaa !6
  call void @CRYPTO_chacha_20(ptr noundef nonnull @output, ptr noundef nonnull @input, i64 noundef %5, ptr noundef nonnull @key, ptr noundef nonnull @nonce, i32 noundef %6)
  %7 = add nuw nsw i32 %2, 1
  %8 = icmp eq i32 %7, 100
  br i1 %8, label %9, label %1, !llvm.loop !20

9:                                                ; preds = %1
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.fshl.v4i32(<4 x i32>, <4 x i32>, <4 x i32>) #5

attributes #0 = { nofree nosync nounwind memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nofree noinline nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{!"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
!6 = !{!7, !7, i64 0}
!7 = !{!"int", !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C/C++ TBAA"}
!10 = !{!8, !8, i64 0}
!11 = distinct !{!11, !5, !12, !13}
!12 = !{!"llvm.loop.isvectorized", i32 1}
!13 = !{!"llvm.loop.unroll.runtime.disable"}
!14 = distinct !{!14, !5, !12, !13}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
!17 = distinct !{!17, !5, !12}
!18 = distinct !{!18, !5}
!19 = distinct !{!19, !5}
!20 = distinct !{!20, !5}

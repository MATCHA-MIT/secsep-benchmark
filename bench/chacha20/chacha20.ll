; ModuleID = 'src/bench/bench_chacha20.c'
source_filename = "src/bench/bench_chacha20.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@key = dso_local global [32 x i8] c"\98\BE\F1F\9B\E7&\987\A4[\FB\C9*Zj\C7bP|\F9dC\BF3\B9k\1B\D4\C6\F8\F6", section "secret", align 16
@nonce = dso_local global [12 x i8] c"D\E7\92\D635\AB\B1X.\92S", section "secret", align 1
@counter = dso_local local_unnamed_addr global i32 42, section "secret", align 4
@input = dso_local global [1024 x i8] c"X(\D506,`U)\F8\E1\8C\AE\15\15&\F2:s\A0\F3\12\A3\88_+t#=\C9\05#\C6TI\1ED\88\14\D9\DA7\15\DC\B7\E4#\B3\9D~\16h5\FC\02m\CC\8A\E5\DD_\E4\D2Vo\12\9C\9C}j8H\BD\DF\D9\AC\1B\A2M\C5C\04<\D7\99\E1\A7\13\9CQ\C2m\F9\CF\07;\E4\BF\93\A3\A9\B4\C5\F0\1A\E4\8D_\C6\C4|iz\DE\1A\C1\C9\CF\C2Nz%,2\E9\17\BAh\F17]b\84F\F5\80\7F\1Aq\F7\BErK\B8\1C\FE>\BD\AE\0Ds\0D\87J1\C3=Fo\B3\D7k\E3\B8p\17\8Ezj\0E\BF\A8\BC+\DB\FAO\B6& \EEc\F0m&\ACj\187nY\81\D1`\E6@\D5mh\BA\8BeJ\F9\F1\AEV$\8F\E3\8E\E7~o\CF\92\DF\A9u:\D6.\1C\AF\F2\D6\8B9\AD\D2]\FB\D7\DF\05W\0D\F7\F6\8F-\14\B0N\1A<w\04\CD<\\XR\10o\CF\\\03\C8_\85+\05\82`\DA\CC\CD\D6\88\BF\C0\10\B3oTTB\BCKw!M\EE\87E\06L`8\D2~\1D0lU\F08\80\1C\DE=\EAh>\F6>Y\CF\0D\08\AE\8C\02\0B\C1rj\B4m\F3\F7\B3\EF:\B1\06\F2\F4\D6i{>\A2\1611y\B63\A9\CA\8A\A8\BE\F3\E98(\D1\E1;N.G5\A4a\14\1EB,IU\EA\E3\B3\CE9\D3\B3\EFJMxI\BD\F6|\0A,\D3&\CB\D9j\ADc\93\A7)\92\DC\1F\AFa\82\80t\B2\9CJ\86sP\D8\D1\FF\EE\1A\E2\DD\A2a\BD\10\C3_g\9F)\E4\D3p\E5g:\D2 \00\CC%\15\96TE\85\ED\82\88;\9F;\C3\04\D4#\B1\0D\DC\C8&\9D(\B3%MR\E53\F3\ED,\B8\1A\CF\C3R\B4/\C7y\96\14}r'r\85\EAmA\A0\22\13m\06\83\A4\DD\0Fi\D2\01\CD\C6\B8d\\,y\D1\C7\D31\DB,\FF\DA\D0i1\AD\83_\EDj\97\E4\00C\B0.\97\AE\00_\\\B9\E89\80\10\CA\0C\FA\F0\B5\CD\AA'\11`\D9!\86\93\91\9F-\1A\8E\DE\0B\B5\CB\05$0EM\11u\FD\E5\A0\A9N:\8C;RZ7\18\05Jz\09j\E6\D5\A9\A6qGLP\E1>\8A!+O\0E\E3\CBr\C5(>Z3\ECH\92.\A1$W\09\0F\01\85;49~\C7\90b\E2\DC]\0A,Q&\95:\95\92\A59\8F\0C\83\0B\9D8\AB\98*\C4\01\C4\0Dw\13\CB\CA\F1(1Ru',\F0\04\86\C8\F3=\F2\9D\8FUR@?\AA\22\7F\E7i;\EED\09\DE\FF\B0i:\AEt\E9\9D3\AE\8Bm`\04\FFS?\88\E9c\9B\B1m,\22\15Z\15\D9\E5\CB\03x<\CAY\8C\C8\C2\86\FF\D2y\D6\C6\EC[\BB\A0\AE\01 \09.8]\DA]\E0YN\E5\8B\84\8F\B6\E0V\9F!\A1\CF\B2\0F,\93\F8\CF7\C1\9F2\98!eRfn\D3q\98U\B9F\9F\1A5\C4GibpKw\9E\E4!\E62Z&\05\BAWS\D7\9BU<\BBSy`\9C\C8M\F7\F5\1DT\02\91h\0E\AA\CAZx\0C(\9A\C3\ACI\C0\F4\85\EEYv~(N\F1\\c\F7\CE\0E,!\A0X\E9\01\FD\EB\D1\AF\E6\EF\93\B3\95Q`\A2t@\15\E5\F4\0A\CAm\9A7BMZXI\0F\E9\02\FCw\D8Y\DE\DD\ADK\99.ds\ADB/\F3,\0DI\E4.l\A4su\18\14\85\BBd\B4\A1\B0n\01\C0\CF\17\9C\C5(\C3-l\17*=\06\\\F3\B4Iu\AD\17i\D4\CAe\AEDq\A5\F6\0D\0F\8E7\C7C\CEk\08\E9\D14H\8F\C9\FC\F3]-\ECb\D3\F0\B3\FE.@UvT\C7\B4a\16\CC|\1C\19$\E6M\D4\C3wg\1F<ty\A1\F8\85\88\1Do\A4~,!\9FI\F5\AAN\F3J\FA\9D\BE\F6\CE\DA\B5\AB9\BD\16A\A9J\AC\09\01\CA", section "secret", align 16
@output = dso_local global [1024 x i8] zeroinitializer, section "secret", align 16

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

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_chacha_20(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i64 noundef %2, ptr nocapture noundef readonly %3, ptr nocapture noundef readonly %4, i32 noundef %5) local_unnamed_addr #2 {
  %7 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(i64 64, ptr nonnull %7) #4
  %8 = load <4 x i32>, ptr %3, align 1
  %9 = getelementptr inbounds i8, ptr %3, i64 16
  %10 = load <4 x i32>, ptr %9, align 1
  %11 = load i32, ptr %4, align 1
  %12 = icmp eq i64 %2, 0
  br i1 %12, label %186, label %13

13:                                               ; preds = %6
  %14 = getelementptr inbounds i8, ptr %4, i64 4
  %15 = load <2 x i32>, ptr %14, align 1
  %16 = getelementptr inbounds i8, ptr %7, i64 8
  %17 = getelementptr inbounds i8, ptr %7, i64 16
  %18 = getelementptr inbounds i8, ptr %7, i64 32
  %19 = getelementptr inbounds i8, ptr %7, i64 48
  %20 = shufflevector <2 x i32> %15, <2 x i32> poison, <4 x i32> <i32 0, i32 1, i32 undef, i32 undef>
  %21 = extractelement <2 x i32> %15, i64 0
  %22 = extractelement <2 x i32> %15, i64 1
  %23 = insertelement <4 x i32> poison, i32 %21, i64 0
  %24 = insertelement <4 x i32> %23, i32 %22, i64 1
  %25 = shufflevector <4 x i32> %10, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  br label %26

26:                                               ; preds = %13, %180
  %27 = phi ptr [ %0, %13 ], [ %181, %180 ]
  %28 = phi ptr [ %1, %13 ], [ %182, %180 ]
  %29 = phi i64 [ %2, %13 ], [ %183, %180 ]
  %30 = phi i32 [ %5, %13 ], [ %184, %180 ]
  %31 = ptrtoint ptr %27 to i64
  %32 = ptrtoint ptr %28 to i64
  %33 = insertelement <4 x i32> %24, i32 %30, i64 2
  %34 = insertelement <4 x i32> %33, i32 %11, i64 3
  br label %35

35:                                               ; preds = %35, %26
  %36 = phi i32 [ 20, %26 ], [ %73, %35 ]
  %37 = phi <4 x i32> [ %8, %26 ], [ %72, %35 ]
  %38 = phi <4 x i32> [ <i32 1797285236, i32 1634760805, i32 857760878, i32 2036477234>, %26 ], [ %67, %35 ]
  %39 = phi <4 x i32> [ %34, %26 ], [ %69, %35 ]
  %40 = phi <4 x i32> [ %25, %26 ], [ %70, %35 ]
  %41 = shufflevector <4 x i32> %37, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %42 = add <4 x i32> %38, %41
  %43 = shufflevector <4 x i32> %42, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %44 = xor <4 x i32> %39, %43
  %45 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %44, <4 x i32> %44, <4 x i32> <i32 16, i32 16, i32 16, i32 16>)
  %46 = shufflevector <4 x i32> %45, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %47 = add <4 x i32> %46, %40
  %48 = shufflevector <4 x i32> %47, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  %49 = xor <4 x i32> %48, %41
  %50 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %49, <4 x i32> %49, <4 x i32> <i32 12, i32 12, i32 12, i32 12>)
  %51 = add <4 x i32> %50, %42
  %52 = shufflevector <4 x i32> %51, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %53 = xor <4 x i32> %52, %45
  %54 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %53, <4 x i32> %53, <4 x i32> <i32 8, i32 8, i32 8, i32 8>)
  %55 = shufflevector <4 x i32> %54, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %56 = add <4 x i32> %55, %47
  %57 = shufflevector <4 x i32> %56, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %58 = shufflevector <4 x i32> %50, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  %59 = xor <4 x i32> %57, %58
  %60 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %59, <4 x i32> %59, <4 x i32> <i32 7, i32 7, i32 7, i32 7>)
  %61 = add <4 x i32> %51, %60
  %62 = xor <4 x i32> %54, %61
  %63 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %62, <4 x i32> %62, <4 x i32> <i32 16, i32 16, i32 16, i32 16>)
  %64 = add <4 x i32> %63, %56
  %65 = xor <4 x i32> %64, %60
  %66 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %65, <4 x i32> %65, <4 x i32> <i32 12, i32 12, i32 12, i32 12>)
  %67 = add <4 x i32> %66, %61
  %68 = xor <4 x i32> %67, %63
  %69 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %68, <4 x i32> %68, <4 x i32> <i32 8, i32 8, i32 8, i32 8>)
  %70 = add <4 x i32> %69, %64
  %71 = xor <4 x i32> %70, %66
  %72 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %71, <4 x i32> %71, <4 x i32> <i32 7, i32 7, i32 7, i32 7>)
  %73 = add nsw i32 %36, -2
  %74 = icmp ugt i32 %36, 2
  br i1 %74, label %35, label %75, !llvm.loop !6

75:                                               ; preds = %35
  %76 = call i64 @llvm.umin.i64(i64 %29, i64 64)
  %77 = add <4 x i32> %72, %8
  %78 = shufflevector <4 x i32> %70, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %79 = shufflevector <4 x i32> %67, <4 x i32> undef, <2 x i32> <i32 1, i32 2>
  %80 = add <2 x i32> %79, <i32 1634760805, i32 857760878>
  store <2 x i32> %80, ptr %7, align 16
  %81 = shufflevector <4 x i32> %67, <4 x i32> undef, <2 x i32> <i32 3, i32 0>
  %82 = add <2 x i32> %81, <i32 2036477234, i32 1797285236>
  store <2 x i32> %82, ptr %16, align 8
  store <4 x i32> %77, ptr %17, align 16
  %83 = add <4 x i32> %78, %10
  store <4 x i32> %83, ptr %18, align 16
  %84 = insertelement <4 x i32> %20, i32 %30, i64 2
  %85 = insertelement <4 x i32> %84, i32 %11, i64 3
  %86 = add <4 x i32> %69, %85
  %87 = shufflevector <4 x i32> %86, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  store <4 x i32> %87, ptr %19, align 16
  %88 = icmp eq i64 %76, 0
  br i1 %88, label %180, label %89

89:                                               ; preds = %75
  %90 = icmp ult i64 %76, 8
  %91 = sub i64 %31, %32
  %92 = icmp ult i64 %91, 16
  %93 = select i1 %90, i1 true, i1 %92
  br i1 %93, label %128, label %94

94:                                               ; preds = %89
  %95 = icmp ult i64 %76, 16
  br i1 %95, label %113, label %96

96:                                               ; preds = %94
  %97 = and i64 %76, 112
  br label %98

98:                                               ; preds = %98, %96
  %99 = phi i64 [ 0, %96 ], [ %106, %98 ]
  %100 = getelementptr inbounds i8, ptr %28, i64 %99
  %101 = load <16 x i8>, ptr %100, align 1, !tbaa !7
  %102 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %99
  %103 = load <16 x i8>, ptr %102, align 16, !tbaa !7
  %104 = xor <16 x i8> %103, %101
  %105 = getelementptr inbounds i8, ptr %27, i64 %99
  store <16 x i8> %104, ptr %105, align 1, !tbaa !7
  %106 = add nuw i64 %99, 16
  %107 = icmp eq i64 %106, %97
  br i1 %107, label %108, label %98, !llvm.loop !10

108:                                              ; preds = %98
  %109 = icmp eq i64 %76, %97
  br i1 %109, label %180, label %110

110:                                              ; preds = %108
  %111 = and i64 %76, 8
  %112 = icmp eq i64 %111, 0
  br i1 %112, label %128, label %113

113:                                              ; preds = %94, %110
  %114 = phi i64 [ %97, %110 ], [ 0, %94 ]
  %115 = and i64 %76, 120
  br label %116

116:                                              ; preds = %116, %113
  %117 = phi i64 [ %114, %113 ], [ %124, %116 ]
  %118 = getelementptr inbounds i8, ptr %28, i64 %117
  %119 = load <8 x i8>, ptr %118, align 1, !tbaa !7
  %120 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %117
  %121 = load <8 x i8>, ptr %120, align 8, !tbaa !7
  %122 = xor <8 x i8> %121, %119
  %123 = getelementptr inbounds i8, ptr %27, i64 %117
  store <8 x i8> %122, ptr %123, align 1, !tbaa !7
  %124 = add nuw i64 %117, 8
  %125 = icmp eq i64 %124, %115
  br i1 %125, label %126, label %116, !llvm.loop !13

126:                                              ; preds = %116
  %127 = icmp eq i64 %76, %115
  br i1 %127, label %180, label %128

128:                                              ; preds = %89, %110, %126
  %129 = phi i64 [ 0, %89 ], [ %97, %110 ], [ %115, %126 ]
  %130 = xor i64 %129, -1
  %131 = add nsw i64 %76, %130
  %132 = and i64 %76, 3
  %133 = icmp eq i64 %132, 0
  br i1 %133, label %146, label %134

134:                                              ; preds = %128, %134
  %135 = phi i64 [ %143, %134 ], [ %129, %128 ]
  %136 = phi i64 [ %144, %134 ], [ 0, %128 ]
  %137 = getelementptr inbounds i8, ptr %28, i64 %135
  %138 = load i8, ptr %137, align 1, !tbaa !7
  %139 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %135
  %140 = load i8, ptr %139, align 1, !tbaa !7
  %141 = xor i8 %140, %138
  %142 = getelementptr inbounds i8, ptr %27, i64 %135
  store i8 %141, ptr %142, align 1, !tbaa !7
  %143 = add nuw nsw i64 %135, 1
  %144 = add i64 %136, 1
  %145 = icmp eq i64 %144, %132
  br i1 %145, label %146, label %134, !llvm.loop !14

146:                                              ; preds = %134, %128
  %147 = phi i64 [ %129, %128 ], [ %143, %134 ]
  %148 = icmp ult i64 %131, 3
  br i1 %148, label %180, label %149

149:                                              ; preds = %146, %149
  %150 = phi i64 [ %178, %149 ], [ %147, %146 ]
  %151 = getelementptr inbounds i8, ptr %28, i64 %150
  %152 = load i8, ptr %151, align 1, !tbaa !7
  %153 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %150
  %154 = load i8, ptr %153, align 1, !tbaa !7
  %155 = xor i8 %154, %152
  %156 = getelementptr inbounds i8, ptr %27, i64 %150
  store i8 %155, ptr %156, align 1, !tbaa !7
  %157 = add nuw nsw i64 %150, 1
  %158 = getelementptr inbounds i8, ptr %28, i64 %157
  %159 = load i8, ptr %158, align 1, !tbaa !7
  %160 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %157
  %161 = load i8, ptr %160, align 1, !tbaa !7
  %162 = xor i8 %161, %159
  %163 = getelementptr inbounds i8, ptr %27, i64 %157
  store i8 %162, ptr %163, align 1, !tbaa !7
  %164 = add nuw nsw i64 %150, 2
  %165 = getelementptr inbounds i8, ptr %28, i64 %164
  %166 = load i8, ptr %165, align 1, !tbaa !7
  %167 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %164
  %168 = load i8, ptr %167, align 1, !tbaa !7
  %169 = xor i8 %168, %166
  %170 = getelementptr inbounds i8, ptr %27, i64 %164
  store i8 %169, ptr %170, align 1, !tbaa !7
  %171 = add nuw nsw i64 %150, 3
  %172 = getelementptr inbounds i8, ptr %28, i64 %171
  %173 = load i8, ptr %172, align 1, !tbaa !7
  %174 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %171
  %175 = load i8, ptr %174, align 1, !tbaa !7
  %176 = xor i8 %175, %173
  %177 = getelementptr inbounds i8, ptr %27, i64 %171
  store i8 %176, ptr %177, align 1, !tbaa !7
  %178 = add nuw nsw i64 %150, 4
  %179 = icmp eq i64 %178, %76
  br i1 %179, label %180, label %149, !llvm.loop !16

180:                                              ; preds = %146, %149, %108, %126, %75
  %181 = getelementptr inbounds i8, ptr %27, i64 %76
  %182 = getelementptr inbounds i8, ptr %28, i64 %76
  %183 = sub i64 %29, %76
  %184 = add i32 %30, 1
  %185 = icmp eq i64 %183, 0
  br i1 %185, label %186, label %26, !llvm.loop !17

186:                                              ; preds = %180, %6
  call void @llvm.lifetime.end.p0(i64 64, ptr nonnull %7) #4
  ret void
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #2 {
  %1 = load i32, ptr @counter, align 4, !tbaa !18
  call void @CRYPTO_chacha_20(ptr noundef nonnull @output, ptr noundef nonnull @input, i64 noundef 1024, ptr noundef nonnull @key, ptr noundef nonnull @nonce, i32 noundef %1)
  ret i32 0
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.fshl.v4i32(<4 x i32>, <4 x i32>, <4 x i32>) #3

attributes #0 = { nofree nosync nounwind memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nounwind }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{!"Ubuntu clang version 16.0.6 (23ubuntu4)"}
!4 = distinct !{!4, !5}
!5 = !{!"llvm.loop.mustprogress"}
!6 = distinct !{!6, !5}
!7 = !{!8, !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C/C++ TBAA"}
!10 = distinct !{!10, !5, !11, !12}
!11 = !{!"llvm.loop.isvectorized", i32 1}
!12 = !{!"llvm.loop.unroll.runtime.disable"}
!13 = distinct !{!13, !5, !11, !12}
!14 = distinct !{!14, !15}
!15 = !{!"llvm.loop.unroll.disable"}
!16 = distinct !{!16, !5, !11}
!17 = distinct !{!17, !5}
!18 = !{!19, !19, i64 0}
!19 = !{!"int", !8, i64 0}

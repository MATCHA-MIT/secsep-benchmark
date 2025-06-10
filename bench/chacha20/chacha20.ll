; ModuleID = 'src/bench/bench_chacha20.c'
source_filename = "src/bench/bench_chacha20.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [53 x i8] c"!buffers_alias(out, in_len, in, in_len) || in == out\00", align 1
@.str.1 = private unnamed_addr constant [22 x i8] c"src/chacha20/chacha.c\00", align 1
@__PRETTY_FUNCTION__.CRYPTO_chacha_20 = private unnamed_addr constant [102 x i8] c"void CRYPTO_chacha_20(uint8_t *, const uint8_t *, size_t, const uint8_t *, const uint8_t *, uint32_t)\00", align 1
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

; Function Attrs: nounwind
define dso_local void @CRYPTO_chacha_20(ptr noundef %0, ptr noundef %1, i64 noundef %2, ptr nocapture noundef readonly %3, ptr nocapture noundef readonly %4, i32 noundef %5) local_unnamed_addr #2 {
  %7 = alloca [64 x i8], align 16
  %8 = ptrtoint ptr %0 to i64
  %9 = ptrtoint ptr %1 to i64
  %10 = add i64 %8, %2
  %11 = icmp ule i64 %10, %9
  %12 = add i64 %9, %2
  %13 = icmp ule i64 %12, %8
  %14 = or i1 %11, %13
  %15 = icmp eq ptr %1, %0
  %16 = or i1 %15, %14
  br i1 %16, label %18, label %17

17:                                               ; preds = %6
  call void @__assert_fail(ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, i32 noundef 152, ptr noundef nonnull @__PRETTY_FUNCTION__.CRYPTO_chacha_20) #5
  unreachable

18:                                               ; preds = %6
  call void @llvm.lifetime.start.p0(i64 64, ptr nonnull %7) #6
  %19 = load <4 x i32>, ptr %3, align 1
  %20 = getelementptr inbounds i8, ptr %3, i64 16
  %21 = load <4 x i32>, ptr %20, align 1
  %22 = load i32, ptr %4, align 1
  %23 = icmp eq i64 %2, 0
  br i1 %23, label %197, label %24

24:                                               ; preds = %18
  %25 = getelementptr inbounds i8, ptr %4, i64 4
  %26 = load <2 x i32>, ptr %25, align 1
  %27 = getelementptr inbounds i8, ptr %7, i64 8
  %28 = getelementptr inbounds i8, ptr %7, i64 16
  %29 = getelementptr inbounds i8, ptr %7, i64 32
  %30 = getelementptr inbounds i8, ptr %7, i64 48
  %31 = shufflevector <2 x i32> %26, <2 x i32> poison, <4 x i32> <i32 0, i32 1, i32 undef, i32 undef>
  %32 = extractelement <2 x i32> %26, i64 0
  %33 = extractelement <2 x i32> %26, i64 1
  %34 = insertelement <4 x i32> poison, i32 %32, i64 0
  %35 = insertelement <4 x i32> %34, i32 %33, i64 1
  %36 = shufflevector <4 x i32> %21, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  br label %37

37:                                               ; preds = %24, %191
  %38 = phi ptr [ %0, %24 ], [ %192, %191 ]
  %39 = phi ptr [ %1, %24 ], [ %193, %191 ]
  %40 = phi i64 [ %2, %24 ], [ %194, %191 ]
  %41 = phi i32 [ %5, %24 ], [ %195, %191 ]
  %42 = ptrtoint ptr %38 to i64
  %43 = ptrtoint ptr %39 to i64
  %44 = insertelement <4 x i32> %35, i32 %41, i64 2
  %45 = insertelement <4 x i32> %44, i32 %22, i64 3
  br label %46

46:                                               ; preds = %46, %37
  %47 = phi i32 [ 20, %37 ], [ %84, %46 ]
  %48 = phi <4 x i32> [ %19, %37 ], [ %83, %46 ]
  %49 = phi <4 x i32> [ <i32 1797285236, i32 1634760805, i32 857760878, i32 2036477234>, %37 ], [ %78, %46 ]
  %50 = phi <4 x i32> [ %45, %37 ], [ %80, %46 ]
  %51 = phi <4 x i32> [ %36, %37 ], [ %81, %46 ]
  %52 = shufflevector <4 x i32> %48, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %53 = add <4 x i32> %49, %52
  %54 = shufflevector <4 x i32> %53, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %55 = xor <4 x i32> %50, %54
  %56 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %55, <4 x i32> %55, <4 x i32> <i32 16, i32 16, i32 16, i32 16>)
  %57 = shufflevector <4 x i32> %56, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %58 = add <4 x i32> %57, %51
  %59 = shufflevector <4 x i32> %58, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  %60 = xor <4 x i32> %59, %52
  %61 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %60, <4 x i32> %60, <4 x i32> <i32 12, i32 12, i32 12, i32 12>)
  %62 = add <4 x i32> %61, %53
  %63 = shufflevector <4 x i32> %62, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %64 = xor <4 x i32> %63, %56
  %65 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %64, <4 x i32> %64, <4 x i32> <i32 8, i32 8, i32 8, i32 8>)
  %66 = shufflevector <4 x i32> %65, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %67 = add <4 x i32> %66, %58
  %68 = shufflevector <4 x i32> %67, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %69 = shufflevector <4 x i32> %61, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  %70 = xor <4 x i32> %68, %69
  %71 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %70, <4 x i32> %70, <4 x i32> <i32 7, i32 7, i32 7, i32 7>)
  %72 = add <4 x i32> %62, %71
  %73 = xor <4 x i32> %65, %72
  %74 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %73, <4 x i32> %73, <4 x i32> <i32 16, i32 16, i32 16, i32 16>)
  %75 = add <4 x i32> %74, %67
  %76 = xor <4 x i32> %75, %71
  %77 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %76, <4 x i32> %76, <4 x i32> <i32 12, i32 12, i32 12, i32 12>)
  %78 = add <4 x i32> %77, %72
  %79 = xor <4 x i32> %78, %74
  %80 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %79, <4 x i32> %79, <4 x i32> <i32 8, i32 8, i32 8, i32 8>)
  %81 = add <4 x i32> %80, %75
  %82 = xor <4 x i32> %81, %77
  %83 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %82, <4 x i32> %82, <4 x i32> <i32 7, i32 7, i32 7, i32 7>)
  %84 = add nsw i32 %47, -2
  %85 = icmp ugt i32 %47, 2
  br i1 %85, label %46, label %86, !llvm.loop !6

86:                                               ; preds = %46
  %87 = call i64 @llvm.umin.i64(i64 %40, i64 64)
  %88 = add <4 x i32> %83, %19
  %89 = shufflevector <4 x i32> %81, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %90 = shufflevector <4 x i32> %78, <4 x i32> undef, <2 x i32> <i32 1, i32 2>
  %91 = add <2 x i32> %90, <i32 1634760805, i32 857760878>
  store <2 x i32> %91, ptr %7, align 16
  %92 = shufflevector <4 x i32> %78, <4 x i32> undef, <2 x i32> <i32 3, i32 0>
  %93 = add <2 x i32> %92, <i32 2036477234, i32 1797285236>
  store <2 x i32> %93, ptr %27, align 8
  store <4 x i32> %88, ptr %28, align 16
  %94 = add <4 x i32> %89, %21
  store <4 x i32> %94, ptr %29, align 16
  %95 = insertelement <4 x i32> %31, i32 %41, i64 2
  %96 = insertelement <4 x i32> %95, i32 %22, i64 3
  %97 = add <4 x i32> %80, %96
  %98 = shufflevector <4 x i32> %97, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  store <4 x i32> %98, ptr %30, align 16
  %99 = icmp eq i64 %87, 0
  br i1 %99, label %191, label %100

100:                                              ; preds = %86
  %101 = icmp ult i64 %87, 8
  %102 = sub i64 %42, %43
  %103 = icmp ult i64 %102, 16
  %104 = select i1 %101, i1 true, i1 %103
  br i1 %104, label %139, label %105

105:                                              ; preds = %100
  %106 = icmp ult i64 %87, 16
  br i1 %106, label %124, label %107

107:                                              ; preds = %105
  %108 = and i64 %87, 112
  br label %109

109:                                              ; preds = %109, %107
  %110 = phi i64 [ 0, %107 ], [ %117, %109 ]
  %111 = getelementptr inbounds i8, ptr %39, i64 %110
  %112 = load <16 x i8>, ptr %111, align 1, !tbaa !7
  %113 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %110
  %114 = load <16 x i8>, ptr %113, align 16, !tbaa !7
  %115 = xor <16 x i8> %114, %112
  %116 = getelementptr inbounds i8, ptr %38, i64 %110
  store <16 x i8> %115, ptr %116, align 1, !tbaa !7
  %117 = add nuw i64 %110, 16
  %118 = icmp eq i64 %117, %108
  br i1 %118, label %119, label %109, !llvm.loop !10

119:                                              ; preds = %109
  %120 = icmp eq i64 %87, %108
  br i1 %120, label %191, label %121

121:                                              ; preds = %119
  %122 = and i64 %87, 8
  %123 = icmp eq i64 %122, 0
  br i1 %123, label %139, label %124

124:                                              ; preds = %105, %121
  %125 = phi i64 [ %108, %121 ], [ 0, %105 ]
  %126 = and i64 %87, 120
  br label %127

127:                                              ; preds = %127, %124
  %128 = phi i64 [ %125, %124 ], [ %135, %127 ]
  %129 = getelementptr inbounds i8, ptr %39, i64 %128
  %130 = load <8 x i8>, ptr %129, align 1, !tbaa !7
  %131 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %128
  %132 = load <8 x i8>, ptr %131, align 8, !tbaa !7
  %133 = xor <8 x i8> %132, %130
  %134 = getelementptr inbounds i8, ptr %38, i64 %128
  store <8 x i8> %133, ptr %134, align 1, !tbaa !7
  %135 = add nuw i64 %128, 8
  %136 = icmp eq i64 %135, %126
  br i1 %136, label %137, label %127, !llvm.loop !13

137:                                              ; preds = %127
  %138 = icmp eq i64 %87, %126
  br i1 %138, label %191, label %139

139:                                              ; preds = %100, %121, %137
  %140 = phi i64 [ 0, %100 ], [ %108, %121 ], [ %126, %137 ]
  %141 = xor i64 %140, -1
  %142 = add nsw i64 %87, %141
  %143 = and i64 %87, 3
  %144 = icmp eq i64 %143, 0
  br i1 %144, label %157, label %145

145:                                              ; preds = %139, %145
  %146 = phi i64 [ %154, %145 ], [ %140, %139 ]
  %147 = phi i64 [ %155, %145 ], [ 0, %139 ]
  %148 = getelementptr inbounds i8, ptr %39, i64 %146
  %149 = load i8, ptr %148, align 1, !tbaa !7
  %150 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %146
  %151 = load i8, ptr %150, align 1, !tbaa !7
  %152 = xor i8 %151, %149
  %153 = getelementptr inbounds i8, ptr %38, i64 %146
  store i8 %152, ptr %153, align 1, !tbaa !7
  %154 = add nuw nsw i64 %146, 1
  %155 = add i64 %147, 1
  %156 = icmp eq i64 %155, %143
  br i1 %156, label %157, label %145, !llvm.loop !14

157:                                              ; preds = %145, %139
  %158 = phi i64 [ %140, %139 ], [ %154, %145 ]
  %159 = icmp ult i64 %142, 3
  br i1 %159, label %191, label %160

160:                                              ; preds = %157, %160
  %161 = phi i64 [ %189, %160 ], [ %158, %157 ]
  %162 = getelementptr inbounds i8, ptr %39, i64 %161
  %163 = load i8, ptr %162, align 1, !tbaa !7
  %164 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %161
  %165 = load i8, ptr %164, align 1, !tbaa !7
  %166 = xor i8 %165, %163
  %167 = getelementptr inbounds i8, ptr %38, i64 %161
  store i8 %166, ptr %167, align 1, !tbaa !7
  %168 = add nuw nsw i64 %161, 1
  %169 = getelementptr inbounds i8, ptr %39, i64 %168
  %170 = load i8, ptr %169, align 1, !tbaa !7
  %171 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %168
  %172 = load i8, ptr %171, align 1, !tbaa !7
  %173 = xor i8 %172, %170
  %174 = getelementptr inbounds i8, ptr %38, i64 %168
  store i8 %173, ptr %174, align 1, !tbaa !7
  %175 = add nuw nsw i64 %161, 2
  %176 = getelementptr inbounds i8, ptr %39, i64 %175
  %177 = load i8, ptr %176, align 1, !tbaa !7
  %178 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %175
  %179 = load i8, ptr %178, align 1, !tbaa !7
  %180 = xor i8 %179, %177
  %181 = getelementptr inbounds i8, ptr %38, i64 %175
  store i8 %180, ptr %181, align 1, !tbaa !7
  %182 = add nuw nsw i64 %161, 3
  %183 = getelementptr inbounds i8, ptr %39, i64 %182
  %184 = load i8, ptr %183, align 1, !tbaa !7
  %185 = getelementptr inbounds [64 x i8], ptr %7, i64 0, i64 %182
  %186 = load i8, ptr %185, align 1, !tbaa !7
  %187 = xor i8 %186, %184
  %188 = getelementptr inbounds i8, ptr %38, i64 %182
  store i8 %187, ptr %188, align 1, !tbaa !7
  %189 = add nuw nsw i64 %161, 4
  %190 = icmp eq i64 %189, %87
  br i1 %190, label %191, label %160, !llvm.loop !16

191:                                              ; preds = %157, %160, %119, %137, %86
  %192 = getelementptr inbounds i8, ptr %38, i64 %87
  %193 = getelementptr inbounds i8, ptr %39, i64 %87
  %194 = sub i64 %40, %87
  %195 = add i32 %41, 1
  %196 = icmp eq i64 %194, 0
  br i1 %196, label %197, label %37, !llvm.loop !17

197:                                              ; preds = %191, %18
  call void @llvm.lifetime.end.p0(i64 64, ptr nonnull %7) #6
  ret void
}

; Function Attrs: noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: nounwind
define dso_local i32 @main() local_unnamed_addr #2 {
  %1 = load i32, ptr @counter, align 4, !tbaa !18
  call void @CRYPTO_chacha_20(ptr noundef nonnull @output, ptr noundef nonnull @input, i64 noundef 1024, ptr noundef nonnull @key, ptr noundef nonnull @nonce, i32 noundef %1)
  ret i32 0
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.fshl.v4i32(<4 x i32>, <4 x i32>, <4 x i32>) #4

attributes #0 = { nofree nosync nounwind memory(argmem: readwrite) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nounwind "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { noreturn nounwind "disable-tail-calls"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { noreturn nounwind }
attributes #6 = { nounwind }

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

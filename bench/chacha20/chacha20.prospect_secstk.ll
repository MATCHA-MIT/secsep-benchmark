; ModuleID = 'src/bench/bench_chacha20.c'
source_filename = "src/bench/bench_chacha20.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@CRYPTO_chacha_20.todo = internal unnamed_addr global i64 0, section ".secsep.public", align 8
@key = dso_local global [32 x i8] c"\98\BE\F1F\9B\E7&\987\A4[\FB\C9*Zj\C7bP|\F9dC\BF3\B9k\1B\D4\C6\F8\F6", section ".secsep.secret", align 16
@nonce = dso_local global [12 x i8] c"D\E7\92\D635\AB\B1X.\92S", section ".secsep.secret", align 1
@counter = dso_local local_unnamed_addr global i32 42, section ".secsep.secret", align 4
@input = dso_local global [1024 x i8] c"X(\D506,`U)\F8\E1\8C\AE\15\15&\F2:s\A0\F3\12\A3\88_+t#=\C9\05#\C6TI\1ED\88\14\D9\DA7\15\DC\B7\E4#\B3\9D~\16h5\FC\02m\CC\8A\E5\DD_\E4\D2Vo\12\9C\9C}j8H\BD\DF\D9\AC\1B\A2M\C5C\04<\D7\99\E1\A7\13\9CQ\C2m\F9\CF\07;\E4\BF\93\A3\A9\B4\C5\F0\1A\E4\8D_\C6\C4|iz\DE\1A\C1\C9\CF\C2Nz%,2\E9\17\BAh\F17]b\84F\F5\80\7F\1Aq\F7\BErK\B8\1C\FE>\BD\AE\0Ds\0D\87J1\C3=Fo\B3\D7k\E3\B8p\17\8Ezj\0E\BF\A8\BC+\DB\FAO\B6& \EEc\F0m&\ACj\187nY\81\D1`\E6@\D5mh\BA\8BeJ\F9\F1\AEV$\8F\E3\8E\E7~o\CF\92\DF\A9u:\D6.\1C\AF\F2\D6\8B9\AD\D2]\FB\D7\DF\05W\0D\F7\F6\8F-\14\B0N\1A<w\04\CD<\\XR\10o\CF\\\03\C8_\85+\05\82`\DA\CC\CD\D6\88\BF\C0\10\B3oTTB\BCKw!M\EE\87E\06L`8\D2~\1D0lU\F08\80\1C\DE=\EAh>\F6>Y\CF\0D\08\AE\8C\02\0B\C1rj\B4m\F3\F7\B3\EF:\B1\06\F2\F4\D6i{>\A2\1611y\B63\A9\CA\8A\A8\BE\F3\E98(\D1\E1;N.G5\A4a\14\1EB,IU\EA\E3\B3\CE9\D3\B3\EFJMxI\BD\F6|\0A,\D3&\CB\D9j\ADc\93\A7)\92\DC\1F\AFa\82\80t\B2\9CJ\86sP\D8\D1\FF\EE\1A\E2\DD\A2a\BD\10\C3_g\9F)\E4\D3p\E5g:\D2 \00\CC%\15\96TE\85\ED\82\88;\9F;\C3\04\D4#\B1\0D\DC\C8&\9D(\B3%MR\E53\F3\ED,\B8\1A\CF\C3R\B4/\C7y\96\14}r'r\85\EAmA\A0\22\13m\06\83\A4\DD\0Fi\D2\01\CD\C6\B8d\\,y\D1\C7\D31\DB,\FF\DA\D0i1\AD\83_\EDj\97\E4\00C\B0.\97\AE\00_\\\B9\E89\80\10\CA\0C\FA\F0\B5\CD\AA'\11`\D9!\86\93\91\9F-\1A\8E\DE\0B\B5\CB\05$0EM\11u\FD\E5\A0\A9N:\8C;RZ7\18\05Jz\09j\E6\D5\A9\A6qGLP\E1>\8A!+O\0E\E3\CBr\C5(>Z3\ECH\92.\A1$W\09\0F\01\85;49~\C7\90b\E2\DC]\0A,Q&\95:\95\92\A59\8F\0C\83\0B\9D8\AB\98*\C4\01\C4\0Dw\13\CB\CA\F1(1Ru',\F0\04\86\C8\F3=\F2\9D\8FUR@?\AA\22\7F\E7i;\EED\09\DE\FF\B0i:\AEt\E9\9D3\AE\8Bm`\04\FFS?\88\E9c\9B\B1m,\22\15Z\15\D9\E5\CB\03x<\CAY\8C\C8\C2\86\FF\D2y\D6\C6\EC[\BB\A0\AE\01 \09.8]\DA]\E0YN\E5\8B\84\8F\B6\E0V\9F!\A1\CF\B2\0F,\93\F8\CF7\C1\9F2\98!eRfn\D3q\98U\B9F\9F\1A5\C4GibpKw\9E\E4!\E62Z&\05\BAWS\D7\9BU<\BBSy`\9C\C8M\F7\F5\1DT\02\91h\0E\AA\CAZx\0C(\9A\C3\ACI\C0\F4\85\EEYv~(N\F1\\c\F7\CE\0E,!\A0X\E9\01\FD\EB\D1\AF\E6\EF\93\B3\95Q`\A2t@\15\E5\F4\0A\CAm\9A7BMZXI\0F\E9\02\FCw\D8Y\DE\DD\ADK\99.ds\ADB/\F3,\0DI\E4.l\A4su\18\14\85\BBd\B4\A1\B0n\01\C0\CF\17\9C\C5(\C3-l\17*=\06\\\F3\B4Iu\AD\17i\D4\CAe\AEDq\A5\F6\0D\0F\8E7\C7C\CEk\08\E9\D14H\8F\C9\FC\F3]-\ECb\D3\F0\B3\FE.@UvT\C7\B4a\16\CC|\1C\19$\E6M\D4\C3wg\1F<ty\A1\F8\85\88\1Do\A4~,!\9FI\F5\AAN\F3J\FA\9D\BE\F6\CE\DA\B5\AB9\BD\16A\A9J\AC\09\01\CA", section ".secsep.secret", align 16
@output = dso_local global [1024 x i8] zeroinitializer, section ".secsep.secret", align 16
@main.t = internal unnamed_addr global i32 0, section ".secsep.public", align 4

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

; Function Attrs: nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local void @CRYPTO_chacha_20(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1, i64 noundef %2, ptr nocapture noundef readonly %3, ptr nocapture noundef readonly %4, i32 noundef %5) local_unnamed_addr #2 {
  %7 = alloca [16 x i32], align 16
  %8 = alloca [64 x i8], align 16
  call void @llvm.lifetime.start.p0(i64 64, ptr nonnull %7) #5
  call void @llvm.lifetime.start.p0(i64 64, ptr nonnull %8) #5
  store <4 x i32> <i32 1634760805, i32 857760878, i32 2036477234, i32 1797285236>, ptr %7, align 16, !tbaa !6
  %9 = getelementptr inbounds [16 x i32], ptr %7, i64 0, i64 4
  %10 = load <4 x i32>, ptr %3, align 1
  store <4 x i32> %10, ptr %9, align 16, !tbaa !6
  %11 = getelementptr inbounds i8, ptr %3, i64 16
  %12 = getelementptr inbounds [16 x i32], ptr %7, i64 0, i64 8
  %13 = load <4 x i32>, ptr %11, align 1
  store <4 x i32> %13, ptr %12, align 16, !tbaa !6
  %14 = getelementptr inbounds [16 x i32], ptr %7, i64 0, i64 12
  store i32 %5, ptr %14, align 16, !tbaa !6
  %15 = getelementptr inbounds [16 x i32], ptr %7, i64 0, i64 13
  %16 = load <2 x i32>, ptr %4, align 1
  store <2 x i32> %16, ptr %15, align 4, !tbaa !6
  %17 = getelementptr inbounds i8, ptr %4, i64 8
  %18 = load i32, ptr %17, align 1
  %19 = getelementptr inbounds [16 x i32], ptr %7, i64 0, i64 15
  store i32 %18, ptr %19, align 4, !tbaa !6
  %20 = icmp eq i64 %2, 0
  br i1 %20, label %133, label %21

21:                                               ; preds = %6, %127
  %22 = phi ptr [ %128, %127 ], [ %0, %6 ]
  %23 = phi ptr [ %129, %127 ], [ %1, %6 ]
  %24 = phi i64 [ %130, %127 ], [ %2, %6 ]
  %25 = phi i32 [ %131, %127 ], [ %5, %6 ]
  %26 = call i64 @llvm.umin.i64(i64 %24, i64 64)
  store i64 %26, ptr @CRYPTO_chacha_20.todo, align 8, !tbaa !10
  call fastcc void @chacha_core(ptr noundef nonnull %8, ptr noundef nonnull %7)
  %27 = icmp eq i64 %26, 0
  br i1 %27, label %127, label %28

28:                                               ; preds = %21
  %29 = ptrtoint ptr %23 to i64
  %30 = ptrtoint ptr %22 to i64
  %31 = icmp ult i64 %26, 8
  %32 = sub i64 %30, %29
  %33 = icmp ult i64 %32, 32
  %34 = select i1 %31, i1 true, i1 %33
  br i1 %34, label %75, label %35

35:                                               ; preds = %28
  %36 = icmp ult i64 %26, 32
  br i1 %36, label %60, label %37

37:                                               ; preds = %35
  %38 = and i64 %26, 96
  br label %39

39:                                               ; preds = %39, %37
  %40 = phi i64 [ 0, %37 ], [ %53, %39 ]
  %41 = getelementptr inbounds i8, ptr %23, i64 %40
  %42 = load <16 x i8>, ptr %41, align 1, !tbaa !12
  %43 = getelementptr inbounds i8, ptr %41, i64 16
  %44 = load <16 x i8>, ptr %43, align 1, !tbaa !12
  %45 = getelementptr inbounds [64 x i8], ptr %8, i64 0, i64 %40
  %46 = load <16 x i8>, ptr %45, align 16, !tbaa !12
  %47 = getelementptr inbounds i8, ptr %45, i64 16
  %48 = load <16 x i8>, ptr %47, align 16, !tbaa !12
  %49 = xor <16 x i8> %46, %42
  %50 = xor <16 x i8> %48, %44
  %51 = getelementptr inbounds i8, ptr %22, i64 %40
  store <16 x i8> %49, ptr %51, align 1, !tbaa !12
  %52 = getelementptr inbounds i8, ptr %51, i64 16
  store <16 x i8> %50, ptr %52, align 1, !tbaa !12
  %53 = add nuw i64 %40, 32
  %54 = icmp eq i64 %53, %38
  br i1 %54, label %55, label %39, !llvm.loop !13

55:                                               ; preds = %39
  %56 = icmp eq i64 %26, %38
  br i1 %56, label %127, label %57

57:                                               ; preds = %55
  %58 = and i64 %26, 24
  %59 = icmp eq i64 %58, 0
  br i1 %59, label %75, label %60

60:                                               ; preds = %35, %57
  %61 = phi i64 [ %38, %57 ], [ 0, %35 ]
  %62 = and i64 %26, 120
  br label %63

63:                                               ; preds = %63, %60
  %64 = phi i64 [ %61, %60 ], [ %71, %63 ]
  %65 = getelementptr inbounds i8, ptr %23, i64 %64
  %66 = load <8 x i8>, ptr %65, align 1, !tbaa !12
  %67 = getelementptr inbounds [64 x i8], ptr %8, i64 0, i64 %64
  %68 = load <8 x i8>, ptr %67, align 8, !tbaa !12
  %69 = xor <8 x i8> %68, %66
  %70 = getelementptr inbounds i8, ptr %22, i64 %64
  store <8 x i8> %69, ptr %70, align 1, !tbaa !12
  %71 = add nuw i64 %64, 8
  %72 = icmp eq i64 %71, %62
  br i1 %72, label %73, label %63, !llvm.loop !16

73:                                               ; preds = %63
  %74 = icmp eq i64 %26, %62
  br i1 %74, label %127, label %75

75:                                               ; preds = %28, %57, %73
  %76 = phi i64 [ 0, %28 ], [ %38, %57 ], [ %62, %73 ]
  %77 = xor i64 %76, -1
  %78 = add nsw i64 %26, %77
  %79 = and i64 %26, 3
  %80 = icmp eq i64 %79, 0
  br i1 %80, label %93, label %81

81:                                               ; preds = %75, %81
  %82 = phi i64 [ %90, %81 ], [ %76, %75 ]
  %83 = phi i64 [ %91, %81 ], [ 0, %75 ]
  %84 = getelementptr inbounds i8, ptr %23, i64 %82
  %85 = load i8, ptr %84, align 1, !tbaa !12
  %86 = getelementptr inbounds [64 x i8], ptr %8, i64 0, i64 %82
  %87 = load i8, ptr %86, align 1, !tbaa !12
  %88 = xor i8 %87, %85
  %89 = getelementptr inbounds i8, ptr %22, i64 %82
  store i8 %88, ptr %89, align 1, !tbaa !12
  %90 = add nuw i64 %82, 1
  %91 = add i64 %83, 1
  %92 = icmp eq i64 %91, %79
  br i1 %92, label %93, label %81, !llvm.loop !17

93:                                               ; preds = %81, %75
  %94 = phi i64 [ %76, %75 ], [ %90, %81 ]
  %95 = icmp ult i64 %78, 3
  br i1 %95, label %127, label %96

96:                                               ; preds = %93, %96
  %97 = phi i64 [ %125, %96 ], [ %94, %93 ]
  %98 = getelementptr inbounds i8, ptr %23, i64 %97
  %99 = load i8, ptr %98, align 1, !tbaa !12
  %100 = getelementptr inbounds [64 x i8], ptr %8, i64 0, i64 %97
  %101 = load i8, ptr %100, align 1, !tbaa !12
  %102 = xor i8 %101, %99
  %103 = getelementptr inbounds i8, ptr %22, i64 %97
  store i8 %102, ptr %103, align 1, !tbaa !12
  %104 = add nuw i64 %97, 1
  %105 = getelementptr inbounds i8, ptr %23, i64 %104
  %106 = load i8, ptr %105, align 1, !tbaa !12
  %107 = getelementptr inbounds [64 x i8], ptr %8, i64 0, i64 %104
  %108 = load i8, ptr %107, align 1, !tbaa !12
  %109 = xor i8 %108, %106
  %110 = getelementptr inbounds i8, ptr %22, i64 %104
  store i8 %109, ptr %110, align 1, !tbaa !12
  %111 = add nuw i64 %97, 2
  %112 = getelementptr inbounds i8, ptr %23, i64 %111
  %113 = load i8, ptr %112, align 1, !tbaa !12
  %114 = getelementptr inbounds [64 x i8], ptr %8, i64 0, i64 %111
  %115 = load i8, ptr %114, align 1, !tbaa !12
  %116 = xor i8 %115, %113
  %117 = getelementptr inbounds i8, ptr %22, i64 %111
  store i8 %116, ptr %117, align 1, !tbaa !12
  %118 = add nuw i64 %97, 3
  %119 = getelementptr inbounds i8, ptr %23, i64 %118
  %120 = load i8, ptr %119, align 1, !tbaa !12
  %121 = getelementptr inbounds [64 x i8], ptr %8, i64 0, i64 %118
  %122 = load i8, ptr %121, align 1, !tbaa !12
  %123 = xor i8 %122, %120
  %124 = getelementptr inbounds i8, ptr %22, i64 %118
  store i8 %123, ptr %124, align 1, !tbaa !12
  %125 = add nuw i64 %97, 4
  %126 = icmp eq i64 %125, %26
  br i1 %126, label %127, label %96, !llvm.loop !19

127:                                              ; preds = %93, %96, %55, %73, %21
  %128 = getelementptr inbounds i8, ptr %22, i64 %26
  %129 = getelementptr inbounds i8, ptr %23, i64 %26
  %130 = sub i64 %24, %26
  %131 = add i32 %25, 1
  store i32 %131, ptr %14, align 16, !tbaa !6
  %132 = icmp eq i64 %130, 0
  br i1 %132, label %133, label %21, !llvm.loop !20

133:                                              ; preds = %127, %6
  call void @llvm.lifetime.end.p0(i64 64, ptr nonnull %8) #5
  call void @llvm.lifetime.end.p0(i64 64, ptr nonnull %7) #5
  ret void
}

; Function Attrs: nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none)
define internal fastcc void @chacha_core(ptr nocapture noundef writeonly %0, ptr nocapture noundef readonly %1) unnamed_addr #2 {
  %3 = getelementptr inbounds i8, ptr %1, i64 16
  %4 = getelementptr inbounds i8, ptr %1, i64 32
  %5 = getelementptr inbounds i8, ptr %1, i64 48
  %6 = load <4 x i32>, ptr %1, align 1
  %7 = load <4 x i32>, ptr %3, align 1
  %8 = load <4 x i32>, ptr %4, align 1
  %9 = load <4 x i32>, ptr %5, align 1
  br label %24

10:                                               ; preds = %24
  %11 = load <4 x i32>, ptr %1, align 4, !tbaa !6
  %12 = shufflevector <4 x i32> %11, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  %13 = add <4 x i32> %51, %12
  %14 = shufflevector <4 x i32> %13, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  %15 = getelementptr inbounds i8, ptr %0, i64 16
  %16 = load <4 x i32>, ptr %3, align 4, !tbaa !6
  %17 = add <4 x i32> %57, %16
  %18 = getelementptr inbounds i8, ptr %0, i64 32
  %19 = load <4 x i32>, ptr %4, align 4, !tbaa !6
  %20 = add <4 x i32> %54, %19
  %21 = getelementptr inbounds i8, ptr %0, i64 48
  %22 = load <4 x i32>, ptr %5, align 4, !tbaa !6
  %23 = add <4 x i32> %60, %22
  store <4 x i32> %14, ptr %0, align 1
  store <4 x i32> %17, ptr %15, align 1
  store <4 x i32> %20, ptr %18, align 1
  store <4 x i32> %23, ptr %21, align 1
  ret void

24:                                               ; preds = %2, %24
  %25 = phi i32 [ 20, %2 ], [ %58, %24 ]
  %26 = phi <4 x i32> [ %8, %2 ], [ %54, %24 ]
  %27 = phi <4 x i32> [ %9, %2 ], [ %60, %24 ]
  %28 = phi <4 x i32> [ %6, %2 ], [ %61, %24 ]
  %29 = phi <4 x i32> [ %7, %2 ], [ %57, %24 ]
  %30 = add <4 x i32> %28, %29
  %31 = xor <4 x i32> %27, %30
  %32 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %31, <4 x i32> %31, <4 x i32> <i32 16, i32 16, i32 16, i32 16>)
  %33 = add <4 x i32> %26, %32
  %34 = xor <4 x i32> %33, %29
  %35 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %34, <4 x i32> %34, <4 x i32> <i32 12, i32 12, i32 12, i32 12>)
  %36 = add <4 x i32> %35, %30
  %37 = xor <4 x i32> %36, %32
  %38 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %37, <4 x i32> %37, <4 x i32> <i32 8, i32 8, i32 8, i32 8>)
  %39 = add <4 x i32> %38, %33
  %40 = xor <4 x i32> %39, %35
  %41 = shufflevector <4 x i32> %40, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %42 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %41, <4 x i32> %41, <4 x i32> <i32 7, i32 7, i32 7, i32 7>)
  %43 = shufflevector <4 x i32> %36, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  %44 = add <4 x i32> %43, %42
  %45 = shufflevector <4 x i32> %38, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  %46 = xor <4 x i32> %45, %44
  %47 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %46, <4 x i32> %46, <4 x i32> <i32 16, i32 16, i32 16, i32 16>)
  %48 = add <4 x i32> %39, %47
  %49 = xor <4 x i32> %48, %42
  %50 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %49, <4 x i32> %49, <4 x i32> <i32 12, i32 12, i32 12, i32 12>)
  %51 = add <4 x i32> %50, %44
  %52 = xor <4 x i32> %51, %47
  %53 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %52, <4 x i32> %52, <4 x i32> <i32 8, i32 8, i32 8, i32 8>)
  %54 = add <4 x i32> %53, %48
  %55 = xor <4 x i32> %54, %50
  %56 = call <4 x i32> @llvm.fshl.v4i32(<4 x i32> %55, <4 x i32> %55, <4 x i32> <i32 7, i32 7, i32 7, i32 7>)
  %57 = shufflevector <4 x i32> %56, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  %58 = add nsw i32 %25, -2
  %59 = icmp ugt i32 %25, 2
  %60 = shufflevector <4 x i32> %53, <4 x i32> poison, <4 x i32> <i32 3, i32 0, i32 1, i32 2>
  %61 = shufflevector <4 x i32> %51, <4 x i32> poison, <4 x i32> <i32 2, i32 3, i32 0, i32 1>
  br i1 %59, label %24, label %10, !llvm.loop !21
}

; Function Attrs: nofree nosync nounwind memory(readwrite, inaccessiblemem: none)
define dso_local i32 @main() local_unnamed_addr #3 {
  store i32 0, ptr @main.t, align 4, !tbaa !6
  br label %1

1:                                                ; preds = %0, %1
  %2 = phi i32 [ 0, %0 ], [ %8, %1 ]
  %3 = and i32 %2, 15
  %4 = sub nuw nsw i32 1024, %3
  %5 = zext i32 %4 to i64
  %6 = load i32, ptr @counter, align 4, !tbaa !6
  call void @CRYPTO_chacha_20(ptr noundef nonnull @output, ptr noundef nonnull @input, i64 noundef %5, ptr noundef nonnull @key, ptr noundef nonnull @nonce, i32 noundef %6)
  %7 = load i32, ptr @main.t, align 4, !tbaa !6
  %8 = add nsw i32 %7, 1
  store i32 %8, ptr @main.t, align 4, !tbaa !6
  %9 = icmp slt i32 %7, 99
  br i1 %9, label %1, label %10, !llvm.loop !22

10:                                               ; preds = %1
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
attributes #2 = { nofree noinline nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nosync nounwind memory(readwrite, inaccessiblemem: none) "disable-tail-calls"="true" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }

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
!10 = !{!11, !11, i64 0}
!11 = !{!"long", !8, i64 0}
!12 = !{!8, !8, i64 0}
!13 = distinct !{!13, !5, !14, !15}
!14 = !{!"llvm.loop.isvectorized", i32 1}
!15 = !{!"llvm.loop.unroll.runtime.disable"}
!16 = distinct !{!16, !5, !14, !15}
!17 = distinct !{!17, !18}
!18 = !{!"llvm.loop.unroll.disable"}
!19 = distinct !{!19, !5, !14}
!20 = distinct !{!20, !5}
!21 = distinct !{!21, !5}
!22 = distinct !{!22, !5}

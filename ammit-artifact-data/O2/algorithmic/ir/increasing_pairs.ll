; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !44
  %cmp = icmp slt i32 %argc, 2, !dbg !45
  br i1 %cmp, label %return, label %if.end, !dbg !47

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !48
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !44
  %conv = sext i32 %sub to i64, !dbg !49
  %mul = shl nuw nsw i64 %conv, 2, !dbg !50
  %call = tail call i8* @malloc(i64 %mul), !dbg !51
  %0 = bitcast i8* %call to i32*, !dbg !52
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !44
  %tobool = icmp eq i8* %call, null, !dbg !53
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !55

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !56
  %wide.trip.count78 = zext i32 %sub to i64, !dbg !57
  br label %for.body, !dbg !59

for.body13.preheader:                             ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 0, metadata !38, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i64 0, metadata !36, metadata !DIExpression()), !dbg !44
  %wide.trip.count74 = zext i32 %sub to i64, !dbg !61
  br label %for.body13, !dbg !62

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv76 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next77, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv76, metadata !34, metadata !DIExpression()), !dbg !56
  %indvars.iv.next77 = add nuw nsw i64 %indvars.iv76, 1, !dbg !63
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next77, !dbg !65
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !65, !tbaa !66
  %call5 = tail call i32 @atoi(i8* %1), !dbg !70
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv76, !dbg !71
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !72, !tbaa !73
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next77, metadata !34, metadata !DIExpression()), !dbg !56
  %exitcond79 = icmp eq i64 %indvars.iv.next77, %wide.trip.count78, !dbg !57
  br i1 %exitcond79, label %for.body13.preheader, label %for.body, !dbg !59, !llvm.loop !75

for.cond9.loopexit:                               ; preds = %for.body19, %middle.block, %for.body13
  %count.1.lcssa = phi i64 [ %count.065, %for.body13 ], [ %42, %middle.block ], [ %spec.select, %for.body19 ], !dbg !44
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next73, metadata !38, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i64 %count.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !77
  %exitcond75 = icmp eq i64 %indvars.iv.next73, %wide.trip.count74, !dbg !61
  br i1 %exitcond75, label %for.cond.cleanup12, label %for.body13, !dbg !77

for.cond.cleanup12:                               ; preds = %for.cond9.loopexit
  call void @llvm.dbg.value(metadata i64 %count.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i64 %count.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i64 %count.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i64 %count.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i64 %count.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i64 %count.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  %conv35 = trunc i64 %count.1.lcssa to i32, !dbg !78
  store i32 %conv35, i32* @result, align 4, !dbg !79, !tbaa !73
  tail call void @free(i8* %call), !dbg !80
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !81
  br label %return

for.body13:                                       ; preds = %for.cond9.loopexit, %for.body13.preheader
  %indvars.iv72 = phi i64 [ 0, %for.body13.preheader ], [ %indvars.iv.next73, %for.cond9.loopexit ]
  %indvars.iv = phi i64 [ 1, %for.body13.preheader ], [ %indvars.iv.next, %for.cond9.loopexit ]
  %count.065 = phi i64 [ 0, %for.body13.preheader ], [ %count.1.lcssa, %for.cond9.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv72, metadata !38, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i64 %count.065, metadata !36, metadata !DIExpression()), !dbg !44
  %2 = xor i64 %indvars.iv72, -1, !dbg !82
  %3 = add nsw i64 %2, %wide.trip.count74, !dbg !82
  %4 = add i64 %3, -4, !dbg !82
  %5 = lshr i64 %4, 2, !dbg !82
  %6 = add nuw nsw i64 %5, 1, !dbg !82
  %7 = xor i64 %indvars.iv72, -1, !dbg !82
  %8 = add nsw i64 %7, %wide.trip.count74, !dbg !82
  %indvars.iv.next73 = add nuw nsw i64 %indvars.iv72, 1, !dbg !82
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next73, metadata !40, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.value(metadata i64 %count.065, metadata !36, metadata !DIExpression()), !dbg !44
  %cmp1661 = icmp slt i64 %indvars.iv.next73, %conv, !dbg !84
  br i1 %cmp1661, label %for.body19.lr.ph, label %for.cond9.loopexit, !dbg !62, !llvm.loop !86

for.body19.lr.ph:                                 ; preds = %for.body13
  %arrayidx21 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv72, !dbg !88
  %9 = load i32, i32* %arrayidx21, align 4, !dbg !88, !tbaa !73
  %min.iters.check = icmp ult i64 %8, 4, !dbg !62
  br i1 %min.iters.check, label %for.body19.preheader, label %vector.ph, !dbg !62

vector.ph:                                        ; preds = %for.body19.lr.ph
  %n.vec = and i64 %8, -4, !dbg !62
  %ind.end = add i64 %indvars.iv, %n.vec, !dbg !62
  %broadcast.splatinsert83 = insertelement <2 x i32> undef, i32 %9, i32 0, !dbg !62
  %broadcast.splat84 = shufflevector <2 x i32> %broadcast.splatinsert83, <2 x i32> undef, <2 x i32> zeroinitializer, !dbg !62
  %broadcast.splatinsert85 = insertelement <2 x i32> undef, i32 %9, i32 0, !dbg !62
  %broadcast.splat86 = shufflevector <2 x i32> %broadcast.splatinsert85, <2 x i32> undef, <2 x i32> zeroinitializer, !dbg !62
  %10 = insertelement <2 x i64> <i64 undef, i64 0>, i64 %count.065, i32 0, !dbg !62
  %xtraiter = and i64 %6, 1, !dbg !62
  %11 = icmp eq i64 %5, 0, !dbg !62
  br i1 %11, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !62

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = sub nuw nsw i64 %6, %xtraiter, !dbg !62
  br label %vector.body, !dbg !62

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ]
  %vec.phi = phi <2 x i64> [ %10, %vector.ph.new ], [ %30, %vector.body ]
  %vec.phi81 = phi <2 x i64> [ zeroinitializer, %vector.ph.new ], [ %31, %vector.body ]
  %niter = phi i64 [ %unroll_iter, %vector.ph.new ], [ %niter.nsub.1, %vector.body ]
  %offset.idx = add i64 %indvars.iv, %index
  %12 = getelementptr inbounds i32, i32* %0, i64 %offset.idx, !dbg !91
  %13 = bitcast i32* %12 to <2 x i32>*, !dbg !91
  %wide.load = load <2 x i32>, <2 x i32>* %13, align 4, !dbg !91, !tbaa !73
  %14 = getelementptr inbounds i32, i32* %12, i64 2, !dbg !91
  %15 = bitcast i32* %14 to <2 x i32>*, !dbg !91
  %wide.load82 = load <2 x i32>, <2 x i32>* %15, align 4, !dbg !91, !tbaa !73
  %16 = icmp slt <2 x i32> %broadcast.splat84, %wide.load, !dbg !92
  %17 = icmp slt <2 x i32> %broadcast.splat86, %wide.load82, !dbg !92
  %18 = zext <2 x i1> %16 to <2 x i64>, !dbg !93
  %19 = zext <2 x i1> %17 to <2 x i64>, !dbg !93
  %20 = add <2 x i64> %vec.phi, %18, !dbg !93
  %21 = add <2 x i64> %vec.phi81, %19, !dbg !93
  %index.next = or i64 %index, 4
  %offset.idx.1 = add i64 %indvars.iv, %index.next
  %22 = getelementptr inbounds i32, i32* %0, i64 %offset.idx.1, !dbg !91
  %23 = bitcast i32* %22 to <2 x i32>*, !dbg !91
  %wide.load.1 = load <2 x i32>, <2 x i32>* %23, align 4, !dbg !91, !tbaa !73
  %24 = getelementptr inbounds i32, i32* %22, i64 2, !dbg !91
  %25 = bitcast i32* %24 to <2 x i32>*, !dbg !91
  %wide.load82.1 = load <2 x i32>, <2 x i32>* %25, align 4, !dbg !91, !tbaa !73
  %26 = icmp slt <2 x i32> %broadcast.splat84, %wide.load.1, !dbg !92
  %27 = icmp slt <2 x i32> %broadcast.splat86, %wide.load82.1, !dbg !92
  %28 = zext <2 x i1> %26 to <2 x i64>, !dbg !93
  %29 = zext <2 x i1> %27 to <2 x i64>, !dbg !93
  %30 = add <2 x i64> %20, %28, !dbg !93
  %31 = add <2 x i64> %21, %29, !dbg !93
  %index.next.1 = add i64 %index, 8
  %niter.nsub.1 = add i64 %niter, -2
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0
  br i1 %niter.ncmp.1, label %middle.block.unr-lcssa, label %vector.body, !llvm.loop !94

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %.lcssa88.ph = phi <2 x i64> [ undef, %vector.ph ], [ %30, %vector.body ]
  %.lcssa.ph = phi <2 x i64> [ undef, %vector.ph ], [ %31, %vector.body ]
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %vec.phi.unr = phi <2 x i64> [ %10, %vector.ph ], [ %30, %vector.body ]
  %vec.phi81.unr = phi <2 x i64> [ zeroinitializer, %vector.ph ], [ %31, %vector.body ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod, label %middle.block, label %vector.body.epil

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %offset.idx.epil = add i64 %indvars.iv, %index.unr
  %32 = getelementptr inbounds i32, i32* %0, i64 %offset.idx.epil, !dbg !91
  %33 = getelementptr inbounds i32, i32* %32, i64 2, !dbg !91
  %34 = bitcast i32* %33 to <2 x i32>*, !dbg !91
  %wide.load82.epil = load <2 x i32>, <2 x i32>* %34, align 4, !dbg !91, !tbaa !73
  %35 = icmp slt <2 x i32> %broadcast.splat86, %wide.load82.epil, !dbg !92
  %36 = zext <2 x i1> %35 to <2 x i64>, !dbg !93
  %37 = add <2 x i64> %vec.phi81.unr, %36, !dbg !93
  %38 = bitcast i32* %32 to <2 x i32>*, !dbg !91
  %wide.load.epil = load <2 x i32>, <2 x i32>* %38, align 4, !dbg !91, !tbaa !73
  %39 = icmp slt <2 x i32> %broadcast.splat84, %wide.load.epil, !dbg !92
  %40 = zext <2 x i1> %39 to <2 x i64>, !dbg !93
  %41 = add <2 x i64> %vec.phi.unr, %40, !dbg !93
  br label %middle.block, !dbg !62

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %.lcssa88 = phi <2 x i64> [ %.lcssa88.ph, %middle.block.unr-lcssa ], [ %41, %vector.body.epil ], !dbg !93
  %.lcssa = phi <2 x i64> [ %.lcssa.ph, %middle.block.unr-lcssa ], [ %37, %vector.body.epil ], !dbg !93
  %bin.rdx = add <2 x i64> %.lcssa, %.lcssa88, !dbg !62
  %rdx.shuf = shufflevector <2 x i64> %bin.rdx, <2 x i64> undef, <2 x i32> <i32 1, i32 undef>, !dbg !62
  %bin.rdx87 = add <2 x i64> %bin.rdx, %rdx.shuf, !dbg !62
  %42 = extractelement <2 x i64> %bin.rdx87, i32 0, !dbg !62
  %cmp.n = icmp eq i64 %8, %n.vec, !dbg !62
  br i1 %cmp.n, label %for.cond9.loopexit, label %for.body19.preheader, !dbg !62

for.body19.preheader:                             ; preds = %middle.block, %for.body19.lr.ph
  %indvars.iv70.ph = phi i64 [ %indvars.iv, %for.body19.lr.ph ], [ %ind.end, %middle.block ]
  %count.162.ph = phi i64 [ %count.065, %for.body19.lr.ph ], [ %42, %middle.block ]
  br label %for.body19, !dbg !62

for.body19:                                       ; preds = %for.body19.preheader, %for.body19
  %indvars.iv70 = phi i64 [ %indvars.iv.next71, %for.body19 ], [ %indvars.iv70.ph, %for.body19.preheader ]
  %count.162 = phi i64 [ %spec.select, %for.body19 ], [ %count.162.ph, %for.body19.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv70, metadata !40, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.value(metadata i64 %count.162, metadata !36, metadata !DIExpression()), !dbg !44
  %arrayidx23 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv70, !dbg !91
  %43 = load i32, i32* %arrayidx23, align 4, !dbg !91, !tbaa !73
  %cmp24 = icmp slt i32 %9, %43, !dbg !92
  %inc27 = zext i1 %cmp24 to i64, !dbg !93
  %spec.select = add nsw i64 %count.162, %inc27, !dbg !93
  call void @llvm.dbg.value(metadata i64 %spec.select, metadata !36, metadata !DIExpression()), !dbg !44
  %indvars.iv.next71 = add nuw nsw i64 %indvars.iv70, 1, !dbg !97
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71, metadata !40, metadata !DIExpression()), !dbg !83
  %exitcond = icmp eq i64 %indvars.iv.next71, %wide.trip.count74, !dbg !84
  br i1 %exitcond, label %for.cond9.loopexit, label %for.body19, !dbg !62, !llvm.loop !98

return:                                           ; preds = %for.cond.cleanup12, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup12 ], [ 1, %if.end ], !dbg !44
  ret i32 %retval.1, !dbg !100
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !8 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #4

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #5

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind readnone speculatable willreturn }
attributes #5 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !7, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 23, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 25, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !25, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !29)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!29 = !{!30, !31, !32, !33, !34, !36, !38, !40}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 27, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 27, type: !27)
!32 = !DILocalVariable(name: "n", scope: !24, file: !9, line: 32, type: !7)
!33 = !DILocalVariable(name: "arr", scope: !24, file: !9, line: 33, type: !6)
!34 = !DILocalVariable(name: "i", scope: !35, file: !9, line: 38, type: !7)
!35 = distinct !DILexicalBlock(scope: !24, file: !9, line: 38, column: 5)
!36 = !DILocalVariable(name: "count", scope: !24, file: !9, line: 42, type: !37)
!37 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!38 = !DILocalVariable(name: "i", scope: !39, file: !9, line: 43, type: !7)
!39 = distinct !DILexicalBlock(scope: !24, file: !9, line: 43, column: 5)
!40 = !DILocalVariable(name: "j", scope: !41, file: !9, line: 44, type: !7)
!41 = distinct !DILexicalBlock(scope: !42, file: !9, line: 44, column: 9)
!42 = distinct !DILexicalBlock(scope: !43, file: !9, line: 43, column: 33)
!43 = distinct !DILexicalBlock(scope: !39, file: !9, line: 43, column: 5)
!44 = !DILocation(line: 0, scope: !24)
!45 = !DILocation(line: 28, column: 14, scope: !46)
!46 = distinct !DILexicalBlock(scope: !24, file: !9, line: 28, column: 9)
!47 = !DILocation(line: 28, column: 9, scope: !24)
!48 = !DILocation(line: 32, column: 18, scope: !24)
!49 = !DILocation(line: 33, column: 30, scope: !24)
!50 = !DILocation(line: 33, column: 32, scope: !24)
!51 = !DILocation(line: 33, column: 23, scope: !24)
!52 = !DILocation(line: 33, column: 16, scope: !24)
!53 = !DILocation(line: 34, column: 10, scope: !54)
!54 = distinct !DILexicalBlock(scope: !24, file: !9, line: 34, column: 9)
!55 = !DILocation(line: 34, column: 9, scope: !24)
!56 = !DILocation(line: 0, scope: !35)
!57 = !DILocation(line: 38, column: 23, scope: !58)
!58 = distinct !DILexicalBlock(scope: !35, file: !9, line: 38, column: 5)
!59 = !DILocation(line: 38, column: 5, scope: !35)
!60 = !DILocation(line: 0, scope: !39)
!61 = !DILocation(line: 43, column: 23, scope: !43)
!62 = !DILocation(line: 44, column: 9, scope: !41)
!63 = !DILocation(line: 39, column: 30, scope: !64)
!64 = distinct !DILexicalBlock(scope: !58, file: !9, line: 38, column: 33)
!65 = !DILocation(line: 39, column: 23, scope: !64)
!66 = !{!67, !67, i64 0}
!67 = !{!"any pointer", !68, i64 0}
!68 = !{!"omnipotent char", !69, i64 0}
!69 = !{!"Simple C/C++ TBAA"}
!70 = !DILocation(line: 39, column: 18, scope: !64)
!71 = !DILocation(line: 39, column: 9, scope: !64)
!72 = !DILocation(line: 39, column: 16, scope: !64)
!73 = !{!74, !74, i64 0}
!74 = !{!"int", !68, i64 0}
!75 = distinct !{!75, !59, !76}
!76 = !DILocation(line: 40, column: 5, scope: !35)
!77 = !DILocation(line: 43, column: 5, scope: !39)
!78 = !DILocation(line: 51, column: 14, scope: !24)
!79 = !DILocation(line: 51, column: 12, scope: !24)
!80 = !DILocation(line: 53, column: 5, scope: !24)
!81 = !DILocation(line: 55, column: 5, scope: !24)
!82 = !DILocation(line: 44, column: 24, scope: !41)
!83 = !DILocation(line: 0, scope: !41)
!84 = !DILocation(line: 44, column: 31, scope: !85)
!85 = distinct !DILexicalBlock(scope: !41, file: !9, line: 44, column: 9)
!86 = distinct !{!86, !77, !87}
!87 = !DILocation(line: 49, column: 5, scope: !39)
!88 = !DILocation(line: 0, scope: !89)
!89 = distinct !DILexicalBlock(scope: !90, file: !9, line: 45, column: 17)
!90 = distinct !DILexicalBlock(scope: !85, file: !9, line: 44, column: 41)
!91 = !DILocation(line: 45, column: 26, scope: !89)
!92 = !DILocation(line: 45, column: 24, scope: !89)
!93 = !DILocation(line: 45, column: 17, scope: !90)
!94 = distinct !{!94, !62, !95, !96}
!95 = !DILocation(line: 48, column: 9, scope: !41)
!96 = !{!"llvm.loop.isvectorized", i32 1}
!97 = !DILocation(line: 44, column: 36, scope: !85)
!98 = distinct !{!98, !62, !95, !99, !96}
!99 = !{!"llvm.loop.unroll.runtime.disable"}
!100 = !DILocation(line: 57, column: 1, scope: !24)

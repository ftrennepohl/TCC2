; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !48
  %cmp = icmp slt i32 %argc, 2, !dbg !49
  br i1 %cmp, label %return, label %if.end, !dbg !51

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !52
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !48
  %conv = sext i32 %sub to i64, !dbg !53
  %mul = shl nuw nsw i64 %conv, 2, !dbg !54
  %call = tail call i8* @malloc(i64 %mul), !dbg !55
  %0 = bitcast i8* %call to i32*, !dbg !56
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !48
  %tobool = icmp eq i8* %call, null, !dbg !57
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !59

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !60
  %wide.trip.count62 = zext i32 %sub to i64, !dbg !61
  br label %for.body, !dbg !62

for.body14.preheader:                             ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %add8, metadata !34, metadata !DIExpression()), !dbg !48
  %div = sdiv i32 %add8, %sub, !dbg !63
  call void @llvm.dbg.value(metadata i32 %div, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 0, metadata !41, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 0, metadata !42, metadata !DIExpression()), !dbg !64
  %wide.trip.count = zext i32 %sub to i64, !dbg !65
  %min.iters.check = icmp ult i32 %sub, 8, !dbg !66
  br i1 %min.iters.check, label %for.body14.preheader74, label %vector.ph, !dbg !66

for.body14.preheader74:                           ; preds = %middle.block, %for.body14.preheader
  %indvars.iv.ph = phi i64 [ 0, %for.body14.preheader ], [ %n.vec, %middle.block ]
  %squared_diff_sum.054.ph = phi i32 [ 0, %for.body14.preheader ], [ %35, %middle.block ]
  br label %for.body14, !dbg !66

vector.ph:                                        ; preds = %for.body14.preheader
  %n.vec = and i64 %wide.trip.count, 4294967288, !dbg !66
  %broadcast.splatinsert67 = insertelement <4 x i32> undef, i32 %div, i32 0, !dbg !66
  %broadcast.splat68 = shufflevector <4 x i32> %broadcast.splatinsert67, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !66
  %broadcast.splatinsert69 = insertelement <4 x i32> undef, i32 %div, i32 0, !dbg !66
  %broadcast.splat70 = shufflevector <4 x i32> %broadcast.splatinsert69, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !66
  %1 = add nsw i64 %n.vec, -8, !dbg !66
  %2 = lshr exact i64 %1, 3, !dbg !66
  %3 = add nuw nsw i64 %2, 1, !dbg !66
  %xtraiter = and i64 %3, 1, !dbg !66
  %4 = icmp eq i64 %1, 0, !dbg !66
  br i1 %4, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !66

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = sub nuw nsw i64 %3, %xtraiter, !dbg !66
  br label %vector.body, !dbg !66

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ], !dbg !67
  %vec.phi = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %23, %vector.body ]
  %vec.phi65 = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %24, %vector.body ]
  %niter = phi i64 [ %unroll_iter, %vector.ph.new ], [ %niter.nsub.1, %vector.body ]
  %5 = getelementptr inbounds i32, i32* %0, i64 %index, !dbg !68
  %6 = bitcast i32* %5 to <4 x i32>*, !dbg !68
  %wide.load = load <4 x i32>, <4 x i32>* %6, align 4, !dbg !68, !tbaa !69
  %7 = getelementptr inbounds i32, i32* %5, i64 4, !dbg !68
  %8 = bitcast i32* %7 to <4 x i32>*, !dbg !68
  %wide.load66 = load <4 x i32>, <4 x i32>* %8, align 4, !dbg !68, !tbaa !69
  %9 = sub nsw <4 x i32> %wide.load, %broadcast.splat68, !dbg !73
  %10 = sub nsw <4 x i32> %wide.load66, %broadcast.splat70, !dbg !73
  %11 = mul nsw <4 x i32> %9, %9, !dbg !74
  %12 = mul nsw <4 x i32> %10, %10, !dbg !74
  %13 = add <4 x i32> %11, %vec.phi, !dbg !75
  %14 = add <4 x i32> %12, %vec.phi65, !dbg !75
  %index.next = or i64 %index, 8, !dbg !67
  %15 = getelementptr inbounds i32, i32* %0, i64 %index.next, !dbg !68
  %16 = bitcast i32* %15 to <4 x i32>*, !dbg !68
  %wide.load.1 = load <4 x i32>, <4 x i32>* %16, align 4, !dbg !68, !tbaa !69
  %17 = getelementptr inbounds i32, i32* %15, i64 4, !dbg !68
  %18 = bitcast i32* %17 to <4 x i32>*, !dbg !68
  %wide.load66.1 = load <4 x i32>, <4 x i32>* %18, align 4, !dbg !68, !tbaa !69
  %19 = sub nsw <4 x i32> %wide.load.1, %broadcast.splat68, !dbg !73
  %20 = sub nsw <4 x i32> %wide.load66.1, %broadcast.splat70, !dbg !73
  %21 = mul nsw <4 x i32> %19, %19, !dbg !74
  %22 = mul nsw <4 x i32> %20, %20, !dbg !74
  %23 = add <4 x i32> %21, %13, !dbg !75
  %24 = add <4 x i32> %22, %14, !dbg !75
  %index.next.1 = add i64 %index, 16, !dbg !67
  %niter.nsub.1 = add i64 %niter, -2, !dbg !67
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !67
  br i1 %niter.ncmp.1, label %middle.block.unr-lcssa, label %vector.body, !dbg !67, !llvm.loop !76

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %.lcssa76.ph = phi <4 x i32> [ undef, %vector.ph ], [ %23, %vector.body ]
  %.lcssa.ph = phi <4 x i32> [ undef, %vector.ph ], [ %24, %vector.body ]
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %vec.phi.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %23, %vector.body ]
  %vec.phi65.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %24, %vector.body ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !67
  br i1 %lcmp.mod, label %middle.block, label %vector.body.epil, !dbg !67

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %25 = getelementptr inbounds i32, i32* %0, i64 %index.unr, !dbg !68
  %26 = bitcast i32* %25 to <4 x i32>*, !dbg !68
  %wide.load.epil = load <4 x i32>, <4 x i32>* %26, align 4, !dbg !68, !tbaa !69
  %27 = getelementptr inbounds i32, i32* %25, i64 4, !dbg !68
  %28 = bitcast i32* %27 to <4 x i32>*, !dbg !68
  %wide.load66.epil = load <4 x i32>, <4 x i32>* %28, align 4, !dbg !68, !tbaa !69
  %29 = sub nsw <4 x i32> %wide.load.epil, %broadcast.splat68, !dbg !73
  %30 = sub nsw <4 x i32> %wide.load66.epil, %broadcast.splat70, !dbg !73
  %31 = mul nsw <4 x i32> %30, %30, !dbg !74
  %32 = add <4 x i32> %31, %vec.phi65.unr, !dbg !75
  %33 = mul nsw <4 x i32> %29, %29, !dbg !74
  %34 = add <4 x i32> %33, %vec.phi.unr, !dbg !75
  br label %middle.block, !dbg !66

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %.lcssa76 = phi <4 x i32> [ %.lcssa76.ph, %middle.block.unr-lcssa ], [ %34, %vector.body.epil ], !dbg !75
  %.lcssa = phi <4 x i32> [ %.lcssa.ph, %middle.block.unr-lcssa ], [ %32, %vector.body.epil ], !dbg !75
  %bin.rdx = add <4 x i32> %.lcssa, %.lcssa76, !dbg !66
  %rdx.shuf = shufflevector <4 x i32> %bin.rdx, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !66
  %bin.rdx71 = add <4 x i32> %bin.rdx, %rdx.shuf, !dbg !66
  %rdx.shuf72 = shufflevector <4 x i32> %bin.rdx71, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !66
  %bin.rdx73 = add <4 x i32> %bin.rdx71, %rdx.shuf72, !dbg !66
  %35 = extractelement <4 x i32> %bin.rdx73, i32 0, !dbg !66
  %cmp.n = icmp eq i64 %n.vec, %wide.trip.count, !dbg !66
  br i1 %cmp.n, label %for.cond.cleanup13, label %for.body14.preheader74, !dbg !66

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv60 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next61, %for.body ]
  %sum.058 = phi i32 [ 0, %for.body.preheader ], [ %add8, %for.body ]
  call void @llvm.dbg.value(metadata i32 %sum.058, metadata !34, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i64 %indvars.iv60, metadata !35, metadata !DIExpression()), !dbg !60
  %indvars.iv.next61 = add nuw nsw i64 %indvars.iv60, 1, !dbg !79
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next61, !dbg !80
  %36 = load i8*, i8** %arrayidx, align 8, !dbg !80, !tbaa !81
  %call5 = tail call i32 @atoi(i8* %36), !dbg !83
  call void @llvm.dbg.value(metadata i32 %call5, metadata !37, metadata !DIExpression()), !dbg !84
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv60, !dbg !85
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !86, !tbaa !69
  %add8 = add nsw i32 %call5, %sum.058, !dbg !87
  call void @llvm.dbg.value(metadata i32 %add8, metadata !34, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next61, metadata !35, metadata !DIExpression()), !dbg !60
  %exitcond63 = icmp eq i64 %indvars.iv.next61, %wide.trip.count62, !dbg !61
  br i1 %exitcond63, label %for.body14.preheader, label %for.body, !dbg !62, !llvm.loop !88

for.cond.cleanup13:                               ; preds = %for.body14, %middle.block
  %add19.lcssa = phi i32 [ %35, %middle.block ], [ %add19, %for.body14 ], !dbg !75
  call void @llvm.dbg.value(metadata i32 %add19.lcssa, metadata !41, metadata !DIExpression()), !dbg !48
  %div23 = sdiv i32 %add19.lcssa, %sub, !dbg !90
  call void @llvm.dbg.value(metadata i32 %div23, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 %div23, i32* @result, align 4, !dbg !91, !tbaa !69
  tail call void @free(i8* nonnull %call), !dbg !92
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !93
  br label %return

for.body14:                                       ; preds = %for.body14.preheader74, %for.body14
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body14 ], [ %indvars.iv.ph, %for.body14.preheader74 ]
  %squared_diff_sum.054 = phi i32 [ %add19, %for.body14 ], [ %squared_diff_sum.054.ph, %for.body14.preheader74 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !42, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %squared_diff_sum.054, metadata !41, metadata !DIExpression()), !dbg !48
  %arrayidx16 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !68
  %37 = load i32, i32* %arrayidx16, align 4, !dbg !68, !tbaa !69
  %sub17 = sub nsw i32 %37, %div, !dbg !73
  call void @llvm.dbg.value(metadata i32 %sub17, metadata !44, metadata !DIExpression()), !dbg !94
  %mul18 = mul nsw i32 %sub17, %sub17, !dbg !74
  %add19 = add nuw nsw i32 %mul18, %squared_diff_sum.054, !dbg !75
  call void @llvm.dbg.value(metadata i32 %add19, metadata !41, metadata !DIExpression()), !dbg !48
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !67
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !42, metadata !DIExpression()), !dbg !64
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !65
  br i1 %exitcond, label %for.cond.cleanup13, label %for.body14, !dbg !66, !llvm.loop !95

return:                                           ; preds = %for.cond.cleanup13, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup13 ], [ 1, %if.end ], !dbg !48
  ret i32 %retval.1, !dbg !97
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 18, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 20, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !25, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !29)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!29 = !{!30, !31, !32, !33, !34, !35, !37, !40, !41, !42, !44, !47}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 24, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 24, type: !27)
!32 = !DILocalVariable(name: "n", scope: !24, file: !9, line: 29, type: !7)
!33 = !DILocalVariable(name: "values", scope: !24, file: !9, line: 30, type: !6)
!34 = !DILocalVariable(name: "sum", scope: !24, file: !9, line: 35, type: !7)
!35 = !DILocalVariable(name: "i", scope: !36, file: !9, line: 36, type: !7)
!36 = distinct !DILexicalBlock(scope: !24, file: !9, line: 36, column: 5)
!37 = !DILocalVariable(name: "val", scope: !38, file: !9, line: 37, type: !7)
!38 = distinct !DILexicalBlock(scope: !39, file: !9, line: 36, column: 33)
!39 = distinct !DILexicalBlock(scope: !36, file: !9, line: 36, column: 5)
!40 = !DILocalVariable(name: "mean", scope: !24, file: !9, line: 42, type: !7)
!41 = !DILocalVariable(name: "squared_diff_sum", scope: !24, file: !9, line: 44, type: !7)
!42 = !DILocalVariable(name: "i", scope: !43, file: !9, line: 45, type: !7)
!43 = distinct !DILexicalBlock(scope: !24, file: !9, line: 45, column: 5)
!44 = !DILocalVariable(name: "diff", scope: !45, file: !9, line: 46, type: !7)
!45 = distinct !DILexicalBlock(scope: !46, file: !9, line: 45, column: 33)
!46 = distinct !DILexicalBlock(scope: !43, file: !9, line: 45, column: 5)
!47 = !DILocalVariable(name: "variance", scope: !24, file: !9, line: 50, type: !7)
!48 = !DILocation(line: 0, scope: !24)
!49 = !DILocation(line: 25, column: 14, scope: !50)
!50 = distinct !DILexicalBlock(scope: !24, file: !9, line: 25, column: 9)
!51 = !DILocation(line: 25, column: 9, scope: !24)
!52 = !DILocation(line: 29, column: 18, scope: !24)
!53 = !DILocation(line: 30, column: 33, scope: !24)
!54 = !DILocation(line: 30, column: 35, scope: !24)
!55 = !DILocation(line: 30, column: 26, scope: !24)
!56 = !DILocation(line: 30, column: 19, scope: !24)
!57 = !DILocation(line: 31, column: 10, scope: !58)
!58 = distinct !DILexicalBlock(scope: !24, file: !9, line: 31, column: 9)
!59 = !DILocation(line: 31, column: 9, scope: !24)
!60 = !DILocation(line: 0, scope: !36)
!61 = !DILocation(line: 36, column: 23, scope: !39)
!62 = !DILocation(line: 36, column: 5, scope: !36)
!63 = !DILocation(line: 42, column: 20, scope: !24)
!64 = !DILocation(line: 0, scope: !43)
!65 = !DILocation(line: 45, column: 23, scope: !46)
!66 = !DILocation(line: 45, column: 5, scope: !43)
!67 = !DILocation(line: 45, column: 28, scope: !46)
!68 = !DILocation(line: 46, column: 20, scope: !45)
!69 = !{!70, !70, i64 0}
!70 = !{!"int", !71, i64 0}
!71 = !{!"omnipotent char", !72, i64 0}
!72 = !{!"Simple C/C++ TBAA"}
!73 = !DILocation(line: 46, column: 30, scope: !45)
!74 = !DILocation(line: 47, column: 34, scope: !45)
!75 = !DILocation(line: 47, column: 26, scope: !45)
!76 = distinct !{!76, !66, !77, !78}
!77 = !DILocation(line: 48, column: 5, scope: !43)
!78 = !{!"llvm.loop.isvectorized", i32 1}
!79 = !DILocation(line: 37, column: 31, scope: !38)
!80 = !DILocation(line: 37, column: 24, scope: !38)
!81 = !{!82, !82, i64 0}
!82 = !{!"any pointer", !71, i64 0}
!83 = !DILocation(line: 37, column: 19, scope: !38)
!84 = !DILocation(line: 0, scope: !38)
!85 = !DILocation(line: 38, column: 9, scope: !38)
!86 = !DILocation(line: 38, column: 19, scope: !38)
!87 = !DILocation(line: 39, column: 13, scope: !38)
!88 = distinct !{!88, !62, !89}
!89 = !DILocation(line: 40, column: 5, scope: !36)
!90 = !DILocation(line: 50, column: 37, scope: !24)
!91 = !DILocation(line: 52, column: 12, scope: !24)
!92 = !DILocation(line: 54, column: 5, scope: !24)
!93 = !DILocation(line: 56, column: 5, scope: !24)
!94 = !DILocation(line: 0, scope: !45)
!95 = distinct !{!95, !66, !77, !96, !78}
!96 = !{!"llvm.loop.unroll.runtime.disable"}
!97 = !DILocation(line: 59, column: 1, scope: !24)

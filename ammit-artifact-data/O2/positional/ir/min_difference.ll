; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !46
  %cmp = icmp slt i32 %argc, 3, !dbg !47
  br i1 %cmp, label %return, label %if.end, !dbg !49

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !50
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !46
  %conv = sext i32 %sub to i64, !dbg !51
  %mul = shl nuw nsw i64 %conv, 2, !dbg !52
  %call = tail call i8* @malloc(i64 %mul), !dbg !53
  %0 = bitcast i8* %call to i32*, !dbg !54
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !46
  %tobool = icmp eq i8* %call, null, !dbg !55
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !57

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !58
  %wide.trip.count104 = zext i32 %sub to i64, !dbg !59
  br label %for.body, !dbg !61

for.body23.preheader:                             ; preds = %for.body
  %.pre = load i32, i32* %0, align 4, !dbg !62, !tbaa !63
  %arrayidx9.phi.trans.insert = getelementptr inbounds i8, i8* %call, i64 4, !dbg !46
  %.phi.trans.insert = bitcast i8* %arrayidx9.phi.trans.insert to i32*, !dbg !46
  %.pre106 = load i32, i32* %.phi.trans.insert, align 4, !dbg !67, !tbaa !63
  %cmp10 = icmp sgt i32 %.pre, %.pre106, !dbg !68
  %sub14 = sub nsw i32 %.pre, %.pre106, !dbg !62
  %sub17 = sub nsw i32 %.pre106, %.pre, !dbg !62
  %cond = select i1 %cmp10, i32 %sub14, i32 %sub17, !dbg !62
  call void @llvm.dbg.value(metadata i32 %cond, metadata !36, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !69
  %wide.trip.count100 = zext i32 %sub to i64, !dbg !70
  br label %for.body23, !dbg !71

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv102 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next103, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv102, metadata !34, metadata !DIExpression()), !dbg !58
  %indvars.iv.next103 = add nuw nsw i64 %indvars.iv102, 1, !dbg !72
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next103, !dbg !74
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !74, !tbaa !75
  %call5 = tail call i32 @atoi(i8* %1), !dbg !77
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv102, !dbg !78
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !79, !tbaa !63
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103, metadata !34, metadata !DIExpression()), !dbg !58
  %exitcond105 = icmp eq i64 %indvars.iv.next103, %wide.trip.count104, !dbg !59
  br i1 %exitcond105, label %for.body23.preheader, label %for.body, !dbg !61, !llvm.loop !80

for.cond19.loopexit:                              ; preds = %for.body29, %middle.block, %for.body23
  %min_diff.1.lcssa = phi i32 [ %min_diff.091, %for.body23 ], [ %22, %middle.block ], [ %min_diff.2, %for.body29 ], !dbg !46
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next99, metadata !37, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i32 %min_diff.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !82
  %exitcond101 = icmp eq i64 %indvars.iv.next99, %wide.trip.count100, !dbg !70
  br i1 %exitcond101, label %for.cond.cleanup22, label %for.body23, !dbg !82

for.cond.cleanup22:                               ; preds = %for.cond19.loopexit
  call void @llvm.dbg.value(metadata i32 %min_diff.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 %min_diff.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 %min_diff.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 %min_diff.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 %min_diff.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 %min_diff.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !46
  store i32 %min_diff.1.lcssa, i32* @result, align 4, !dbg !83, !tbaa !63
  tail call void @free(i8* %call), !dbg !84
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !85
  br label %return

for.body23:                                       ; preds = %for.cond19.loopexit, %for.body23.preheader
  %indvars.iv98 = phi i64 [ 0, %for.body23.preheader ], [ %indvars.iv.next99, %for.cond19.loopexit ]
  %indvars.iv = phi i64 [ 1, %for.body23.preheader ], [ %indvars.iv.next, %for.cond19.loopexit ]
  %min_diff.091 = phi i32 [ %cond, %for.body23.preheader ], [ %min_diff.1.lcssa, %for.cond19.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv98, metadata !37, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i32 %min_diff.091, metadata !36, metadata !DIExpression()), !dbg !46
  %2 = xor i64 %indvars.iv98, -1, !dbg !86
  %3 = add nsw i64 %2, %wide.trip.count100, !dbg !86
  %indvars.iv.next99 = add nuw nsw i64 %indvars.iv98, 1, !dbg !86
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next99, metadata !39, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i32 %min_diff.091, metadata !36, metadata !DIExpression()), !dbg !46
  %cmp2687 = icmp slt i64 %indvars.iv.next99, %conv, !dbg !88
  br i1 %cmp2687, label %for.body29.lr.ph, label %for.cond19.loopexit, !dbg !71, !llvm.loop !89

for.body29.lr.ph:                                 ; preds = %for.body23
  %arrayidx31 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv98, !dbg !91
  %4 = load i32, i32* %arrayidx31, align 4, !dbg !91, !tbaa !63
  %min.iters.check = icmp ult i64 %3, 8, !dbg !71
  br i1 %min.iters.check, label %for.body29.preheader, label %vector.ph, !dbg !71

vector.ph:                                        ; preds = %for.body29.lr.ph
  %n.vec = and i64 %3, -8, !dbg !71
  %ind.end = add i64 %indvars.iv, %n.vec, !dbg !71
  %broadcast.splatinsert110 = insertelement <4 x i32> undef, i32 %4, i32 0, !dbg !71
  %broadcast.splat111 = shufflevector <4 x i32> %broadcast.splatinsert110, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !71
  %broadcast.splatinsert112 = insertelement <4 x i32> undef, i32 %4, i32 0, !dbg !71
  %broadcast.splat113 = shufflevector <4 x i32> %broadcast.splatinsert112, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !71
  %minmax.ident.splatinsert = insertelement <4 x i32> undef, i32 %min_diff.091, i32 0, !dbg !71
  %minmax.ident.splat = shufflevector <4 x i32> %minmax.ident.splatinsert, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !71
  br label %vector.body, !dbg !71

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %vec.phi = phi <4 x i32> [ %minmax.ident.splat, %vector.ph ], [ %19, %vector.body ]
  %vec.phi108 = phi <4 x i32> [ %minmax.ident.splat, %vector.ph ], [ %20, %vector.body ]
  %offset.idx = add i64 %indvars.iv, %index
  %5 = getelementptr inbounds i32, i32* %0, i64 %offset.idx, !dbg !92
  %6 = bitcast i32* %5 to <4 x i32>*, !dbg !92
  %wide.load = load <4 x i32>, <4 x i32>* %6, align 4, !dbg !92, !tbaa !63
  %7 = getelementptr inbounds i32, i32* %5, i64 4, !dbg !92
  %8 = bitcast i32* %7 to <4 x i32>*, !dbg !92
  %wide.load109 = load <4 x i32>, <4 x i32>* %8, align 4, !dbg !92, !tbaa !63
  %9 = sub nsw <4 x i32> %broadcast.splat111, %wide.load, !dbg !93
  %10 = sub nsw <4 x i32> %broadcast.splat113, %wide.load109, !dbg !93
  %11 = icmp slt <4 x i32> %9, zeroinitializer, !dbg !94
  %12 = icmp slt <4 x i32> %10, zeroinitializer, !dbg !94
  %13 = sub nsw <4 x i32> zeroinitializer, %9, !dbg !96
  %14 = sub nsw <4 x i32> zeroinitializer, %10, !dbg !96
  %15 = select <4 x i1> %11, <4 x i32> %13, <4 x i32> %9, !dbg !98
  %16 = select <4 x i1> %12, <4 x i32> %14, <4 x i32> %10, !dbg !98
  %17 = icmp slt <4 x i32> %15, %vec.phi, !dbg !99
  %18 = icmp slt <4 x i32> %16, %vec.phi108, !dbg !99
  %19 = select <4 x i1> %17, <4 x i32> %15, <4 x i32> %vec.phi, !dbg !101
  %20 = select <4 x i1> %18, <4 x i32> %16, <4 x i32> %vec.phi108, !dbg !101
  %index.next = add i64 %index, 8
  %21 = icmp eq i64 %index.next, %n.vec
  br i1 %21, label %middle.block, label %vector.body, !llvm.loop !102

middle.block:                                     ; preds = %vector.body
  %rdx.minmax.cmp = icmp slt <4 x i32> %19, %20, !dbg !71
  %rdx.minmax.select = select <4 x i1> %rdx.minmax.cmp, <4 x i32> %19, <4 x i32> %20, !dbg !71
  %rdx.shuf = shufflevector <4 x i32> %rdx.minmax.select, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !71
  %rdx.minmax.cmp114 = icmp slt <4 x i32> %rdx.minmax.select, %rdx.shuf, !dbg !71
  %rdx.minmax.select115 = select <4 x i1> %rdx.minmax.cmp114, <4 x i32> %rdx.minmax.select, <4 x i32> %rdx.shuf, !dbg !71
  %rdx.shuf116 = shufflevector <4 x i32> %rdx.minmax.select115, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !71
  %rdx.minmax.cmp117 = icmp slt <4 x i32> %rdx.minmax.select115, %rdx.shuf116, !dbg !71
  %rdx.minmax.select118 = select <4 x i1> %rdx.minmax.cmp117, <4 x i32> %rdx.minmax.select115, <4 x i32> %rdx.shuf116, !dbg !71
  %22 = extractelement <4 x i32> %rdx.minmax.select118, i32 0, !dbg !71
  %cmp.n = icmp eq i64 %3, %n.vec, !dbg !71
  br i1 %cmp.n, label %for.cond19.loopexit, label %for.body29.preheader, !dbg !71

for.body29.preheader:                             ; preds = %middle.block, %for.body29.lr.ph
  %indvars.iv96.ph = phi i64 [ %indvars.iv, %for.body29.lr.ph ], [ %ind.end, %middle.block ]
  %min_diff.188.ph = phi i32 [ %min_diff.091, %for.body29.lr.ph ], [ %22, %middle.block ]
  br label %for.body29, !dbg !71

for.body29:                                       ; preds = %for.body29.preheader, %for.body29
  %indvars.iv96 = phi i64 [ %indvars.iv.next97, %for.body29 ], [ %indvars.iv96.ph, %for.body29.preheader ]
  %min_diff.188 = phi i32 [ %min_diff.2, %for.body29 ], [ %min_diff.188.ph, %for.body29.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv96, metadata !39, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i32 %min_diff.188, metadata !36, metadata !DIExpression()), !dbg !46
  %arrayidx33 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv96, !dbg !92
  %23 = load i32, i32* %arrayidx33, align 4, !dbg !92, !tbaa !63
  %sub34 = sub nsw i32 %4, %23, !dbg !93
  call void @llvm.dbg.value(metadata i32 %sub34, metadata !43, metadata !DIExpression()), !dbg !91
  %cmp35 = icmp slt i32 %sub34, 0, !dbg !94
  %sub38 = sub nsw i32 0, %sub34, !dbg !96
  %spec.select = select i1 %cmp35, i32 %sub38, i32 %sub34, !dbg !98
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !43, metadata !DIExpression()), !dbg !91
  %cmp40 = icmp slt i32 %spec.select, %min_diff.188, !dbg !99
  %min_diff.2 = select i1 %cmp40, i32 %spec.select, i32 %min_diff.188, !dbg !101
  call void @llvm.dbg.value(metadata i32 %min_diff.2, metadata !36, metadata !DIExpression()), !dbg !46
  %indvars.iv.next97 = add nuw nsw i64 %indvars.iv96, 1, !dbg !105
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next97, metadata !39, metadata !DIExpression()), !dbg !87
  %exitcond = icmp eq i64 %indvars.iv.next97, %wide.trip.count100, !dbg !88
  br i1 %exitcond, label %for.cond19.loopexit, label %for.body29, !dbg !71, !llvm.loop !106

return:                                           ; preds = %for.cond.cleanup22, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup22 ], [ 1, %if.end ], !dbg !46
  ret i32 %retval.1, !dbg !108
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 23, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/min_difference.c", directory: "/CC-Artifact")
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
!29 = !{!30, !31, !32, !33, !34, !36, !37, !39, !43}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 27, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 27, type: !27)
!32 = !DILocalVariable(name: "count", scope: !24, file: !9, line: 32, type: !7)
!33 = !DILocalVariable(name: "values", scope: !24, file: !9, line: 33, type: !6)
!34 = !DILocalVariable(name: "i", scope: !35, file: !9, line: 38, type: !7)
!35 = distinct !DILexicalBlock(scope: !24, file: !9, line: 38, column: 5)
!36 = !DILocalVariable(name: "min_diff", scope: !24, file: !9, line: 42, type: !7)
!37 = !DILocalVariable(name: "i", scope: !38, file: !9, line: 44, type: !7)
!38 = distinct !DILexicalBlock(scope: !24, file: !9, line: 44, column: 5)
!39 = !DILocalVariable(name: "j", scope: !40, file: !9, line: 45, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !9, line: 45, column: 9)
!41 = distinct !DILexicalBlock(scope: !42, file: !9, line: 44, column: 37)
!42 = distinct !DILexicalBlock(scope: !38, file: !9, line: 44, column: 5)
!43 = !DILocalVariable(name: "diff", scope: !44, file: !9, line: 46, type: !7)
!44 = distinct !DILexicalBlock(scope: !45, file: !9, line: 45, column: 45)
!45 = distinct !DILexicalBlock(scope: !40, file: !9, line: 45, column: 9)
!46 = !DILocation(line: 0, scope: !24)
!47 = !DILocation(line: 28, column: 14, scope: !48)
!48 = distinct !DILexicalBlock(scope: !24, file: !9, line: 28, column: 9)
!49 = !DILocation(line: 28, column: 9, scope: !24)
!50 = !DILocation(line: 32, column: 22, scope: !24)
!51 = !DILocation(line: 33, column: 33, scope: !24)
!52 = !DILocation(line: 33, column: 39, scope: !24)
!53 = !DILocation(line: 33, column: 26, scope: !24)
!54 = !DILocation(line: 33, column: 19, scope: !24)
!55 = !DILocation(line: 34, column: 10, scope: !56)
!56 = distinct !DILexicalBlock(scope: !24, file: !9, line: 34, column: 9)
!57 = !DILocation(line: 34, column: 9, scope: !24)
!58 = !DILocation(line: 0, scope: !35)
!59 = !DILocation(line: 38, column: 23, scope: !60)
!60 = distinct !DILexicalBlock(scope: !35, file: !9, line: 38, column: 5)
!61 = !DILocation(line: 38, column: 5, scope: !35)
!62 = !DILocation(line: 42, column: 20, scope: !24)
!63 = !{!64, !64, i64 0}
!64 = !{!"int", !65, i64 0}
!65 = !{!"omnipotent char", !66, i64 0}
!66 = !{!"Simple C/C++ TBAA"}
!67 = !DILocation(line: 42, column: 32, scope: !24)
!68 = !DILocation(line: 42, column: 30, scope: !24)
!69 = !DILocation(line: 0, scope: !38)
!70 = !DILocation(line: 44, column: 23, scope: !42)
!71 = !DILocation(line: 45, column: 9, scope: !40)
!72 = !DILocation(line: 39, column: 33, scope: !73)
!73 = distinct !DILexicalBlock(scope: !60, file: !9, line: 38, column: 37)
!74 = !DILocation(line: 39, column: 26, scope: !73)
!75 = !{!76, !76, i64 0}
!76 = !{!"any pointer", !65, i64 0}
!77 = !DILocation(line: 39, column: 21, scope: !73)
!78 = !DILocation(line: 39, column: 9, scope: !73)
!79 = !DILocation(line: 39, column: 19, scope: !73)
!80 = distinct !{!80, !61, !81}
!81 = !DILocation(line: 40, column: 5, scope: !35)
!82 = !DILocation(line: 44, column: 5, scope: !38)
!83 = !DILocation(line: 56, column: 12, scope: !24)
!84 = !DILocation(line: 58, column: 5, scope: !24)
!85 = !DILocation(line: 60, column: 5, scope: !24)
!86 = !DILocation(line: 45, column: 24, scope: !40)
!87 = !DILocation(line: 0, scope: !40)
!88 = !DILocation(line: 45, column: 31, scope: !45)
!89 = distinct !{!89, !82, !90}
!90 = !DILocation(line: 54, column: 5, scope: !38)
!91 = !DILocation(line: 0, scope: !44)
!92 = !DILocation(line: 46, column: 36, scope: !44)
!93 = !DILocation(line: 46, column: 34, scope: !44)
!94 = !DILocation(line: 47, column: 22, scope: !95)
!95 = distinct !DILexicalBlock(scope: !44, file: !9, line: 47, column: 17)
!96 = !DILocation(line: 48, column: 24, scope: !97)
!97 = distinct !DILexicalBlock(scope: !95, file: !9, line: 47, column: 27)
!98 = !DILocation(line: 47, column: 17, scope: !44)
!99 = !DILocation(line: 50, column: 22, scope: !100)
!100 = distinct !DILexicalBlock(scope: !44, file: !9, line: 50, column: 17)
!101 = !DILocation(line: 50, column: 17, scope: !44)
!102 = distinct !{!102, !71, !103, !104}
!103 = !DILocation(line: 53, column: 9, scope: !40)
!104 = !{!"llvm.loop.isvectorized", i32 1}
!105 = !DILocation(line: 45, column: 40, scope: !45)
!106 = distinct !{!106, !71, !103, !107, !104}
!107 = !{!"llvm.loop.unroll.runtime.disable"}
!108 = !DILocation(line: 63, column: 1, scope: !24)

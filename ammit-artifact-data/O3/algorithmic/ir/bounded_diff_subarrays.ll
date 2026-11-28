; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !40
  %cmp = icmp slt i32 %argc, 2, !dbg !41
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !43

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !29, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i32 0, metadata !28, metadata !DIExpression()), !dbg !40
  %wide.trip.count63 = zext i32 %argc to i64, !dbg !45
  br label %for.body8.preheader, !dbg !46

for.cond.cleanup:                                 ; preds = %for.cond.cleanup7
  call void @llvm.dbg.value(metadata i32 %spec.select50.lcssa, metadata !28, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 %spec.select50.lcssa, metadata !28, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 %spec.select50.lcssa, metadata !28, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 %spec.select50.lcssa, metadata !28, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 %spec.select50.lcssa, metadata !28, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 %spec.select50.lcssa, metadata !28, metadata !DIExpression()), !dbg !40
  store i32 %spec.select50.lcssa, i32* @result, align 4, !dbg !47, !tbaa !48
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !52
  br label %return

for.body8.preheader:                              ; preds = %for.body.preheader, %for.cond.cleanup7
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond.cleanup7 ]
  %total.057 = phi i32 [ 0, %for.body.preheader ], [ %spec.select50.lcssa, %for.cond.cleanup7 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !29, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i32 %total.057, metadata !28, metadata !DIExpression()), !dbg !40
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !53
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !53, !tbaa !54
  %call = tail call i32 @atoi(i8* %0), !dbg !56
  call void @llvm.dbg.value(metadata i32 %call, metadata !31, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %call, metadata !34, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !35, metadata !DIExpression()), !dbg !58
  call void @llvm.dbg.value(metadata i32 %total.057, metadata !28, metadata !DIExpression()), !dbg !40
  %call1165 = tail call i32 @atoi(i8* %0), !dbg !59
  call void @llvm.dbg.value(metadata i32 %call1165, metadata !37, metadata !DIExpression()), !dbg !60
  %cmp1266 = icmp sgt i32 %call1165, %call, !dbg !61
  %spec.select67 = select i1 %cmp1266, i32 %call1165, i32 %call, !dbg !63
  call void @llvm.dbg.value(metadata i32 %spec.select67, metadata !31, metadata !DIExpression()), !dbg !57
  %cmp1568 = icmp slt i32 %call1165, %call, !dbg !64
  %current_min.169 = select i1 %cmp1568, i32 %call1165, i32 %call, !dbg !66
  call void @llvm.dbg.value(metadata i32 %current_min.169, metadata !34, metadata !DIExpression()), !dbg !57
  %sub1870 = sub nsw i32 %spec.select67, %current_min.169, !dbg !67
  %cmp1971 = icmp slt i32 %sub1870, 6, !dbg !69
  %inc72 = zext i1 %cmp1971 to i32, !dbg !70
  %spec.select5073 = add nsw i32 %total.057, %inc72, !dbg !70
  call void @llvm.dbg.value(metadata i32 %spec.select5073, metadata !28, metadata !DIExpression()), !dbg !40
  %indvars.iv.next6274 = add nuw nsw i64 %indvars.iv, 1, !dbg !71
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next6274, metadata !35, metadata !DIExpression()), !dbg !58
  %exitcond75 = icmp eq i64 %indvars.iv.next6274, %wide.trip.count63, !dbg !72
  br i1 %exitcond75, label %for.cond.cleanup7, label %for.body8.for.body8_crit_edge, !dbg !73, !llvm.loop !74

for.cond.cleanup7:                                ; preds = %for.body8.for.body8_crit_edge, %for.body8.preheader
  %spec.select50.lcssa = phi i32 [ %spec.select5073, %for.body8.preheader ], [ %spec.select50, %for.body8.for.body8_crit_edge ], !dbg !70
  call void @llvm.dbg.value(metadata i32 %spec.select50.lcssa, metadata !28, metadata !DIExpression()), !dbg !40
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !76
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !29, metadata !DIExpression()), !dbg !44
  %exitcond64 = icmp eq i64 %indvars.iv.next, %wide.trip.count63, !dbg !45
  br i1 %exitcond64, label %for.cond.cleanup, label %for.body8.preheader, !dbg !46, !llvm.loop !77

for.body8.for.body8_crit_edge:                    ; preds = %for.body8.preheader, %for.body8.for.body8_crit_edge
  %indvars.iv.next6279 = phi i64 [ %indvars.iv.next62, %for.body8.for.body8_crit_edge ], [ %indvars.iv.next6274, %for.body8.preheader ]
  %spec.select5078 = phi i32 [ %spec.select50, %for.body8.for.body8_crit_edge ], [ %spec.select5073, %for.body8.preheader ]
  %current_min.177 = phi i32 [ %current_min.1, %for.body8.for.body8_crit_edge ], [ %current_min.169, %for.body8.preheader ]
  %spec.select76 = phi i32 [ %spec.select, %for.body8.for.body8_crit_edge ], [ %spec.select67, %for.body8.preheader ]
  %arrayidx10.phi.trans.insert = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next6279, !dbg !60
  %.pre = load i8*, i8** %arrayidx10.phi.trans.insert, align 8, !dbg !79, !tbaa !54
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next6279, metadata !35, metadata !DIExpression()), !dbg !58
  call void @llvm.dbg.value(metadata i32 %current_min.177, metadata !34, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %spec.select76, metadata !31, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %spec.select5078, metadata !28, metadata !DIExpression()), !dbg !40
  %call11 = tail call i32 @atoi(i8* %.pre), !dbg !59
  call void @llvm.dbg.value(metadata i32 %call11, metadata !37, metadata !DIExpression()), !dbg !60
  %cmp12 = icmp sgt i32 %call11, %spec.select76, !dbg !61
  %spec.select = select i1 %cmp12, i32 %call11, i32 %spec.select76, !dbg !63
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !31, metadata !DIExpression()), !dbg !57
  %cmp15 = icmp slt i32 %call11, %current_min.177, !dbg !64
  %current_min.1 = select i1 %cmp15, i32 %call11, i32 %current_min.177, !dbg !66
  call void @llvm.dbg.value(metadata i32 %current_min.1, metadata !34, metadata !DIExpression()), !dbg !57
  %sub18 = sub nsw i32 %spec.select, %current_min.1, !dbg !67
  %cmp19 = icmp slt i32 %sub18, 6, !dbg !69
  %inc = zext i1 %cmp19 to i32, !dbg !70
  %spec.select50 = add nsw i32 %spec.select5078, %inc, !dbg !70
  call void @llvm.dbg.value(metadata i32 %spec.select50, metadata !28, metadata !DIExpression()), !dbg !40
  %indvars.iv.next62 = add nuw nsw i64 %indvars.iv.next6279, 1, !dbg !71
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next62, metadata !35, metadata !DIExpression()), !dbg !58
  %exitcond = icmp eq i64 %indvars.iv.next62, %wide.trip.count63, !dbg !72
  br i1 %exitcond, label %for.cond.cleanup7, label %for.body8.for.body8_crit_edge, !dbg !73, !llvm.loop !74

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !40
  ret i32 %retval.0, !dbg !80
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #1

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #2

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #3

attributes #0 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone speculatable willreturn }
attributes #3 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 21, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 24, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact")
!8 = !DISubroutineType(types: !9)
!9 = !{!10, !11}
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!14 = !{!0}
!15 = !{i32 7, !"Dwarf Version", i32 4}
!16 = !{i32 2, !"Debug Info Version", i32 3}
!17 = !{i32 1, !"wchar_size", i32 4}
!18 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 26, type: !20, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !29, !31, !34, !35, !37}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 26, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 26, type: !22)
!27 = !DILocalVariable(name: "n", scope: !19, file: !7, line: 31, type: !10)
!28 = !DILocalVariable(name: "total", scope: !19, file: !7, line: 32, type: !10)
!29 = !DILocalVariable(name: "i", scope: !30, file: !7, line: 34, type: !10)
!30 = distinct !DILexicalBlock(scope: !19, file: !7, line: 34, column: 5)
!31 = !DILocalVariable(name: "current_max", scope: !32, file: !7, line: 35, type: !10)
!32 = distinct !DILexicalBlock(scope: !33, file: !7, line: 34, column: 34)
!33 = distinct !DILexicalBlock(scope: !30, file: !7, line: 34, column: 5)
!34 = !DILocalVariable(name: "current_min", scope: !32, file: !7, line: 36, type: !10)
!35 = !DILocalVariable(name: "j", scope: !36, file: !7, line: 37, type: !10)
!36 = distinct !DILexicalBlock(scope: !32, file: !7, line: 37, column: 9)
!37 = !DILocalVariable(name: "value", scope: !38, file: !7, line: 38, type: !10)
!38 = distinct !DILexicalBlock(scope: !39, file: !7, line: 37, column: 38)
!39 = distinct !DILexicalBlock(scope: !36, file: !7, line: 37, column: 9)
!40 = !DILocation(line: 0, scope: !19)
!41 = !DILocation(line: 27, column: 14, scope: !42)
!42 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 9)
!43 = !DILocation(line: 27, column: 9, scope: !19)
!44 = !DILocation(line: 0, scope: !30)
!45 = !DILocation(line: 34, column: 23, scope: !33)
!46 = !DILocation(line: 34, column: 5, scope: !30)
!47 = !DILocation(line: 52, column: 12, scope: !19)
!48 = !{!49, !49, i64 0}
!49 = !{!"int", !50, i64 0}
!50 = !{!"omnipotent char", !51, i64 0}
!51 = !{!"Simple C/C++ TBAA"}
!52 = !DILocation(line: 54, column: 5, scope: !19)
!53 = !DILocation(line: 35, column: 32, scope: !32)
!54 = !{!55, !55, i64 0}
!55 = !{!"any pointer", !50, i64 0}
!56 = !DILocation(line: 35, column: 27, scope: !32)
!57 = !DILocation(line: 0, scope: !32)
!58 = !DILocation(line: 0, scope: !36)
!59 = !DILocation(line: 38, column: 25, scope: !38)
!60 = !DILocation(line: 0, scope: !38)
!61 = !DILocation(line: 39, column: 23, scope: !62)
!62 = distinct !DILexicalBlock(scope: !38, file: !7, line: 39, column: 17)
!63 = !DILocation(line: 39, column: 17, scope: !38)
!64 = !DILocation(line: 42, column: 23, scope: !65)
!65 = distinct !DILexicalBlock(scope: !38, file: !7, line: 42, column: 17)
!66 = !DILocation(line: 42, column: 17, scope: !38)
!67 = !DILocation(line: 45, column: 29, scope: !68)
!68 = distinct !DILexicalBlock(scope: !38, file: !7, line: 45, column: 17)
!69 = !DILocation(line: 45, column: 43, scope: !68)
!70 = !DILocation(line: 45, column: 17, scope: !38)
!71 = !DILocation(line: 37, column: 34, scope: !39)
!72 = !DILocation(line: 37, column: 27, scope: !39)
!73 = !DILocation(line: 37, column: 9, scope: !36)
!74 = distinct !{!74, !73, !75}
!75 = !DILocation(line: 48, column: 9, scope: !36)
!76 = !DILocation(line: 34, column: 30, scope: !33)
!77 = distinct !{!77, !46, !78}
!78 = !DILocation(line: 49, column: 5, scope: !30)
!79 = !DILocation(line: 38, column: 30, scope: !38)
!80 = !DILocation(line: 57, column: 1, scope: !19)

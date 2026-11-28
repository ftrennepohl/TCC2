; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !47
  %cmp = icmp slt i32 %argc, 2, !dbg !48
  br i1 %cmp, label %return, label %if.end, !dbg !50

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !51
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !47
  %conv = sext i32 %sub to i64, !dbg !52
  %mul = shl nsw i64 %conv, 2, !dbg !53
  %call = call i8* @malloc(i64 %mul), !dbg !54
  %0 = bitcast i8* %call to i32*, !dbg !55
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !47
  %tobool = icmp eq i8* %call, null, !dbg !56
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !58

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !59
  %cmp391 = icmp sgt i32 %argc, 1, !dbg !60
  br i1 %cmp391, label %for.body.preheader, label %for.cond9.preheader, !dbg !62

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !62
  %wide.trip.count101 = zext i32 %1 to i64, !dbg !60
  br label %for.body, !dbg !62

for.cond9.preheader:                              ; preds = %for.body, %for.cond.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !63
  %cmp1188 = icmp sgt i32 %argc, 2, !dbg !64
  br i1 %cmp1188, label %for.body14.preheader, label %for.cond.cleanup13, !dbg !65

for.body14.preheader:                             ; preds = %for.cond9.preheader
  %2 = add i32 %argc, -1, !dbg !65
  %3 = sext i32 %sub to i64, !dbg !65
  %4 = add i32 %argc, -2, !dbg !65
  %wide.trip.count97 = zext i32 %4 to i64, !dbg !64
  br label %for.body14, !dbg !65

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv99 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next100, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv99, metadata !35, metadata !DIExpression()), !dbg !59
  %indvars.iv.next100 = add nuw nsw i64 %indvars.iv99, 1, !dbg !66
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next100, !dbg !68
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !68, !tbaa !69
  %call5 = call i32 @atoi(i8* %5), !dbg !73
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv99, !dbg !74
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !75, !tbaa !76
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next100, metadata !35, metadata !DIExpression()), !dbg !59
  %exitcond102 = icmp eq i64 %indvars.iv.next100, %wide.trip.count101, !dbg !60
  br i1 %exitcond102, label %for.cond9.preheader, label %for.body, !dbg !62, !llvm.loop !78

for.cond.cleanup13:                               ; preds = %if.end43, %for.cond9.preheader
  %6 = load i32, i32* %0, align 4, !dbg !80, !tbaa !76
  store i32 %6, i32* @result, align 4, !dbg !81, !tbaa !76
  call void @free(i8* %call), !dbg !82
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !83
  br label %return, !dbg !84

for.body14:                                       ; preds = %if.end43, %for.body14.preheader
  %indvars.iv95 = phi i64 [ 0, %for.body14.preheader ], [ %indvars.iv.next96, %if.end43 ]
  %indvars.iv = phi i64 [ 1, %for.body14.preheader ], [ %indvars.iv.next, %if.end43 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !37, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !39, metadata !DIExpression()), !dbg !85
  %indvars.iv.next96 = add nuw nsw i64 %indvars.iv95, 1, !dbg !86
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96, metadata !42, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !39, metadata !DIExpression()), !dbg !85
  %cmp1785 = icmp slt i64 %indvars.iv.next96, %3, !dbg !88
  %7 = trunc i64 %indvars.iv95 to i32, !dbg !90
  br i1 %cmp1785, label %for.body20.preheader, label %for.cond.cleanup19, !dbg !90

for.body20.preheader:                             ; preds = %for.body14
  %wide.trip.count = zext i32 %2 to i64, !dbg !88
  %8 = trunc i64 %indvars.iv95 to i32, !dbg !90
  br label %for.body20, !dbg !90

for.cond.cleanup19:                               ; preds = %for.body20, %for.body14
  %min_idx.0.lcssa = phi i32 [ %7, %for.body14 ], [ %spec.select, %for.body20 ], !dbg !85
  call void @llvm.dbg.value(metadata i32 %min_idx.0.lcssa, metadata !39, metadata !DIExpression()), !dbg !85
  %9 = zext i32 %min_idx.0.lcssa to i64, !dbg !91
  %cmp32 = icmp eq i64 %indvars.iv95, %9, !dbg !91
  br i1 %cmp32, label %if.end43, label %if.then34, !dbg !92

for.body20:                                       ; preds = %for.body20, %for.body20.preheader
  %indvars.iv93 = phi i64 [ %indvars.iv, %for.body20.preheader ], [ %indvars.iv.next94, %for.body20 ]
  %min_idx.086 = phi i32 [ %8, %for.body20.preheader ], [ %spec.select, %for.body20 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv93, metadata !42, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i32 %min_idx.086, metadata !39, metadata !DIExpression()), !dbg !85
  %arrayidx22 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv93, !dbg !93
  %10 = load i32, i32* %arrayidx22, align 4, !dbg !93, !tbaa !76
  %idxprom23 = sext i32 %min_idx.086 to i64, !dbg !96
  %arrayidx24 = getelementptr inbounds i32, i32* %0, i64 %idxprom23, !dbg !96
  %11 = load i32, i32* %arrayidx24, align 4, !dbg !96, !tbaa !76
  %cmp25 = icmp slt i32 %10, %11, !dbg !97
  %12 = trunc i64 %indvars.iv93 to i32, !dbg !98
  %spec.select = select i1 %cmp25, i32 %12, i32 %min_idx.086, !dbg !98
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !39, metadata !DIExpression()), !dbg !85
  %indvars.iv.next94 = add nuw nsw i64 %indvars.iv93, 1, !dbg !99
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94, metadata !42, metadata !DIExpression()), !dbg !87
  %exitcond = icmp eq i64 %indvars.iv.next94, %wide.trip.count, !dbg !88
  br i1 %exitcond, label %for.cond.cleanup19, label %for.body20, !dbg !90, !llvm.loop !100

if.then34:                                        ; preds = %for.cond.cleanup19
  %arrayidx36 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv95, !dbg !102
  %13 = load i32, i32* %arrayidx36, align 4, !dbg !102, !tbaa !76
  call void @llvm.dbg.value(metadata i32 %13, metadata !44, metadata !DIExpression()), !dbg !103
  %idxprom37 = sext i32 %min_idx.0.lcssa to i64, !dbg !104
  %arrayidx38 = getelementptr inbounds i32, i32* %0, i64 %idxprom37, !dbg !104
  %14 = load i32, i32* %arrayidx38, align 4, !dbg !104, !tbaa !76
  store i32 %14, i32* %arrayidx36, align 4, !dbg !105, !tbaa !76
  store i32 %13, i32* %arrayidx38, align 4, !dbg !106, !tbaa !76
  br label %if.end43, !dbg !107

if.end43:                                         ; preds = %for.cond.cleanup19, %if.then34
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96, metadata !37, metadata !DIExpression()), !dbg !63
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !65
  %exitcond98 = icmp eq i64 %indvars.iv.next96, %wide.trip.count97, !dbg !64
  br i1 %exitcond98, label %for.cond.cleanup13, label %for.body14, !dbg !65, !llvm.loop !108

return:                                           ; preds = %for.cond.cleanup13, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup13 ], [ 1, %if.end ], !dbg !47
  ret i32 %retval.1, !dbg !110
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #3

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
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/selection_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 19, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !26, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35, !37, !39, !42, !44}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 21, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 21, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 27, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 29, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 32, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 32, column: 5)
!37 = !DILocalVariable(name: "i", scope: !38, file: !10, line: 37, type: !7)
!38 = distinct !DILexicalBlock(scope: !25, file: !10, line: 37, column: 5)
!39 = !DILocalVariable(name: "min_idx", scope: !40, file: !10, line: 38, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !10, line: 37, column: 37)
!41 = distinct !DILexicalBlock(scope: !38, file: !10, line: 37, column: 5)
!42 = !DILocalVariable(name: "j", scope: !43, file: !10, line: 39, type: !7)
!43 = distinct !DILexicalBlock(scope: !40, file: !10, line: 39, column: 9)
!44 = !DILocalVariable(name: "temp", scope: !45, file: !10, line: 45, type: !7)
!45 = distinct !DILexicalBlock(scope: !46, file: !10, line: 44, column: 27)
!46 = distinct !DILexicalBlock(scope: !40, file: !10, line: 44, column: 13)
!47 = !DILocation(line: 0, scope: !25)
!48 = !DILocation(line: 23, column: 14, scope: !49)
!49 = distinct !DILexicalBlock(scope: !25, file: !10, line: 23, column: 9)
!50 = !DILocation(line: 23, column: 9, scope: !25)
!51 = !DILocation(line: 27, column: 18, scope: !25)
!52 = !DILocation(line: 29, column: 31, scope: !25)
!53 = !DILocation(line: 29, column: 48, scope: !25)
!54 = !DILocation(line: 29, column: 24, scope: !25)
!55 = !DILocation(line: 29, column: 17, scope: !25)
!56 = !DILocation(line: 30, column: 10, scope: !57)
!57 = distinct !DILexicalBlock(scope: !25, file: !10, line: 30, column: 9)
!58 = !DILocation(line: 30, column: 9, scope: !25)
!59 = !DILocation(line: 0, scope: !36)
!60 = !DILocation(line: 32, column: 23, scope: !61)
!61 = distinct !DILexicalBlock(scope: !36, file: !10, line: 32, column: 5)
!62 = !DILocation(line: 32, column: 5, scope: !36)
!63 = !DILocation(line: 0, scope: !38)
!64 = !DILocation(line: 37, column: 23, scope: !41)
!65 = !DILocation(line: 37, column: 5, scope: !38)
!66 = !DILocation(line: 33, column: 31, scope: !67)
!67 = distinct !DILexicalBlock(scope: !61, file: !10, line: 32, column: 33)
!68 = !DILocation(line: 33, column: 24, scope: !67)
!69 = !{!70, !70, i64 0}
!70 = !{!"any pointer", !71, i64 0}
!71 = !{!"omnipotent char", !72, i64 0}
!72 = !{!"Simple C/C++ TBAA"}
!73 = !DILocation(line: 33, column: 19, scope: !67)
!74 = !DILocation(line: 33, column: 9, scope: !67)
!75 = !DILocation(line: 33, column: 17, scope: !67)
!76 = !{!77, !77, i64 0}
!77 = !{!"int", !71, i64 0}
!78 = distinct !{!78, !62, !79}
!79 = !DILocation(line: 34, column: 5, scope: !36)
!80 = !DILocation(line: 51, column: 14, scope: !25)
!81 = !DILocation(line: 51, column: 12, scope: !25)
!82 = !DILocation(line: 53, column: 5, scope: !25)
!83 = !DILocation(line: 55, column: 5, scope: !25)
!84 = !DILocation(line: 56, column: 5, scope: !25)
!85 = !DILocation(line: 0, scope: !40)
!86 = !DILocation(line: 39, column: 24, scope: !43)
!87 = !DILocation(line: 0, scope: !43)
!88 = !DILocation(line: 39, column: 31, scope: !89)
!89 = distinct !DILexicalBlock(scope: !43, file: !10, line: 39, column: 9)
!90 = !DILocation(line: 39, column: 9, scope: !43)
!91 = !DILocation(line: 44, column: 21, scope: !46)
!92 = !DILocation(line: 44, column: 13, scope: !40)
!93 = !DILocation(line: 40, column: 17, scope: !94)
!94 = distinct !DILexicalBlock(scope: !95, file: !10, line: 40, column: 17)
!95 = distinct !DILexicalBlock(scope: !89, file: !10, line: 39, column: 41)
!96 = !DILocation(line: 40, column: 27, scope: !94)
!97 = !DILocation(line: 40, column: 25, scope: !94)
!98 = !DILocation(line: 40, column: 17, scope: !95)
!99 = !DILocation(line: 39, column: 36, scope: !89)
!100 = distinct !{!100, !90, !101}
!101 = !DILocation(line: 43, column: 9, scope: !43)
!102 = !DILocation(line: 45, column: 24, scope: !45)
!103 = !DILocation(line: 0, scope: !45)
!104 = !DILocation(line: 46, column: 23, scope: !45)
!105 = !DILocation(line: 46, column: 21, scope: !45)
!106 = !DILocation(line: 47, column: 27, scope: !45)
!107 = !DILocation(line: 48, column: 9, scope: !45)
!108 = distinct !{!108, !65, !109}
!109 = !DILocation(line: 49, column: 5, scope: !38)
!110 = !DILocation(line: 57, column: 1, scope: !25)

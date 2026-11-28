; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_perfect_square(i64 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i64 %n, metadata !24, metadata !DIExpression()), !dbg !26
  %cmp = icmp slt i64 %n, 0, !dbg !27
  br i1 %cmp, label %return, label %while.body, !dbg !29

while.cond:                                       ; preds = %while.body
  call void @llvm.dbg.value(metadata i64 %inc, metadata !25, metadata !DIExpression()), !dbg !26
  %mul = mul nsw i64 %inc, %inc, !dbg !30
  %cmp1 = icmp sgt i64 %mul, %n, !dbg !31
  br i1 %cmp1, label %return, label %while.body, !dbg !32, !llvm.loop !33

while.body:                                       ; preds = %entry, %while.cond
  %mul15 = phi i64 [ %mul, %while.cond ], [ 0, %entry ]
  %i.014 = phi i64 [ %inc, %while.cond ], [ 0, %entry ]
  call void @llvm.dbg.value(metadata i64 %i.014, metadata !25, metadata !DIExpression()), !dbg !26
  %cmp3 = icmp eq i64 %mul15, %n, !dbg !35
  %inc = add nuw nsw i64 %i.014, 1, !dbg !38
  call void @llvm.dbg.value(metadata i64 %inc, metadata !25, metadata !DIExpression()), !dbg !26
  br i1 %cmp3, label %return, label %while.cond, !dbg !39

return:                                           ; preds = %while.cond, %while.body, %entry
  %retval.1 = phi i32 [ 0, %entry ], [ 0, %while.cond ], [ 1, %while.body ], !dbg !26
  ret i32 %retval.1, !dbg !40
}

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_triangular(i32 %x) local_unnamed_addr #0 !dbg !41 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !45, metadata !DIExpression()), !dbg !47
  %cmp = icmp slt i32 %x, 1, !dbg !48
  br i1 %cmp, label %return, label %if.end, !dbg !50

if.end:                                           ; preds = %entry
  %conv3 = zext i32 %x to i64, !dbg !51
  %mul = shl nuw nsw i64 %conv3, 3, !dbg !52
  %add = or i64 %mul, 1, !dbg !53
  call void @llvm.dbg.value(metadata i64 %add, metadata !46, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.value(metadata i64 %add, metadata !24, metadata !DIExpression()), !dbg !54
  br label %while.body.i, !dbg !56

while.cond.i:                                     ; preds = %while.body.i
  call void @llvm.dbg.value(metadata i64 %inc.i, metadata !25, metadata !DIExpression()), !dbg !54
  %mul.i = mul nsw i64 %inc.i, %inc.i, !dbg !57
  %cmp1.i = icmp ugt i64 %mul.i, %add, !dbg !58
  br i1 %cmp1.i, label %return, label %while.body.i, !dbg !59, !llvm.loop !60

while.body.i:                                     ; preds = %if.end, %while.cond.i
  %mul15.i = phi i64 [ %mul.i, %while.cond.i ], [ 0, %if.end ]
  %i.014.i = phi i64 [ %inc.i, %while.cond.i ], [ 0, %if.end ]
  call void @llvm.dbg.value(metadata i64 %i.014.i, metadata !25, metadata !DIExpression()), !dbg !54
  %cmp3.i = icmp eq i64 %mul15.i, %add, !dbg !62
  %inc.i = add nuw nsw i64 %i.014.i, 1, !dbg !63
  call void @llvm.dbg.value(metadata i64 %inc.i, metadata !25, metadata !DIExpression()), !dbg !54
  br i1 %cmp3.i, label %return, label %while.cond.i, !dbg !64

return:                                           ; preds = %while.body.i, %while.cond.i, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ 1, %while.body.i ], [ 0, %while.cond.i ], !dbg !47
  ret i32 %retval.0, !dbg !65
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !66 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !72, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i8** %argv, metadata !73, metadata !DIExpression()), !dbg !80
  %cmp = icmp slt i32 %argc, 2, !dbg !81
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !83

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !75, metadata !DIExpression()), !dbg !84
  call void @llvm.dbg.value(metadata i32 0, metadata !74, metadata !DIExpression()), !dbg !80
  %wide.trip.count = zext i32 %argc to i64, !dbg !85
  br label %for.body, !dbg !86

for.cond.cleanup:                                 ; preds = %for.cond
  call void @llvm.dbg.value(metadata i32 %1, metadata !74, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %1, metadata !74, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %1, metadata !74, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %1, metadata !74, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %1, metadata !74, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %1, metadata !74, metadata !DIExpression()), !dbg !80
  store i32 %1, i32* @result, align 4, !dbg !87, !tbaa !88
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !92
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  %triangular_count.018 = phi i32 [ 0, %for.body.preheader ], [ %1, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !75, metadata !DIExpression()), !dbg !84
  call void @llvm.dbg.value(metadata i32 %triangular_count.018, metadata !74, metadata !DIExpression()), !dbg !80
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !93
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !93, !tbaa !94
  %call = tail call i32 @atoi(i8* %0), !dbg !96
  call void @llvm.dbg.value(metadata i32 %call, metadata !77, metadata !DIExpression()), !dbg !97
  call void @llvm.dbg.value(metadata i32 %call, metadata !45, metadata !DIExpression()), !dbg !98
  %cmp.i = icmp slt i32 %call, 1, !dbg !101
  br i1 %cmp.i, label %for.cond, label %if.end.i, !dbg !102

if.end.i:                                         ; preds = %for.body
  %conv3.i = zext i32 %call to i64, !dbg !103
  %mul.i = shl nuw nsw i64 %conv3.i, 3, !dbg !104
  %add.i = or i64 %mul.i, 1, !dbg !105
  call void @llvm.dbg.value(metadata i64 %add.i, metadata !46, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i64 %add.i, metadata !24, metadata !DIExpression()), !dbg !106
  br label %while.body.i.i, !dbg !108

while.cond.i.i:                                   ; preds = %while.body.i.i
  call void @llvm.dbg.value(metadata i64 %inc.i.i, metadata !25, metadata !DIExpression()), !dbg !106
  %mul.i.i = mul nsw i64 %inc.i.i, %inc.i.i, !dbg !109
  %cmp1.i.i = icmp ugt i64 %mul.i.i, %add.i, !dbg !110
  br i1 %cmp1.i.i, label %for.cond, label %while.body.i.i, !dbg !111, !llvm.loop !112

while.body.i.i:                                   ; preds = %while.cond.i.i, %if.end.i
  %mul15.i.i = phi i64 [ %mul.i.i, %while.cond.i.i ], [ 0, %if.end.i ]
  %i.014.i.i = phi i64 [ %inc.i.i, %while.cond.i.i ], [ 0, %if.end.i ]
  call void @llvm.dbg.value(metadata i64 %i.014.i.i, metadata !25, metadata !DIExpression()), !dbg !106
  %cmp3.i.i = icmp eq i64 %mul15.i.i, %add.i, !dbg !114
  %inc.i.i = add nuw nsw i64 %i.014.i.i, 1, !dbg !115
  call void @llvm.dbg.value(metadata i64 %inc.i.i, metadata !25, metadata !DIExpression()), !dbg !106
  br i1 %cmp3.i.i, label %is_triangular.exit, label %while.cond.i.i, !dbg !116

is_triangular.exit:                               ; preds = %while.body.i.i
  %inc = add nsw i32 %triangular_count.018, 1, !dbg !117
  br label %for.cond, !dbg !119

for.cond:                                         ; preds = %while.cond.i.i, %for.body, %is_triangular.exit
  %1 = phi i32 [ %inc, %is_triangular.exit ], [ %triangular_count.018, %for.body ], [ %triangular_count.018, %while.cond.i.i ]
  call void @llvm.dbg.value(metadata i32 %1, metadata !74, metadata !DIExpression()), !dbg !80
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !120
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !75, metadata !DIExpression()), !dbg !84
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !85
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !86, !llvm.loop !121

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !80
  ret i32 %retval.0, !dbg !123
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #3

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #4

attributes #0 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind readnone speculatable willreturn }
attributes #4 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 19, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 22, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_perfect_square", scope: !7, file: !7, line: 25, type: !20, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !23)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !22}
!22 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 25, type: !22)
!25 = !DILocalVariable(name: "i", scope: !19, file: !7, line: 29, type: !22)
!26 = !DILocation(line: 0, scope: !19)
!27 = !DILocation(line: 26, column: 11, scope: !28)
!28 = distinct !DILexicalBlock(scope: !19, file: !7, line: 26, column: 9)
!29 = !DILocation(line: 26, column: 9, scope: !19)
!30 = !DILocation(line: 30, column: 14, scope: !19)
!31 = !DILocation(line: 30, column: 18, scope: !19)
!32 = !DILocation(line: 30, column: 5, scope: !19)
!33 = distinct !{!33, !32, !34}
!34 = !DILocation(line: 35, column: 5, scope: !19)
!35 = !DILocation(line: 31, column: 19, scope: !36)
!36 = distinct !DILexicalBlock(scope: !37, file: !7, line: 31, column: 13)
!37 = distinct !DILexicalBlock(scope: !19, file: !7, line: 30, column: 24)
!38 = !DILocation(line: 34, column: 10, scope: !37)
!39 = !DILocation(line: 31, column: 13, scope: !37)
!40 = !DILocation(line: 37, column: 1, scope: !19)
!41 = distinct !DISubprogram(name: "is_triangular", scope: !7, file: !7, line: 41, type: !42, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !44)
!42 = !DISubroutineType(types: !43)
!43 = !{!10, !10}
!44 = !{!45, !46}
!45 = !DILocalVariable(name: "x", arg: 1, scope: !41, file: !7, line: 41, type: !10)
!46 = !DILocalVariable(name: "val", scope: !41, file: !7, line: 45, type: !22)
!47 = !DILocation(line: 0, scope: !41)
!48 = !DILocation(line: 42, column: 11, scope: !49)
!49 = distinct !DILexicalBlock(scope: !41, file: !7, line: 42, column: 9)
!50 = !DILocation(line: 42, column: 9, scope: !41)
!51 = !DILocation(line: 45, column: 27, scope: !41)
!52 = !DILocation(line: 45, column: 25, scope: !41)
!53 = !DILocation(line: 45, column: 29, scope: !41)
!54 = !DILocation(line: 0, scope: !19, inlinedAt: !55)
!55 = distinct !DILocation(line: 46, column: 12, scope: !41)
!56 = !DILocation(line: 26, column: 9, scope: !19, inlinedAt: !55)
!57 = !DILocation(line: 30, column: 14, scope: !19, inlinedAt: !55)
!58 = !DILocation(line: 30, column: 18, scope: !19, inlinedAt: !55)
!59 = !DILocation(line: 30, column: 5, scope: !19, inlinedAt: !55)
!60 = distinct !{!60, !59, !61}
!61 = !DILocation(line: 35, column: 5, scope: !19, inlinedAt: !55)
!62 = !DILocation(line: 31, column: 19, scope: !36, inlinedAt: !55)
!63 = !DILocation(line: 34, column: 10, scope: !37, inlinedAt: !55)
!64 = !DILocation(line: 31, column: 13, scope: !37, inlinedAt: !55)
!65 = !DILocation(line: 47, column: 1, scope: !41)
!66 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 49, type: !67, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !71)
!67 = !DISubroutineType(types: !68)
!68 = !{!10, !10, !69}
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!71 = !{!72, !73, !74, !75, !77}
!72 = !DILocalVariable(name: "argc", arg: 1, scope: !66, file: !7, line: 49, type: !10)
!73 = !DILocalVariable(name: "argv", arg: 2, scope: !66, file: !7, line: 49, type: !69)
!74 = !DILocalVariable(name: "triangular_count", scope: !66, file: !7, line: 54, type: !10)
!75 = !DILocalVariable(name: "i", scope: !76, file: !7, line: 56, type: !10)
!76 = distinct !DILexicalBlock(scope: !66, file: !7, line: 56, column: 5)
!77 = !DILocalVariable(name: "value", scope: !78, file: !7, line: 57, type: !10)
!78 = distinct !DILexicalBlock(scope: !79, file: !7, line: 56, column: 36)
!79 = distinct !DILexicalBlock(scope: !76, file: !7, line: 56, column: 5)
!80 = !DILocation(line: 0, scope: !66)
!81 = !DILocation(line: 50, column: 14, scope: !82)
!82 = distinct !DILexicalBlock(scope: !66, file: !7, line: 50, column: 9)
!83 = !DILocation(line: 50, column: 9, scope: !66)
!84 = !DILocation(line: 0, scope: !76)
!85 = !DILocation(line: 56, column: 23, scope: !79)
!86 = !DILocation(line: 56, column: 5, scope: !76)
!87 = !DILocation(line: 63, column: 12, scope: !66)
!88 = !{!89, !89, i64 0}
!89 = !{!"int", !90, i64 0}
!90 = !{!"omnipotent char", !91, i64 0}
!91 = !{!"Simple C/C++ TBAA"}
!92 = !DILocation(line: 65, column: 5, scope: !66)
!93 = !DILocation(line: 57, column: 26, scope: !78)
!94 = !{!95, !95, i64 0}
!95 = !{!"any pointer", !90, i64 0}
!96 = !DILocation(line: 57, column: 21, scope: !78)
!97 = !DILocation(line: 0, scope: !78)
!98 = !DILocation(line: 0, scope: !41, inlinedAt: !99)
!99 = distinct !DILocation(line: 58, column: 13, scope: !100)
!100 = distinct !DILexicalBlock(scope: !78, file: !7, line: 58, column: 13)
!101 = !DILocation(line: 42, column: 11, scope: !49, inlinedAt: !99)
!102 = !DILocation(line: 42, column: 9, scope: !41, inlinedAt: !99)
!103 = !DILocation(line: 45, column: 27, scope: !41, inlinedAt: !99)
!104 = !DILocation(line: 45, column: 25, scope: !41, inlinedAt: !99)
!105 = !DILocation(line: 45, column: 29, scope: !41, inlinedAt: !99)
!106 = !DILocation(line: 0, scope: !19, inlinedAt: !107)
!107 = distinct !DILocation(line: 46, column: 12, scope: !41, inlinedAt: !99)
!108 = !DILocation(line: 26, column: 9, scope: !19, inlinedAt: !107)
!109 = !DILocation(line: 30, column: 14, scope: !19, inlinedAt: !107)
!110 = !DILocation(line: 30, column: 18, scope: !19, inlinedAt: !107)
!111 = !DILocation(line: 30, column: 5, scope: !19, inlinedAt: !107)
!112 = distinct !{!112, !111, !113}
!113 = !DILocation(line: 35, column: 5, scope: !19, inlinedAt: !107)
!114 = !DILocation(line: 31, column: 19, scope: !36, inlinedAt: !107)
!115 = !DILocation(line: 34, column: 10, scope: !37, inlinedAt: !107)
!116 = !DILocation(line: 31, column: 13, scope: !37, inlinedAt: !107)
!117 = !DILocation(line: 59, column: 29, scope: !118)
!118 = distinct !DILexicalBlock(scope: !100, file: !7, line: 58, column: 35)
!119 = !DILocation(line: 58, column: 13, scope: !78)
!120 = !DILocation(line: 56, column: 31, scope: !79)
!121 = distinct !{!121, !86, !122}
!122 = !DILocation(line: 61, column: 5, scope: !76)
!123 = !DILocation(line: 68, column: 1, scope: !66)

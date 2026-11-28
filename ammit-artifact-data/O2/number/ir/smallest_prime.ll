; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_prime(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !26
  %cmp = icmp slt i32 %n, 2, !dbg !27
  br i1 %cmp, label %cleanup, label %if.end, !dbg !29

if.end:                                           ; preds = %entry
  %cmp1 = icmp eq i32 %n, 2, !dbg !30
  br i1 %cmp1, label %cleanup, label %if.end3, !dbg !32

if.end3:                                          ; preds = %if.end
  %0 = and i32 %n, 1, !dbg !33
  %cmp4 = icmp eq i32 %0, 0, !dbg !33
  br i1 %cmp4, label %cleanup, label %for.cond.preheader, !dbg !35

for.cond.preheader:                               ; preds = %if.end3
  call void @llvm.dbg.value(metadata i32 3, metadata !24, metadata !DIExpression()), !dbg !36
  %cmp722 = icmp slt i32 %n, 9, !dbg !37
  br i1 %cmp722, label %cleanup, label %for.body, !dbg !39

for.cond:                                         ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %add, metadata !24, metadata !DIExpression()), !dbg !36
  %mul = mul nsw i32 %add, %add, !dbg !40
  %cmp7 = icmp sgt i32 %mul, %n, !dbg !37
  br i1 %cmp7, label %cleanup, label %for.body, !dbg !39, !llvm.loop !41

for.body:                                         ; preds = %for.cond.preheader, %for.cond
  %i.023 = phi i32 [ %add, %for.cond ], [ 3, %for.cond.preheader ]
  call void @llvm.dbg.value(metadata i32 %i.023, metadata !24, metadata !DIExpression()), !dbg !36
  %rem8 = srem i32 %n, %i.023, !dbg !43
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !46
  %add = add nuw nsw i32 %i.023, 2, !dbg !47
  call void @llvm.dbg.value(metadata i32 %add, metadata !24, metadata !DIExpression()), !dbg !36
  br i1 %cmp9, label %cleanup, label %for.cond, !dbg !48

cleanup:                                          ; preds = %for.body, %for.cond, %for.cond.preheader, %entry, %if.end, %if.end3
  %1 = phi i32 [ 0, %entry ], [ 1, %if.end ], [ 0, %if.end3 ], [ 1, %for.cond.preheader ], [ 0, %for.body ], [ 1, %for.cond ]
  ret i32 %1
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !49 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !55, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i8** %argv, metadata !56, metadata !DIExpression()), !dbg !64
  %cmp = icmp slt i32 %argc, 2, !dbg !65
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !67

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !59, metadata !DIExpression()), !dbg !68
  call void @llvm.dbg.value(metadata i32 0, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 0, metadata !57, metadata !DIExpression()), !dbg !64
  %wide.trip.count = zext i32 %argc to i64, !dbg !69
  br label %for.body, !dbg !70

for.cond.cleanup:                                 ; preds = %if.end8
  call void @llvm.dbg.value(metadata i32 %smallest_prime.1, metadata !57, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %found.1, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %smallest_prime.1, metadata !57, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %found.1, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %smallest_prime.1, metadata !57, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %found.1, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %smallest_prime.1, metadata !57, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %found.1, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %smallest_prime.1, metadata !57, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %found.1, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %smallest_prime.1, metadata !57, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %found.1, metadata !58, metadata !DIExpression()), !dbg !64
  %tobool9 = icmp eq i32 %found.1, 0, !dbg !71
  %.smallest_prime.0 = select i1 %tobool9, i32 -1, i32 %smallest_prime.1
  store i32 %.smallest_prime.0, i32* @result, align 4, !dbg !73, !tbaa !74
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !78
  br label %return

for.body:                                         ; preds = %if.end8, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %if.end8 ]
  %found.029 = phi i32 [ 0, %for.body.preheader ], [ %found.1, %if.end8 ]
  %smallest_prime.027 = phi i32 [ 0, %for.body.preheader ], [ %smallest_prime.1, %if.end8 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !59, metadata !DIExpression()), !dbg !68
  call void @llvm.dbg.value(metadata i32 %found.029, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %smallest_prime.027, metadata !57, metadata !DIExpression()), !dbg !64
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !79
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !79, !tbaa !80
  %call = tail call i32 @atoi(i8* %0), !dbg !82
  call void @llvm.dbg.value(metadata i32 %call, metadata !61, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()), !dbg !84
  %cmp.i = icmp slt i32 %call, 2, !dbg !87
  br i1 %cmp.i, label %if.end8, label %if.end.i, !dbg !88

if.end.i:                                         ; preds = %for.body
  %cmp1.i = icmp eq i32 %call, 2, !dbg !89
  br i1 %cmp1.i, label %if.then3, label %if.end3.i, !dbg !90

if.end3.i:                                        ; preds = %if.end.i
  %1 = and i32 %call, 1, !dbg !91
  %cmp4.i = icmp eq i32 %1, 0, !dbg !91
  br i1 %cmp4.i, label %if.end8, label %for.cond.preheader.i, !dbg !92

for.cond.preheader.i:                             ; preds = %if.end3.i
  call void @llvm.dbg.value(metadata i32 3, metadata !24, metadata !DIExpression()), !dbg !93
  %cmp722.i = icmp slt i32 %call, 9, !dbg !94
  br i1 %cmp722.i, label %if.then3, label %for.body.i, !dbg !95

for.cond.i:                                       ; preds = %for.body.i
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !24, metadata !DIExpression()), !dbg !93
  %mul.i = mul nsw i32 %add.i, %add.i, !dbg !96
  %cmp7.i = icmp sgt i32 %mul.i, %call, !dbg !94
  br i1 %cmp7.i, label %if.then3, label %for.body.i, !dbg !95, !llvm.loop !97

for.body.i:                                       ; preds = %for.cond.preheader.i, %for.cond.i
  %i.023.i = phi i32 [ %add.i, %for.cond.i ], [ 3, %for.cond.preheader.i ]
  call void @llvm.dbg.value(metadata i32 %i.023.i, metadata !24, metadata !DIExpression()), !dbg !93
  %rem8.i = srem i32 %call, %i.023.i, !dbg !99
  %cmp9.i = icmp eq i32 %rem8.i, 0, !dbg !100
  %add.i = add nuw nsw i32 %i.023.i, 2, !dbg !101
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !24, metadata !DIExpression()), !dbg !93
  br i1 %cmp9.i, label %if.end8, label %for.cond.i, !dbg !102

if.then3:                                         ; preds = %for.cond.i, %for.cond.preheader.i, %if.end.i
  %tobool4 = icmp eq i32 %found.029, 0, !dbg !103
  %cmp5 = icmp slt i32 %call, %smallest_prime.027, !dbg !106
  %or.cond = or i1 %tobool4, %cmp5, !dbg !107
  %spec.select = select i1 %or.cond, i32 %call, i32 %smallest_prime.027, !dbg !107
  %spec.select24 = select i1 %or.cond, i32 1, i32 %found.029, !dbg !107
  br label %if.end8, !dbg !107

if.end8:                                          ; preds = %for.body.i, %if.end3.i, %for.body, %if.then3
  %smallest_prime.1 = phi i32 [ %spec.select, %if.then3 ], [ %smallest_prime.027, %for.body ], [ %smallest_prime.027, %if.end3.i ], [ %smallest_prime.027, %for.body.i ], !dbg !64
  %found.1 = phi i32 [ %spec.select24, %if.then3 ], [ %found.029, %for.body ], [ %found.029, %if.end3.i ], [ %found.029, %for.body.i ], !dbg !64
  call void @llvm.dbg.value(metadata i32 %found.1, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %smallest_prime.1, metadata !57, metadata !DIExpression()), !dbg !64
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !108
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !59, metadata !DIExpression()), !dbg !68
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !69
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !70, !llvm.loop !109

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !64
  ret i32 %retval.0, !dbg !111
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 16, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 19, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_prime", scope: !7, file: !7, line: 22, type: !20, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 22, type: !10)
!24 = !DILocalVariable(name: "i", scope: !25, file: !7, line: 32, type: !10)
!25 = distinct !DILexicalBlock(scope: !19, file: !7, line: 32, column: 5)
!26 = !DILocation(line: 0, scope: !19)
!27 = !DILocation(line: 23, column: 11, scope: !28)
!28 = distinct !DILexicalBlock(scope: !19, file: !7, line: 23, column: 9)
!29 = !DILocation(line: 23, column: 9, scope: !19)
!30 = !DILocation(line: 26, column: 11, scope: !31)
!31 = distinct !DILexicalBlock(scope: !19, file: !7, line: 26, column: 9)
!32 = !DILocation(line: 26, column: 9, scope: !19)
!33 = !DILocation(line: 29, column: 15, scope: !34)
!34 = distinct !DILexicalBlock(scope: !19, file: !7, line: 29, column: 9)
!35 = !DILocation(line: 29, column: 9, scope: !19)
!36 = !DILocation(line: 0, scope: !25)
!37 = !DILocation(line: 32, column: 27, scope: !38)
!38 = distinct !DILexicalBlock(scope: !25, file: !7, line: 32, column: 5)
!39 = !DILocation(line: 32, column: 5, scope: !25)
!40 = !DILocation(line: 32, column: 23, scope: !38)
!41 = distinct !{!41, !39, !42}
!42 = !DILocation(line: 36, column: 5, scope: !25)
!43 = !DILocation(line: 33, column: 15, scope: !44)
!44 = distinct !DILexicalBlock(scope: !45, file: !7, line: 33, column: 13)
!45 = distinct !DILexicalBlock(scope: !38, file: !7, line: 32, column: 41)
!46 = !DILocation(line: 33, column: 19, scope: !44)
!47 = !DILocation(line: 32, column: 35, scope: !38)
!48 = !DILocation(line: 33, column: 13, scope: !45)
!49 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 40, type: !50, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !54)
!50 = !DISubroutineType(types: !51)
!51 = !{!10, !10, !52}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!54 = !{!55, !56, !57, !58, !59, !61}
!55 = !DILocalVariable(name: "argc", arg: 1, scope: !49, file: !7, line: 40, type: !10)
!56 = !DILocalVariable(name: "argv", arg: 2, scope: !49, file: !7, line: 40, type: !52)
!57 = !DILocalVariable(name: "smallest_prime", scope: !49, file: !7, line: 45, type: !10)
!58 = !DILocalVariable(name: "found", scope: !49, file: !7, line: 46, type: !10)
!59 = !DILocalVariable(name: "i", scope: !60, file: !7, line: 48, type: !10)
!60 = distinct !DILexicalBlock(scope: !49, file: !7, line: 48, column: 5)
!61 = !DILocalVariable(name: "value", scope: !62, file: !7, line: 49, type: !10)
!62 = distinct !DILexicalBlock(scope: !63, file: !7, line: 48, column: 36)
!63 = distinct !DILexicalBlock(scope: !60, file: !7, line: 48, column: 5)
!64 = !DILocation(line: 0, scope: !49)
!65 = !DILocation(line: 41, column: 14, scope: !66)
!66 = distinct !DILexicalBlock(scope: !49, file: !7, line: 41, column: 9)
!67 = !DILocation(line: 41, column: 9, scope: !49)
!68 = !DILocation(line: 0, scope: !60)
!69 = !DILocation(line: 48, column: 23, scope: !63)
!70 = !DILocation(line: 48, column: 5, scope: !60)
!71 = !DILocation(line: 58, column: 9, scope: !72)
!72 = distinct !DILexicalBlock(scope: !49, file: !7, line: 58, column: 9)
!73 = !DILocation(line: 0, scope: !72)
!74 = !{!75, !75, i64 0}
!75 = !{!"int", !76, i64 0}
!76 = !{!"omnipotent char", !77, i64 0}
!77 = !{!"Simple C/C++ TBAA"}
!78 = !DILocation(line: 64, column: 5, scope: !49)
!79 = !DILocation(line: 49, column: 26, scope: !62)
!80 = !{!81, !81, i64 0}
!81 = !{!"any pointer", !76, i64 0}
!82 = !DILocation(line: 49, column: 21, scope: !62)
!83 = !DILocation(line: 0, scope: !62)
!84 = !DILocation(line: 0, scope: !19, inlinedAt: !85)
!85 = distinct !DILocation(line: 50, column: 13, scope: !86)
!86 = distinct !DILexicalBlock(scope: !62, file: !7, line: 50, column: 13)
!87 = !DILocation(line: 23, column: 11, scope: !28, inlinedAt: !85)
!88 = !DILocation(line: 23, column: 9, scope: !19, inlinedAt: !85)
!89 = !DILocation(line: 26, column: 11, scope: !31, inlinedAt: !85)
!90 = !DILocation(line: 26, column: 9, scope: !19, inlinedAt: !85)
!91 = !DILocation(line: 29, column: 15, scope: !34, inlinedAt: !85)
!92 = !DILocation(line: 29, column: 9, scope: !19, inlinedAt: !85)
!93 = !DILocation(line: 0, scope: !25, inlinedAt: !85)
!94 = !DILocation(line: 32, column: 27, scope: !38, inlinedAt: !85)
!95 = !DILocation(line: 32, column: 5, scope: !25, inlinedAt: !85)
!96 = !DILocation(line: 32, column: 23, scope: !38, inlinedAt: !85)
!97 = distinct !{!97, !95, !98}
!98 = !DILocation(line: 36, column: 5, scope: !25, inlinedAt: !85)
!99 = !DILocation(line: 33, column: 15, scope: !44, inlinedAt: !85)
!100 = !DILocation(line: 33, column: 19, scope: !44, inlinedAt: !85)
!101 = !DILocation(line: 32, column: 35, scope: !38, inlinedAt: !85)
!102 = !DILocation(line: 33, column: 13, scope: !45, inlinedAt: !85)
!103 = !DILocation(line: 51, column: 18, scope: !104)
!104 = distinct !DILexicalBlock(scope: !105, file: !7, line: 51, column: 17)
!105 = distinct !DILexicalBlock(scope: !86, file: !7, line: 50, column: 30)
!106 = !DILocation(line: 51, column: 33, scope: !104)
!107 = !DILocation(line: 51, column: 24, scope: !104)
!108 = !DILocation(line: 48, column: 31, scope: !63)
!109 = distinct !{!109, !70, !110}
!110 = !DILocation(line: 56, column: 5, scope: !60)
!111 = !DILocation(line: 67, column: 1, scope: !49)

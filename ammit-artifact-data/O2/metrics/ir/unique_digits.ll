; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind readnone uwtable
define dso_local i32 @has_unique_digits(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  %seen = alloca [10 x i32], align 16
  %0 = bitcast [10 x i32]* %seen to i8*
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !32
  %sub = sub nsw i32 0, %n, !dbg !33
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !23, metadata !DIExpression()), !dbg !32
  call void @llvm.lifetime.start.p0i8(i64 40, i8* nonnull %0) #6, !dbg !36
  call void @llvm.dbg.declare(metadata [10 x i32]* %seen, metadata !24, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 0, metadata !28, metadata !DIExpression()), !dbg !38
  call void @llvm.memset.p0i8.i64(i8* nonnull align 16 dereferenceable(40) %0, i8 0, i64 40, i1 false), !dbg !39
  call void @llvm.dbg.value(metadata i32 undef, metadata !28, metadata !DIExpression()), !dbg !38
  %cmp = icmp slt i32 %n, 0, !dbg !42
  %spec.select = select i1 %cmp, i32 %sub, i32 %n, !dbg !43
  %cmp223 = icmp eq i32 %spec.select, 0, !dbg !44
  br i1 %cmp223, label %cleanup9, label %while.body, !dbg !45

while.body:                                       ; preds = %entry, %cleanup
  %n.addr.124 = phi i32 [ %div22, %cleanup ], [ %spec.select, %entry ]
  call void @llvm.dbg.value(metadata i32 %n.addr.124, metadata !23, metadata !DIExpression()), !dbg !32
  %rem21 = urem i32 %n.addr.124, 10, !dbg !46
  %div22 = udiv i32 %n.addr.124, 10, !dbg !47
  call void @llvm.dbg.value(metadata i32 %rem21, metadata !30, metadata !DIExpression()), !dbg !48
  %idxprom3 = zext i32 %rem21 to i64, !dbg !49
  %arrayidx4 = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom3, !dbg !49
  %1 = load i32, i32* %arrayidx4, align 4, !dbg !49, !tbaa !51
  %tobool = icmp eq i32 %1, 0, !dbg !49
  br i1 %tobool, label %cleanup, label %cleanup9, !dbg !55

cleanup:                                          ; preds = %while.body
  store i32 1, i32* %arrayidx4, align 4, !dbg !56, !tbaa !51
  call void @llvm.dbg.value(metadata i32 %div22, metadata !23, metadata !DIExpression()), !dbg !32
  %2 = icmp ult i32 %n.addr.124, 10, !dbg !44
  br i1 %2, label %cleanup9, label %while.body, !dbg !45

cleanup9:                                         ; preds = %while.body, %cleanup, %entry
  %retval.2 = phi i32 [ 1, %entry ], [ 1, %cleanup ], [ 0, %while.body ], !dbg !32
  call void @llvm.lifetime.end.p0i8(i64 40, i8* nonnull %0) #6, !dbg !57
  ret i32 %retval.2, !dbg !57
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #3 !dbg !58 {
entry:
  %seen.i = alloca [10 x i32], align 16
  call void @llvm.dbg.declare(metadata [10 x i32]* %seen.i, metadata !24, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32 %argc, metadata !64, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i8** %argv, metadata !65, metadata !DIExpression()), !dbg !75
  %cmp = icmp slt i32 %argc, 2, !dbg !76
  br i1 %cmp, label %return, label %for.body.lr.ph, !dbg !78

for.body.lr.ph:                                   ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !67, metadata !DIExpression()), !dbg !79
  call void @llvm.dbg.value(metadata i32 0, metadata !66, metadata !DIExpression()), !dbg !75
  %0 = bitcast [10 x i32]* %seen.i to i8*
  %wide.trip.count = zext i32 %argc to i64, !dbg !80
  br label %for.body, !dbg !81

for.cond.cleanup:                                 ; preds = %for.cond
  call void @llvm.dbg.value(metadata i32 %5, metadata !66, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %5, metadata !66, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %5, metadata !66, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %5, metadata !66, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %5, metadata !66, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %5, metadata !66, metadata !DIExpression()), !dbg !75
  store i32 %5, i32* @result, align 4, !dbg !82, !tbaa !51
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !83
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.lr.ph
  %indvars.iv = phi i64 [ 1, %for.body.lr.ph ], [ %indvars.iv.next, %for.cond ]
  %count.018 = phi i32 [ 0, %for.body.lr.ph ], [ %5, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !67, metadata !DIExpression()), !dbg !79
  call void @llvm.dbg.value(metadata i32 %count.018, metadata !66, metadata !DIExpression()), !dbg !75
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !84
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !84, !tbaa !85
  %call = tail call i32 @atoi(i8* %1), !dbg !87
  call void @llvm.dbg.value(metadata i32 %call, metadata !69, metadata !DIExpression()), !dbg !88
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()) #6, !dbg !89
  %sub.i = sub nsw i32 0, %call, !dbg !90
  call void @llvm.lifetime.start.p0i8(i64 40, i8* nonnull %0) #6, !dbg !91
  call void @llvm.dbg.value(metadata i32 0, metadata !28, metadata !DIExpression()) #6, !dbg !92
  call void @llvm.memset.p0i8.i64(i8* nonnull align 16 dereferenceable(40) %0, i8 0, i64 40, i1 false) #6, !dbg !93
  call void @llvm.dbg.value(metadata i32 undef, metadata !28, metadata !DIExpression()) #6, !dbg !92
  %cmp.i = icmp slt i32 %call, 0, !dbg !94
  %spec.select.i = select i1 %cmp.i, i32 %sub.i, i32 %call, !dbg !95
  %cmp223.i = icmp eq i32 %spec.select.i, 0, !dbg !96
  br i1 %cmp223.i, label %has_unique_digits.exit.thread, label %while.body.i, !dbg !97

while.body.i:                                     ; preds = %for.body, %cleanup.i
  %n.addr.124.i = phi i32 [ %div22.i, %cleanup.i ], [ %spec.select.i, %for.body ]
  call void @llvm.dbg.value(metadata i32 %n.addr.124.i, metadata !23, metadata !DIExpression()) #6, !dbg !89
  %rem21.i = urem i32 %n.addr.124.i, 10, !dbg !98
  %div22.i = udiv i32 %n.addr.124.i, 10, !dbg !99
  call void @llvm.dbg.value(metadata i32 %rem21.i, metadata !30, metadata !DIExpression()) #6, !dbg !100
  %idxprom3.i = zext i32 %rem21.i to i64, !dbg !101
  %arrayidx4.i = getelementptr inbounds [10 x i32], [10 x i32]* %seen.i, i64 0, i64 %idxprom3.i, !dbg !101
  %2 = load i32, i32* %arrayidx4.i, align 4, !dbg !101, !tbaa !51
  %tobool.i = icmp eq i32 %2, 0, !dbg !101
  br i1 %tobool.i, label %cleanup.i, label %4, !dbg !102

cleanup.i:                                        ; preds = %while.body.i
  store i32 1, i32* %arrayidx4.i, align 4, !dbg !103, !tbaa !51
  call void @llvm.dbg.value(metadata i32 %div22.i, metadata !23, metadata !DIExpression()) #6, !dbg !89
  %3 = icmp ult i32 %n.addr.124.i, 10, !dbg !96
  br i1 %3, label %has_unique_digits.exit.thread, label %while.body.i, !dbg !97

has_unique_digits.exit.thread:                    ; preds = %cleanup.i, %for.body
  call void @llvm.lifetime.end.p0i8(i64 40, i8* nonnull %0) #6, !dbg !104
  %inc16 = add nsw i32 %count.018, 1, !dbg !105
  br label %for.cond, !dbg !107

4:                                                ; preds = %while.body.i
  call void @llvm.lifetime.end.p0i8(i64 40, i8* nonnull %0) #6, !dbg !104
  br label %for.cond, !dbg !107

for.cond:                                         ; preds = %has_unique_digits.exit.thread, %4
  %5 = phi i32 [ %count.018, %4 ], [ %inc16, %has_unique_digits.exit.thread ]
  call void @llvm.dbg.value(metadata i32 %5, metadata !66, metadata !DIExpression()), !dbg !75
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !108
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !67, metadata !DIExpression()), !dbg !79
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !80
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !81, !llvm.loop !109

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !75
  ret i32 %retval.0, !dbg !111
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #5

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

attributes #0 = { nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nounwind willreturn }
attributes #3 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nofree nounwind }
attributes #6 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 17, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 20, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/unique_digits.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "has_unique_digits", scope: !7, file: !7, line: 22, type: !20, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24, !28, !30}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 22, type: !10)
!24 = !DILocalVariable(name: "seen", scope: !19, file: !7, line: 26, type: !25)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 320, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 27, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 5)
!30 = !DILocalVariable(name: "digit", scope: !31, file: !7, line: 31, type: !10)
!31 = distinct !DILexicalBlock(scope: !19, file: !7, line: 30, column: 19)
!32 = !DILocation(line: 0, scope: !19)
!33 = !DILocation(line: 24, column: 13, scope: !34)
!34 = distinct !DILexicalBlock(scope: !35, file: !7, line: 23, column: 16)
!35 = distinct !DILexicalBlock(scope: !19, file: !7, line: 23, column: 9)
!36 = !DILocation(line: 26, column: 5, scope: !19)
!37 = !DILocation(line: 26, column: 9, scope: !19)
!38 = !DILocation(line: 0, scope: !29)
!39 = !DILocation(line: 28, column: 17, scope: !40)
!40 = distinct !DILexicalBlock(scope: !41, file: !7, line: 27, column: 34)
!41 = distinct !DILexicalBlock(scope: !29, file: !7, line: 27, column: 5)
!42 = !DILocation(line: 23, column: 11, scope: !35)
!43 = !DILocation(line: 23, column: 9, scope: !19)
!44 = !DILocation(line: 30, column: 14, scope: !19)
!45 = !DILocation(line: 30, column: 5, scope: !19)
!46 = !DILocation(line: 31, column: 23, scope: !31)
!47 = !DILocation(line: 36, column: 11, scope: !31)
!48 = !DILocation(line: 0, scope: !31)
!49 = !DILocation(line: 32, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !31, file: !7, line: 32, column: 13)
!51 = !{!52, !52, i64 0}
!52 = !{!"int", !53, i64 0}
!53 = !{!"omnipotent char", !54, i64 0}
!54 = !{!"Simple C/C++ TBAA"}
!55 = !DILocation(line: 32, column: 13, scope: !31)
!56 = !DILocation(line: 35, column: 21, scope: !31)
!57 = !DILocation(line: 39, column: 1, scope: !19)
!58 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 41, type: !59, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !63)
!59 = !DISubroutineType(types: !60)
!60 = !{!10, !10, !61}
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!63 = !{!64, !65, !66, !67, !69}
!64 = !DILocalVariable(name: "argc", arg: 1, scope: !58, file: !7, line: 41, type: !10)
!65 = !DILocalVariable(name: "argv", arg: 2, scope: !58, file: !7, line: 41, type: !61)
!66 = !DILocalVariable(name: "count", scope: !58, file: !7, line: 46, type: !10)
!67 = !DILocalVariable(name: "i", scope: !68, file: !7, line: 48, type: !10)
!68 = distinct !DILexicalBlock(scope: !58, file: !7, line: 48, column: 5)
!69 = !DILocalVariable(name: "value", scope: !70, file: !7, line: 49, type: !10)
!70 = distinct !DILexicalBlock(scope: !71, file: !7, line: 48, column: 36)
!71 = distinct !DILexicalBlock(scope: !68, file: !7, line: 48, column: 5)
!72 = !DILocation(line: 26, column: 9, scope: !19, inlinedAt: !73)
!73 = distinct !DILocation(line: 50, column: 13, scope: !74)
!74 = distinct !DILexicalBlock(scope: !70, file: !7, line: 50, column: 13)
!75 = !DILocation(line: 0, scope: !58)
!76 = !DILocation(line: 42, column: 14, scope: !77)
!77 = distinct !DILexicalBlock(scope: !58, file: !7, line: 42, column: 9)
!78 = !DILocation(line: 42, column: 9, scope: !58)
!79 = !DILocation(line: 0, scope: !68)
!80 = !DILocation(line: 48, column: 23, scope: !71)
!81 = !DILocation(line: 48, column: 5, scope: !68)
!82 = !DILocation(line: 56, column: 12, scope: !58)
!83 = !DILocation(line: 58, column: 5, scope: !58)
!84 = !DILocation(line: 49, column: 26, scope: !70)
!85 = !{!86, !86, i64 0}
!86 = !{!"any pointer", !53, i64 0}
!87 = !DILocation(line: 49, column: 21, scope: !70)
!88 = !DILocation(line: 0, scope: !70)
!89 = !DILocation(line: 0, scope: !19, inlinedAt: !73)
!90 = !DILocation(line: 24, column: 13, scope: !34, inlinedAt: !73)
!91 = !DILocation(line: 26, column: 5, scope: !19, inlinedAt: !73)
!92 = !DILocation(line: 0, scope: !29, inlinedAt: !73)
!93 = !DILocation(line: 28, column: 17, scope: !40, inlinedAt: !73)
!94 = !DILocation(line: 23, column: 11, scope: !35, inlinedAt: !73)
!95 = !DILocation(line: 23, column: 9, scope: !19, inlinedAt: !73)
!96 = !DILocation(line: 30, column: 14, scope: !19, inlinedAt: !73)
!97 = !DILocation(line: 30, column: 5, scope: !19, inlinedAt: !73)
!98 = !DILocation(line: 31, column: 23, scope: !31, inlinedAt: !73)
!99 = !DILocation(line: 36, column: 11, scope: !31, inlinedAt: !73)
!100 = !DILocation(line: 0, scope: !31, inlinedAt: !73)
!101 = !DILocation(line: 32, column: 13, scope: !50, inlinedAt: !73)
!102 = !DILocation(line: 32, column: 13, scope: !31, inlinedAt: !73)
!103 = !DILocation(line: 35, column: 21, scope: !31, inlinedAt: !73)
!104 = !DILocation(line: 39, column: 1, scope: !19, inlinedAt: !73)
!105 = !DILocation(line: 51, column: 18, scope: !106)
!106 = distinct !DILexicalBlock(scope: !74, file: !7, line: 50, column: 39)
!107 = !DILocation(line: 50, column: 13, scope: !70)
!108 = !DILocation(line: 48, column: 31, scope: !71)
!109 = distinct !{!109, !81, !110}
!110 = !DILocation(line: 53, column: 5, scope: !68)
!111 = !DILocation(line: 61, column: 1, scope: !58)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/primes_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/primes_count.c"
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
  call void @llvm.dbg.value(metadata i32 %argc, metadata !55, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i8** %argv, metadata !56, metadata !DIExpression()), !dbg !63
  %cmp = icmp slt i32 %argc, 2, !dbg !64
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !66

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !58, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 0, metadata !57, metadata !DIExpression()), !dbg !63
  %wide.trip.count = zext i32 %argc to i64, !dbg !68
  br label %for.body, !dbg !69

for.cond.cleanup:                                 ; preds = %for.cond
  call void @llvm.dbg.value(metadata i32 %2, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %2, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %2, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %2, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %2, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %2, metadata !57, metadata !DIExpression()), !dbg !63
  store i32 %2, i32* @result, align 4, !dbg !70, !tbaa !71
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !75
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  %count.017 = phi i32 [ 0, %for.body.preheader ], [ %2, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !58, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %count.017, metadata !57, metadata !DIExpression()), !dbg !63
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !76
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !76, !tbaa !77
  %call = tail call i32 @atoi(i8* %0), !dbg !79
  call void @llvm.dbg.value(metadata i32 %call, metadata !60, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()), !dbg !81
  %cmp.i = icmp slt i32 %call, 2, !dbg !84
  br i1 %cmp.i, label %for.cond, label %if.end.i, !dbg !85

if.end.i:                                         ; preds = %for.body
  %cmp1.i = icmp eq i32 %call, 2, !dbg !86
  br i1 %cmp1.i, label %is_prime.exit, label %if.end3.i, !dbg !87

if.end3.i:                                        ; preds = %if.end.i
  %1 = and i32 %call, 1, !dbg !88
  %cmp4.i = icmp eq i32 %1, 0, !dbg !88
  br i1 %cmp4.i, label %for.cond, label %for.cond.preheader.i, !dbg !89

for.cond.preheader.i:                             ; preds = %if.end3.i
  call void @llvm.dbg.value(metadata i32 3, metadata !24, metadata !DIExpression()), !dbg !90
  %cmp722.i = icmp slt i32 %call, 9, !dbg !91
  br i1 %cmp722.i, label %is_prime.exit, label %for.body.i, !dbg !92

for.cond.i:                                       ; preds = %for.body.i
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !24, metadata !DIExpression()), !dbg !90
  %mul.i = mul nsw i32 %add.i, %add.i, !dbg !93
  %cmp7.i = icmp sgt i32 %mul.i, %call, !dbg !91
  br i1 %cmp7.i, label %is_prime.exit, label %for.body.i, !dbg !92, !llvm.loop !94

for.body.i:                                       ; preds = %for.cond.preheader.i, %for.cond.i
  %i.023.i = phi i32 [ %add.i, %for.cond.i ], [ 3, %for.cond.preheader.i ]
  call void @llvm.dbg.value(metadata i32 %i.023.i, metadata !24, metadata !DIExpression()), !dbg !90
  %rem8.i = srem i32 %call, %i.023.i, !dbg !96
  %cmp9.i = icmp eq i32 %rem8.i, 0, !dbg !97
  %add.i = add nuw nsw i32 %i.023.i, 2, !dbg !98
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !24, metadata !DIExpression()), !dbg !90
  br i1 %cmp9.i, label %for.cond, label %for.cond.i, !dbg !99

is_prime.exit:                                    ; preds = %for.cond.i, %if.end.i, %for.cond.preheader.i
  %inc = add nsw i32 %count.017, 1, !dbg !100
  br label %for.cond, !dbg !102

for.cond:                                         ; preds = %for.body.i, %if.end3.i, %for.body, %is_prime.exit
  %2 = phi i32 [ %inc, %is_prime.exit ], [ %count.017, %for.body ], [ %count.017, %if.end3.i ], [ %count.017, %for.body.i ]
  call void @llvm.dbg.value(metadata i32 %2, metadata !57, metadata !DIExpression()), !dbg !63
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !103
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !58, metadata !DIExpression()), !dbg !67
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !68
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !69, !llvm.loop !104

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !63
  ret i32 %retval.0, !dbg !106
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/primes_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 22, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/number/primes_count.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_prime", scope: !7, file: !7, line: 24, type: !20, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 24, type: !10)
!24 = !DILocalVariable(name: "i", scope: !25, file: !7, line: 34, type: !10)
!25 = distinct !DILexicalBlock(scope: !19, file: !7, line: 34, column: 5)
!26 = !DILocation(line: 0, scope: !19)
!27 = !DILocation(line: 25, column: 11, scope: !28)
!28 = distinct !DILexicalBlock(scope: !19, file: !7, line: 25, column: 9)
!29 = !DILocation(line: 25, column: 9, scope: !19)
!30 = !DILocation(line: 28, column: 11, scope: !31)
!31 = distinct !DILexicalBlock(scope: !19, file: !7, line: 28, column: 9)
!32 = !DILocation(line: 28, column: 9, scope: !19)
!33 = !DILocation(line: 31, column: 15, scope: !34)
!34 = distinct !DILexicalBlock(scope: !19, file: !7, line: 31, column: 9)
!35 = !DILocation(line: 31, column: 9, scope: !19)
!36 = !DILocation(line: 0, scope: !25)
!37 = !DILocation(line: 34, column: 27, scope: !38)
!38 = distinct !DILexicalBlock(scope: !25, file: !7, line: 34, column: 5)
!39 = !DILocation(line: 34, column: 5, scope: !25)
!40 = !DILocation(line: 34, column: 23, scope: !38)
!41 = distinct !{!41, !39, !42}
!42 = !DILocation(line: 38, column: 5, scope: !25)
!43 = !DILocation(line: 35, column: 15, scope: !44)
!44 = distinct !DILexicalBlock(scope: !45, file: !7, line: 35, column: 13)
!45 = distinct !DILexicalBlock(scope: !38, file: !7, line: 34, column: 41)
!46 = !DILocation(line: 35, column: 19, scope: !44)
!47 = !DILocation(line: 34, column: 35, scope: !38)
!48 = !DILocation(line: 35, column: 13, scope: !45)
!49 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 42, type: !50, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !54)
!50 = !DISubroutineType(types: !51)
!51 = !{!10, !10, !52}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!54 = !{!55, !56, !57, !58, !60}
!55 = !DILocalVariable(name: "argc", arg: 1, scope: !49, file: !7, line: 42, type: !10)
!56 = !DILocalVariable(name: "argv", arg: 2, scope: !49, file: !7, line: 42, type: !52)
!57 = !DILocalVariable(name: "count", scope: !49, file: !7, line: 47, type: !10)
!58 = !DILocalVariable(name: "i", scope: !59, file: !7, line: 49, type: !10)
!59 = distinct !DILexicalBlock(scope: !49, file: !7, line: 49, column: 5)
!60 = !DILocalVariable(name: "value", scope: !61, file: !7, line: 50, type: !10)
!61 = distinct !DILexicalBlock(scope: !62, file: !7, line: 49, column: 36)
!62 = distinct !DILexicalBlock(scope: !59, file: !7, line: 49, column: 5)
!63 = !DILocation(line: 0, scope: !49)
!64 = !DILocation(line: 43, column: 14, scope: !65)
!65 = distinct !DILexicalBlock(scope: !49, file: !7, line: 43, column: 9)
!66 = !DILocation(line: 43, column: 9, scope: !49)
!67 = !DILocation(line: 0, scope: !59)
!68 = !DILocation(line: 49, column: 23, scope: !62)
!69 = !DILocation(line: 49, column: 5, scope: !59)
!70 = !DILocation(line: 56, column: 12, scope: !49)
!71 = !{!72, !72, i64 0}
!72 = !{!"int", !73, i64 0}
!73 = !{!"omnipotent char", !74, i64 0}
!74 = !{!"Simple C/C++ TBAA"}
!75 = !DILocation(line: 58, column: 5, scope: !49)
!76 = !DILocation(line: 50, column: 26, scope: !61)
!77 = !{!78, !78, i64 0}
!78 = !{!"any pointer", !73, i64 0}
!79 = !DILocation(line: 50, column: 21, scope: !61)
!80 = !DILocation(line: 0, scope: !61)
!81 = !DILocation(line: 0, scope: !19, inlinedAt: !82)
!82 = distinct !DILocation(line: 51, column: 13, scope: !83)
!83 = distinct !DILexicalBlock(scope: !61, file: !7, line: 51, column: 13)
!84 = !DILocation(line: 25, column: 11, scope: !28, inlinedAt: !82)
!85 = !DILocation(line: 25, column: 9, scope: !19, inlinedAt: !82)
!86 = !DILocation(line: 28, column: 11, scope: !31, inlinedAt: !82)
!87 = !DILocation(line: 28, column: 9, scope: !19, inlinedAt: !82)
!88 = !DILocation(line: 31, column: 15, scope: !34, inlinedAt: !82)
!89 = !DILocation(line: 31, column: 9, scope: !19, inlinedAt: !82)
!90 = !DILocation(line: 0, scope: !25, inlinedAt: !82)
!91 = !DILocation(line: 34, column: 27, scope: !38, inlinedAt: !82)
!92 = !DILocation(line: 34, column: 5, scope: !25, inlinedAt: !82)
!93 = !DILocation(line: 34, column: 23, scope: !38, inlinedAt: !82)
!94 = distinct !{!94, !92, !95}
!95 = !DILocation(line: 38, column: 5, scope: !25, inlinedAt: !82)
!96 = !DILocation(line: 35, column: 15, scope: !44, inlinedAt: !82)
!97 = !DILocation(line: 35, column: 19, scope: !44, inlinedAt: !82)
!98 = !DILocation(line: 34, column: 35, scope: !38, inlinedAt: !82)
!99 = !DILocation(line: 35, column: 13, scope: !45, inlinedAt: !82)
!100 = !DILocation(line: 52, column: 18, scope: !101)
!101 = distinct !DILexicalBlock(scope: !83, file: !7, line: 51, column: 30)
!102 = !DILocation(line: 51, column: 13, scope: !61)
!103 = !DILocation(line: 49, column: 31, scope: !62)
!104 = distinct !{!104, !69, !105}
!105 = !DILocation(line: 54, column: 5, scope: !59)
!106 = !DILocation(line: 61, column: 1, scope: !49)

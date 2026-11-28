; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @digit_sum_is_even(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !25
  %cmp = icmp slt i32 %n, 0, !dbg !26
  %sub = sub nsw i32 0, %n, !dbg !28
  %spec.select = select i1 %cmp, i32 %sub, i32 %n, !dbg !30
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !23, metadata !DIExpression()), !dbg !25
  call void @llvm.dbg.value(metadata i32 0, metadata !24, metadata !DIExpression()), !dbg !25
  %cmp112 = icmp eq i32 %spec.select, 0, !dbg !31
  br i1 %cmp112, label %while.end, label %while.body, !dbg !32

while.body:                                       ; preds = %entry, %while.body
  %sum.014 = phi i32 [ %add, %while.body ], [ 0, %entry ]
  %n.addr.113 = phi i32 [ %div11, %while.body ], [ %spec.select, %entry ]
  call void @llvm.dbg.value(metadata i32 %sum.014, metadata !24, metadata !DIExpression()), !dbg !25
  call void @llvm.dbg.value(metadata i32 %n.addr.113, metadata !23, metadata !DIExpression()), !dbg !25
  %rem10 = urem i32 %n.addr.113, 10, !dbg !33
  %add = add nuw nsw i32 %sum.014, %rem10, !dbg !35
  call void @llvm.dbg.value(metadata i32 %add, metadata !24, metadata !DIExpression()), !dbg !25
  %div11 = udiv i32 %n.addr.113, 10, !dbg !36
  call void @llvm.dbg.value(metadata i32 %div11, metadata !23, metadata !DIExpression()), !dbg !25
  %0 = icmp ult i32 %n.addr.113, 10, !dbg !31
  br i1 %0, label %while.end.loopexit, label %while.body, !dbg !32, !llvm.loop !37

while.end.loopexit:                               ; preds = %while.body
  %phitmp = and i32 %add, 1, !dbg !39
  %phitmp15 = xor i32 %phitmp, 1, !dbg !39
  br label %while.end, !dbg !39

while.end:                                        ; preds = %while.end.loopexit, %entry
  %sum.0.lcssa = phi i32 [ 1, %entry ], [ %phitmp15, %while.end.loopexit ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !24, metadata !DIExpression()), !dbg !25
  ret i32 %sum.0.lcssa, !dbg !40
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !41 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !47, metadata !DIExpression()), !dbg !55
  call void @llvm.dbg.value(metadata i8** %argv, metadata !48, metadata !DIExpression()), !dbg !55
  %cmp = icmp slt i32 %argc, 2, !dbg !56
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !58

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !55
  %wide.trip.count = zext i32 %argc to i64, !dbg !60
  br label %for.body, !dbg !61

for.cond.cleanup:                                 ; preds = %for.cond
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !55
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !55
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !55
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !55
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !55
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !55
  store i32 %3, i32* @result, align 4, !dbg !62, !tbaa !63
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !67
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  %count.018 = phi i32 [ 0, %for.body.preheader ], [ %3, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !50, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %count.018, metadata !49, metadata !DIExpression()), !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !68
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !68, !tbaa !69
  %call = tail call i32 @atoi(i8* %0), !dbg !71
  call void @llvm.dbg.value(metadata i32 %call, metadata !52, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()), !dbg !73
  %cmp.i = icmp slt i32 %call, 0, !dbg !76
  %sub.i = sub nsw i32 0, %call, !dbg !77
  %spec.select.i = select i1 %cmp.i, i32 %sub.i, i32 %call, !dbg !78
  call void @llvm.dbg.value(metadata i32 %spec.select.i, metadata !23, metadata !DIExpression()), !dbg !73
  call void @llvm.dbg.value(metadata i32 0, metadata !24, metadata !DIExpression()), !dbg !73
  %cmp112.i = icmp eq i32 %spec.select.i, 0, !dbg !79
  br i1 %cmp112.i, label %digit_sum_is_even.exit.thread, label %while.body.i, !dbg !80

digit_sum_is_even.exit.thread:                    ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 undef, metadata !24, metadata !DIExpression()), !dbg !73
  %inc16 = add nsw i32 %count.018, 1, !dbg !81
  br label %for.cond, !dbg !83

while.body.i:                                     ; preds = %for.body, %while.body.i
  %sum.014.i = phi i32 [ %add.i, %while.body.i ], [ 0, %for.body ]
  %n.addr.113.i = phi i32 [ %div11.i, %while.body.i ], [ %spec.select.i, %for.body ]
  call void @llvm.dbg.value(metadata i32 %sum.014.i, metadata !24, metadata !DIExpression()), !dbg !73
  call void @llvm.dbg.value(metadata i32 %n.addr.113.i, metadata !23, metadata !DIExpression()), !dbg !73
  %rem10.i = urem i32 %n.addr.113.i, 10, !dbg !84
  %add.i = add nuw nsw i32 %rem10.i, %sum.014.i, !dbg !85
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !24, metadata !DIExpression()), !dbg !73
  %div11.i = udiv i32 %n.addr.113.i, 10, !dbg !86
  call void @llvm.dbg.value(metadata i32 %div11.i, metadata !23, metadata !DIExpression()), !dbg !73
  %1 = icmp ult i32 %n.addr.113.i, 10, !dbg !79
  br i1 %1, label %digit_sum_is_even.exit, label %while.body.i, !dbg !80, !llvm.loop !87

digit_sum_is_even.exit:                           ; preds = %while.body.i
  %phitmp.i = and i32 %add.i, 1, !dbg !89
  call void @llvm.dbg.value(metadata i32 undef, metadata !24, metadata !DIExpression()), !dbg !73
  %2 = xor i32 %phitmp.i, 1, !dbg !83
  %spec.select = add nsw i32 %2, %count.018, !dbg !83
  br label %for.cond, !dbg !83

for.cond:                                         ; preds = %digit_sum_is_even.exit, %digit_sum_is_even.exit.thread
  %3 = phi i32 [ %inc16, %digit_sum_is_even.exit.thread ], [ %spec.select, %digit_sum_is_even.exit ]
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !55
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !90
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !50, metadata !DIExpression()), !dbg !59
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !60
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !61, !llvm.loop !91

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !55
  ret i32 %retval.0, !dbg !93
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 17, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 20, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/even_digit_sum.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "digit_sum_is_even", scope: !7, file: !7, line: 22, type: !20, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 22, type: !10)
!24 = !DILocalVariable(name: "sum", scope: !19, file: !7, line: 26, type: !10)
!25 = !DILocation(line: 0, scope: !19)
!26 = !DILocation(line: 23, column: 11, scope: !27)
!27 = distinct !DILexicalBlock(scope: !19, file: !7, line: 23, column: 9)
!28 = !DILocation(line: 24, column: 13, scope: !29)
!29 = distinct !DILexicalBlock(scope: !27, file: !7, line: 23, column: 16)
!30 = !DILocation(line: 23, column: 9, scope: !19)
!31 = !DILocation(line: 27, column: 14, scope: !19)
!32 = !DILocation(line: 27, column: 5, scope: !19)
!33 = !DILocation(line: 28, column: 18, scope: !34)
!34 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 19)
!35 = !DILocation(line: 28, column: 13, scope: !34)
!36 = !DILocation(line: 29, column: 11, scope: !34)
!37 = distinct !{!37, !32, !38}
!38 = !DILocation(line: 30, column: 5, scope: !19)
!39 = !DILocation(line: 31, column: 21, scope: !19)
!40 = !DILocation(line: 31, column: 5, scope: !19)
!41 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 34, type: !42, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !46)
!42 = !DISubroutineType(types: !43)
!43 = !{!10, !10, !44}
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!46 = !{!47, !48, !49, !50, !52}
!47 = !DILocalVariable(name: "argc", arg: 1, scope: !41, file: !7, line: 34, type: !10)
!48 = !DILocalVariable(name: "argv", arg: 2, scope: !41, file: !7, line: 34, type: !44)
!49 = !DILocalVariable(name: "count", scope: !41, file: !7, line: 39, type: !10)
!50 = !DILocalVariable(name: "i", scope: !51, file: !7, line: 41, type: !10)
!51 = distinct !DILexicalBlock(scope: !41, file: !7, line: 41, column: 5)
!52 = !DILocalVariable(name: "value", scope: !53, file: !7, line: 42, type: !10)
!53 = distinct !DILexicalBlock(scope: !54, file: !7, line: 41, column: 36)
!54 = distinct !DILexicalBlock(scope: !51, file: !7, line: 41, column: 5)
!55 = !DILocation(line: 0, scope: !41)
!56 = !DILocation(line: 35, column: 14, scope: !57)
!57 = distinct !DILexicalBlock(scope: !41, file: !7, line: 35, column: 9)
!58 = !DILocation(line: 35, column: 9, scope: !41)
!59 = !DILocation(line: 0, scope: !51)
!60 = !DILocation(line: 41, column: 23, scope: !54)
!61 = !DILocation(line: 41, column: 5, scope: !51)
!62 = !DILocation(line: 49, column: 12, scope: !41)
!63 = !{!64, !64, i64 0}
!64 = !{!"int", !65, i64 0}
!65 = !{!"omnipotent char", !66, i64 0}
!66 = !{!"Simple C/C++ TBAA"}
!67 = !DILocation(line: 51, column: 5, scope: !41)
!68 = !DILocation(line: 42, column: 26, scope: !53)
!69 = !{!70, !70, i64 0}
!70 = !{!"any pointer", !65, i64 0}
!71 = !DILocation(line: 42, column: 21, scope: !53)
!72 = !DILocation(line: 0, scope: !53)
!73 = !DILocation(line: 0, scope: !19, inlinedAt: !74)
!74 = distinct !DILocation(line: 43, column: 13, scope: !75)
!75 = distinct !DILexicalBlock(scope: !53, file: !7, line: 43, column: 13)
!76 = !DILocation(line: 23, column: 11, scope: !27, inlinedAt: !74)
!77 = !DILocation(line: 24, column: 13, scope: !29, inlinedAt: !74)
!78 = !DILocation(line: 23, column: 9, scope: !19, inlinedAt: !74)
!79 = !DILocation(line: 27, column: 14, scope: !19, inlinedAt: !74)
!80 = !DILocation(line: 27, column: 5, scope: !19, inlinedAt: !74)
!81 = !DILocation(line: 44, column: 18, scope: !82)
!82 = distinct !DILexicalBlock(scope: !75, file: !7, line: 43, column: 39)
!83 = !DILocation(line: 43, column: 13, scope: !53)
!84 = !DILocation(line: 28, column: 18, scope: !34, inlinedAt: !74)
!85 = !DILocation(line: 28, column: 13, scope: !34, inlinedAt: !74)
!86 = !DILocation(line: 29, column: 11, scope: !34, inlinedAt: !74)
!87 = distinct !{!87, !80, !88}
!88 = !DILocation(line: 30, column: 5, scope: !19, inlinedAt: !74)
!89 = !DILocation(line: 31, column: 21, scope: !19, inlinedAt: !74)
!90 = !DILocation(line: 41, column: 31, scope: !54)
!91 = distinct !{!91, !61, !92}
!92 = !DILocation(line: 46, column: 5, scope: !51)
!93 = !DILocation(line: 54, column: 1, scope: !41)

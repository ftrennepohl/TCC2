; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @digit_count(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !25
  %cmp = icmp eq i32 %n, 0, !dbg !26
  br i1 %cmp, label %return, label %if.end, !dbg !28

if.end:                                           ; preds = %entry
  %cmp1 = icmp slt i32 %n, 0, !dbg !29
  %sub = sub nsw i32 0, %n, !dbg !31
  %spec.select = select i1 %cmp1, i32 %sub, i32 %n, !dbg !33
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !23, metadata !DIExpression()), !dbg !25
  call void @llvm.dbg.value(metadata i32 0, metadata !24, metadata !DIExpression()), !dbg !25
  %cmp412 = icmp eq i32 %spec.select, 0, !dbg !34
  br i1 %cmp412, label %return, label %while.body, !dbg !35

while.body:                                       ; preds = %if.end, %while.body
  %count.014 = phi i32 [ %inc, %while.body ], [ 0, %if.end ]
  %n.addr.113 = phi i32 [ %div11, %while.body ], [ %spec.select, %if.end ]
  call void @llvm.dbg.value(metadata i32 %count.014, metadata !24, metadata !DIExpression()), !dbg !25
  call void @llvm.dbg.value(metadata i32 %n.addr.113, metadata !23, metadata !DIExpression()), !dbg !25
  %div11 = udiv i32 %n.addr.113, 10, !dbg !36
  call void @llvm.dbg.value(metadata i32 %div11, metadata !23, metadata !DIExpression()), !dbg !25
  %inc = add nuw nsw i32 %count.014, 1, !dbg !38
  call void @llvm.dbg.value(metadata i32 %inc, metadata !24, metadata !DIExpression()), !dbg !25
  %0 = icmp ult i32 %n.addr.113, 10, !dbg !34
  br i1 %0, label %return, label %while.body, !dbg !35, !llvm.loop !39

return:                                           ; preds = %while.body, %if.end, %entry
  %retval.0 = phi i32 [ 1, %entry ], [ 0, %if.end ], [ %inc, %while.body ], !dbg !25
  ret i32 %retval.0, !dbg !41
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !42 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !48, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i8** %argv, metadata !49, metadata !DIExpression()), !dbg !57
  %cmp = icmp slt i32 %argc, 2, !dbg !58
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !60

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 1, metadata !51, metadata !DIExpression()), !dbg !61
  %wide.trip.count = zext i32 %argc to i64, !dbg !62
  br label %for.body, !dbg !63

for.cond.cleanup:                                 ; preds = %digit_count.exit
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !50, metadata !DIExpression()), !dbg !57
  store i32 %spec.select, i32* @result, align 4, !dbg !64, !tbaa !65
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !69
  br label %return

for.body:                                         ; preds = %digit_count.exit, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %digit_count.exit ]
  %odd_digit_count.018 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %digit_count.exit ]
  call void @llvm.dbg.value(metadata i32 %odd_digit_count.018, metadata !50, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !51, metadata !DIExpression()), !dbg !61
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !70
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !70, !tbaa !71
  %call = tail call i32 @atoi(i8* %0), !dbg !73
  call void @llvm.dbg.value(metadata i32 %call, metadata !53, metadata !DIExpression()), !dbg !74
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()), !dbg !75
  %cmp.i = icmp eq i32 %call, 0, !dbg !77
  br i1 %cmp.i, label %digit_count.exit, label %if.end.i, !dbg !78

if.end.i:                                         ; preds = %for.body
  %cmp1.i = icmp slt i32 %call, 0, !dbg !79
  %sub.i = sub nsw i32 0, %call, !dbg !80
  %spec.select.i = select i1 %cmp1.i, i32 %sub.i, i32 %call, !dbg !81
  call void @llvm.dbg.value(metadata i32 %spec.select.i, metadata !23, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 0, metadata !24, metadata !DIExpression()), !dbg !75
  %cmp412.i = icmp eq i32 %spec.select.i, 0, !dbg !82
  br i1 %cmp412.i, label %digit_count.exit, label %while.body.i, !dbg !83

while.body.i:                                     ; preds = %if.end.i, %while.body.i
  %count.014.i = phi i32 [ %inc.i, %while.body.i ], [ 0, %if.end.i ]
  %n.addr.113.i = phi i32 [ %div11.i, %while.body.i ], [ %spec.select.i, %if.end.i ]
  call void @llvm.dbg.value(metadata i32 %count.014.i, metadata !24, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %n.addr.113.i, metadata !23, metadata !DIExpression()), !dbg !75
  %div11.i = udiv i32 %n.addr.113.i, 10, !dbg !84
  call void @llvm.dbg.value(metadata i32 %div11.i, metadata !23, metadata !DIExpression()), !dbg !75
  %inc.i = add nuw nsw i32 %count.014.i, 1, !dbg !85
  call void @llvm.dbg.value(metadata i32 %inc.i, metadata !24, metadata !DIExpression()), !dbg !75
  %1 = icmp ult i32 %n.addr.113.i, 10, !dbg !82
  br i1 %1, label %digit_count.exit, label %while.body.i, !dbg !83, !llvm.loop !86

digit_count.exit:                                 ; preds = %while.body.i, %for.body, %if.end.i
  %retval.0.i = phi i32 [ 1, %for.body ], [ 0, %if.end.i ], [ %inc.i, %while.body.i ], !dbg !75
  call void @llvm.dbg.value(metadata i32 %retval.0.i, metadata !56, metadata !DIExpression()), !dbg !74
  %rem = srem i32 %retval.0.i, 2, !dbg !88
  %cmp3 = icmp eq i32 %rem, 1, !dbg !90
  %inc = zext i1 %cmp3 to i32, !dbg !91
  %spec.select = add nuw nsw i32 %odd_digit_count.018, %inc, !dbg !91
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !50, metadata !DIExpression()), !dbg !57
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !92
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !51, metadata !DIExpression()), !dbg !61
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !62
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !63, !llvm.loop !93

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !57
  ret i32 %retval.0, !dbg !95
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 20, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/number/odd_digit_count.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "digit_count", scope: !7, file: !7, line: 23, type: !20, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 23, type: !10)
!24 = !DILocalVariable(name: "count", scope: !19, file: !7, line: 30, type: !10)
!25 = !DILocation(line: 0, scope: !19)
!26 = !DILocation(line: 24, column: 11, scope: !27)
!27 = distinct !DILexicalBlock(scope: !19, file: !7, line: 24, column: 9)
!28 = !DILocation(line: 24, column: 9, scope: !19)
!29 = !DILocation(line: 27, column: 11, scope: !30)
!30 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 9)
!31 = !DILocation(line: 28, column: 13, scope: !32)
!32 = distinct !DILexicalBlock(scope: !30, file: !7, line: 27, column: 16)
!33 = !DILocation(line: 27, column: 9, scope: !19)
!34 = !DILocation(line: 31, column: 14, scope: !19)
!35 = !DILocation(line: 31, column: 5, scope: !19)
!36 = !DILocation(line: 32, column: 15, scope: !37)
!37 = distinct !DILexicalBlock(scope: !19, file: !7, line: 31, column: 19)
!38 = !DILocation(line: 33, column: 14, scope: !37)
!39 = distinct !{!39, !35, !40}
!40 = !DILocation(line: 34, column: 5, scope: !19)
!41 = !DILocation(line: 36, column: 1, scope: !19)
!42 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 38, type: !43, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !47)
!43 = !DISubroutineType(types: !44)
!44 = !{!10, !10, !45}
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!47 = !{!48, !49, !50, !51, !53, !56}
!48 = !DILocalVariable(name: "argc", arg: 1, scope: !42, file: !7, line: 38, type: !10)
!49 = !DILocalVariable(name: "argv", arg: 2, scope: !42, file: !7, line: 38, type: !45)
!50 = !DILocalVariable(name: "odd_digit_count", scope: !42, file: !7, line: 43, type: !10)
!51 = !DILocalVariable(name: "i", scope: !52, file: !7, line: 45, type: !10)
!52 = distinct !DILexicalBlock(scope: !42, file: !7, line: 45, column: 5)
!53 = !DILocalVariable(name: "value", scope: !54, file: !7, line: 46, type: !10)
!54 = distinct !DILexicalBlock(scope: !55, file: !7, line: 45, column: 36)
!55 = distinct !DILexicalBlock(scope: !52, file: !7, line: 45, column: 5)
!56 = !DILocalVariable(name: "digits", scope: !54, file: !7, line: 47, type: !10)
!57 = !DILocation(line: 0, scope: !42)
!58 = !DILocation(line: 39, column: 14, scope: !59)
!59 = distinct !DILexicalBlock(scope: !42, file: !7, line: 39, column: 9)
!60 = !DILocation(line: 39, column: 9, scope: !42)
!61 = !DILocation(line: 0, scope: !52)
!62 = !DILocation(line: 45, column: 23, scope: !55)
!63 = !DILocation(line: 45, column: 5, scope: !52)
!64 = !DILocation(line: 53, column: 12, scope: !42)
!65 = !{!66, !66, i64 0}
!66 = !{!"int", !67, i64 0}
!67 = !{!"omnipotent char", !68, i64 0}
!68 = !{!"Simple C/C++ TBAA"}
!69 = !DILocation(line: 55, column: 5, scope: !42)
!70 = !DILocation(line: 46, column: 26, scope: !54)
!71 = !{!72, !72, i64 0}
!72 = !{!"any pointer", !67, i64 0}
!73 = !DILocation(line: 46, column: 21, scope: !54)
!74 = !DILocation(line: 0, scope: !54)
!75 = !DILocation(line: 0, scope: !19, inlinedAt: !76)
!76 = distinct !DILocation(line: 47, column: 22, scope: !54)
!77 = !DILocation(line: 24, column: 11, scope: !27, inlinedAt: !76)
!78 = !DILocation(line: 24, column: 9, scope: !19, inlinedAt: !76)
!79 = !DILocation(line: 27, column: 11, scope: !30, inlinedAt: !76)
!80 = !DILocation(line: 28, column: 13, scope: !32, inlinedAt: !76)
!81 = !DILocation(line: 27, column: 9, scope: !19, inlinedAt: !76)
!82 = !DILocation(line: 31, column: 14, scope: !19, inlinedAt: !76)
!83 = !DILocation(line: 31, column: 5, scope: !19, inlinedAt: !76)
!84 = !DILocation(line: 32, column: 15, scope: !37, inlinedAt: !76)
!85 = !DILocation(line: 33, column: 14, scope: !37, inlinedAt: !76)
!86 = distinct !{!86, !83, !87}
!87 = !DILocation(line: 34, column: 5, scope: !19, inlinedAt: !76)
!88 = !DILocation(line: 48, column: 20, scope: !89)
!89 = distinct !DILexicalBlock(scope: !54, file: !7, line: 48, column: 13)
!90 = !DILocation(line: 48, column: 24, scope: !89)
!91 = !DILocation(line: 48, column: 13, scope: !54)
!92 = !DILocation(line: 45, column: 31, scope: !55)
!93 = distinct !{!93, !63, !94}
!94 = !DILocation(line: 51, column: 5, scope: !52)
!95 = !DILocation(line: 58, column: 1, scope: !42)

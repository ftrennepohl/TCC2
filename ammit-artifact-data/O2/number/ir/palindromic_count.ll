; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_palindromic(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !28
  %cmp = icmp slt i32 %n, 0, !dbg !29
  br i1 %cmp, label %return, label %while.cond.preheader, !dbg !31

while.cond.preheader:                             ; preds = %entry
  call void @llvm.dbg.value(metadata i32 0, metadata !25, metadata !DIExpression()), !dbg !28
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !28
  %cmp113 = icmp eq i32 %n, 0, !dbg !32
  br i1 %cmp113, label %while.end, label %while.body, !dbg !33

while.body:                                       ; preds = %while.cond.preheader, %while.body
  %reversed.015 = phi i32 [ %add, %while.body ], [ 0, %while.cond.preheader ]
  %n.addr.014 = phi i32 [ %div12, %while.body ], [ %n, %while.cond.preheader ]
  call void @llvm.dbg.value(metadata i32 %reversed.015, metadata !25, metadata !DIExpression()), !dbg !28
  call void @llvm.dbg.value(metadata i32 %n.addr.014, metadata !23, metadata !DIExpression()), !dbg !28
  %rem11 = urem i32 %n.addr.014, 10, !dbg !34
  call void @llvm.dbg.value(metadata i32 %rem11, metadata !26, metadata !DIExpression()), !dbg !35
  %mul = mul nsw i32 %reversed.015, 10, !dbg !36
  %add = add nsw i32 %mul, %rem11, !dbg !37
  call void @llvm.dbg.value(metadata i32 %add, metadata !25, metadata !DIExpression()), !dbg !28
  %div12 = udiv i32 %n.addr.014, 10, !dbg !38
  call void @llvm.dbg.value(metadata i32 %div12, metadata !23, metadata !DIExpression()), !dbg !28
  %0 = icmp ugt i32 %n.addr.014, 9, !dbg !32
  br i1 %0, label %while.body, label %while.end, !dbg !33, !llvm.loop !39

while.end:                                        ; preds = %while.body, %while.cond.preheader
  %reversed.0.lcssa = phi i32 [ 0, %while.cond.preheader ], [ %add, %while.body ], !dbg !28
  call void @llvm.dbg.value(metadata i32 %reversed.0.lcssa, metadata !25, metadata !DIExpression()), !dbg !28
  %cmp2 = icmp eq i32 %reversed.0.lcssa, %n, !dbg !41
  %conv = zext i1 %cmp2 to i32, !dbg !41
  br label %return

return:                                           ; preds = %entry, %while.end
  %retval.0 = phi i32 [ %conv, %while.end ], [ 0, %entry ], !dbg !28
  ret i32 %retval.0, !dbg !42
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !43 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !49, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i8** %argv, metadata !50, metadata !DIExpression()), !dbg !57
  %cmp = icmp slt i32 %argc, 2, !dbg !58
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !60

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !52, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 0, metadata !51, metadata !DIExpression()), !dbg !57
  %wide.trip.count = zext i32 %argc to i64, !dbg !62
  br label %for.body, !dbg !63

for.cond.cleanup:                                 ; preds = %for.cond
  call void @llvm.dbg.value(metadata i32 %2, metadata !51, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %2, metadata !51, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %2, metadata !51, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %2, metadata !51, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %2, metadata !51, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %2, metadata !51, metadata !DIExpression()), !dbg !57
  store i32 %2, i32* @result, align 4, !dbg !64, !tbaa !65
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !69
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  %palindromic_count.018 = phi i32 [ 0, %for.body.preheader ], [ %2, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !52, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 %palindromic_count.018, metadata !51, metadata !DIExpression()), !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !70
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !70, !tbaa !71
  %call = tail call i32 @atoi(i8* %0), !dbg !73
  call void @llvm.dbg.value(metadata i32 %call, metadata !54, metadata !DIExpression()), !dbg !74
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()), !dbg !75
  %cmp.i = icmp slt i32 %call, 0, !dbg !78
  br i1 %cmp.i, label %is_palindromic.exit.thread, label %while.cond.preheader.i, !dbg !79

while.cond.preheader.i:                           ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 0, metadata !25, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()), !dbg !75
  %cmp113.i = icmp eq i32 %call, 0, !dbg !80
  br i1 %cmp113.i, label %is_palindromic.exit, label %while.body.i, !dbg !81

while.body.i:                                     ; preds = %while.cond.preheader.i, %while.body.i
  %reversed.015.i = phi i32 [ %add.i, %while.body.i ], [ 0, %while.cond.preheader.i ]
  %n.addr.014.i = phi i32 [ %div12.i, %while.body.i ], [ %call, %while.cond.preheader.i ]
  call void @llvm.dbg.value(metadata i32 %reversed.015.i, metadata !25, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %n.addr.014.i, metadata !23, metadata !DIExpression()), !dbg !75
  %rem11.i = urem i32 %n.addr.014.i, 10, !dbg !82
  call void @llvm.dbg.value(metadata i32 %rem11.i, metadata !26, metadata !DIExpression()), !dbg !83
  %mul.i = mul nsw i32 %reversed.015.i, 10, !dbg !84
  %add.i = add nsw i32 %rem11.i, %mul.i, !dbg !85
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !25, metadata !DIExpression()), !dbg !75
  %div12.i = udiv i32 %n.addr.014.i, 10, !dbg !86
  call void @llvm.dbg.value(metadata i32 %div12.i, metadata !23, metadata !DIExpression()), !dbg !75
  %1 = icmp ugt i32 %n.addr.014.i, 9, !dbg !80
  br i1 %1, label %while.body.i, label %is_palindromic.exit, !dbg !81, !llvm.loop !87

is_palindromic.exit:                              ; preds = %while.body.i, %while.cond.preheader.i
  %reversed.0.lcssa.i = phi i32 [ 0, %while.cond.preheader.i ], [ %add.i, %while.body.i ], !dbg !75
  call void @llvm.dbg.value(metadata i32 %reversed.0.lcssa.i, metadata !25, metadata !DIExpression()), !dbg !75
  %cmp2.i = icmp eq i32 %reversed.0.lcssa.i, %call, !dbg !89
  %inc = add nsw i32 %palindromic_count.018, 1, !dbg !90
  br i1 %cmp2.i, label %for.cond, label %is_palindromic.exit.thread, !dbg !92

is_palindromic.exit.thread:                       ; preds = %is_palindromic.exit, %for.body
  br label %for.cond, !dbg !92

for.cond:                                         ; preds = %is_palindromic.exit, %is_palindromic.exit.thread
  %2 = phi i32 [ %palindromic_count.018, %is_palindromic.exit.thread ], [ %inc, %is_palindromic.exit ]
  call void @llvm.dbg.value(metadata i32 %2, metadata !51, metadata !DIExpression()), !dbg !57
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !93
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !52, metadata !DIExpression()), !dbg !61
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !62
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !63, !llvm.loop !94

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !57
  ret i32 %retval.0, !dbg !96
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 20, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 23, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/number/palindromic_count.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_palindromic", scope: !7, file: !7, line: 26, type: !20, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24, !25, !26}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 26, type: !10)
!24 = !DILocalVariable(name: "original", scope: !19, file: !7, line: 30, type: !10)
!25 = !DILocalVariable(name: "reversed", scope: !19, file: !7, line: 31, type: !10)
!26 = !DILocalVariable(name: "digit", scope: !27, file: !7, line: 34, type: !10)
!27 = distinct !DILexicalBlock(scope: !19, file: !7, line: 33, column: 19)
!28 = !DILocation(line: 0, scope: !19)
!29 = !DILocation(line: 27, column: 11, scope: !30)
!30 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 9)
!31 = !DILocation(line: 27, column: 9, scope: !19)
!32 = !DILocation(line: 33, column: 14, scope: !19)
!33 = !DILocation(line: 33, column: 5, scope: !19)
!34 = !DILocation(line: 34, column: 23, scope: !27)
!35 = !DILocation(line: 0, scope: !27)
!36 = !DILocation(line: 35, column: 29, scope: !27)
!37 = !DILocation(line: 35, column: 34, scope: !27)
!38 = !DILocation(line: 36, column: 15, scope: !27)
!39 = distinct !{!39, !33, !40}
!40 = !DILocation(line: 37, column: 5, scope: !19)
!41 = !DILocation(line: 39, column: 21, scope: !19)
!42 = !DILocation(line: 40, column: 1, scope: !19)
!43 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 42, type: !44, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !48)
!44 = !DISubroutineType(types: !45)
!45 = !{!10, !10, !46}
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!48 = !{!49, !50, !51, !52, !54}
!49 = !DILocalVariable(name: "argc", arg: 1, scope: !43, file: !7, line: 42, type: !10)
!50 = !DILocalVariable(name: "argv", arg: 2, scope: !43, file: !7, line: 42, type: !46)
!51 = !DILocalVariable(name: "palindromic_count", scope: !43, file: !7, line: 47, type: !10)
!52 = !DILocalVariable(name: "i", scope: !53, file: !7, line: 49, type: !10)
!53 = distinct !DILexicalBlock(scope: !43, file: !7, line: 49, column: 5)
!54 = !DILocalVariable(name: "value", scope: !55, file: !7, line: 50, type: !10)
!55 = distinct !DILexicalBlock(scope: !56, file: !7, line: 49, column: 36)
!56 = distinct !DILexicalBlock(scope: !53, file: !7, line: 49, column: 5)
!57 = !DILocation(line: 0, scope: !43)
!58 = !DILocation(line: 43, column: 14, scope: !59)
!59 = distinct !DILexicalBlock(scope: !43, file: !7, line: 43, column: 9)
!60 = !DILocation(line: 43, column: 9, scope: !43)
!61 = !DILocation(line: 0, scope: !53)
!62 = !DILocation(line: 49, column: 23, scope: !56)
!63 = !DILocation(line: 49, column: 5, scope: !53)
!64 = !DILocation(line: 56, column: 12, scope: !43)
!65 = !{!66, !66, i64 0}
!66 = !{!"int", !67, i64 0}
!67 = !{!"omnipotent char", !68, i64 0}
!68 = !{!"Simple C/C++ TBAA"}
!69 = !DILocation(line: 58, column: 5, scope: !43)
!70 = !DILocation(line: 50, column: 26, scope: !55)
!71 = !{!72, !72, i64 0}
!72 = !{!"any pointer", !67, i64 0}
!73 = !DILocation(line: 50, column: 21, scope: !55)
!74 = !DILocation(line: 0, scope: !55)
!75 = !DILocation(line: 0, scope: !19, inlinedAt: !76)
!76 = distinct !DILocation(line: 51, column: 13, scope: !77)
!77 = distinct !DILexicalBlock(scope: !55, file: !7, line: 51, column: 13)
!78 = !DILocation(line: 27, column: 11, scope: !30, inlinedAt: !76)
!79 = !DILocation(line: 27, column: 9, scope: !19, inlinedAt: !76)
!80 = !DILocation(line: 33, column: 14, scope: !19, inlinedAt: !76)
!81 = !DILocation(line: 33, column: 5, scope: !19, inlinedAt: !76)
!82 = !DILocation(line: 34, column: 23, scope: !27, inlinedAt: !76)
!83 = !DILocation(line: 0, scope: !27, inlinedAt: !76)
!84 = !DILocation(line: 35, column: 29, scope: !27, inlinedAt: !76)
!85 = !DILocation(line: 35, column: 34, scope: !27, inlinedAt: !76)
!86 = !DILocation(line: 36, column: 15, scope: !27, inlinedAt: !76)
!87 = distinct !{!87, !81, !88}
!88 = !DILocation(line: 37, column: 5, scope: !19, inlinedAt: !76)
!89 = !DILocation(line: 39, column: 21, scope: !19, inlinedAt: !76)
!90 = !DILocation(line: 52, column: 30, scope: !91)
!91 = distinct !DILexicalBlock(scope: !77, file: !7, line: 51, column: 36)
!92 = !DILocation(line: 51, column: 13, scope: !55)
!93 = !DILocation(line: 49, column: 31, scope: !56)
!94 = distinct !{!94, !63, !95}
!95 = !DILocation(line: 54, column: 5, scope: !53)
!96 = !DILocation(line: 61, column: 1, scope: !43)

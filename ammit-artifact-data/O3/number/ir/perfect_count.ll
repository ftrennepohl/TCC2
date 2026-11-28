; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_perfect(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !27
  %cmp = icmp slt i32 %n, 2, !dbg !28
  br i1 %cmp, label %return, label %for.cond.preheader, !dbg !30

for.cond.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 2, metadata !25, metadata !DIExpression()), !dbg !31
  call void @llvm.dbg.value(metadata i32 1, metadata !24, metadata !DIExpression()), !dbg !27
  %cmp127 = icmp slt i32 %n, 4, !dbg !32
  br i1 %cmp127, label %for.cond.cleanup, label %for.body, !dbg !34

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %sum.0.lcssa = phi i32 [ 1, %for.cond.preheader ], [ %sum.1, %for.body ], !dbg !27
  call void @llvm.dbg.value(metadata i32 %sum.0.lcssa, metadata !24, metadata !DIExpression()), !dbg !27
  %cmp10 = icmp eq i32 %sum.0.lcssa, %n, !dbg !35
  %conv = zext i1 %cmp10 to i32, !dbg !35
  br label %return

for.body:                                         ; preds = %for.cond.preheader, %for.body
  %i.029 = phi i32 [ %inc, %for.body ], [ 2, %for.cond.preheader ]
  %sum.028 = phi i32 [ %sum.1, %for.body ], [ 1, %for.cond.preheader ]
  call void @llvm.dbg.value(metadata i32 %i.029, metadata !25, metadata !DIExpression()), !dbg !31
  call void @llvm.dbg.value(metadata i32 %sum.028, metadata !24, metadata !DIExpression()), !dbg !27
  %rem = srem i32 %n, %i.029, !dbg !36
  %div = sdiv i32 %n, %i.029, !dbg !39
  %cmp2 = icmp eq i32 %rem, 0, !dbg !42
  %add = add nsw i32 %i.029, %sum.028, !dbg !43
  %cmp4 = icmp eq i32 %i.029, %div, !dbg !43
  %add7 = select i1 %cmp4, i32 0, i32 %div, !dbg !43
  %spec.select = add nsw i32 %add, %add7, !dbg !43
  %sum.1 = select i1 %cmp2, i32 %spec.select, i32 %sum.028, !dbg !43
  call void @llvm.dbg.value(metadata i32 %sum.1, metadata !24, metadata !DIExpression()), !dbg !27
  %inc = add nuw nsw i32 %i.029, 1, !dbg !44
  call void @llvm.dbg.value(metadata i32 %inc, metadata !25, metadata !DIExpression()), !dbg !31
  %mul = mul nsw i32 %inc, %inc, !dbg !45
  %cmp1 = icmp sgt i32 %mul, %n, !dbg !32
  br i1 %cmp1, label %for.cond.cleanup, label %for.body, !dbg !34, !llvm.loop !46

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ %conv, %for.cond.cleanup ], [ 0, %entry ], !dbg !27
  ret i32 %retval.0, !dbg !48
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
  call void @llvm.dbg.value(metadata i32 %1, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %1, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %1, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %1, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %1, metadata !57, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i32 %1, metadata !57, metadata !DIExpression()), !dbg !63
  store i32 %1, i32* @result, align 4, !dbg !70, !tbaa !71
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !75
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  %perfect_count.018 = phi i32 [ 0, %for.body.preheader ], [ %1, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !58, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %perfect_count.018, metadata !57, metadata !DIExpression()), !dbg !63
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !76
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !76, !tbaa !77
  %call = tail call i32 @atoi(i8* %0), !dbg !79
  call void @llvm.dbg.value(metadata i32 %call, metadata !60, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()), !dbg !81
  %cmp.i = icmp slt i32 %call, 2, !dbg !84
  br i1 %cmp.i, label %is_perfect.exit.thread, label %for.cond.preheader.i, !dbg !85

for.cond.preheader.i:                             ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 2, metadata !25, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 1, metadata !24, metadata !DIExpression()), !dbg !81
  %cmp127.i = icmp slt i32 %call, 4, !dbg !87
  br i1 %cmp127.i, label %is_perfect.exit, label %for.body.i, !dbg !88

for.body.i:                                       ; preds = %for.cond.preheader.i, %for.body.i
  %i.029.i = phi i32 [ %inc.i, %for.body.i ], [ 2, %for.cond.preheader.i ]
  %sum.028.i = phi i32 [ %sum.1.i, %for.body.i ], [ 1, %for.cond.preheader.i ]
  call void @llvm.dbg.value(metadata i32 %i.029.i, metadata !25, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %sum.028.i, metadata !24, metadata !DIExpression()), !dbg !81
  %rem.i = srem i32 %call, %i.029.i, !dbg !89
  %div.i = sdiv i32 %call, %i.029.i, !dbg !90
  %cmp2.i = icmp eq i32 %rem.i, 0, !dbg !91
  %add.i = add nsw i32 %sum.028.i, %i.029.i, !dbg !92
  %cmp4.i = icmp eq i32 %i.029.i, %div.i, !dbg !92
  %add7.i = select i1 %cmp4.i, i32 0, i32 %div.i, !dbg !92
  %spec.select.i = add nsw i32 %add.i, %add7.i, !dbg !92
  %sum.1.i = select i1 %cmp2.i, i32 %spec.select.i, i32 %sum.028.i, !dbg !92
  call void @llvm.dbg.value(metadata i32 %sum.1.i, metadata !24, metadata !DIExpression()), !dbg !81
  %inc.i = add nuw nsw i32 %i.029.i, 1, !dbg !93
  call void @llvm.dbg.value(metadata i32 %inc.i, metadata !25, metadata !DIExpression()), !dbg !86
  %mul.i = mul nsw i32 %inc.i, %inc.i, !dbg !94
  %cmp1.i = icmp sgt i32 %mul.i, %call, !dbg !87
  br i1 %cmp1.i, label %is_perfect.exit, label %for.body.i, !dbg !88, !llvm.loop !95

is_perfect.exit:                                  ; preds = %for.body.i, %for.cond.preheader.i
  %sum.0.lcssa.i = phi i32 [ 1, %for.cond.preheader.i ], [ %sum.1.i, %for.body.i ], !dbg !81
  call void @llvm.dbg.value(metadata i32 %sum.0.lcssa.i, metadata !24, metadata !DIExpression()), !dbg !81
  %cmp10.i = icmp eq i32 %sum.0.lcssa.i, %call, !dbg !97
  %inc = add nsw i32 %perfect_count.018, 1, !dbg !98
  br i1 %cmp10.i, label %for.cond, label %is_perfect.exit.thread, !dbg !100

is_perfect.exit.thread:                           ; preds = %is_perfect.exit, %for.body
  br label %for.cond, !dbg !100

for.cond:                                         ; preds = %is_perfect.exit, %is_perfect.exit.thread
  %1 = phi i32 [ %perfect_count.018, %is_perfect.exit.thread ], [ %inc, %is_perfect.exit ]
  call void @llvm.dbg.value(metadata i32 %1, metadata !57, metadata !DIExpression()), !dbg !63
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !101
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !58, metadata !DIExpression()), !dbg !67
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !68
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !69, !llvm.loop !102

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !63
  ret i32 %retval.0, !dbg !104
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 23, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_perfect", scope: !7, file: !7, line: 26, type: !20, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24, !25}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 26, type: !10)
!24 = !DILocalVariable(name: "sum", scope: !19, file: !7, line: 30, type: !10)
!25 = !DILocalVariable(name: "i", scope: !26, file: !7, line: 31, type: !10)
!26 = distinct !DILexicalBlock(scope: !19, file: !7, line: 31, column: 5)
!27 = !DILocation(line: 0, scope: !19)
!28 = !DILocation(line: 27, column: 11, scope: !29)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 9)
!30 = !DILocation(line: 27, column: 9, scope: !19)
!31 = !DILocation(line: 0, scope: !26)
!32 = !DILocation(line: 31, column: 27, scope: !33)
!33 = distinct !DILexicalBlock(scope: !26, file: !7, line: 31, column: 5)
!34 = !DILocation(line: 31, column: 5, scope: !26)
!35 = !DILocation(line: 39, column: 16, scope: !19)
!36 = !DILocation(line: 32, column: 15, scope: !37)
!37 = distinct !DILexicalBlock(scope: !38, file: !7, line: 32, column: 13)
!38 = distinct !DILexicalBlock(scope: !33, file: !7, line: 31, column: 38)
!39 = !DILocation(line: 34, column: 24, scope: !40)
!40 = distinct !DILexicalBlock(scope: !41, file: !7, line: 34, column: 17)
!41 = distinct !DILexicalBlock(scope: !37, file: !7, line: 32, column: 25)
!42 = !DILocation(line: 32, column: 19, scope: !37)
!43 = !DILocation(line: 32, column: 13, scope: !38)
!44 = !DILocation(line: 31, column: 34, scope: !33)
!45 = !DILocation(line: 31, column: 23, scope: !33)
!46 = distinct !{!46, !34, !47}
!47 = !DILocation(line: 38, column: 5, scope: !26)
!48 = !DILocation(line: 40, column: 1, scope: !19)
!49 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 42, type: !50, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !54)
!50 = !DISubroutineType(types: !51)
!51 = !{!10, !10, !52}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!54 = !{!55, !56, !57, !58, !60}
!55 = !DILocalVariable(name: "argc", arg: 1, scope: !49, file: !7, line: 42, type: !10)
!56 = !DILocalVariable(name: "argv", arg: 2, scope: !49, file: !7, line: 42, type: !52)
!57 = !DILocalVariable(name: "perfect_count", scope: !49, file: !7, line: 47, type: !10)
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
!84 = !DILocation(line: 27, column: 11, scope: !29, inlinedAt: !82)
!85 = !DILocation(line: 27, column: 9, scope: !19, inlinedAt: !82)
!86 = !DILocation(line: 0, scope: !26, inlinedAt: !82)
!87 = !DILocation(line: 31, column: 27, scope: !33, inlinedAt: !82)
!88 = !DILocation(line: 31, column: 5, scope: !26, inlinedAt: !82)
!89 = !DILocation(line: 32, column: 15, scope: !37, inlinedAt: !82)
!90 = !DILocation(line: 34, column: 24, scope: !40, inlinedAt: !82)
!91 = !DILocation(line: 32, column: 19, scope: !37, inlinedAt: !82)
!92 = !DILocation(line: 32, column: 13, scope: !38, inlinedAt: !82)
!93 = !DILocation(line: 31, column: 34, scope: !33, inlinedAt: !82)
!94 = !DILocation(line: 31, column: 23, scope: !33, inlinedAt: !82)
!95 = distinct !{!95, !88, !96}
!96 = !DILocation(line: 38, column: 5, scope: !26, inlinedAt: !82)
!97 = !DILocation(line: 39, column: 16, scope: !19, inlinedAt: !82)
!98 = !DILocation(line: 52, column: 26, scope: !99)
!99 = distinct !DILexicalBlock(scope: !83, file: !7, line: 51, column: 32)
!100 = !DILocation(line: 51, column: 13, scope: !61)
!101 = !DILocation(line: 49, column: 31, scope: !62)
!102 = distinct !{!102, !69, !103}
!103 = !DILocation(line: 54, column: 5, scope: !59)
!104 = !DILocation(line: 61, column: 1, scope: !49)

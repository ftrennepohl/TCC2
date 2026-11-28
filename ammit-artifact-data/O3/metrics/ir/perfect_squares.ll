; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_perfect_square(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !25
  %cmp = icmp slt i32 %n, 0, !dbg !26
  br i1 %cmp, label %return, label %while.cond, !dbg !28

while.cond:                                       ; preds = %entry, %while.cond
  %x.0 = phi i32 [ %inc, %while.cond ], [ 0, %entry ], !dbg !25
  call void @llvm.dbg.value(metadata i32 %x.0, metadata !24, metadata !DIExpression()), !dbg !25
  %mul = mul nsw i32 %x.0, %x.0, !dbg !29
  %cmp1 = icmp slt i32 %mul, %n, !dbg !30
  %inc = add nuw nsw i32 %x.0, 1, !dbg !31
  call void @llvm.dbg.value(metadata i32 %inc, metadata !24, metadata !DIExpression()), !dbg !25
  br i1 %cmp1, label %while.cond, label %while.end, !dbg !33, !llvm.loop !34

while.end:                                        ; preds = %while.cond
  %cmp3 = icmp eq i32 %mul, %n, !dbg !36
  %conv = zext i1 %cmp3 to i32, !dbg !36
  br label %return

return:                                           ; preds = %entry, %while.end
  %retval.0 = phi i32 [ %conv, %while.end ], [ 0, %entry ], !dbg !25
  ret i32 %retval.0, !dbg !37
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !38 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !44, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i8** %argv, metadata !45, metadata !DIExpression()), !dbg !52
  %cmp = icmp slt i32 %argc, 2, !dbg !53
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !55

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !47, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 0, metadata !46, metadata !DIExpression()), !dbg !52
  %wide.trip.count = zext i32 %argc to i64, !dbg !57
  br label %for.body, !dbg !58

for.cond.cleanup:                                 ; preds = %for.cond
  call void @llvm.dbg.value(metadata i32 %1, metadata !46, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %1, metadata !46, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %1, metadata !46, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %1, metadata !46, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %1, metadata !46, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %1, metadata !46, metadata !DIExpression()), !dbg !52
  store i32 %1, i32* @result, align 4, !dbg !59, !tbaa !60
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !64
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  %count.018 = phi i32 [ 0, %for.body.preheader ], [ %1, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !47, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %count.018, metadata !46, metadata !DIExpression()), !dbg !52
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !65
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !65, !tbaa !66
  %call = tail call i32 @atoi(i8* %0), !dbg !68
  call void @llvm.dbg.value(metadata i32 %call, metadata !49, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()), !dbg !70
  %cmp.i = icmp slt i32 %call, 0, !dbg !73
  br i1 %cmp.i, label %is_perfect_square.exit.thread, label %while.cond.i, !dbg !74

while.cond.i:                                     ; preds = %for.body, %while.cond.i
  %x.0.i = phi i32 [ %inc.i, %while.cond.i ], [ 0, %for.body ], !dbg !70
  call void @llvm.dbg.value(metadata i32 %x.0.i, metadata !24, metadata !DIExpression()), !dbg !70
  %mul.i = mul nsw i32 %x.0.i, %x.0.i, !dbg !75
  %cmp1.i = icmp slt i32 %mul.i, %call, !dbg !76
  %inc.i = add nuw nsw i32 %x.0.i, 1, !dbg !77
  call void @llvm.dbg.value(metadata i32 %inc.i, metadata !24, metadata !DIExpression()), !dbg !70
  br i1 %cmp1.i, label %while.cond.i, label %is_perfect_square.exit, !dbg !78, !llvm.loop !79

is_perfect_square.exit:                           ; preds = %while.cond.i
  %cmp3.i = icmp eq i32 %mul.i, %call, !dbg !81
  %inc = add nsw i32 %count.018, 1, !dbg !82
  br i1 %cmp3.i, label %for.cond, label %is_perfect_square.exit.thread, !dbg !84

is_perfect_square.exit.thread:                    ; preds = %is_perfect_square.exit, %for.body
  br label %for.cond, !dbg !84

for.cond:                                         ; preds = %is_perfect_square.exit, %is_perfect_square.exit.thread
  %1 = phi i32 [ %count.018, %is_perfect_square.exit.thread ], [ %inc, %is_perfect_square.exit ]
  call void @llvm.dbg.value(metadata i32 %1, metadata !46, metadata !DIExpression()), !dbg !52
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !85
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !47, metadata !DIExpression()), !dbg !56
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !57
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !58, !llvm.loop !86

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !52
  ret i32 %retval.0, !dbg !88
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 20, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/perfect_squares.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_perfect_square", scope: !7, file: !7, line: 22, type: !20, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 22, type: !10)
!24 = !DILocalVariable(name: "x", scope: !19, file: !7, line: 26, type: !10)
!25 = !DILocation(line: 0, scope: !19)
!26 = !DILocation(line: 23, column: 11, scope: !27)
!27 = distinct !DILexicalBlock(scope: !19, file: !7, line: 23, column: 9)
!28 = !DILocation(line: 23, column: 9, scope: !19)
!29 = !DILocation(line: 27, column: 14, scope: !19)
!30 = !DILocation(line: 27, column: 18, scope: !19)
!31 = !DILocation(line: 28, column: 10, scope: !32)
!32 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 23)
!33 = !DILocation(line: 27, column: 5, scope: !19)
!34 = distinct !{!34, !33, !35}
!35 = !DILocation(line: 29, column: 5, scope: !19)
!36 = !DILocation(line: 30, column: 19, scope: !19)
!37 = !DILocation(line: 31, column: 1, scope: !19)
!38 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 33, type: !39, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !43)
!39 = !DISubroutineType(types: !40)
!40 = !{!10, !10, !41}
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!43 = !{!44, !45, !46, !47, !49}
!44 = !DILocalVariable(name: "argc", arg: 1, scope: !38, file: !7, line: 33, type: !10)
!45 = !DILocalVariable(name: "argv", arg: 2, scope: !38, file: !7, line: 33, type: !41)
!46 = !DILocalVariable(name: "count", scope: !38, file: !7, line: 38, type: !10)
!47 = !DILocalVariable(name: "i", scope: !48, file: !7, line: 40, type: !10)
!48 = distinct !DILexicalBlock(scope: !38, file: !7, line: 40, column: 5)
!49 = !DILocalVariable(name: "value", scope: !50, file: !7, line: 41, type: !10)
!50 = distinct !DILexicalBlock(scope: !51, file: !7, line: 40, column: 36)
!51 = distinct !DILexicalBlock(scope: !48, file: !7, line: 40, column: 5)
!52 = !DILocation(line: 0, scope: !38)
!53 = !DILocation(line: 34, column: 14, scope: !54)
!54 = distinct !DILexicalBlock(scope: !38, file: !7, line: 34, column: 9)
!55 = !DILocation(line: 34, column: 9, scope: !38)
!56 = !DILocation(line: 0, scope: !48)
!57 = !DILocation(line: 40, column: 23, scope: !51)
!58 = !DILocation(line: 40, column: 5, scope: !48)
!59 = !DILocation(line: 48, column: 12, scope: !38)
!60 = !{!61, !61, i64 0}
!61 = !{!"int", !62, i64 0}
!62 = !{!"omnipotent char", !63, i64 0}
!63 = !{!"Simple C/C++ TBAA"}
!64 = !DILocation(line: 50, column: 5, scope: !38)
!65 = !DILocation(line: 41, column: 26, scope: !50)
!66 = !{!67, !67, i64 0}
!67 = !{!"any pointer", !62, i64 0}
!68 = !DILocation(line: 41, column: 21, scope: !50)
!69 = !DILocation(line: 0, scope: !50)
!70 = !DILocation(line: 0, scope: !19, inlinedAt: !71)
!71 = distinct !DILocation(line: 42, column: 13, scope: !72)
!72 = distinct !DILexicalBlock(scope: !50, file: !7, line: 42, column: 13)
!73 = !DILocation(line: 23, column: 11, scope: !27, inlinedAt: !71)
!74 = !DILocation(line: 23, column: 9, scope: !19, inlinedAt: !71)
!75 = !DILocation(line: 27, column: 14, scope: !19, inlinedAt: !71)
!76 = !DILocation(line: 27, column: 18, scope: !19, inlinedAt: !71)
!77 = !DILocation(line: 28, column: 10, scope: !32, inlinedAt: !71)
!78 = !DILocation(line: 27, column: 5, scope: !19, inlinedAt: !71)
!79 = distinct !{!79, !78, !80}
!80 = !DILocation(line: 29, column: 5, scope: !19, inlinedAt: !71)
!81 = !DILocation(line: 30, column: 19, scope: !19, inlinedAt: !71)
!82 = !DILocation(line: 43, column: 18, scope: !83)
!83 = distinct !DILexicalBlock(scope: !72, file: !7, line: 42, column: 39)
!84 = !DILocation(line: 42, column: 13, scope: !50)
!85 = !DILocation(line: 40, column: 31, scope: !51)
!86 = distinct !{!86, !58, !87}
!87 = !DILocation(line: 45, column: 5, scope: !48)
!88 = !DILocation(line: 53, column: 1, scope: !38)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !34
  %cmp = icmp slt i32 %argc, 2, !dbg !35
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !37

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 0, metadata !27, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i32 1, metadata !28, metadata !DIExpression()), !dbg !38
  %wide.trip.count = zext i32 %argc to i64, !dbg !39
  br label %for.body, !dbg !40

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !27, metadata !DIExpression()), !dbg !34
  store i32 %spec.select, i32* @result, align 4, !dbg !41, !tbaa !42
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !46
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %odd_count.018 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i32 %odd_count.018, metadata !27, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !38
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !47
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !47, !tbaa !48
  %call = call i32 @atoi(i8* %0), !dbg !50
  call void @llvm.dbg.value(metadata i32 %call, metadata !30, metadata !DIExpression()), !dbg !51
  %call2 = call fastcc i32 @bitcount(i32 %call), !dbg !52
  call void @llvm.dbg.value(metadata i32 %call2, metadata !33, metadata !DIExpression()), !dbg !51
  %rem = srem i32 %call2, 2, !dbg !53
  %cmp3 = icmp eq i32 %rem, 1, !dbg !55
  %inc = zext i1 %cmp3 to i32, !dbg !56
  %spec.select = add nuw nsw i32 %odd_count.018, %inc, !dbg !56
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !27, metadata !DIExpression()), !dbg !34
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !57
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !38
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !39
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !40, !llvm.loop !58

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !34
  ret i32 %retval.0, !dbg !60
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #1

; Function Attrs: norecurse nounwind readnone uwtable
define internal fastcc i32 @bitcount(i32 %n) unnamed_addr #2 !dbg !61 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !65, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 0, metadata !66, metadata !DIExpression()), !dbg !67
  %tobool5 = icmp eq i32 %n, 0, !dbg !68
  br i1 %tobool5, label %while.end, label %while.body, !dbg !68

while.body:                                       ; preds = %entry, %while.body
  %count.07 = phi i32 [ %add, %while.body ], [ 0, %entry ]
  %n.addr.06 = phi i32 [ %shr, %while.body ], [ %n, %entry ]
  call void @llvm.dbg.value(metadata i32 %count.07, metadata !66, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %n.addr.06, metadata !65, metadata !DIExpression()), !dbg !67
  %and = and i32 %n.addr.06, 1, !dbg !69
  %add = add nuw nsw i32 %count.07, %and, !dbg !71
  call void @llvm.dbg.value(metadata i32 %add, metadata !66, metadata !DIExpression()), !dbg !67
  %shr = ashr i32 %n.addr.06, 1, !dbg !72
  call void @llvm.dbg.value(metadata i32 %shr, metadata !65, metadata !DIExpression()), !dbg !67
  %tobool = icmp eq i32 %shr, 0, !dbg !68
  br i1 %tobool, label %while.end, label %while.body, !dbg !68, !llvm.loop !73

while.end:                                        ; preds = %while.body, %entry
  %count.0.lcssa = phi i32 [ 0, %entry ], [ %add, %while.body ], !dbg !67
  call void @llvm.dbg.value(metadata i32 %count.0.lcssa, metadata !66, metadata !DIExpression()), !dbg !67
  ret i32 %count.0.lcssa, !dbg !75
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #3

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #4

attributes #0 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind readnone speculatable willreturn }
attributes #4 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 17, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 20, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/odd_bits_count.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 31, type: !20, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !30, !33}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 31, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 31, type: !22)
!27 = !DILocalVariable(name: "odd_count", scope: !19, file: !7, line: 36, type: !10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 38, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 38, column: 5)
!30 = !DILocalVariable(name: "value", scope: !31, file: !7, line: 39, type: !10)
!31 = distinct !DILexicalBlock(scope: !32, file: !7, line: 38, column: 36)
!32 = distinct !DILexicalBlock(scope: !29, file: !7, line: 38, column: 5)
!33 = !DILocalVariable(name: "bits", scope: !31, file: !7, line: 40, type: !10)
!34 = !DILocation(line: 0, scope: !19)
!35 = !DILocation(line: 32, column: 14, scope: !36)
!36 = distinct !DILexicalBlock(scope: !19, file: !7, line: 32, column: 9)
!37 = !DILocation(line: 32, column: 9, scope: !19)
!38 = !DILocation(line: 0, scope: !29)
!39 = !DILocation(line: 38, column: 23, scope: !32)
!40 = !DILocation(line: 38, column: 5, scope: !29)
!41 = !DILocation(line: 47, column: 12, scope: !19)
!42 = !{!43, !43, i64 0}
!43 = !{!"int", !44, i64 0}
!44 = !{!"omnipotent char", !45, i64 0}
!45 = !{!"Simple C/C++ TBAA"}
!46 = !DILocation(line: 49, column: 5, scope: !19)
!47 = !DILocation(line: 39, column: 26, scope: !31)
!48 = !{!49, !49, i64 0}
!49 = !{!"any pointer", !44, i64 0}
!50 = !DILocation(line: 39, column: 21, scope: !31)
!51 = !DILocation(line: 0, scope: !31)
!52 = !DILocation(line: 40, column: 20, scope: !31)
!53 = !DILocation(line: 41, column: 19, scope: !54)
!54 = distinct !DILexicalBlock(scope: !31, file: !7, line: 41, column: 13)
!55 = !DILocation(line: 41, column: 24, scope: !54)
!56 = !DILocation(line: 41, column: 13, scope: !31)
!57 = !DILocation(line: 38, column: 31, scope: !32)
!58 = distinct !{!58, !40, !59}
!59 = !DILocation(line: 44, column: 5, scope: !29)
!60 = !DILocation(line: 52, column: 1, scope: !19)
!61 = distinct !DISubprogram(name: "bitcount", scope: !7, file: !7, line: 22, type: !62, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !64)
!62 = !DISubroutineType(types: !63)
!63 = !{!10, !10}
!64 = !{!65, !66}
!65 = !DILocalVariable(name: "n", arg: 1, scope: !61, file: !7, line: 22, type: !10)
!66 = !DILocalVariable(name: "count", scope: !61, file: !7, line: 23, type: !10)
!67 = !DILocation(line: 0, scope: !61)
!68 = !DILocation(line: 24, column: 5, scope: !61)
!69 = !DILocation(line: 25, column: 21, scope: !70)
!70 = distinct !DILexicalBlock(scope: !61, file: !7, line: 24, column: 15)
!71 = !DILocation(line: 25, column: 15, scope: !70)
!72 = !DILocation(line: 26, column: 11, scope: !70)
!73 = distinct !{!73, !68, !74}
!74 = !DILocation(line: 27, column: 5, scope: !61)
!75 = !DILocation(line: 28, column: 5, scope: !61)

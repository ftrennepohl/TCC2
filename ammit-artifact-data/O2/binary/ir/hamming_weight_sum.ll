; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c"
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
  call void @llvm.dbg.value(metadata i32 %add, metadata !27, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i32 %add, metadata !41, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.value(metadata i32 0, metadata !46, metadata !DIExpression()), !dbg !47
  %tobool5.i = icmp eq i32 %add, 0, !dbg !49
  br i1 %tobool5.i, label %bitcount.exit, label %while.body.i, !dbg !49

while.body.i:                                     ; preds = %for.cond.cleanup, %while.body.i
  %count.07.i = phi i32 [ %add.i, %while.body.i ], [ 0, %for.cond.cleanup ]
  %n.addr.06.i = phi i32 [ %shr.i, %while.body.i ], [ %add, %for.cond.cleanup ]
  call void @llvm.dbg.value(metadata i32 %count.07.i, metadata !46, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.value(metadata i32 %n.addr.06.i, metadata !41, metadata !DIExpression()), !dbg !47
  %and.i = and i32 %n.addr.06.i, 1, !dbg !50
  %add.i = add nuw nsw i32 %and.i, %count.07.i, !dbg !52
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !46, metadata !DIExpression()), !dbg !47
  %shr.i = ashr i32 %n.addr.06.i, 1, !dbg !53
  call void @llvm.dbg.value(metadata i32 %shr.i, metadata !41, metadata !DIExpression()), !dbg !47
  %tobool.i = icmp eq i32 %shr.i, 0, !dbg !49
  br i1 %tobool.i, label %bitcount.exit, label %while.body.i, !dbg !49, !llvm.loop !54

bitcount.exit:                                    ; preds = %while.body.i, %for.cond.cleanup
  %count.0.lcssa.i = phi i32 [ 0, %for.cond.cleanup ], [ %add.i, %while.body.i ], !dbg !47
  call void @llvm.dbg.value(metadata i32 %count.0.lcssa.i, metadata !46, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.value(metadata i32 %count.0.lcssa.i, metadata !33, metadata !DIExpression()), !dbg !34
  store i32 %count.0.lcssa.i, i32* @result, align 4, !dbg !56, !tbaa !57
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !61
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %sum.014 = phi i32 [ 0, %for.body.preheader ], [ %add, %for.body ]
  call void @llvm.dbg.value(metadata i32 %sum.014, metadata !27, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !38
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !62
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !62, !tbaa !63
  %call = tail call i32 @atoi(i8* %0), !dbg !65
  call void @llvm.dbg.value(metadata i32 %call, metadata !30, metadata !DIExpression()), !dbg !66
  %add = add nsw i32 %call, %sum.014, !dbg !67
  call void @llvm.dbg.value(metadata i32 %add, metadata !27, metadata !DIExpression()), !dbg !34
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !68
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !38
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !39
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !40, !llvm.loop !69

return:                                           ; preds = %entry, %bitcount.exit
  %retval.0 = phi i32 [ 0, %bitcount.exit ], [ 1, %entry ], !dbg !34
  ret i32 %retval.0, !dbg !71
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #1

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #2

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #3

attributes #0 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone speculatable willreturn }
attributes #3 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 18, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 21, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/hamming_weight_sum.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 32, type: !20, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !30, !33}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 32, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 32, type: !22)
!27 = !DILocalVariable(name: "sum", scope: !19, file: !7, line: 37, type: !10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 39, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 39, column: 5)
!30 = !DILocalVariable(name: "value", scope: !31, file: !7, line: 40, type: !10)
!31 = distinct !DILexicalBlock(scope: !32, file: !7, line: 39, column: 36)
!32 = distinct !DILexicalBlock(scope: !29, file: !7, line: 39, column: 5)
!33 = !DILocalVariable(name: "hamming", scope: !19, file: !7, line: 44, type: !10)
!34 = !DILocation(line: 0, scope: !19)
!35 = !DILocation(line: 33, column: 14, scope: !36)
!36 = distinct !DILexicalBlock(scope: !19, file: !7, line: 33, column: 9)
!37 = !DILocation(line: 33, column: 9, scope: !19)
!38 = !DILocation(line: 0, scope: !29)
!39 = !DILocation(line: 39, column: 23, scope: !32)
!40 = !DILocation(line: 39, column: 5, scope: !29)
!41 = !DILocalVariable(name: "n", arg: 1, scope: !42, file: !7, line: 23, type: !10)
!42 = distinct !DISubprogram(name: "bitcount", scope: !7, file: !7, line: 23, type: !43, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !45)
!43 = !DISubroutineType(types: !44)
!44 = !{!10, !10}
!45 = !{!41, !46}
!46 = !DILocalVariable(name: "count", scope: !42, file: !7, line: 24, type: !10)
!47 = !DILocation(line: 0, scope: !42, inlinedAt: !48)
!48 = distinct !DILocation(line: 44, column: 19, scope: !19)
!49 = !DILocation(line: 25, column: 5, scope: !42, inlinedAt: !48)
!50 = !DILocation(line: 26, column: 21, scope: !51, inlinedAt: !48)
!51 = distinct !DILexicalBlock(scope: !42, file: !7, line: 25, column: 15)
!52 = !DILocation(line: 26, column: 15, scope: !51, inlinedAt: !48)
!53 = !DILocation(line: 27, column: 11, scope: !51, inlinedAt: !48)
!54 = distinct !{!54, !49, !55}
!55 = !DILocation(line: 28, column: 5, scope: !42, inlinedAt: !48)
!56 = !DILocation(line: 47, column: 12, scope: !19)
!57 = !{!58, !58, i64 0}
!58 = !{!"int", !59, i64 0}
!59 = !{!"omnipotent char", !60, i64 0}
!60 = !{!"Simple C/C++ TBAA"}
!61 = !DILocation(line: 49, column: 5, scope: !19)
!62 = !DILocation(line: 40, column: 26, scope: !31)
!63 = !{!64, !64, i64 0}
!64 = !{!"any pointer", !59, i64 0}
!65 = !DILocation(line: 40, column: 21, scope: !31)
!66 = !DILocation(line: 0, scope: !31)
!67 = !DILocation(line: 41, column: 13, scope: !31)
!68 = !DILocation(line: 39, column: 31, scope: !32)
!69 = distinct !{!69, !40, !70}
!70 = !DILocation(line: 42, column: 5, scope: !29)
!71 = !DILocation(line: 52, column: 1, scope: !19)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !38
  %cmp = icmp slt i32 %argc, 3, !dbg !39
  br i1 %cmp, label %return, label %if.end, !dbg !41

if.end:                                           ; preds = %entry
  call void @llvm.dbg.value(metadata i32 2, metadata !27, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 2, metadata !28, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 undef, metadata !29, metadata !DIExpression()), !dbg !38
  %arrayidx1 = getelementptr inbounds i8*, i8** %argv, i64 2, !dbg !42
  %0 = load i8*, i8** %arrayidx1, align 8, !dbg !42, !tbaa !43
  %call2 = tail call i32 @atoi(i8* %0), !dbg !47
  call void @llvm.dbg.value(metadata i32 %call2, metadata !30, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 undef, metadata !31, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 3, metadata !32, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 2, metadata !27, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %call2, metadata !30, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 2, metadata !28, metadata !DIExpression()), !dbg !38
  %cmp341 = icmp eq i32 %argc, 3, !dbg !49
  br i1 %cmp341, label %for.cond.cleanup, label %for.body.preheader, !dbg !50

for.body.preheader:                               ; preds = %if.end
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !51
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !51, !tbaa !43
  %call = tail call i32 @atoi(i8* %1), !dbg !52
  call void @llvm.dbg.value(metadata i32 %call, metadata !29, metadata !DIExpression()), !dbg !38
  %sub = sub nsw i32 %call2, %call, !dbg !53
  call void @llvm.dbg.value(metadata i32 %sub, metadata !31, metadata !DIExpression()), !dbg !38
  %wide.trip.count = zext i32 %argc to i64, !dbg !49
  br label %for.body, !dbg !50

for.cond.cleanup:                                 ; preds = %for.body, %if.end
  %current_len.0.lcssa = phi i32 [ 2, %if.end ], [ %current_len.1, %for.body ], !dbg !38
  %max_len.0.lcssa = phi i32 [ 2, %if.end ], [ %max_len.2, %for.body ], !dbg !54
  call void @llvm.dbg.value(metadata i32 %current_len.0.lcssa, metadata !28, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %max_len.0.lcssa, metadata !27, metadata !DIExpression()), !dbg !38
  %cmp14 = icmp sgt i32 %current_len.0.lcssa, %max_len.0.lcssa, !dbg !55
  %spec.select = select i1 %cmp14, i32 %current_len.0.lcssa, i32 %max_len.0.lcssa, !dbg !57
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !27, metadata !DIExpression()), !dbg !38
  store i32 %spec.select, i32* @result, align 4, !dbg !58, !tbaa !59
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !61
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 3, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %max_len.046 = phi i32 [ 2, %for.body.preheader ], [ %max_len.2, %for.body ]
  %diff.044 = phi i32 [ %sub, %for.body.preheader ], [ %sub6, %for.body ]
  %prev2.043 = phi i32 [ %call2, %for.body.preheader ], [ %call5, %for.body ]
  %current_len.042 = phi i32 [ 2, %for.body.preheader ], [ %current_len.1, %for.body ]
  call void @llvm.dbg.value(metadata i32 %max_len.046, metadata !27, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !32, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 %diff.044, metadata !31, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %prev2.043, metadata !30, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %current_len.042, metadata !28, metadata !DIExpression()), !dbg !38
  %arrayidx4 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !62
  %2 = load i8*, i8** %arrayidx4, align 8, !dbg !62, !tbaa !43
  %call5 = tail call i32 @atoi(i8* %2), !dbg !63
  call void @llvm.dbg.value(metadata i32 %call5, metadata !34, metadata !DIExpression()), !dbg !64
  %sub6 = sub nsw i32 %call5, %prev2.043, !dbg !65
  call void @llvm.dbg.value(metadata i32 %sub6, metadata !37, metadata !DIExpression()), !dbg !64
  %cmp7 = icmp eq i32 %sub6, %diff.044, !dbg !66
  %inc = add nsw i32 %current_len.042, 1, !dbg !68
  %cmp9 = icmp sgt i32 %current_len.042, %max_len.046, !dbg !68
  %spec.select40 = select i1 %cmp9, i32 %current_len.042, i32 %max_len.046, !dbg !68
  %current_len.1 = select i1 %cmp7, i32 %inc, i32 2, !dbg !68
  %max_len.2 = select i1 %cmp7, i32 %max_len.046, i32 %spec.select40, !dbg !68
  call void @llvm.dbg.value(metadata i32 %max_len.2, metadata !27, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %sub6, metadata !31, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %current_len.1, metadata !28, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %prev2.043, metadata !29, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %call5, metadata !30, metadata !DIExpression()), !dbg !38
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !69
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !32, metadata !DIExpression()), !dbg !48
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !49
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !50, !llvm.loop !70

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !38
  ret i32 %retval.0, !dbg !72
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 19, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 22, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 24, type: !20, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !29, !30, !31, !32, !34, !37}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 24, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 24, type: !22)
!27 = !DILocalVariable(name: "max_len", scope: !19, file: !7, line: 29, type: !10)
!28 = !DILocalVariable(name: "current_len", scope: !19, file: !7, line: 30, type: !10)
!29 = !DILocalVariable(name: "prev1", scope: !19, file: !7, line: 32, type: !10)
!30 = !DILocalVariable(name: "prev2", scope: !19, file: !7, line: 33, type: !10)
!31 = !DILocalVariable(name: "diff", scope: !19, file: !7, line: 34, type: !10)
!32 = !DILocalVariable(name: "i", scope: !33, file: !7, line: 36, type: !10)
!33 = distinct !DILexicalBlock(scope: !19, file: !7, line: 36, column: 5)
!34 = !DILocalVariable(name: "value", scope: !35, file: !7, line: 37, type: !10)
!35 = distinct !DILexicalBlock(scope: !36, file: !7, line: 36, column: 36)
!36 = distinct !DILexicalBlock(scope: !33, file: !7, line: 36, column: 5)
!37 = !DILocalVariable(name: "new_diff", scope: !35, file: !7, line: 38, type: !10)
!38 = !DILocation(line: 0, scope: !19)
!39 = !DILocation(line: 25, column: 14, scope: !40)
!40 = distinct !DILexicalBlock(scope: !19, file: !7, line: 25, column: 9)
!41 = !DILocation(line: 25, column: 9, scope: !19)
!42 = !DILocation(line: 33, column: 22, scope: !19)
!43 = !{!44, !44, i64 0}
!44 = !{!"any pointer", !45, i64 0}
!45 = !{!"omnipotent char", !46, i64 0}
!46 = !{!"Simple C/C++ TBAA"}
!47 = !DILocation(line: 33, column: 17, scope: !19)
!48 = !DILocation(line: 0, scope: !33)
!49 = !DILocation(line: 36, column: 23, scope: !36)
!50 = !DILocation(line: 36, column: 5, scope: !33)
!51 = !DILocation(line: 32, column: 22, scope: !19)
!52 = !DILocation(line: 32, column: 17, scope: !19)
!53 = !DILocation(line: 34, column: 22, scope: !19)
!54 = !DILocation(line: 29, column: 9, scope: !19)
!55 = !DILocation(line: 54, column: 21, scope: !56)
!56 = distinct !DILexicalBlock(scope: !19, file: !7, line: 54, column: 9)
!57 = !DILocation(line: 54, column: 9, scope: !19)
!58 = !DILocation(line: 58, column: 12, scope: !19)
!59 = !{!60, !60, i64 0}
!60 = !{!"int", !45, i64 0}
!61 = !DILocation(line: 60, column: 5, scope: !19)
!62 = !DILocation(line: 37, column: 26, scope: !35)
!63 = !DILocation(line: 37, column: 21, scope: !35)
!64 = !DILocation(line: 0, scope: !35)
!65 = !DILocation(line: 38, column: 30, scope: !35)
!66 = !DILocation(line: 40, column: 22, scope: !67)
!67 = distinct !DILexicalBlock(scope: !35, file: !7, line: 40, column: 13)
!68 = !DILocation(line: 40, column: 13, scope: !35)
!69 = !DILocation(line: 36, column: 31, scope: !36)
!70 = distinct !{!70, !50, !71}
!71 = !DILocation(line: 52, column: 5, scope: !33)
!72 = !DILocation(line: 63, column: 1, scope: !19)

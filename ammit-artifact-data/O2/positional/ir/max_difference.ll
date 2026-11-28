; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !35
  %cmp = icmp slt i32 %argc, 2, !dbg !36
  br i1 %cmp, label %return, label %if.end, !dbg !38

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !39
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !39, !tbaa !40
  %call = tail call i32 @atoi(i8* %0), !dbg !44
  call void @llvm.dbg.value(metadata i32 %call, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %call, metadata !28, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 2, metadata !29, metadata !DIExpression()), !dbg !45
  %cmp328 = icmp eq i32 %argc, 2, !dbg !46
  br i1 %cmp328, label %for.cond.cleanup, label %for.body.preheader, !dbg !47

for.body.preheader:                               ; preds = %if.end
  %wide.trip.count = zext i32 %argc to i64, !dbg !46
  br label %for.body, !dbg !47

for.cond.cleanup:                                 ; preds = %for.body, %if.end
  %max_val.0.lcssa = phi i32 [ %call, %if.end ], [ %max_val.1, %for.body ], !dbg !35
  %min_val.0.lcssa = phi i32 [ %call, %if.end ], [ %spec.select, %for.body ], !dbg !35
  call void @llvm.dbg.value(metadata i32 %max_val.0.lcssa, metadata !28, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %min_val.0.lcssa, metadata !27, metadata !DIExpression()), !dbg !35
  %sub = sub nsw i32 %max_val.0.lcssa, %min_val.0.lcssa, !dbg !48
  call void @llvm.dbg.value(metadata i32 %sub, metadata !34, metadata !DIExpression()), !dbg !35
  store i32 %sub, i32* @result, align 4, !dbg !49, !tbaa !50
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !52
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 2, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %min_val.031 = phi i32 [ %call, %for.body.preheader ], [ %spec.select, %for.body ]
  %max_val.029 = phi i32 [ %call, %for.body.preheader ], [ %max_val.1, %for.body ]
  call void @llvm.dbg.value(metadata i32 %min_val.031, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !29, metadata !DIExpression()), !dbg !45
  call void @llvm.dbg.value(metadata i32 %max_val.029, metadata !28, metadata !DIExpression()), !dbg !35
  %arrayidx4 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !53
  %1 = load i8*, i8** %arrayidx4, align 8, !dbg !53, !tbaa !40
  %call5 = tail call i32 @atoi(i8* %1), !dbg !54
  call void @llvm.dbg.value(metadata i32 %call5, metadata !31, metadata !DIExpression()), !dbg !55
  %cmp6 = icmp slt i32 %call5, %min_val.031, !dbg !56
  %spec.select = select i1 %cmp6, i32 %call5, i32 %min_val.031, !dbg !58
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !27, metadata !DIExpression()), !dbg !35
  %cmp9 = icmp sgt i32 %call5, %max_val.029, !dbg !59
  %max_val.1 = select i1 %cmp9, i32 %call5, i32 %max_val.029, !dbg !61
  call void @llvm.dbg.value(metadata i32 %max_val.1, metadata !28, metadata !DIExpression()), !dbg !35
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !62
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !29, metadata !DIExpression()), !dbg !45
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !46
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !47, !llvm.loop !63

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !35
  ret i32 %retval.0, !dbg !65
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 20, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 23, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/max_difference.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 25, type: !20, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !29, !31, !34}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 25, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 25, type: !22)
!27 = !DILocalVariable(name: "min_val", scope: !19, file: !7, line: 30, type: !10)
!28 = !DILocalVariable(name: "max_val", scope: !19, file: !7, line: 31, type: !10)
!29 = !DILocalVariable(name: "i", scope: !30, file: !7, line: 33, type: !10)
!30 = distinct !DILexicalBlock(scope: !19, file: !7, line: 33, column: 5)
!31 = !DILocalVariable(name: "value", scope: !32, file: !7, line: 34, type: !10)
!32 = distinct !DILexicalBlock(scope: !33, file: !7, line: 33, column: 36)
!33 = distinct !DILexicalBlock(scope: !30, file: !7, line: 33, column: 5)
!34 = !DILocalVariable(name: "diff", scope: !19, file: !7, line: 43, type: !10)
!35 = !DILocation(line: 0, scope: !19)
!36 = !DILocation(line: 26, column: 14, scope: !37)
!37 = distinct !DILexicalBlock(scope: !19, file: !7, line: 26, column: 9)
!38 = !DILocation(line: 26, column: 9, scope: !19)
!39 = !DILocation(line: 30, column: 24, scope: !19)
!40 = !{!41, !41, i64 0}
!41 = !{!"any pointer", !42, i64 0}
!42 = !{!"omnipotent char", !43, i64 0}
!43 = !{!"Simple C/C++ TBAA"}
!44 = !DILocation(line: 30, column: 19, scope: !19)
!45 = !DILocation(line: 0, scope: !30)
!46 = !DILocation(line: 33, column: 23, scope: !33)
!47 = !DILocation(line: 33, column: 5, scope: !30)
!48 = !DILocation(line: 43, column: 24, scope: !19)
!49 = !DILocation(line: 45, column: 12, scope: !19)
!50 = !{!51, !51, i64 0}
!51 = !{!"int", !42, i64 0}
!52 = !DILocation(line: 47, column: 5, scope: !19)
!53 = !DILocation(line: 34, column: 26, scope: !32)
!54 = !DILocation(line: 34, column: 21, scope: !32)
!55 = !DILocation(line: 0, scope: !32)
!56 = !DILocation(line: 35, column: 19, scope: !57)
!57 = distinct !DILexicalBlock(scope: !32, file: !7, line: 35, column: 13)
!58 = !DILocation(line: 35, column: 13, scope: !32)
!59 = !DILocation(line: 38, column: 19, scope: !60)
!60 = distinct !DILexicalBlock(scope: !32, file: !7, line: 38, column: 13)
!61 = !DILocation(line: 38, column: 13, scope: !32)
!62 = !DILocation(line: 33, column: 31, scope: !33)
!63 = distinct !{!63, !47, !64}
!64 = !DILocation(line: 41, column: 5, scope: !30)
!65 = !DILocation(line: 50, column: 1, scope: !19)

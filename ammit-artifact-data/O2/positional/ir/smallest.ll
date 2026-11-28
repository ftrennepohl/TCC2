; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/smallest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/smallest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !33
  %cmp = icmp slt i32 %argc, 2, !dbg !34
  br i1 %cmp, label %return, label %if.end, !dbg !36

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !37
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !37, !tbaa !38
  %call = tail call i32 @atoi(i8* %0), !dbg !42
  call void @llvm.dbg.value(metadata i32 %call, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 2, metadata !28, metadata !DIExpression()), !dbg !43
  %cmp117 = icmp eq i32 %argc, 2, !dbg !44
  br i1 %cmp117, label %for.cond.cleanup, label %for.body.preheader, !dbg !45

for.body.preheader:                               ; preds = %if.end
  %wide.trip.count = zext i32 %argc to i64, !dbg !44
  br label %for.body, !dbg !45

for.cond.cleanup:                                 ; preds = %for.body, %if.end
  %min.0.lcssa = phi i32 [ %call, %if.end ], [ %spec.select, %for.body ], !dbg !33
  call void @llvm.dbg.value(metadata i32 %min.0.lcssa, metadata !27, metadata !DIExpression()), !dbg !33
  store i32 %min.0.lcssa, i32* @result, align 4, !dbg !46, !tbaa !47
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !49
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 2, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %min.018 = phi i32 [ %call, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.value(metadata i32 %min.018, metadata !27, metadata !DIExpression()), !dbg !33
  %arrayidx2 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !50
  %1 = load i8*, i8** %arrayidx2, align 8, !dbg !50, !tbaa !38
  %call3 = tail call i32 @atoi(i8* %1), !dbg !51
  call void @llvm.dbg.value(metadata i32 %call3, metadata !30, metadata !DIExpression()), !dbg !52
  %cmp4 = icmp slt i32 %call3, %min.018, !dbg !53
  %spec.select = select i1 %cmp4, i32 %call3, i32 %min.018, !dbg !55
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !27, metadata !DIExpression()), !dbg !33
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !56
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !43
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !44
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !45, !llvm.loop !57

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !33
  ret i32 %retval.0, !dbg !59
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 16, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/smallest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 19, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/smallest.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 21, type: !20, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !30}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 21, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 21, type: !22)
!27 = !DILocalVariable(name: "min", scope: !19, file: !7, line: 26, type: !10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 28, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 28, column: 5)
!30 = !DILocalVariable(name: "value", scope: !31, file: !7, line: 29, type: !10)
!31 = distinct !DILexicalBlock(scope: !32, file: !7, line: 28, column: 36)
!32 = distinct !DILexicalBlock(scope: !29, file: !7, line: 28, column: 5)
!33 = !DILocation(line: 0, scope: !19)
!34 = !DILocation(line: 22, column: 14, scope: !35)
!35 = distinct !DILexicalBlock(scope: !19, file: !7, line: 22, column: 9)
!36 = !DILocation(line: 22, column: 9, scope: !19)
!37 = !DILocation(line: 26, column: 20, scope: !19)
!38 = !{!39, !39, i64 0}
!39 = !{!"any pointer", !40, i64 0}
!40 = !{!"omnipotent char", !41, i64 0}
!41 = !{!"Simple C/C++ TBAA"}
!42 = !DILocation(line: 26, column: 15, scope: !19)
!43 = !DILocation(line: 0, scope: !29)
!44 = !DILocation(line: 28, column: 23, scope: !32)
!45 = !DILocation(line: 28, column: 5, scope: !29)
!46 = !DILocation(line: 36, column: 12, scope: !19)
!47 = !{!48, !48, i64 0}
!48 = !{!"int", !40, i64 0}
!49 = !DILocation(line: 38, column: 5, scope: !19)
!50 = !DILocation(line: 29, column: 26, scope: !31)
!51 = !DILocation(line: 29, column: 21, scope: !31)
!52 = !DILocation(line: 0, scope: !31)
!53 = !DILocation(line: 30, column: 19, scope: !54)
!54 = distinct !DILexicalBlock(scope: !31, file: !7, line: 30, column: 13)
!55 = !DILocation(line: 30, column: 13, scope: !31)
!56 = !DILocation(line: 28, column: 31, scope: !32)
!57 = distinct !{!57, !45, !58}
!58 = !DILocation(line: 33, column: 5, scope: !29)
!59 = !DILocation(line: 41, column: 1, scope: !19)

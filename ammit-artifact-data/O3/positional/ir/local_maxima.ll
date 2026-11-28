; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/local_maxima.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/local_maxima.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !35
  %cmp = icmp slt i32 %argc, 4, !dbg !36
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !38

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 0, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 2, metadata !28, metadata !DIExpression()), !dbg !39
  %0 = add nsw i32 %argc, -1, !dbg !40
  %wide.trip.count = zext i32 %0 to i64, !dbg !41
  %arrayidx.phi.trans.insert = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !42
  %.pre = load i8*, i8** %arrayidx.phi.trans.insert, align 8, !dbg !43, !tbaa !44
  br label %for.body, !dbg !40

for.cond.cleanup:                                 ; preds = %if.end12
  call void @llvm.dbg.value(metadata i32 %count.1, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %count.1, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %count.1, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %count.1, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %count.1, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %count.1, metadata !27, metadata !DIExpression()), !dbg !35
  store i32 %count.1, i32* @result, align 4, !dbg !48, !tbaa !49
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !51
  br label %return

for.body:                                         ; preds = %if.end12, %for.body.preheader
  %1 = phi i8* [ %.pre, %for.body.preheader ], [ %2, %if.end12 ], !dbg !43
  %indvars.iv = phi i64 [ 2, %for.body.preheader ], [ %indvars.iv.next, %if.end12 ]
  %count.031 = phi i32 [ 0, %for.body.preheader ], [ %count.1, %if.end12 ]
  call void @llvm.dbg.value(metadata i32 %count.031, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !39
  %call = tail call i32 @atoi(i8* %1), !dbg !52
  call void @llvm.dbg.value(metadata i32 %call, metadata !30, metadata !DIExpression()), !dbg !42
  %arrayidx4 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !53
  %2 = load i8*, i8** %arrayidx4, align 8, !dbg !53, !tbaa !44
  %call5 = tail call i32 @atoi(i8* %2), !dbg !54
  call void @llvm.dbg.value(metadata i32 %call5, metadata !33, metadata !DIExpression()), !dbg !42
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !55
  call void @llvm.dbg.value(metadata i32 undef, metadata !34, metadata !DIExpression()), !dbg !42
  %cmp9 = icmp sgt i32 %call5, %call, !dbg !56
  br i1 %cmp9, label %land.lhs.true, label %if.end12, !dbg !58

land.lhs.true:                                    ; preds = %for.body
  %arrayidx7 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !59
  %3 = load i8*, i8** %arrayidx7, align 8, !dbg !59, !tbaa !44
  %call8 = tail call i32 @atoi(i8* %3), !dbg !60
  call void @llvm.dbg.value(metadata i32 %call8, metadata !34, metadata !DIExpression()), !dbg !42
  %cmp10 = icmp sgt i32 %call5, %call8, !dbg !61
  %inc = zext i1 %cmp10 to i32, !dbg !62
  %spec.select = add nsw i32 %count.031, %inc, !dbg !62
  br label %if.end12, !dbg !62

if.end12:                                         ; preds = %land.lhs.true, %for.body
  %count.1 = phi i32 [ %count.031, %for.body ], [ %spec.select, %land.lhs.true ], !dbg !35
  call void @llvm.dbg.value(metadata i32 %count.1, metadata !27, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !39
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !41
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !40, !llvm.loop !63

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/local_maxima.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 23, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/local_maxima.c", directory: "/CC-Artifact")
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
!24 = !{!25, !26, !27, !28, !30, !33, !34}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 25, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 25, type: !22)
!27 = !DILocalVariable(name: "count", scope: !19, file: !7, line: 30, type: !10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 32, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 32, column: 5)
!30 = !DILocalVariable(name: "left", scope: !31, file: !7, line: 33, type: !10)
!31 = distinct !DILexicalBlock(scope: !32, file: !7, line: 32, column: 40)
!32 = distinct !DILexicalBlock(scope: !29, file: !7, line: 32, column: 5)
!33 = !DILocalVariable(name: "current", scope: !31, file: !7, line: 34, type: !10)
!34 = !DILocalVariable(name: "right", scope: !31, file: !7, line: 35, type: !10)
!35 = !DILocation(line: 0, scope: !19)
!36 = !DILocation(line: 26, column: 14, scope: !37)
!37 = distinct !DILexicalBlock(scope: !19, file: !7, line: 26, column: 9)
!38 = !DILocation(line: 26, column: 9, scope: !19)
!39 = !DILocation(line: 0, scope: !29)
!40 = !DILocation(line: 32, column: 5, scope: !29)
!41 = !DILocation(line: 32, column: 23, scope: !32)
!42 = !DILocation(line: 0, scope: !31)
!43 = !DILocation(line: 33, column: 25, scope: !31)
!44 = !{!45, !45, i64 0}
!45 = !{!"any pointer", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C/C++ TBAA"}
!48 = !DILocation(line: 42, column: 12, scope: !19)
!49 = !{!50, !50, i64 0}
!50 = !{!"int", !46, i64 0}
!51 = !DILocation(line: 44, column: 5, scope: !19)
!52 = !DILocation(line: 33, column: 20, scope: !31)
!53 = !DILocation(line: 34, column: 28, scope: !31)
!54 = !DILocation(line: 34, column: 23, scope: !31)
!55 = !DILocation(line: 35, column: 33, scope: !31)
!56 = !DILocation(line: 37, column: 21, scope: !57)
!57 = distinct !DILexicalBlock(scope: !31, file: !7, line: 37, column: 13)
!58 = !DILocation(line: 37, column: 28, scope: !57)
!59 = !DILocation(line: 35, column: 26, scope: !31)
!60 = !DILocation(line: 35, column: 21, scope: !31)
!61 = !DILocation(line: 37, column: 39, scope: !57)
!62 = !DILocation(line: 37, column: 13, scope: !31)
!63 = distinct !{!63, !40, !64}
!64 = !DILocation(line: 40, column: 5, scope: !29)
!65 = !DILocation(line: 47, column: 1, scope: !19)

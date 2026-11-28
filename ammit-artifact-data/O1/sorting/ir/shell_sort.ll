; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !47
  %cmp = icmp slt i32 %argc, 2, !dbg !48
  br i1 %cmp, label %return, label %if.end, !dbg !50

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !51
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !47
  %conv = sext i32 %sub to i64, !dbg !52
  %mul = shl nsw i64 %conv, 2, !dbg !53
  %call = call i8* @malloc(i64 %mul), !dbg !54
  %0 = bitcast i8* %call to i32*, !dbg !55
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !47
  %tobool = icmp eq i8* %call, null, !dbg !56
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !58

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !59
  %cmp393 = icmp sgt i32 %argc, 1, !dbg !60
  br i1 %cmp393, label %for.body.preheader, label %for.cond8.preheader, !dbg !62

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !62
  %wide.trip.count97 = zext i32 %1 to i64, !dbg !60
  br label %for.body, !dbg !62

for.cond8.preheader:                              ; preds = %for.body, %for.cond.preheader
  call void @llvm.dbg.value(metadata i32 %sub, metadata !37, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_stack_value)), !dbg !63
  %cmp990 = icmp sgt i32 %argc, 2, !dbg !64
  br i1 %cmp990, label %for.cond14.preheader.preheader, label %for.cond.cleanup11, !dbg !65

for.cond14.preheader.preheader:                   ; preds = %for.cond8.preheader
  %2 = add i32 %argc, -1, !dbg !66
  br label %for.cond14.preheader, !dbg !66

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv95 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next96, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !35, metadata !DIExpression()), !dbg !59
  %indvars.iv.next96 = add nuw nsw i64 %indvars.iv95, 1, !dbg !67
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next96, !dbg !69
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !69, !tbaa !70
  %call5 = call i32 @atoi(i8* %3), !dbg !74
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv95, !dbg !75
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !76, !tbaa !77
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96, metadata !35, metadata !DIExpression()), !dbg !59
  %exitcond98 = icmp eq i64 %indvars.iv.next96, %wide.trip.count97, !dbg !60
  br i1 %exitcond98, label %for.cond8.preheader, label %for.body, !dbg !62, !llvm.loop !79

for.cond8.loopexit:                               ; preds = %while.end, %for.cond14.preheader
  call void @llvm.dbg.value(metadata i32 %gap.091, metadata !37, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_stack_value)), !dbg !63
  %cmp9 = icmp sgt i32 %gap.091.in, 3, !dbg !64
  br i1 %cmp9, label %for.cond14.preheader, label %for.cond.cleanup11, !dbg !65

for.cond14.preheader:                             ; preds = %for.cond14.preheader.preheader, %for.cond8.loopexit
  %gap.091.in = phi i32 [ %gap.091, %for.cond8.loopexit ], [ %sub, %for.cond14.preheader.preheader ]
  %gap.091 = sdiv i32 %gap.091.in, 2, !dbg !63
  call void @llvm.dbg.value(metadata i32 %gap.091, metadata !39, metadata !DIExpression()), !dbg !81
  %cmp1586 = icmp slt i32 %gap.091, %sub, !dbg !82
  br i1 %cmp1586, label %for.body18.preheader, label %for.cond8.loopexit, !dbg !66, !llvm.loop !83

for.body18.preheader:                             ; preds = %for.cond14.preheader
  %4 = sext i32 %gap.091 to i64, !dbg !66
  %5 = sext i32 %gap.091 to i64, !dbg !66
  %wide.trip.count = sext i32 %2 to i64, !dbg !82
  br label %for.body18, !dbg !66

for.cond.cleanup11:                               ; preds = %for.cond8.loopexit, %for.cond8.preheader
  %6 = load i32, i32* %0, align 4, !dbg !85, !tbaa !77
  store i32 %6, i32* @result, align 4, !dbg !86, !tbaa !77
  call void @free(i8* %call), !dbg !87
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !88
  br label %return, !dbg !89

for.body18:                                       ; preds = %while.end, %for.body18.preheader
  %indvars.iv = phi i64 [ %4, %for.body18.preheader ], [ %indvars.iv.next, %while.end ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !39, metadata !DIExpression()), !dbg !81
  %arrayidx20 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !90
  %7 = load i32, i32* %arrayidx20, align 4, !dbg !90, !tbaa !77
  call void @llvm.dbg.value(metadata i32 %7, metadata !43, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !46, metadata !DIExpression()), !dbg !91
  %cmp2183 = icmp slt i64 %indvars.iv, %5, !dbg !92
  %8 = trunc i64 %indvars.iv to i32, !dbg !93
  br i1 %cmp2183, label %while.end, label %land.rhs.preheader, !dbg !93

land.rhs.preheader:                               ; preds = %for.body18
  %9 = trunc i64 %indvars.iv to i32, !dbg !94
  br label %land.rhs, !dbg !94

land.rhs:                                         ; preds = %land.rhs.preheader, %while.body
  %j.084 = phi i32 [ %sub23, %while.body ], [ %9, %land.rhs.preheader ]
  call void @llvm.dbg.value(metadata i32 %j.084, metadata !46, metadata !DIExpression()), !dbg !91
  %sub23 = sub nsw i32 %j.084, %gap.091, !dbg !95
  %idxprom24 = sext i32 %sub23 to i64, !dbg !96
  %arrayidx25 = getelementptr inbounds i32, i32* %0, i64 %idxprom24, !dbg !96
  %10 = load i32, i32* %arrayidx25, align 4, !dbg !96, !tbaa !77
  %cmp26 = icmp sgt i32 %10, %7, !dbg !97
  br i1 %cmp26, label %while.body, label %while.end, !dbg !94

while.body:                                       ; preds = %land.rhs
  %idxprom31 = sext i32 %j.084 to i64, !dbg !98
  %arrayidx32 = getelementptr inbounds i32, i32* %0, i64 %idxprom31, !dbg !98
  store i32 %10, i32* %arrayidx32, align 4, !dbg !100, !tbaa !77
  call void @llvm.dbg.value(metadata i32 %sub23, metadata !46, metadata !DIExpression()), !dbg !91
  %cmp21 = icmp slt i32 %sub23, %gap.091, !dbg !92
  br i1 %cmp21, label %while.end, label %land.rhs, !dbg !93, !llvm.loop !101

while.end:                                        ; preds = %land.rhs, %while.body, %for.body18
  %j.0.lcssa = phi i32 [ %8, %for.body18 ], [ %j.084, %land.rhs ], [ %sub23, %while.body ], !dbg !91
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa, metadata !46, metadata !DIExpression()), !dbg !91
  %idxprom34 = sext i32 %j.0.lcssa to i64, !dbg !103
  %arrayidx35 = getelementptr inbounds i32, i32* %0, i64 %idxprom34, !dbg !103
  store i32 %7, i32* %arrayidx35, align 4, !dbg !104, !tbaa !77
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !105
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !39, metadata !DIExpression()), !dbg !81
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !82
  br i1 %exitcond, label %for.cond8.loopexit, label %for.body18, !dbg !66, !llvm.loop !106

return:                                           ; preds = %for.cond.cleanup11, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup11 ], [ 1, %if.end ], !dbg !47
  ret i32 %retval.1, !dbg !108
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #4

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #5

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind readnone speculatable willreturn }
attributes #5 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/shell_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 19, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !26, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35, !37, !39, !43, !46}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 21, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 21, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 27, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 30, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 34, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 34, column: 5)
!37 = !DILocalVariable(name: "gap", scope: !38, file: !10, line: 39, type: !7)
!38 = distinct !DILexicalBlock(scope: !25, file: !10, line: 39, column: 5)
!39 = !DILocalVariable(name: "i", scope: !40, file: !10, line: 40, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !10, line: 40, column: 9)
!41 = distinct !DILexicalBlock(scope: !42, file: !10, line: 39, column: 46)
!42 = distinct !DILexicalBlock(scope: !38, file: !10, line: 39, column: 5)
!43 = !DILocalVariable(name: "temp", scope: !44, file: !10, line: 41, type: !7)
!44 = distinct !DILexicalBlock(scope: !45, file: !10, line: 40, column: 39)
!45 = distinct !DILexicalBlock(scope: !40, file: !10, line: 40, column: 9)
!46 = !DILocalVariable(name: "j", scope: !44, file: !10, line: 42, type: !7)
!47 = !DILocation(line: 0, scope: !25)
!48 = !DILocation(line: 23, column: 14, scope: !49)
!49 = distinct !DILexicalBlock(scope: !25, file: !10, line: 23, column: 9)
!50 = !DILocation(line: 23, column: 9, scope: !25)
!51 = !DILocation(line: 27, column: 18, scope: !25)
!52 = !DILocation(line: 30, column: 31, scope: !25)
!53 = !DILocation(line: 30, column: 48, scope: !25)
!54 = !DILocation(line: 30, column: 24, scope: !25)
!55 = !DILocation(line: 30, column: 17, scope: !25)
!56 = !DILocation(line: 31, column: 10, scope: !57)
!57 = distinct !DILexicalBlock(scope: !25, file: !10, line: 31, column: 9)
!58 = !DILocation(line: 31, column: 9, scope: !25)
!59 = !DILocation(line: 0, scope: !36)
!60 = !DILocation(line: 34, column: 23, scope: !61)
!61 = distinct !DILexicalBlock(scope: !36, file: !10, line: 34, column: 5)
!62 = !DILocation(line: 34, column: 5, scope: !36)
!63 = !DILocation(line: 0, scope: !38)
!64 = !DILocation(line: 39, column: 31, scope: !42)
!65 = !DILocation(line: 39, column: 5, scope: !38)
!66 = !DILocation(line: 40, column: 9, scope: !40)
!67 = !DILocation(line: 35, column: 31, scope: !68)
!68 = distinct !DILexicalBlock(scope: !61, file: !10, line: 34, column: 33)
!69 = !DILocation(line: 35, column: 24, scope: !68)
!70 = !{!71, !71, i64 0}
!71 = !{!"any pointer", !72, i64 0}
!72 = !{!"omnipotent char", !73, i64 0}
!73 = !{!"Simple C/C++ TBAA"}
!74 = !DILocation(line: 35, column: 19, scope: !68)
!75 = !DILocation(line: 35, column: 9, scope: !68)
!76 = !DILocation(line: 35, column: 17, scope: !68)
!77 = !{!78, !78, i64 0}
!78 = !{!"int", !72, i64 0}
!79 = distinct !{!79, !62, !80}
!80 = !DILocation(line: 36, column: 5, scope: !36)
!81 = !DILocation(line: 0, scope: !40)
!82 = !DILocation(line: 40, column: 29, scope: !45)
!83 = distinct !{!83, !65, !84}
!84 = !DILocation(line: 49, column: 5, scope: !38)
!85 = !DILocation(line: 52, column: 14, scope: !25)
!86 = !DILocation(line: 52, column: 12, scope: !25)
!87 = !DILocation(line: 54, column: 5, scope: !25)
!88 = !DILocation(line: 56, column: 5, scope: !25)
!89 = !DILocation(line: 57, column: 5, scope: !25)
!90 = !DILocation(line: 41, column: 24, scope: !44)
!91 = !DILocation(line: 0, scope: !44)
!92 = !DILocation(line: 43, column: 22, scope: !44)
!93 = !DILocation(line: 43, column: 29, scope: !44)
!94 = !DILocation(line: 43, column: 13, scope: !44)
!95 = !DILocation(line: 43, column: 39, scope: !44)
!96 = !DILocation(line: 43, column: 32, scope: !44)
!97 = !DILocation(line: 43, column: 46, scope: !44)
!98 = !DILocation(line: 44, column: 17, scope: !99)
!99 = distinct !DILexicalBlock(scope: !44, file: !10, line: 43, column: 54)
!100 = !DILocation(line: 44, column: 25, scope: !99)
!101 = distinct !{!101, !94, !102}
!102 = !DILocation(line: 46, column: 13, scope: !44)
!103 = !DILocation(line: 47, column: 13, scope: !44)
!104 = !DILocation(line: 47, column: 21, scope: !44)
!105 = !DILocation(line: 40, column: 34, scope: !45)
!106 = distinct !{!106, !66, !107}
!107 = !DILocation(line: 48, column: 9, scope: !40)
!108 = !DILocation(line: 58, column: 1, scope: !25)

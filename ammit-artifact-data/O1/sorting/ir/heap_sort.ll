; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local void @heapify(i32* nocapture %arr, i32 %n, i32 %i) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !29, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %n, metadata !30, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %i, metadata !31, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %i, metadata !32, metadata !DIExpression()), !dbg !38
  %mul = shl nsw i32 %i, 1, !dbg !39
  %add = or i32 %mul, 1, !dbg !40
  call void @llvm.dbg.value(metadata i32 %add, metadata !33, metadata !DIExpression()), !dbg !38
  %add2 = add nsw i32 %mul, 2, !dbg !41
  call void @llvm.dbg.value(metadata i32 %add2, metadata !34, metadata !DIExpression()), !dbg !38
  %cmp = icmp slt i32 %add, %n, !dbg !42
  br i1 %cmp, label %land.lhs.true, label %if.end, !dbg !44

land.lhs.true:                                    ; preds = %entry
  %idxprom = sext i32 %add to i64, !dbg !45
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !45
  %0 = load i32, i32* %arrayidx, align 4, !dbg !45, !tbaa !46
  %idxprom3 = sext i32 %i to i64, !dbg !50
  %arrayidx4 = getelementptr inbounds i32, i32* %arr, i64 %idxprom3, !dbg !50
  %1 = load i32, i32* %arrayidx4, align 4, !dbg !50, !tbaa !46
  %cmp5 = icmp sgt i32 %0, %1, !dbg !51
  %spec.select = select i1 %cmp5, i32 %add, i32 %i, !dbg !52
  br label %if.end, !dbg !52

if.end:                                           ; preds = %land.lhs.true, %entry
  %largest.0 = phi i32 [ %i, %entry ], [ %spec.select, %land.lhs.true ], !dbg !38
  call void @llvm.dbg.value(metadata i32 %largest.0, metadata !32, metadata !DIExpression()), !dbg !38
  %cmp6 = icmp slt i32 %add2, %n, !dbg !53
  br i1 %cmp6, label %land.lhs.true7, label %if.end14, !dbg !55

land.lhs.true7:                                   ; preds = %if.end
  %idxprom8 = sext i32 %add2 to i64, !dbg !56
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %idxprom8, !dbg !56
  %2 = load i32, i32* %arrayidx9, align 4, !dbg !56, !tbaa !46
  %idxprom10 = sext i32 %largest.0 to i64, !dbg !57
  %arrayidx11 = getelementptr inbounds i32, i32* %arr, i64 %idxprom10, !dbg !57
  %3 = load i32, i32* %arrayidx11, align 4, !dbg !57, !tbaa !46
  %cmp12 = icmp sgt i32 %2, %3, !dbg !58
  %spec.select54 = select i1 %cmp12, i32 %add2, i32 %largest.0, !dbg !59
  br label %if.end14, !dbg !59

if.end14:                                         ; preds = %land.lhs.true7, %if.end
  %largest.1 = phi i32 [ %largest.0, %if.end ], [ %spec.select54, %land.lhs.true7 ], !dbg !38
  call void @llvm.dbg.value(metadata i32 %largest.1, metadata !32, metadata !DIExpression()), !dbg !38
  %cmp15 = icmp eq i32 %largest.1, %i, !dbg !60
  br i1 %cmp15, label %if.end25, label %if.then16, !dbg !61

if.then16:                                        ; preds = %if.end14
  %idxprom17 = sext i32 %i to i64, !dbg !62
  %arrayidx18 = getelementptr inbounds i32, i32* %arr, i64 %idxprom17, !dbg !62
  %4 = load i32, i32* %arrayidx18, align 4, !dbg !62, !tbaa !46
  call void @llvm.dbg.value(metadata i32 %4, metadata !35, metadata !DIExpression()), !dbg !63
  %idxprom19 = sext i32 %largest.1 to i64, !dbg !64
  %arrayidx20 = getelementptr inbounds i32, i32* %arr, i64 %idxprom19, !dbg !64
  %5 = load i32, i32* %arrayidx20, align 4, !dbg !64, !tbaa !46
  store i32 %5, i32* %arrayidx18, align 4, !dbg !65, !tbaa !46
  store i32 %4, i32* %arrayidx20, align 4, !dbg !66, !tbaa !46
  call void @heapify(i32* %arr, i32 %n, i32 %largest.1), !dbg !67
  br label %if.end25, !dbg !68

if.end25:                                         ; preds = %if.end14, %if.then16
  ret void, !dbg !69
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @heap_sort(i32* nocapture %arr, i32 %n) local_unnamed_addr #0 !dbg !70 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !74, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.value(metadata i32 %n, metadata !75, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.value(metadata i32 %n, metadata !76, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !84
  call void @llvm.dbg.value(metadata i32 %n, metadata !76, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !84
  %cmp34 = icmp sgt i32 %n, 1, !dbg !85
  br i1 %cmp34, label %for.body.preheader, label %for.cond3.preheader, !dbg !87

for.body.preheader:                               ; preds = %entry
  %div = sdiv i32 %n, 2, !dbg !88
  call void @llvm.dbg.value(metadata i32 %div, metadata !76, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !84
  call void @llvm.dbg.value(metadata i32 %div, metadata !76, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !84
  br label %for.body, !dbg !87

for.cond3.preheader:                              ; preds = %for.body, %entry
  call void @llvm.dbg.value(metadata i32 %n, metadata !78, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !89
  %cmp431 = icmp sgt i32 %n, 1, !dbg !90
  br i1 %cmp431, label %for.body6.preheader, label %for.cond.cleanup5, !dbg !91

for.body6.preheader:                              ; preds = %for.cond3.preheader
  %0 = sext i32 %n to i64, !dbg !91
  br label %for.body6, !dbg !91

for.body:                                         ; preds = %for.body.preheader, %for.body
  %i.035.in = phi i32 [ %i.035, %for.body ], [ %div, %for.body.preheader ]
  %i.035 = add nsw i32 %i.035.in, -1, !dbg !84
  call void @heapify(i32* %arr, i32 %n, i32 %i.035), !dbg !92
  call void @llvm.dbg.value(metadata i32 %i.035, metadata !76, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !84
  call void @llvm.dbg.value(metadata i32 %i.035, metadata !76, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !84
  %cmp = icmp sgt i32 %i.035.in, 1, !dbg !85
  br i1 %cmp, label %for.body, label %for.cond3.preheader, !dbg !87, !llvm.loop !94

for.cond.cleanup5:                                ; preds = %for.body6, %for.cond3.preheader
  ret void, !dbg !96

for.body6:                                        ; preds = %for.body6.preheader, %for.body6
  %indvars.iv = phi i64 [ %0, %for.body6.preheader ], [ %indvars.iv.next, %for.body6 ]
  %indvars.iv.next = add nsw i64 %indvars.iv, -1, !dbg !89
  %1 = load i32, i32* %arr, align 4, !dbg !97, !tbaa !46
  call void @llvm.dbg.value(metadata i32 %1, metadata !80, metadata !DIExpression()), !dbg !98
  %arrayidx7 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next, !dbg !99
  %2 = load i32, i32* %arrayidx7, align 4, !dbg !99, !tbaa !46
  store i32 %2, i32* %arr, align 4, !dbg !100, !tbaa !46
  store i32 %1, i32* %arrayidx7, align 4, !dbg !101, !tbaa !46
  %3 = trunc i64 %indvars.iv.next to i32, !dbg !102
  call void @heapify(i32* nonnull %arr, i32 %3, i32 0), !dbg !102
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !78, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !89
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !78, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !89
  %cmp4 = icmp sgt i64 %indvars.iv, 2, !dbg !90
  br i1 %cmp4, label %for.body6, label %for.cond.cleanup5, !dbg !91, !llvm.loop !103
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !105 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !111, metadata !DIExpression()), !dbg !117
  call void @llvm.dbg.value(metadata i8** %argv, metadata !112, metadata !DIExpression()), !dbg !117
  %cmp = icmp slt i32 %argc, 2, !dbg !118
  br i1 %cmp, label %return, label %if.end, !dbg !120

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !121
  call void @llvm.dbg.value(metadata i32 %sub, metadata !113, metadata !DIExpression()), !dbg !117
  %conv = sext i32 %sub to i64, !dbg !122
  %mul = shl nsw i64 %conv, 2, !dbg !123
  %call = call i8* @malloc(i64 %mul), !dbg !124
  %0 = bitcast i8* %call to i32*, !dbg !125
  call void @llvm.dbg.value(metadata i32* %0, metadata !114, metadata !DIExpression()), !dbg !117
  %tobool = icmp eq i8* %call, null, !dbg !126
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !128

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !115, metadata !DIExpression()), !dbg !129
  %cmp324 = icmp sgt i32 %argc, 1, !dbg !130
  br i1 %cmp324, label %for.body.preheader, label %for.cond.cleanup, !dbg !132

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !132
  %wide.trip.count = zext i32 %1 to i64, !dbg !130
  br label %for.body, !dbg !132

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  call void @heap_sort(i32* nonnull %0, i32 %sub), !dbg !133
  %2 = load i32, i32* %0, align 4, !dbg !134, !tbaa !46
  store i32 %2, i32* @result, align 4, !dbg !135, !tbaa !46
  call void @free(i8* %call), !dbg !136
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !137
  br label %return, !dbg !138

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !115, metadata !DIExpression()), !dbg !129
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !139
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !141
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !141, !tbaa !142
  %call5 = call i32 @atoi(i8* %3), !dbg !144
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !145
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !146, !tbaa !46
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !115, metadata !DIExpression()), !dbg !129
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !130
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !132, !llvm.loop !147

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !117
  ret i32 %retval.1, !dbg !149
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #2

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #5

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #6

attributes #0 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind readnone speculatable willreturn }
attributes #6 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/heap_sort.c", directory: "/CC-Artifact")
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
!25 = distinct !DISubprogram(name: "heapify", scope: !10, file: !10, line: 22, type: !26, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !7, !7}
!28 = !{!29, !30, !31, !32, !33, !34, !35}
!29 = !DILocalVariable(name: "arr", arg: 1, scope: !25, file: !10, line: 22, type: !6)
!30 = !DILocalVariable(name: "n", arg: 2, scope: !25, file: !10, line: 22, type: !7)
!31 = !DILocalVariable(name: "i", arg: 3, scope: !25, file: !10, line: 22, type: !7)
!32 = !DILocalVariable(name: "largest", scope: !25, file: !10, line: 23, type: !7)
!33 = !DILocalVariable(name: "l", scope: !25, file: !10, line: 24, type: !7)
!34 = !DILocalVariable(name: "r", scope: !25, file: !10, line: 25, type: !7)
!35 = !DILocalVariable(name: "tmp", scope: !36, file: !10, line: 35, type: !7)
!36 = distinct !DILexicalBlock(scope: !37, file: !10, line: 34, column: 23)
!37 = distinct !DILexicalBlock(scope: !25, file: !10, line: 34, column: 9)
!38 = !DILocation(line: 0, scope: !25)
!39 = !DILocation(line: 24, column: 15, scope: !25)
!40 = !DILocation(line: 24, column: 19, scope: !25)
!41 = !DILocation(line: 25, column: 19, scope: !25)
!42 = !DILocation(line: 27, column: 11, scope: !43)
!43 = distinct !DILexicalBlock(scope: !25, file: !10, line: 27, column: 9)
!44 = !DILocation(line: 27, column: 15, scope: !43)
!45 = !DILocation(line: 27, column: 18, scope: !43)
!46 = !{!47, !47, i64 0}
!47 = !{!"int", !48, i64 0}
!48 = !{!"omnipotent char", !49, i64 0}
!49 = !{!"Simple C/C++ TBAA"}
!50 = !DILocation(line: 27, column: 27, scope: !43)
!51 = !DILocation(line: 27, column: 25, scope: !43)
!52 = !DILocation(line: 27, column: 9, scope: !25)
!53 = !DILocation(line: 30, column: 11, scope: !54)
!54 = distinct !DILexicalBlock(scope: !25, file: !10, line: 30, column: 9)
!55 = !DILocation(line: 30, column: 15, scope: !54)
!56 = !DILocation(line: 30, column: 18, scope: !54)
!57 = !DILocation(line: 30, column: 27, scope: !54)
!58 = !DILocation(line: 30, column: 25, scope: !54)
!59 = !DILocation(line: 30, column: 9, scope: !25)
!60 = !DILocation(line: 34, column: 17, scope: !37)
!61 = !DILocation(line: 34, column: 9, scope: !25)
!62 = !DILocation(line: 35, column: 19, scope: !36)
!63 = !DILocation(line: 0, scope: !36)
!64 = !DILocation(line: 36, column: 18, scope: !36)
!65 = !DILocation(line: 36, column: 16, scope: !36)
!66 = !DILocation(line: 37, column: 22, scope: !36)
!67 = !DILocation(line: 39, column: 9, scope: !36)
!68 = !DILocation(line: 40, column: 5, scope: !36)
!69 = !DILocation(line: 41, column: 1, scope: !25)
!70 = distinct !DISubprogram(name: "heap_sort", scope: !10, file: !10, line: 44, type: !71, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !73)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !6, !7}
!73 = !{!74, !75, !76, !78, !80}
!74 = !DILocalVariable(name: "arr", arg: 1, scope: !70, file: !10, line: 44, type: !6)
!75 = !DILocalVariable(name: "n", arg: 2, scope: !70, file: !10, line: 44, type: !7)
!76 = !DILocalVariable(name: "i", scope: !77, file: !10, line: 46, type: !7)
!77 = distinct !DILexicalBlock(scope: !70, file: !10, line: 46, column: 5)
!78 = !DILocalVariable(name: "i", scope: !79, file: !10, line: 51, type: !7)
!79 = distinct !DILexicalBlock(scope: !70, file: !10, line: 51, column: 5)
!80 = !DILocalVariable(name: "tmp", scope: !81, file: !10, line: 52, type: !7)
!81 = distinct !DILexicalBlock(scope: !82, file: !10, line: 51, column: 37)
!82 = distinct !DILexicalBlock(scope: !79, file: !10, line: 51, column: 5)
!83 = !DILocation(line: 0, scope: !70)
!84 = !DILocation(line: 0, scope: !77)
!85 = !DILocation(line: 46, column: 31, scope: !86)
!86 = distinct !DILexicalBlock(scope: !77, file: !10, line: 46, column: 5)
!87 = !DILocation(line: 46, column: 5, scope: !77)
!88 = !DILocation(line: 46, column: 20, scope: !77)
!89 = !DILocation(line: 0, scope: !79)
!90 = !DILocation(line: 51, column: 27, scope: !82)
!91 = !DILocation(line: 51, column: 5, scope: !79)
!92 = !DILocation(line: 47, column: 9, scope: !93)
!93 = distinct !DILexicalBlock(scope: !86, file: !10, line: 46, column: 42)
!94 = distinct !{!94, !87, !95}
!95 = !DILocation(line: 48, column: 5, scope: !77)
!96 = !DILocation(line: 58, column: 1, scope: !70)
!97 = !DILocation(line: 52, column: 19, scope: !81)
!98 = !DILocation(line: 0, scope: !81)
!99 = !DILocation(line: 53, column: 18, scope: !81)
!100 = !DILocation(line: 53, column: 16, scope: !81)
!101 = !DILocation(line: 54, column: 16, scope: !81)
!102 = !DILocation(line: 56, column: 9, scope: !81)
!103 = distinct !{!103, !91, !104}
!104 = !DILocation(line: 57, column: 5, scope: !79)
!105 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 60, type: !106, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !110)
!106 = !DISubroutineType(types: !107)
!107 = !{!7, !7, !108}
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 64)
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!110 = !{!111, !112, !113, !114, !115}
!111 = !DILocalVariable(name: "argc", arg: 1, scope: !105, file: !10, line: 60, type: !7)
!112 = !DILocalVariable(name: "argv", arg: 2, scope: !105, file: !10, line: 60, type: !108)
!113 = !DILocalVariable(name: "n", scope: !105, file: !10, line: 65, type: !7)
!114 = !DILocalVariable(name: "data", scope: !105, file: !10, line: 67, type: !6)
!115 = !DILocalVariable(name: "i", scope: !116, file: !10, line: 70, type: !7)
!116 = distinct !DILexicalBlock(scope: !105, file: !10, line: 70, column: 5)
!117 = !DILocation(line: 0, scope: !105)
!118 = !DILocation(line: 61, column: 14, scope: !119)
!119 = distinct !DILexicalBlock(scope: !105, file: !10, line: 61, column: 9)
!120 = !DILocation(line: 61, column: 9, scope: !105)
!121 = !DILocation(line: 65, column: 18, scope: !105)
!122 = !DILocation(line: 67, column: 31, scope: !105)
!123 = !DILocation(line: 67, column: 48, scope: !105)
!124 = !DILocation(line: 67, column: 24, scope: !105)
!125 = !DILocation(line: 67, column: 17, scope: !105)
!126 = !DILocation(line: 68, column: 10, scope: !127)
!127 = distinct !DILexicalBlock(scope: !105, file: !10, line: 68, column: 9)
!128 = !DILocation(line: 68, column: 9, scope: !105)
!129 = !DILocation(line: 0, scope: !116)
!130 = !DILocation(line: 70, column: 23, scope: !131)
!131 = distinct !DILexicalBlock(scope: !116, file: !10, line: 70, column: 5)
!132 = !DILocation(line: 70, column: 5, scope: !116)
!133 = !DILocation(line: 74, column: 5, scope: !105)
!134 = !DILocation(line: 76, column: 14, scope: !105)
!135 = !DILocation(line: 76, column: 12, scope: !105)
!136 = !DILocation(line: 78, column: 5, scope: !105)
!137 = !DILocation(line: 80, column: 5, scope: !105)
!138 = !DILocation(line: 81, column: 5, scope: !105)
!139 = !DILocation(line: 71, column: 31, scope: !140)
!140 = distinct !DILexicalBlock(scope: !131, file: !10, line: 70, column: 33)
!141 = !DILocation(line: 71, column: 24, scope: !140)
!142 = !{!143, !143, i64 0}
!143 = !{!"any pointer", !48, i64 0}
!144 = !DILocation(line: 71, column: 19, scope: !140)
!145 = !DILocation(line: 71, column: 9, scope: !140)
!146 = !DILocation(line: 71, column: 17, scope: !140)
!147 = distinct !{!147, !132, !148}
!148 = !DILocation(line: 72, column: 5, scope: !116)
!149 = !DILocation(line: 82, column: 1, scope: !105)

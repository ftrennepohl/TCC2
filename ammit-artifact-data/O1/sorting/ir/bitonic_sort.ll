; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !37
  %cmp = icmp slt i32 %argc, 2, !dbg !38
  br i1 %cmp, label %return, label %if.end, !dbg !40

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !41
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !37
  %call = call fastcc i32 @is_power_of_two(i32 %sub), !dbg !42
  %tobool = icmp eq i32 %call, 0, !dbg !42
  br i1 %tobool, label %return, label %if.end2, !dbg !44

if.end2:                                          ; preds = %if.end
  %conv = sext i32 %sub to i64, !dbg !45
  %mul = shl nsw i64 %conv, 2, !dbg !46
  %call3 = call i8* @malloc(i64 %mul), !dbg !47
  %0 = bitcast i8* %call3 to i32*, !dbg !48
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !37
  %tobool4 = icmp eq i8* %call3, null, !dbg !49
  br i1 %tobool4, label %return, label %for.cond.preheader, !dbg !51

for.cond.preheader:                               ; preds = %if.end2
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !52
  %cmp729 = icmp sgt i32 %argc, 1, !dbg !53
  br i1 %cmp729, label %for.body.preheader, label %for.cond.cleanup, !dbg !55

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !55
  %wide.trip.count = zext i32 %1 to i64, !dbg !53
  br label %for.body, !dbg !55

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  call fastcc void @bitonic_sort(i32* nonnull %0, i32 0, i32 %sub, i32 1), !dbg !56
  %2 = load i32, i32* %0, align 4, !dbg !57, !tbaa !58
  store i32 %2, i32* @result, align 4, !dbg !62, !tbaa !58
  call void @free(i8* %call3), !dbg !63
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !64
  br label %return, !dbg !65

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !35, metadata !DIExpression()), !dbg !52
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !66
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !68
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !68, !tbaa !69
  %call9 = call i32 @atoi(i8* %3), !dbg !71
  %arrayidx11 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !72
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !73, !tbaa !58
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !35, metadata !DIExpression()), !dbg !52
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !53
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !55, !llvm.loop !74

return:                                           ; preds = %if.end, %if.end2, %for.cond.cleanup, %entry
  %retval.2 = phi i32 [ 1, %entry ], [ 1, %if.end ], [ 0, %for.cond.cleanup ], [ 1, %if.end2 ], !dbg !37
  ret i32 %retval.2, !dbg !76
}

; Function Attrs: nounwind readnone uwtable
define internal fastcc i32 @is_power_of_two(i32 %n) unnamed_addr #1 !dbg !77 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !81, metadata !DIExpression()), !dbg !82
  %cmp = icmp sgt i32 %n, 0, !dbg !83
  %0 = call i32 @llvm.ctpop.i32(i32 %n), !dbg !84, !range !85
  %cmp1 = icmp ult i32 %0, 2, !dbg !84
  %narrow = and i1 %cmp, %cmp1, !dbg !84
  %1 = zext i1 %narrow to i32, !dbg !84
  ret i32 %1, !dbg !86
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #2

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @bitonic_sort(i32* %arr, i32 %low, i32 %count, i32 %dir) unnamed_addr #4 !dbg !87 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !91, metadata !DIExpression()), !dbg !96
  call void @llvm.dbg.value(metadata i32 %low, metadata !92, metadata !DIExpression()), !dbg !96
  call void @llvm.dbg.value(metadata i32 %count, metadata !93, metadata !DIExpression()), !dbg !96
  call void @llvm.dbg.value(metadata i32 %dir, metadata !94, metadata !DIExpression()), !dbg !96
  %cmp = icmp slt i32 %count, 2, !dbg !97
  br i1 %cmp, label %return, label %if.end, !dbg !99

if.end:                                           ; preds = %entry
  %div = sdiv i32 %count, 2, !dbg !100
  call void @llvm.dbg.value(metadata i32 %div, metadata !95, metadata !DIExpression()), !dbg !96
  call fastcc void @bitonic_sort(i32* %arr, i32 %low, i32 %div, i32 1), !dbg !101
  %add = add nsw i32 %div, %low, !dbg !102
  call fastcc void @bitonic_sort(i32* %arr, i32 %add, i32 %div, i32 0), !dbg !103
  call fastcc void @bitonic_merge(i32* %arr, i32 %low, i32 %count, i32 %dir), !dbg !104
  br label %return

return:                                           ; preds = %entry, %if.end
  ret void, !dbg !105
}

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @bitonic_merge(i32* %arr, i32 %low, i32 %count, i32 %dir) unnamed_addr #4 !dbg !106 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !108, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %low, metadata !109, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %count, metadata !110, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %dir, metadata !111, metadata !DIExpression()), !dbg !115
  %cmp = icmp slt i32 %count, 2, !dbg !116
  br i1 %cmp, label %return, label %if.end, !dbg !118

if.end:                                           ; preds = %entry
  %div = sdiv i32 %count, 2, !dbg !119
  call void @llvm.dbg.value(metadata i32 %div, metadata !112, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %low, metadata !113, metadata !DIExpression()), !dbg !120
  %add = add nsw i32 %div, %low, !dbg !121
  %cmp7 = icmp eq i32 %dir, 0, !dbg !123
  %0 = sext i32 %low to i64, !dbg !126
  %1 = sext i32 %div to i64, !dbg !126
  %2 = sext i32 %div to i64, !dbg !126
  %3 = sext i32 %div to i64, !dbg !126
  %4 = sext i32 %add to i64, !dbg !126
  br label %for.body, !dbg !126

for.cond.cleanup:                                 ; preds = %for.inc
  call fastcc void @bitonic_merge(i32* %arr, i32 %low, i32 %div, i32 %dir), !dbg !127
  call fastcc void @bitonic_merge(i32* %arr, i32 %add, i32 %div, i32 %dir), !dbg !128
  br label %return

for.body:                                         ; preds = %if.end, %for.inc
  %indvars.iv = phi i64 [ %0, %if.end ], [ %indvars.iv.next, %for.inc ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !113, metadata !DIExpression()), !dbg !120
  switch i32 %dir, label %for.inc [
    i32 1, label %land.lhs.true
    i32 0, label %land.lhs.true8
  ], !dbg !129

land.lhs.true:                                    ; preds = %for.body
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !130
  %5 = load i32, i32* %arrayidx, align 4, !dbg !130, !tbaa !58
  %6 = add nsw i64 %indvars.iv, %3, !dbg !131
  %arrayidx5 = getelementptr inbounds i32, i32* %arr, i64 %6, !dbg !132
  %7 = load i32, i32* %arrayidx5, align 4, !dbg !132, !tbaa !58
  %cmp6 = icmp sgt i32 %5, %7, !dbg !133
  br i1 %cmp6, label %if.then15, label %lor.lhs.false, !dbg !134

lor.lhs.false:                                    ; preds = %land.lhs.true
  br i1 %cmp7, label %land.lhs.true8, label %for.inc, !dbg !135

land.lhs.true8:                                   ; preds = %for.body, %lor.lhs.false
  %arrayidx10 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !136
  %8 = load i32, i32* %arrayidx10, align 4, !dbg !136, !tbaa !58
  %9 = add nsw i64 %indvars.iv, %2, !dbg !137
  %arrayidx13 = getelementptr inbounds i32, i32* %arr, i64 %9, !dbg !138
  %10 = load i32, i32* %arrayidx13, align 4, !dbg !138, !tbaa !58
  %cmp14 = icmp slt i32 %8, %10, !dbg !139
  br i1 %cmp14, label %if.then15, label %for.inc, !dbg !140

if.then15:                                        ; preds = %land.lhs.true8, %land.lhs.true
  %arrayidx17 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !141
  %11 = add nsw i64 %indvars.iv, %1, !dbg !143
  %arrayidx20 = getelementptr inbounds i32, i32* %arr, i64 %11, !dbg !144
  call fastcc void @swap(i32* %arrayidx17, i32* %arrayidx20), !dbg !145
  br label %for.inc, !dbg !146

for.inc:                                          ; preds = %for.body, %lor.lhs.false, %land.lhs.true8, %if.then15
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !147
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !113, metadata !DIExpression()), !dbg !120
  %cmp1 = icmp slt i64 %indvars.iv.next, %4, !dbg !148
  br i1 %cmp1, label %for.body, label %for.cond.cleanup, !dbg !126, !llvm.loop !149

return:                                           ; preds = %entry, %for.cond.cleanup
  ret void, !dbg !151
}

; Function Attrs: nofree norecurse nounwind uwtable
define internal fastcc void @swap(i32* nocapture %a, i32* nocapture %b) unnamed_addr #6 !dbg !152 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !156, metadata !DIExpression()), !dbg !159
  call void @llvm.dbg.value(metadata i32* %b, metadata !157, metadata !DIExpression()), !dbg !159
  %0 = load i32, i32* %a, align 4, !dbg !160, !tbaa !58
  call void @llvm.dbg.value(metadata i32 %0, metadata !158, metadata !DIExpression()), !dbg !159
  %1 = load i32, i32* %b, align 4, !dbg !161, !tbaa !58
  store i32 %1, i32* %a, align 4, !dbg !162, !tbaa !58
  store i32 %0, i32* %b, align 4, !dbg !163, !tbaa !58
  ret void, !dbg !164
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #7

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #8

; Function Attrs: nounwind readnone speculatable willreturn
declare i32 @llvm.ctpop.i32(i32) #7

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #7 = { nounwind readnone speculatable willreturn }
attributes #8 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 19, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bitonic_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 21, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 58, type: !26, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 58, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 58, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 61, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 67, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 70, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 70, column: 5)
!37 = !DILocation(line: 0, scope: !25)
!38 = !DILocation(line: 59, column: 14, scope: !39)
!39 = distinct !DILexicalBlock(scope: !25, file: !10, line: 59, column: 9)
!40 = !DILocation(line: 59, column: 9, scope: !25)
!41 = !DILocation(line: 61, column: 18, scope: !25)
!42 = !DILocation(line: 63, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !25, file: !10, line: 63, column: 9)
!44 = !DILocation(line: 63, column: 9, scope: !25)
!45 = !DILocation(line: 67, column: 31, scope: !25)
!46 = !DILocation(line: 67, column: 48, scope: !25)
!47 = !DILocation(line: 67, column: 24, scope: !25)
!48 = !DILocation(line: 67, column: 17, scope: !25)
!49 = !DILocation(line: 68, column: 10, scope: !50)
!50 = distinct !DILexicalBlock(scope: !25, file: !10, line: 68, column: 9)
!51 = !DILocation(line: 68, column: 9, scope: !25)
!52 = !DILocation(line: 0, scope: !36)
!53 = !DILocation(line: 70, column: 23, scope: !54)
!54 = distinct !DILexicalBlock(scope: !36, file: !10, line: 70, column: 5)
!55 = !DILocation(line: 70, column: 5, scope: !36)
!56 = !DILocation(line: 74, column: 5, scope: !25)
!57 = !DILocation(line: 76, column: 14, scope: !25)
!58 = !{!59, !59, i64 0}
!59 = !{!"int", !60, i64 0}
!60 = !{!"omnipotent char", !61, i64 0}
!61 = !{!"Simple C/C++ TBAA"}
!62 = !DILocation(line: 76, column: 12, scope: !25)
!63 = !DILocation(line: 78, column: 5, scope: !25)
!64 = !DILocation(line: 80, column: 5, scope: !25)
!65 = !DILocation(line: 81, column: 5, scope: !25)
!66 = !DILocation(line: 71, column: 31, scope: !67)
!67 = distinct !DILexicalBlock(scope: !54, file: !10, line: 70, column: 33)
!68 = !DILocation(line: 71, column: 24, scope: !67)
!69 = !{!70, !70, i64 0}
!70 = !{!"any pointer", !60, i64 0}
!71 = !DILocation(line: 71, column: 19, scope: !67)
!72 = !DILocation(line: 71, column: 9, scope: !67)
!73 = !DILocation(line: 71, column: 17, scope: !67)
!74 = distinct !{!74, !55, !75}
!75 = !DILocation(line: 72, column: 5, scope: !36)
!76 = !DILocation(line: 82, column: 1, scope: !25)
!77 = distinct !DISubprogram(name: "is_power_of_two", scope: !10, file: !10, line: 54, type: !78, scopeLine: 54, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !80)
!78 = !DISubroutineType(types: !79)
!79 = !{!7, !7}
!80 = !{!81}
!81 = !DILocalVariable(name: "n", arg: 1, scope: !77, file: !10, line: 54, type: !7)
!82 = !DILocation(line: 0, scope: !77)
!83 = !DILocation(line: 55, column: 15, scope: !77)
!84 = !DILocation(line: 55, column: 20, scope: !77)
!85 = !{i32 0, i32 33}
!86 = !DILocation(line: 55, column: 5, scope: !77)
!87 = distinct !DISubprogram(name: "bitonic_sort", scope: !10, file: !10, line: 44, type: !88, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !90)
!88 = !DISubroutineType(types: !89)
!89 = !{null, !6, !7, !7, !7}
!90 = !{!91, !92, !93, !94, !95}
!91 = !DILocalVariable(name: "arr", arg: 1, scope: !87, file: !10, line: 44, type: !6)
!92 = !DILocalVariable(name: "low", arg: 2, scope: !87, file: !10, line: 44, type: !7)
!93 = !DILocalVariable(name: "count", arg: 3, scope: !87, file: !10, line: 44, type: !7)
!94 = !DILocalVariable(name: "dir", arg: 4, scope: !87, file: !10, line: 44, type: !7)
!95 = !DILocalVariable(name: "k", scope: !87, file: !10, line: 47, type: !7)
!96 = !DILocation(line: 0, scope: !87)
!97 = !DILocation(line: 45, column: 15, scope: !98)
!98 = distinct !DILexicalBlock(scope: !87, file: !10, line: 45, column: 9)
!99 = !DILocation(line: 45, column: 9, scope: !87)
!100 = !DILocation(line: 47, column: 19, scope: !87)
!101 = !DILocation(line: 49, column: 5, scope: !87)
!102 = !DILocation(line: 50, column: 27, scope: !87)
!103 = !DILocation(line: 50, column: 5, scope: !87)
!104 = !DILocation(line: 51, column: 5, scope: !87)
!105 = !DILocation(line: 52, column: 1, scope: !87)
!106 = distinct !DISubprogram(name: "bitonic_merge", scope: !10, file: !10, line: 29, type: !88, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !107)
!107 = !{!108, !109, !110, !111, !112, !113}
!108 = !DILocalVariable(name: "arr", arg: 1, scope: !106, file: !10, line: 29, type: !6)
!109 = !DILocalVariable(name: "low", arg: 2, scope: !106, file: !10, line: 29, type: !7)
!110 = !DILocalVariable(name: "count", arg: 3, scope: !106, file: !10, line: 29, type: !7)
!111 = !DILocalVariable(name: "dir", arg: 4, scope: !106, file: !10, line: 29, type: !7)
!112 = !DILocalVariable(name: "k", scope: !106, file: !10, line: 32, type: !7)
!113 = !DILocalVariable(name: "i", scope: !114, file: !10, line: 33, type: !7)
!114 = distinct !DILexicalBlock(scope: !106, file: !10, line: 33, column: 5)
!115 = !DILocation(line: 0, scope: !106)
!116 = !DILocation(line: 30, column: 15, scope: !117)
!117 = distinct !DILexicalBlock(scope: !106, file: !10, line: 30, column: 9)
!118 = !DILocation(line: 30, column: 9, scope: !106)
!119 = !DILocation(line: 32, column: 19, scope: !106)
!120 = !DILocation(line: 0, scope: !114)
!121 = !DILocation(line: 33, column: 31, scope: !122)
!122 = distinct !DILexicalBlock(scope: !114, file: !10, line: 33, column: 5)
!123 = !DILocation(line: 0, scope: !124)
!124 = distinct !DILexicalBlock(scope: !125, file: !10, line: 34, column: 13)
!125 = distinct !DILexicalBlock(scope: !122, file: !10, line: 33, column: 41)
!126 = !DILocation(line: 33, column: 5, scope: !114)
!127 = !DILocation(line: 40, column: 5, scope: !106)
!128 = !DILocation(line: 41, column: 5, scope: !106)
!129 = !DILocation(line: 34, column: 23, scope: !124)
!130 = !DILocation(line: 34, column: 26, scope: !124)
!131 = !DILocation(line: 34, column: 41, scope: !124)
!132 = !DILocation(line: 34, column: 35, scope: !124)
!133 = !DILocation(line: 34, column: 33, scope: !124)
!134 = !DILocation(line: 34, column: 47, scope: !124)
!135 = !DILocation(line: 35, column: 23, scope: !124)
!136 = !DILocation(line: 35, column: 26, scope: !124)
!137 = !DILocation(line: 35, column: 41, scope: !124)
!138 = !DILocation(line: 35, column: 35, scope: !124)
!139 = !DILocation(line: 35, column: 33, scope: !124)
!140 = !DILocation(line: 34, column: 13, scope: !125)
!141 = !DILocation(line: 36, column: 19, scope: !142)
!142 = distinct !DILexicalBlock(scope: !124, file: !10, line: 35, column: 48)
!143 = !DILocation(line: 36, column: 34, scope: !142)
!144 = !DILocation(line: 36, column: 28, scope: !142)
!145 = !DILocation(line: 36, column: 13, scope: !142)
!146 = !DILocation(line: 37, column: 9, scope: !142)
!147 = !DILocation(line: 33, column: 37, scope: !122)
!148 = !DILocation(line: 33, column: 25, scope: !122)
!149 = distinct !{!149, !126, !150}
!150 = !DILocation(line: 38, column: 5, scope: !114)
!151 = !DILocation(line: 42, column: 1, scope: !106)
!152 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 23, type: !153, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !155)
!153 = !DISubroutineType(types: !154)
!154 = !{null, !6, !6}
!155 = !{!156, !157, !158}
!156 = !DILocalVariable(name: "a", arg: 1, scope: !152, file: !10, line: 23, type: !6)
!157 = !DILocalVariable(name: "b", arg: 2, scope: !152, file: !10, line: 23, type: !6)
!158 = !DILocalVariable(name: "tmp", scope: !152, file: !10, line: 24, type: !7)
!159 = !DILocation(line: 0, scope: !152)
!160 = !DILocation(line: 24, column: 15, scope: !152)
!161 = !DILocation(line: 25, column: 10, scope: !152)
!162 = !DILocation(line: 25, column: 8, scope: !152)
!163 = !DILocation(line: 26, column: 8, scope: !152)
!164 = !DILocation(line: 27, column: 1, scope: !152)

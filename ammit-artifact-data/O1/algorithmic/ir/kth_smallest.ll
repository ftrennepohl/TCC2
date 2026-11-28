; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @swap(i32* nocapture %a, i32* nocapture %b) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !28, metadata !DIExpression()), !dbg !31
  call void @llvm.dbg.value(metadata i32* %b, metadata !29, metadata !DIExpression()), !dbg !31
  %0 = load i32, i32* %a, align 4, !dbg !32, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %0, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* %b, align 4, !dbg !37, !tbaa !33
  store i32 %1, i32* %a, align 4, !dbg !38, !tbaa !33
  store i32 %0, i32* %b, align 4, !dbg !39, !tbaa !33
  ret void, !dbg !40
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local i32 @partition(i32* nocapture %arr, i32 %low, i32 %high) local_unnamed_addr #0 !dbg !41 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !45, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %low, metadata !46, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %high, metadata !47, metadata !DIExpression()), !dbg !52
  %idxprom = sext i32 %high to i64, !dbg !53
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !53
  %0 = load i32, i32* %arrayidx, align 4, !dbg !53, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %0, metadata !48, metadata !DIExpression()), !dbg !52
  %sub = add nsw i32 %low, -1, !dbg !54
  call void @llvm.dbg.value(metadata i32 %sub, metadata !49, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %low, metadata !50, metadata !DIExpression()), !dbg !55
  %cmp31 = icmp slt i32 %low, %high, !dbg !56
  br i1 %cmp31, label %for.body.preheader, label %for.cond.cleanup, !dbg !58

for.body.preheader:                               ; preds = %entry
  %1 = sext i32 %low to i64, !dbg !58
  br label %for.body, !dbg !58

for.cond.cleanup:                                 ; preds = %for.inc, %entry
  %i.0.lcssa = phi i32 [ %sub, %entry ], [ %i.1, %for.inc ], !dbg !52
  call void @llvm.dbg.value(metadata i32 %i.0.lcssa, metadata !49, metadata !DIExpression()), !dbg !52
  %add = add nsw i32 %i.0.lcssa, 1, !dbg !59
  %idxprom9 = sext i32 %add to i64, !dbg !60
  %arrayidx10 = getelementptr inbounds i32, i32* %arr, i64 %idxprom9, !dbg !60
  call void @swap(i32* %arrayidx10, i32* nonnull %arrayidx), !dbg !61
  ret i32 %add, !dbg !62

for.body:                                         ; preds = %for.inc, %for.body.preheader
  %indvars.iv = phi i64 [ %1, %for.body.preheader ], [ %indvars.iv.next, %for.inc ]
  %i.032 = phi i32 [ %sub, %for.body.preheader ], [ %i.1, %for.inc ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !50, metadata !DIExpression()), !dbg !55
  call void @llvm.dbg.value(metadata i32 %i.032, metadata !49, metadata !DIExpression()), !dbg !52
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !63
  %2 = load i32, i32* %arrayidx2, align 4, !dbg !63, !tbaa !33
  %cmp3 = icmp sgt i32 %2, %0, !dbg !66
  br i1 %cmp3, label %for.inc, label %if.then, !dbg !67

if.then:                                          ; preds = %for.body
  %inc = add nsw i32 %i.032, 1, !dbg !68
  call void @llvm.dbg.value(metadata i32 %inc, metadata !49, metadata !DIExpression()), !dbg !52
  %idxprom4 = sext i32 %inc to i64, !dbg !70
  %arrayidx5 = getelementptr inbounds i32, i32* %arr, i64 %idxprom4, !dbg !70
  call void @swap(i32* %arrayidx5, i32* nonnull %arrayidx2), !dbg !71
  br label %for.inc, !dbg !72

for.inc:                                          ; preds = %for.body, %if.then
  %i.1 = phi i32 [ %inc, %if.then ], [ %i.032, %for.body ], !dbg !52
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !49, metadata !DIExpression()), !dbg !52
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !73
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !50, metadata !DIExpression()), !dbg !55
  %lftr.wideiv = trunc i64 %indvars.iv.next to i32, !dbg !56
  %exitcond = icmp eq i32 %lftr.wideiv, %high, !dbg !56
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !58, !llvm.loop !74
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %low, i32 %high, i32 %k) local_unnamed_addr #1 !dbg !76 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !80, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i32 %low, metadata !81, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i32 %high, metadata !82, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i32 %k, metadata !83, metadata !DIExpression()), !dbg !87
  %cmp = icmp sgt i32 %low, %high, !dbg !88
  br i1 %cmp, label %return, label %if.then, !dbg !89

if.then:                                          ; preds = %entry
  %call = call i32 @partition(i32* %arr, i32 %low, i32 %high), !dbg !90
  call void @llvm.dbg.value(metadata i32 %call, metadata !84, metadata !DIExpression()), !dbg !91
  %cmp1 = icmp eq i32 %call, %k, !dbg !92
  br i1 %cmp1, label %if.then2, label %if.else, !dbg !94

if.then2:                                         ; preds = %if.then
  %idxprom = sext i32 %call to i64, !dbg !95
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !95
  %0 = load i32, i32* %arrayidx, align 4, !dbg !95, !tbaa !33
  br label %return, !dbg !97

if.else:                                          ; preds = %if.then
  %cmp3 = icmp sgt i32 %call, %k, !dbg !98
  br i1 %cmp3, label %if.then4, label %if.else6, !dbg !100

if.then4:                                         ; preds = %if.else
  %sub = add nsw i32 %call, -1, !dbg !101
  %call5 = call i32 @quickselect(i32* %arr, i32 %low, i32 %sub, i32 %k), !dbg !103
  br label %return, !dbg !104

if.else6:                                         ; preds = %if.else
  %add = add nsw i32 %call, 1, !dbg !105
  %call7 = call i32 @quickselect(i32* %arr, i32 %add, i32 %high, i32 %k), !dbg !107
  br label %return, !dbg !108

return:                                           ; preds = %entry, %if.then2, %if.then4, %if.else6
  %retval.1 = phi i32 [ %0, %if.then2 ], [ %call5, %if.then4 ], [ %call7, %if.else6 ], [ -1, %entry ], !dbg !87
  ret i32 %retval.1, !dbg !109
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !110 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !116, metadata !DIExpression()), !dbg !124
  call void @llvm.dbg.value(metadata i8** %argv, metadata !117, metadata !DIExpression()), !dbg !124
  %cmp = icmp slt i32 %argc, 3, !dbg !125
  br i1 %cmp, label %return, label %if.end, !dbg !127

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !128
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !128, !tbaa !129
  %call = call i32 @atoi(i8* %0), !dbg !131
  call void @llvm.dbg.value(metadata i32 %call, metadata !118, metadata !DIExpression()), !dbg !124
  %sub = add nsw i32 %argc, -2, !dbg !132
  call void @llvm.dbg.value(metadata i32 %sub, metadata !119, metadata !DIExpression()), !dbg !124
  %cmp1 = icmp slt i32 %call, 1, !dbg !133
  %cmp2 = icmp sgt i32 %call, %sub, !dbg !135
  %or.cond = or i1 %cmp1, %cmp2, !dbg !136
  br i1 %or.cond, label %return, label %if.end4, !dbg !136

if.end4:                                          ; preds = %if.end
  %conv = sext i32 %sub to i64, !dbg !137
  %mul = shl nsw i64 %conv, 2, !dbg !138
  %call5 = call i8* @malloc(i64 %mul), !dbg !139
  %1 = bitcast i8* %call5 to i32*, !dbg !140
  call void @llvm.dbg.value(metadata i32* %1, metadata !120, metadata !DIExpression()), !dbg !124
  %tobool = icmp eq i8* %call5, null, !dbg !141
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !143

for.cond.preheader:                               ; preds = %if.end4
  call void @llvm.dbg.value(metadata i32 0, metadata !121, metadata !DIExpression()), !dbg !144
  %cmp838 = icmp sgt i32 %argc, 2, !dbg !145
  br i1 %cmp838, label %for.body.preheader, label %for.cond.cleanup, !dbg !147

for.body.preheader:                               ; preds = %for.cond.preheader
  %2 = add i32 %argc, -2, !dbg !147
  %wide.trip.count = zext i32 %2 to i64, !dbg !145
  br label %for.body, !dbg !147

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %sub14 = add nsw i32 %argc, -3, !dbg !148
  %sub15 = add nsw i32 %call, -1, !dbg !149
  %call16 = call i32 @quickselect(i32* nonnull %1, i32 0, i32 %sub14, i32 %sub15), !dbg !150
  call void @llvm.dbg.value(metadata i32 %call16, metadata !123, metadata !DIExpression()), !dbg !124
  store i32 %call16, i32* @result, align 4, !dbg !151, !tbaa !33
  call void @free(i8* %call5), !dbg !152
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !153
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !121, metadata !DIExpression()), !dbg !144
  %3 = add nuw nsw i64 %indvars.iv, 2, !dbg !154
  %arrayidx10 = getelementptr inbounds i8*, i8** %argv, i64 %3, !dbg !156
  %4 = load i8*, i8** %arrayidx10, align 8, !dbg !156, !tbaa !129
  %call11 = call i32 @atoi(i8* %4), !dbg !157
  %arrayidx13 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv, !dbg !158
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !159, !tbaa !33
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !160
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !121, metadata !DIExpression()), !dbg !144
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !145
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !147, !llvm.loop !161

return:                                           ; preds = %if.end, %if.end4, %for.cond.cleanup, %entry
  %retval.2 = phi i32 [ 1, %entry ], [ 1, %if.end ], [ 0, %for.cond.cleanup ], [ 1, %if.end4 ], !dbg !124
  ret i32 %retval.2, !dbg !163
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #4

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 17, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14, !15}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 20, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_smallest.c", directory: "/CC-Artifact")
!8 = !DISubroutineType(types: !9)
!9 = !{!10, !11}
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!15 = !DISubprogram(name: "free", scope: !7, file: !7, line: 22, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "swap", scope: !7, file: !7, line: 24, type: !25, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !27)
!25 = !DISubroutineType(types: !26)
!26 = !{null, !14, !14}
!27 = !{!28, !29, !30}
!28 = !DILocalVariable(name: "a", arg: 1, scope: !24, file: !7, line: 24, type: !14)
!29 = !DILocalVariable(name: "b", arg: 2, scope: !24, file: !7, line: 24, type: !14)
!30 = !DILocalVariable(name: "tmp", scope: !24, file: !7, line: 25, type: !10)
!31 = !DILocation(line: 0, scope: !24)
!32 = !DILocation(line: 25, column: 15, scope: !24)
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C/C++ TBAA"}
!37 = !DILocation(line: 26, column: 10, scope: !24)
!38 = !DILocation(line: 26, column: 8, scope: !24)
!39 = !DILocation(line: 27, column: 8, scope: !24)
!40 = !DILocation(line: 28, column: 1, scope: !24)
!41 = distinct !DISubprogram(name: "partition", scope: !7, file: !7, line: 30, type: !42, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !44)
!42 = !DISubroutineType(types: !43)
!43 = !{!10, !14, !10, !10}
!44 = !{!45, !46, !47, !48, !49, !50}
!45 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !7, line: 30, type: !14)
!46 = !DILocalVariable(name: "low", arg: 2, scope: !41, file: !7, line: 30, type: !10)
!47 = !DILocalVariable(name: "high", arg: 3, scope: !41, file: !7, line: 30, type: !10)
!48 = !DILocalVariable(name: "pivot", scope: !41, file: !7, line: 31, type: !10)
!49 = !DILocalVariable(name: "i", scope: !41, file: !7, line: 32, type: !10)
!50 = !DILocalVariable(name: "j", scope: !51, file: !7, line: 33, type: !10)
!51 = distinct !DILexicalBlock(scope: !41, file: !7, line: 33, column: 5)
!52 = !DILocation(line: 0, scope: !41)
!53 = !DILocation(line: 31, column: 17, scope: !41)
!54 = !DILocation(line: 32, column: 17, scope: !41)
!55 = !DILocation(line: 0, scope: !51)
!56 = !DILocation(line: 33, column: 25, scope: !57)
!57 = distinct !DILexicalBlock(scope: !51, file: !7, line: 33, column: 5)
!58 = !DILocation(line: 33, column: 5, scope: !51)
!59 = !DILocation(line: 39, column: 17, scope: !41)
!60 = !DILocation(line: 39, column: 11, scope: !41)
!61 = !DILocation(line: 39, column: 5, scope: !41)
!62 = !DILocation(line: 40, column: 5, scope: !41)
!63 = !DILocation(line: 34, column: 13, scope: !64)
!64 = distinct !DILexicalBlock(scope: !65, file: !7, line: 34, column: 13)
!65 = distinct !DILexicalBlock(scope: !57, file: !7, line: 33, column: 38)
!66 = !DILocation(line: 34, column: 20, scope: !64)
!67 = !DILocation(line: 34, column: 13, scope: !65)
!68 = !DILocation(line: 35, column: 14, scope: !69)
!69 = distinct !DILexicalBlock(scope: !64, file: !7, line: 34, column: 30)
!70 = !DILocation(line: 36, column: 19, scope: !69)
!71 = !DILocation(line: 36, column: 13, scope: !69)
!72 = !DILocation(line: 37, column: 9, scope: !69)
!73 = !DILocation(line: 33, column: 33, scope: !57)
!74 = distinct !{!74, !58, !75}
!75 = !DILocation(line: 38, column: 5, scope: !51)
!76 = distinct !DISubprogram(name: "quickselect", scope: !7, file: !7, line: 43, type: !77, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !79)
!77 = !DISubroutineType(types: !78)
!78 = !{!10, !14, !10, !10, !10}
!79 = !{!80, !81, !82, !83, !84}
!80 = !DILocalVariable(name: "arr", arg: 1, scope: !76, file: !7, line: 43, type: !14)
!81 = !DILocalVariable(name: "low", arg: 2, scope: !76, file: !7, line: 43, type: !10)
!82 = !DILocalVariable(name: "high", arg: 3, scope: !76, file: !7, line: 43, type: !10)
!83 = !DILocalVariable(name: "k", arg: 4, scope: !76, file: !7, line: 43, type: !10)
!84 = !DILocalVariable(name: "pi", scope: !85, file: !7, line: 45, type: !10)
!85 = distinct !DILexicalBlock(scope: !86, file: !7, line: 44, column: 22)
!86 = distinct !DILexicalBlock(scope: !76, file: !7, line: 44, column: 9)
!87 = !DILocation(line: 0, scope: !76)
!88 = !DILocation(line: 44, column: 13, scope: !86)
!89 = !DILocation(line: 44, column: 9, scope: !76)
!90 = !DILocation(line: 45, column: 18, scope: !85)
!91 = !DILocation(line: 0, scope: !85)
!92 = !DILocation(line: 46, column: 16, scope: !93)
!93 = distinct !DILexicalBlock(scope: !85, file: !7, line: 46, column: 13)
!94 = !DILocation(line: 46, column: 13, scope: !85)
!95 = !DILocation(line: 47, column: 20, scope: !96)
!96 = distinct !DILexicalBlock(scope: !93, file: !7, line: 46, column: 22)
!97 = !DILocation(line: 47, column: 13, scope: !96)
!98 = !DILocation(line: 48, column: 23, scope: !99)
!99 = distinct !DILexicalBlock(scope: !93, file: !7, line: 48, column: 20)
!100 = !DILocation(line: 48, column: 20, scope: !93)
!101 = !DILocation(line: 49, column: 45, scope: !102)
!102 = distinct !DILexicalBlock(scope: !99, file: !7, line: 48, column: 28)
!103 = !DILocation(line: 49, column: 20, scope: !102)
!104 = !DILocation(line: 49, column: 13, scope: !102)
!105 = !DILocation(line: 51, column: 40, scope: !106)
!106 = distinct !DILexicalBlock(scope: !99, file: !7, line: 50, column: 16)
!107 = !DILocation(line: 51, column: 20, scope: !106)
!108 = !DILocation(line: 51, column: 13, scope: !106)
!109 = !DILocation(line: 55, column: 1, scope: !76)
!110 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 57, type: !111, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !115)
!111 = !DISubroutineType(types: !112)
!112 = !{!10, !10, !113}
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 64)
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!115 = !{!116, !117, !118, !119, !120, !121, !123}
!116 = !DILocalVariable(name: "argc", arg: 1, scope: !110, file: !7, line: 57, type: !10)
!117 = !DILocalVariable(name: "argv", arg: 2, scope: !110, file: !7, line: 57, type: !113)
!118 = !DILocalVariable(name: "k", scope: !110, file: !7, line: 62, type: !10)
!119 = !DILocalVariable(name: "n", scope: !110, file: !7, line: 63, type: !10)
!120 = !DILocalVariable(name: "arr", scope: !110, file: !7, line: 69, type: !14)
!121 = !DILocalVariable(name: "i", scope: !122, file: !7, line: 74, type: !10)
!122 = distinct !DILexicalBlock(scope: !110, file: !7, line: 74, column: 5)
!123 = !DILocalVariable(name: "kth", scope: !110, file: !7, line: 78, type: !10)
!124 = !DILocation(line: 0, scope: !110)
!125 = !DILocation(line: 58, column: 14, scope: !126)
!126 = distinct !DILexicalBlock(scope: !110, file: !7, line: 58, column: 9)
!127 = !DILocation(line: 58, column: 9, scope: !110)
!128 = !DILocation(line: 62, column: 18, scope: !110)
!129 = !{!130, !130, i64 0}
!130 = !{!"any pointer", !35, i64 0}
!131 = !DILocation(line: 62, column: 13, scope: !110)
!132 = !DILocation(line: 63, column: 18, scope: !110)
!133 = !DILocation(line: 65, column: 11, scope: !134)
!134 = distinct !DILexicalBlock(scope: !110, file: !7, line: 65, column: 9)
!135 = !DILocation(line: 65, column: 20, scope: !134)
!136 = !DILocation(line: 65, column: 15, scope: !134)
!137 = !DILocation(line: 69, column: 30, scope: !110)
!138 = !DILocation(line: 69, column: 32, scope: !110)
!139 = !DILocation(line: 69, column: 23, scope: !110)
!140 = !DILocation(line: 69, column: 16, scope: !110)
!141 = !DILocation(line: 70, column: 10, scope: !142)
!142 = distinct !DILexicalBlock(scope: !110, file: !7, line: 70, column: 9)
!143 = !DILocation(line: 70, column: 9, scope: !110)
!144 = !DILocation(line: 0, scope: !122)
!145 = !DILocation(line: 74, column: 23, scope: !146)
!146 = distinct !DILexicalBlock(scope: !122, file: !7, line: 74, column: 5)
!147 = !DILocation(line: 74, column: 5, scope: !122)
!148 = !DILocation(line: 78, column: 37, scope: !110)
!149 = !DILocation(line: 78, column: 44, scope: !110)
!150 = !DILocation(line: 78, column: 15, scope: !110)
!151 = !DILocation(line: 80, column: 12, scope: !110)
!152 = !DILocation(line: 82, column: 5, scope: !110)
!153 = !DILocation(line: 84, column: 5, scope: !110)
!154 = !DILocation(line: 75, column: 30, scope: !155)
!155 = distinct !DILexicalBlock(scope: !146, file: !7, line: 74, column: 33)
!156 = !DILocation(line: 75, column: 23, scope: !155)
!157 = !DILocation(line: 75, column: 18, scope: !155)
!158 = !DILocation(line: 75, column: 9, scope: !155)
!159 = !DILocation(line: 75, column: 16, scope: !155)
!160 = !DILocation(line: 74, column: 28, scope: !146)
!161 = distinct !{!161, !147, !162}
!162 = !DILocation(line: 76, column: 5, scope: !122)
!163 = !DILocation(line: 86, column: 1, scope: !110)

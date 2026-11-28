; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/quick_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/quick_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local void @quick_sort(i32* %arr, i32 %left, i32 %right) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !29, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %left, metadata !30, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %right, metadata !31, metadata !DIExpression()), !dbg !35
  %cmp = icmp slt i32 %left, %right, !dbg !36
  br i1 %cmp, label %if.end, label %return, !dbg !38

if.end:                                           ; preds = %entry
  %add = add nsw i32 %right, %left, !dbg !39
  %div = sdiv i32 %add, 2, !dbg !40
  %idxprom = sext i32 %div to i64, !dbg !41
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !41
  %0 = load i32, i32* %arrayidx, align 4, !dbg !41, !tbaa !42
  call void @llvm.dbg.value(metadata i32 %0, metadata !32, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %left, metadata !33, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %right, metadata !34, metadata !DIExpression()), !dbg !35
  br label %while.cond2.preheader, !dbg !46

while.cond2.preheader:                            ; preds = %if.end, %if.end21
  %j.063 = phi i32 [ %right, %if.end ], [ %j.2, %if.end21 ]
  %i.062 = phi i32 [ %left, %if.end ], [ %i.2, %if.end21 ]
  call void @llvm.dbg.value(metadata i32 %j.063, metadata !34, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %i.062, metadata !33, metadata !DIExpression()), !dbg !35
  %1 = sext i32 %i.062 to i64, !dbg !47
  br label %while.cond2, !dbg !47

while.cond2:                                      ; preds = %while.cond2, %while.cond2.preheader
  %indvars.iv = phi i64 [ %indvars.iv.next, %while.cond2 ], [ %1, %while.cond2.preheader ], !dbg !35
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !33, metadata !DIExpression()), !dbg !35
  %arrayidx4 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !49
  %2 = load i32, i32* %arrayidx4, align 4, !dbg !49, !tbaa !42
  %cmp5 = icmp slt i32 %2, %0, !dbg !50
  %indvars.iv.next = add i64 %indvars.iv, 1, !dbg !51
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !33, metadata !DIExpression()), !dbg !35
  br i1 %cmp5, label %while.cond2, label %while.cond7.preheader, !dbg !47, !llvm.loop !52

while.cond7.preheader:                            ; preds = %while.cond2
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !33, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !33, metadata !DIExpression()), !dbg !35
  %3 = trunc i64 %indvars.iv to i32, !dbg !35
  call void @llvm.dbg.value(metadata i32 %3, metadata !33, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %3, metadata !33, metadata !DIExpression()), !dbg !35
  %4 = sext i32 %j.063 to i64, !dbg !54
  br label %while.cond7, !dbg !54

while.cond7:                                      ; preds = %while.cond7, %while.cond7.preheader
  %indvars.iv65 = phi i64 [ %indvars.iv.next66, %while.cond7 ], [ %4, %while.cond7.preheader ], !dbg !35
  call void @llvm.dbg.value(metadata i64 %indvars.iv65, metadata !34, metadata !DIExpression()), !dbg !35
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv65, !dbg !55
  %5 = load i32, i32* %arrayidx9, align 4, !dbg !55, !tbaa !42
  %cmp10 = icmp sgt i32 %5, %0, !dbg !56
  %indvars.iv.next66 = add i64 %indvars.iv65, -1, !dbg !57
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next66, metadata !34, metadata !DIExpression()), !dbg !35
  br i1 %cmp10, label %while.cond7, label %while.end12, !dbg !54, !llvm.loop !58

while.end12:                                      ; preds = %while.cond7
  call void @llvm.dbg.value(metadata i64 %indvars.iv65, metadata !34, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i64 %indvars.iv65, metadata !34, metadata !DIExpression()), !dbg !35
  %6 = trunc i64 %indvars.iv65 to i32, !dbg !35
  call void @llvm.dbg.value(metadata i32 %6, metadata !34, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %6, metadata !34, metadata !DIExpression()), !dbg !35
  %cmp13 = icmp sgt i32 %3, %6, !dbg !60
  br i1 %cmp13, label %if.end21, label %if.then14, !dbg !62

if.then14:                                        ; preds = %while.end12
  %arrayidx4.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !49
  %arrayidx9.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv65, !dbg !55
  call fastcc void @swap(i32* nonnull %arrayidx4.le, i32* nonnull %arrayidx9.le), !dbg !63
  %inc19 = add nsw i32 %3, 1, !dbg !65
  call void @llvm.dbg.value(metadata i32 %inc19, metadata !33, metadata !DIExpression()), !dbg !35
  %dec20 = add nsw i32 %6, -1, !dbg !66
  call void @llvm.dbg.value(metadata i32 %dec20, metadata !34, metadata !DIExpression()), !dbg !35
  br label %if.end21, !dbg !67

if.end21:                                         ; preds = %while.end12, %if.then14
  %i.2 = phi i32 [ %inc19, %if.then14 ], [ %3, %while.end12 ], !dbg !35
  %j.2 = phi i32 [ %dec20, %if.then14 ], [ %6, %while.end12 ], !dbg !35
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !35
  %cmp1 = icmp sgt i32 %i.2, %j.2, !dbg !68
  br i1 %cmp1, label %while.end22, label %while.cond2.preheader, !dbg !46, !llvm.loop !69

while.end22:                                      ; preds = %if.end21
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !35
  %cmp23 = icmp sgt i32 %j.2, %left, !dbg !71
  br i1 %cmp23, label %if.then24, label %if.end25, !dbg !73

if.then24:                                        ; preds = %while.end22
  call void @quick_sort(i32* %arr, i32 %left, i32 %j.2), !dbg !74
  br label %if.end25, !dbg !74

if.end25:                                         ; preds = %if.then24, %while.end22
  %cmp26 = icmp slt i32 %i.2, %right, !dbg !75
  br i1 %cmp26, label %if.then27, label %return, !dbg !77

if.then27:                                        ; preds = %if.end25
  call void @quick_sort(i32* %arr, i32 %i.2, i32 %right), !dbg !78
  br label %return, !dbg !78

return:                                           ; preds = %if.end25, %if.then27, %entry
  ret void, !dbg !79
}

; Function Attrs: inlinehint nofree norecurse nounwind uwtable
define internal fastcc void @swap(i32* nocapture %a, i32* nocapture %b) unnamed_addr #1 !dbg !80 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !84, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i32* %b, metadata !85, metadata !DIExpression()), !dbg !87
  %0 = load i32, i32* %a, align 4, !dbg !88, !tbaa !42
  call void @llvm.dbg.value(metadata i32 %0, metadata !86, metadata !DIExpression()), !dbg !87
  %1 = load i32, i32* %b, align 4, !dbg !89, !tbaa !42
  store i32 %1, i32* %a, align 4, !dbg !90, !tbaa !42
  store i32 %0, i32* %b, align 4, !dbg !91, !tbaa !42
  ret void, !dbg !92
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !93 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !99, metadata !DIExpression()), !dbg !105
  call void @llvm.dbg.value(metadata i8** %argv, metadata !100, metadata !DIExpression()), !dbg !105
  %cmp = icmp slt i32 %argc, 2, !dbg !106
  br i1 %cmp, label %return, label %if.end, !dbg !108

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !109
  call void @llvm.dbg.value(metadata i32 %sub, metadata !101, metadata !DIExpression()), !dbg !105
  %conv = sext i32 %sub to i64, !dbg !110
  %mul = shl nsw i64 %conv, 2, !dbg !111
  %call = call i8* @malloc(i64 %mul), !dbg !112
  %0 = bitcast i8* %call to i32*, !dbg !113
  call void @llvm.dbg.value(metadata i32* %0, metadata !102, metadata !DIExpression()), !dbg !105
  %tobool = icmp eq i8* %call, null, !dbg !114
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !116

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !103, metadata !DIExpression()), !dbg !117
  %cmp325 = icmp sgt i32 %argc, 1, !dbg !118
  br i1 %cmp325, label %for.body.preheader, label %for.cond.cleanup, !dbg !120

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !120
  %wide.trip.count = zext i32 %1 to i64, !dbg !118
  br label %for.body, !dbg !120

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %sub8 = add nsw i32 %argc, -2, !dbg !121
  call void @quick_sort(i32* nonnull %0, i32 0, i32 %sub8), !dbg !122
  %2 = load i32, i32* %0, align 4, !dbg !123, !tbaa !42
  store i32 %2, i32* @result, align 4, !dbg !124, !tbaa !42
  call void @free(i8* %call), !dbg !125
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !126
  br label %return, !dbg !127

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !103, metadata !DIExpression()), !dbg !117
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !128
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !130
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !130, !tbaa !131
  %call5 = call i32 @atoi(i8* %3), !dbg !133
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !134
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !135, !tbaa !42
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !103, metadata !DIExpression()), !dbg !117
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !118
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !120, !llvm.loop !136

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !105
  ret i32 %retval.1, !dbg !138
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #3

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { inlinehint nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/quick_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/quick_sort.c", directory: "/CC-Artifact")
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
!25 = distinct !DISubprogram(name: "quick_sort", scope: !10, file: !10, line: 30, type: !26, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !7, !7}
!28 = !{!29, !30, !31, !32, !33, !34}
!29 = !DILocalVariable(name: "arr", arg: 1, scope: !25, file: !10, line: 30, type: !6)
!30 = !DILocalVariable(name: "left", arg: 2, scope: !25, file: !10, line: 30, type: !7)
!31 = !DILocalVariable(name: "right", arg: 3, scope: !25, file: !10, line: 30, type: !7)
!32 = !DILocalVariable(name: "pivot", scope: !25, file: !10, line: 34, type: !7)
!33 = !DILocalVariable(name: "i", scope: !25, file: !10, line: 35, type: !7)
!34 = !DILocalVariable(name: "j", scope: !25, file: !10, line: 36, type: !7)
!35 = !DILocation(line: 0, scope: !25)
!36 = !DILocation(line: 32, column: 14, scope: !37)
!37 = distinct !DILexicalBlock(scope: !25, file: !10, line: 32, column: 9)
!38 = !DILocation(line: 32, column: 9, scope: !25)
!39 = !DILocation(line: 34, column: 27, scope: !25)
!40 = !DILocation(line: 34, column: 36, scope: !25)
!41 = !DILocation(line: 34, column: 17, scope: !25)
!42 = !{!43, !43, i64 0}
!43 = !{!"int", !44, i64 0}
!44 = !{!"omnipotent char", !45, i64 0}
!45 = !{!"Simple C/C++ TBAA"}
!46 = !DILocation(line: 38, column: 5, scope: !25)
!47 = !DILocation(line: 39, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !25, file: !10, line: 38, column: 20)
!49 = !DILocation(line: 39, column: 16, scope: !48)
!50 = !DILocation(line: 39, column: 23, scope: !48)
!51 = !DILocation(line: 39, column: 32, scope: !48)
!52 = distinct !{!52, !47, !53}
!53 = !DILocation(line: 39, column: 34, scope: !48)
!54 = !DILocation(line: 40, column: 9, scope: !48)
!55 = !DILocation(line: 40, column: 16, scope: !48)
!56 = !DILocation(line: 40, column: 23, scope: !48)
!57 = !DILocation(line: 40, column: 32, scope: !48)
!58 = distinct !{!58, !54, !59}
!59 = !DILocation(line: 40, column: 34, scope: !48)
!60 = !DILocation(line: 41, column: 15, scope: !61)
!61 = distinct !DILexicalBlock(scope: !48, file: !10, line: 41, column: 13)
!62 = !DILocation(line: 41, column: 13, scope: !48)
!63 = !DILocation(line: 42, column: 13, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !10, line: 41, column: 21)
!65 = !DILocation(line: 43, column: 13, scope: !64)
!66 = !DILocation(line: 44, column: 13, scope: !64)
!67 = !DILocation(line: 45, column: 9, scope: !64)
!68 = !DILocation(line: 38, column: 14, scope: !25)
!69 = distinct !{!69, !46, !70}
!70 = !DILocation(line: 46, column: 5, scope: !25)
!71 = !DILocation(line: 48, column: 14, scope: !72)
!72 = distinct !DILexicalBlock(scope: !25, file: !10, line: 48, column: 9)
!73 = !DILocation(line: 48, column: 9, scope: !25)
!74 = !DILocation(line: 48, column: 20, scope: !72)
!75 = !DILocation(line: 49, column: 13, scope: !76)
!76 = distinct !DILexicalBlock(scope: !25, file: !10, line: 49, column: 9)
!77 = !DILocation(line: 49, column: 9, scope: !25)
!78 = !DILocation(line: 49, column: 22, scope: !76)
!79 = !DILocation(line: 50, column: 1, scope: !25)
!80 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 22, type: !81, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !83)
!81 = !DISubroutineType(types: !82)
!82 = !{null, !6, !6}
!83 = !{!84, !85, !86}
!84 = !DILocalVariable(name: "a", arg: 1, scope: !80, file: !10, line: 22, type: !6)
!85 = !DILocalVariable(name: "b", arg: 2, scope: !80, file: !10, line: 22, type: !6)
!86 = !DILocalVariable(name: "tmp", scope: !80, file: !10, line: 24, type: !7)
!87 = !DILocation(line: 0, scope: !80)
!88 = !DILocation(line: 24, column: 15, scope: !80)
!89 = !DILocation(line: 25, column: 10, scope: !80)
!90 = !DILocation(line: 25, column: 8, scope: !80)
!91 = !DILocation(line: 26, column: 8, scope: !80)
!92 = !DILocation(line: 27, column: 1, scope: !80)
!93 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 52, type: !94, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !98)
!94 = !DISubroutineType(types: !95)
!95 = !{!7, !7, !96}
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 64)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!98 = !{!99, !100, !101, !102, !103}
!99 = !DILocalVariable(name: "argc", arg: 1, scope: !93, file: !10, line: 52, type: !7)
!100 = !DILocalVariable(name: "argv", arg: 2, scope: !93, file: !10, line: 52, type: !96)
!101 = !DILocalVariable(name: "n", scope: !93, file: !10, line: 58, type: !7)
!102 = !DILocalVariable(name: "data", scope: !93, file: !10, line: 61, type: !6)
!103 = !DILocalVariable(name: "i", scope: !104, file: !10, line: 65, type: !7)
!104 = distinct !DILexicalBlock(scope: !93, file: !10, line: 65, column: 5)
!105 = !DILocation(line: 0, scope: !93)
!106 = !DILocation(line: 54, column: 14, scope: !107)
!107 = distinct !DILexicalBlock(scope: !93, file: !10, line: 54, column: 9)
!108 = !DILocation(line: 54, column: 9, scope: !93)
!109 = !DILocation(line: 58, column: 18, scope: !93)
!110 = !DILocation(line: 61, column: 31, scope: !93)
!111 = !DILocation(line: 61, column: 48, scope: !93)
!112 = !DILocation(line: 61, column: 24, scope: !93)
!113 = !DILocation(line: 61, column: 17, scope: !93)
!114 = !DILocation(line: 62, column: 10, scope: !115)
!115 = distinct !DILexicalBlock(scope: !93, file: !10, line: 62, column: 9)
!116 = !DILocation(line: 62, column: 9, scope: !93)
!117 = !DILocation(line: 0, scope: !104)
!118 = !DILocation(line: 65, column: 23, scope: !119)
!119 = distinct !DILexicalBlock(scope: !104, file: !10, line: 65, column: 5)
!120 = !DILocation(line: 65, column: 5, scope: !104)
!121 = !DILocation(line: 70, column: 27, scope: !93)
!122 = !DILocation(line: 70, column: 5, scope: !93)
!123 = !DILocation(line: 73, column: 14, scope: !93)
!124 = !DILocation(line: 73, column: 12, scope: !93)
!125 = !DILocation(line: 75, column: 5, scope: !93)
!126 = !DILocation(line: 77, column: 5, scope: !93)
!127 = !DILocation(line: 78, column: 5, scope: !93)
!128 = !DILocation(line: 66, column: 31, scope: !129)
!129 = distinct !DILexicalBlock(scope: !119, file: !10, line: 65, column: 33)
!130 = !DILocation(line: 66, column: 24, scope: !129)
!131 = !{!132, !132, i64 0}
!132 = !{!"any pointer", !44, i64 0}
!133 = !DILocation(line: 66, column: 19, scope: !129)
!134 = !DILocation(line: 66, column: 9, scope: !129)
!135 = !DILocation(line: 66, column: 17, scope: !129)
!136 = distinct !{!136, !120, !137}
!137 = !DILocation(line: 67, column: 5, scope: !104)
!138 = !DILocation(line: 79, column: 1, scope: !93)

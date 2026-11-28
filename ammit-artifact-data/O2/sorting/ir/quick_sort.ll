; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/quick_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/quick_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local void @quick_sort(i32* %arr, i32 %left, i32 %right) local_unnamed_addr #0 !dbg !25 {
entry:
  br label %tailrecurse, !dbg !35

tailrecurse:                                      ; preds = %if.end25, %entry
  %left.tr = phi i32 [ %left, %entry ], [ %i.2, %if.end25 ]
  call void @llvm.dbg.value(metadata i32* %arr, metadata !29, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %left.tr, metadata !30, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %right, metadata !31, metadata !DIExpression()), !dbg !37
  %cmp = icmp slt i32 %left.tr, %right, !dbg !38
  br i1 %cmp, label %if.end, label %return, !dbg !40

if.end:                                           ; preds = %tailrecurse
  %add = add nsw i32 %left.tr, %right, !dbg !41
  %div = sdiv i32 %add, 2, !dbg !42
  %idxprom = sext i32 %div to i64, !dbg !43
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !43
  %0 = load i32, i32* %arrayidx, align 4, !dbg !43, !tbaa !44
  call void @llvm.dbg.value(metadata i32 %0, metadata !32, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %left.tr, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %right, metadata !34, metadata !DIExpression()), !dbg !37
  br label %while.cond2.preheader, !dbg !48

while.cond2.preheader:                            ; preds = %if.end, %if.end21
  %j.064 = phi i32 [ %right, %if.end ], [ %j.2, %if.end21 ]
  %i.063 = phi i32 [ %left.tr, %if.end ], [ %i.2, %if.end21 ]
  call void @llvm.dbg.value(metadata i32 %j.064, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %i.063, metadata !33, metadata !DIExpression()), !dbg !37
  %1 = sext i32 %i.063 to i64, !dbg !49
  br label %while.cond2, !dbg !49

while.cond2:                                      ; preds = %while.cond2, %while.cond2.preheader
  %indvars.iv = phi i64 [ %indvars.iv.next, %while.cond2 ], [ %1, %while.cond2.preheader ], !dbg !37
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !33, metadata !DIExpression()), !dbg !37
  %arrayidx4 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !51
  %2 = load i32, i32* %arrayidx4, align 4, !dbg !51, !tbaa !44
  %cmp5 = icmp slt i32 %2, %0, !dbg !52
  %indvars.iv.next = add i64 %indvars.iv, 1, !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !33, metadata !DIExpression()), !dbg !37
  br i1 %cmp5, label %while.cond2, label %while.cond7.preheader, !dbg !49, !llvm.loop !54

while.cond7.preheader:                            ; preds = %while.cond2
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !33, metadata !DIExpression()), !dbg !37
  %arrayidx4.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !51
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !33, metadata !DIExpression()), !dbg !37
  %3 = trunc i64 %indvars.iv to i32, !dbg !37
  call void @llvm.dbg.value(metadata i32 %3, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %3, metadata !33, metadata !DIExpression()), !dbg !37
  %4 = sext i32 %j.064 to i64, !dbg !56
  br label %while.cond7, !dbg !56

while.cond7:                                      ; preds = %while.cond7, %while.cond7.preheader
  %indvars.iv67 = phi i64 [ %indvars.iv.next68, %while.cond7 ], [ %4, %while.cond7.preheader ], !dbg !37
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !34, metadata !DIExpression()), !dbg !37
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv67, !dbg !57
  %5 = load i32, i32* %arrayidx9, align 4, !dbg !57, !tbaa !44
  %cmp10 = icmp sgt i32 %5, %0, !dbg !58
  %indvars.iv.next68 = add i64 %indvars.iv67, -1, !dbg !59
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next68, metadata !34, metadata !DIExpression()), !dbg !37
  br i1 %cmp10, label %while.cond7, label %while.end12, !dbg !56, !llvm.loop !60

while.end12:                                      ; preds = %while.cond7
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !34, metadata !DIExpression()), !dbg !37
  %6 = trunc i64 %indvars.iv67 to i32, !dbg !37
  call void @llvm.dbg.value(metadata i32 %6, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %6, metadata !34, metadata !DIExpression()), !dbg !37
  %cmp13 = icmp sgt i32 %3, %6, !dbg !62
  br i1 %cmp13, label %if.end21, label %if.then14, !dbg !64

if.then14:                                        ; preds = %while.end12
  %arrayidx9.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv67, !dbg !57
  call void @llvm.dbg.value(metadata i32* %arrayidx4.le, metadata !65, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32* %arrayidx9.le, metadata !70, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32 %2, metadata !71, metadata !DIExpression()), !dbg !72
  store i32 %5, i32* %arrayidx4.le, align 4, !dbg !75, !tbaa !44
  store i32 %2, i32* %arrayidx9.le, align 4, !dbg !76, !tbaa !44
  %inc19 = add nsw i32 %3, 1, !dbg !77
  call void @llvm.dbg.value(metadata i32 %inc19, metadata !33, metadata !DIExpression()), !dbg !37
  %dec20 = add nsw i32 %6, -1, !dbg !78
  call void @llvm.dbg.value(metadata i32 %dec20, metadata !34, metadata !DIExpression()), !dbg !37
  br label %if.end21, !dbg !79

if.end21:                                         ; preds = %while.end12, %if.then14
  %i.2 = phi i32 [ %inc19, %if.then14 ], [ %3, %while.end12 ], !dbg !37
  %j.2 = phi i32 [ %dec20, %if.then14 ], [ %6, %while.end12 ], !dbg !37
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !37
  %cmp1 = icmp sgt i32 %i.2, %j.2, !dbg !80
  br i1 %cmp1, label %while.end22, label %while.cond2.preheader, !dbg !48, !llvm.loop !81

while.end22:                                      ; preds = %if.end21
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !34, metadata !DIExpression()), !dbg !37
  %cmp23 = icmp sgt i32 %j.2, %left.tr, !dbg !83
  br i1 %cmp23, label %if.then24, label %if.end25, !dbg !85

if.then24:                                        ; preds = %while.end22
  tail call void @quick_sort(i32* nonnull %arr, i32 %left.tr, i32 %j.2), !dbg !86
  br label %if.end25, !dbg !86

if.end25:                                         ; preds = %if.then24, %while.end22
  %cmp26 = icmp slt i32 %i.2, %right, !dbg !87
  br i1 %cmp26, label %tailrecurse, label %return, !dbg !88

return:                                           ; preds = %if.end25, %tailrecurse
  ret void, !dbg !89
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !90 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !96, metadata !DIExpression()), !dbg !102
  call void @llvm.dbg.value(metadata i8** %argv, metadata !97, metadata !DIExpression()), !dbg !102
  %cmp = icmp slt i32 %argc, 2, !dbg !103
  br i1 %cmp, label %return, label %if.end, !dbg !105

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !106
  call void @llvm.dbg.value(metadata i32 %sub, metadata !98, metadata !DIExpression()), !dbg !102
  %conv = sext i32 %sub to i64, !dbg !107
  %mul = shl nuw nsw i64 %conv, 2, !dbg !108
  %call = tail call i8* @malloc(i64 %mul), !dbg !109
  %0 = bitcast i8* %call to i32*, !dbg !110
  call void @llvm.dbg.value(metadata i32* %0, metadata !99, metadata !DIExpression()), !dbg !102
  %tobool = icmp eq i8* %call, null, !dbg !111
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !113

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !100, metadata !DIExpression()), !dbg !114
  %wide.trip.count = zext i32 %sub to i64, !dbg !115
  br label %for.body, !dbg !117

for.cond.cleanup:                                 ; preds = %for.body
  %sub8 = add nsw i32 %argc, -2, !dbg !118
  tail call void @quick_sort(i32* nonnull %0, i32 0, i32 %sub8), !dbg !119
  %1 = load i32, i32* %0, align 4, !dbg !120, !tbaa !44
  store i32 %1, i32* @result, align 4, !dbg !121, !tbaa !44
  tail call void @free(i8* nonnull %call), !dbg !122
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !123
  br label %return, !dbg !124

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !100, metadata !DIExpression()), !dbg !114
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !125
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !127
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !127, !tbaa !128
  %call5 = tail call i32 @atoi(i8* %2), !dbg !130
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !131
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !132, !tbaa !44
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !100, metadata !DIExpression()), !dbg !114
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !115
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !117, !llvm.loop !133

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !102
  ret i32 %retval.1, !dbg !135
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
!35 = !DILocation(line: 49, column: 22, scope: !36)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 49, column: 9)
!37 = !DILocation(line: 0, scope: !25)
!38 = !DILocation(line: 32, column: 14, scope: !39)
!39 = distinct !DILexicalBlock(scope: !25, file: !10, line: 32, column: 9)
!40 = !DILocation(line: 32, column: 9, scope: !25)
!41 = !DILocation(line: 34, column: 27, scope: !25)
!42 = !DILocation(line: 34, column: 36, scope: !25)
!43 = !DILocation(line: 34, column: 17, scope: !25)
!44 = !{!45, !45, i64 0}
!45 = !{!"int", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C/C++ TBAA"}
!48 = !DILocation(line: 38, column: 5, scope: !25)
!49 = !DILocation(line: 39, column: 9, scope: !50)
!50 = distinct !DILexicalBlock(scope: !25, file: !10, line: 38, column: 20)
!51 = !DILocation(line: 39, column: 16, scope: !50)
!52 = !DILocation(line: 39, column: 23, scope: !50)
!53 = !DILocation(line: 39, column: 32, scope: !50)
!54 = distinct !{!54, !49, !55}
!55 = !DILocation(line: 39, column: 34, scope: !50)
!56 = !DILocation(line: 40, column: 9, scope: !50)
!57 = !DILocation(line: 40, column: 16, scope: !50)
!58 = !DILocation(line: 40, column: 23, scope: !50)
!59 = !DILocation(line: 40, column: 32, scope: !50)
!60 = distinct !{!60, !56, !61}
!61 = !DILocation(line: 40, column: 34, scope: !50)
!62 = !DILocation(line: 41, column: 15, scope: !63)
!63 = distinct !DILexicalBlock(scope: !50, file: !10, line: 41, column: 13)
!64 = !DILocation(line: 41, column: 13, scope: !50)
!65 = !DILocalVariable(name: "a", arg: 1, scope: !66, file: !10, line: 22, type: !6)
!66 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 22, type: !67, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !69)
!67 = !DISubroutineType(types: !68)
!68 = !{null, !6, !6}
!69 = !{!65, !70, !71}
!70 = !DILocalVariable(name: "b", arg: 2, scope: !66, file: !10, line: 22, type: !6)
!71 = !DILocalVariable(name: "tmp", scope: !66, file: !10, line: 24, type: !7)
!72 = !DILocation(line: 0, scope: !66, inlinedAt: !73)
!73 = distinct !DILocation(line: 42, column: 13, scope: !74)
!74 = distinct !DILexicalBlock(scope: !63, file: !10, line: 41, column: 21)
!75 = !DILocation(line: 25, column: 8, scope: !66, inlinedAt: !73)
!76 = !DILocation(line: 26, column: 8, scope: !66, inlinedAt: !73)
!77 = !DILocation(line: 43, column: 13, scope: !74)
!78 = !DILocation(line: 44, column: 13, scope: !74)
!79 = !DILocation(line: 45, column: 9, scope: !74)
!80 = !DILocation(line: 38, column: 14, scope: !25)
!81 = distinct !{!81, !48, !82}
!82 = !DILocation(line: 46, column: 5, scope: !25)
!83 = !DILocation(line: 48, column: 14, scope: !84)
!84 = distinct !DILexicalBlock(scope: !25, file: !10, line: 48, column: 9)
!85 = !DILocation(line: 48, column: 9, scope: !25)
!86 = !DILocation(line: 48, column: 20, scope: !84)
!87 = !DILocation(line: 49, column: 13, scope: !36)
!88 = !DILocation(line: 49, column: 9, scope: !25)
!89 = !DILocation(line: 50, column: 1, scope: !25)
!90 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 52, type: !91, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !95)
!91 = !DISubroutineType(types: !92)
!92 = !{!7, !7, !93}
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 64)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!95 = !{!96, !97, !98, !99, !100}
!96 = !DILocalVariable(name: "argc", arg: 1, scope: !90, file: !10, line: 52, type: !7)
!97 = !DILocalVariable(name: "argv", arg: 2, scope: !90, file: !10, line: 52, type: !93)
!98 = !DILocalVariable(name: "n", scope: !90, file: !10, line: 58, type: !7)
!99 = !DILocalVariable(name: "data", scope: !90, file: !10, line: 61, type: !6)
!100 = !DILocalVariable(name: "i", scope: !101, file: !10, line: 65, type: !7)
!101 = distinct !DILexicalBlock(scope: !90, file: !10, line: 65, column: 5)
!102 = !DILocation(line: 0, scope: !90)
!103 = !DILocation(line: 54, column: 14, scope: !104)
!104 = distinct !DILexicalBlock(scope: !90, file: !10, line: 54, column: 9)
!105 = !DILocation(line: 54, column: 9, scope: !90)
!106 = !DILocation(line: 58, column: 18, scope: !90)
!107 = !DILocation(line: 61, column: 31, scope: !90)
!108 = !DILocation(line: 61, column: 48, scope: !90)
!109 = !DILocation(line: 61, column: 24, scope: !90)
!110 = !DILocation(line: 61, column: 17, scope: !90)
!111 = !DILocation(line: 62, column: 10, scope: !112)
!112 = distinct !DILexicalBlock(scope: !90, file: !10, line: 62, column: 9)
!113 = !DILocation(line: 62, column: 9, scope: !90)
!114 = !DILocation(line: 0, scope: !101)
!115 = !DILocation(line: 65, column: 23, scope: !116)
!116 = distinct !DILexicalBlock(scope: !101, file: !10, line: 65, column: 5)
!117 = !DILocation(line: 65, column: 5, scope: !101)
!118 = !DILocation(line: 70, column: 27, scope: !90)
!119 = !DILocation(line: 70, column: 5, scope: !90)
!120 = !DILocation(line: 73, column: 14, scope: !90)
!121 = !DILocation(line: 73, column: 12, scope: !90)
!122 = !DILocation(line: 75, column: 5, scope: !90)
!123 = !DILocation(line: 77, column: 5, scope: !90)
!124 = !DILocation(line: 78, column: 5, scope: !90)
!125 = !DILocation(line: 66, column: 31, scope: !126)
!126 = distinct !DILexicalBlock(scope: !116, file: !10, line: 65, column: 33)
!127 = !DILocation(line: 66, column: 24, scope: !126)
!128 = !{!129, !129, i64 0}
!129 = !{!"any pointer", !46, i64 0}
!130 = !DILocation(line: 66, column: 19, scope: !126)
!131 = !DILocation(line: 66, column: 9, scope: !126)
!132 = !DILocation(line: 66, column: 17, scope: !126)
!133 = distinct !{!133, !117, !134}
!134 = !DILocation(line: 67, column: 5, scope: !101)
!135 = !DILocation(line: 79, column: 1, scope: !90)

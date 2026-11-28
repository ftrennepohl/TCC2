; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !39
  %cmp = icmp slt i32 %argc, 2, !dbg !40
  br i1 %cmp, label %return, label %if.end, !dbg !42

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !43
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !39
  %conv = sext i32 %sub to i64, !dbg !44
  %mul = shl nsw i64 %conv, 2, !dbg !45
  %call = call i8* @malloc(i64 %mul), !dbg !46
  %0 = bitcast i8* %call to i32*, !dbg !47
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !39
  %tobool = icmp eq i8* %call, null, !dbg !48
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !50

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !51
  %cmp327 = icmp sgt i32 %argc, 1, !dbg !52
  br i1 %cmp327, label %for.body.preheader, label %for.cond.cleanup, !dbg !54

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !54
  %wide.trip.count = zext i32 %1 to i64, !dbg !52
  br label %for.body, !dbg !54

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  call fastcc void @bubble_sort(i32* nonnull %0, i32 %sub), !dbg !55
  call void @llvm.dbg.value(metadata i32 17, metadata !37, metadata !DIExpression()), !dbg !39
  %call8 = call fastcc i32 @binary_search(i32* nonnull %0, i32 %sub), !dbg !56
  call void @llvm.dbg.value(metadata i32 %call8, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %call8, i32* @result, align 4, !dbg !57, !tbaa !58
  call void @free(i8* %call), !dbg !62
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !63
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !35, metadata !DIExpression()), !dbg !51
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !64
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !66
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !66, !tbaa !67
  %call5 = call i32 @atoi(i8* %2), !dbg !69
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !70
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !71, !tbaa !58
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !35, metadata !DIExpression()), !dbg !51
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !52
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !54, !llvm.loop !72

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !39
  ret i32 %retval.1, !dbg !74
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nofree norecurse nounwind uwtable
define internal fastcc void @bubble_sort(i32* nocapture %arr, i32 %n) unnamed_addr #3 !dbg !75 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !79, metadata !DIExpression()), !dbg !92
  call void @llvm.dbg.value(metadata i32 %n, metadata !80, metadata !DIExpression()), !dbg !92
  call void @llvm.dbg.value(metadata i32 0, metadata !81, metadata !DIExpression()), !dbg !93
  %cmp44 = icmp sgt i32 %n, 1, !dbg !94
  br i1 %cmp44, label %for.cond1.preheader.preheader, label %for.cond.cleanup, !dbg !95

for.cond1.preheader.preheader:                    ; preds = %entry
  %0 = add i32 %n, -1, !dbg !95
  br label %for.cond1.preheader, !dbg !95

for.cond1.preheader:                              ; preds = %for.cond.cleanup5, %for.cond1.preheader.preheader
  %indvars.iv46 = phi i32 [ %0, %for.cond1.preheader.preheader ], [ %indvars.iv.next47, %for.cond.cleanup5 ]
  %i.045 = phi i32 [ 0, %for.cond1.preheader.preheader ], [ %inc21, %for.cond.cleanup5 ]
  call void @llvm.dbg.value(metadata i32 %i.045, metadata !81, metadata !DIExpression()), !dbg !93
  call void @llvm.dbg.value(metadata i32 0, metadata !83, metadata !DIExpression()), !dbg !96
  %1 = xor i32 %i.045, -1, !dbg !97
  %sub3 = add i32 %1, %n, !dbg !97
  %cmp442 = icmp sgt i32 %sub3, 0, !dbg !98
  br i1 %cmp442, label %for.body6.preheader, label %for.cond.cleanup5, !dbg !99

for.body6.preheader:                              ; preds = %for.cond1.preheader
  %wide.trip.count = zext i32 %indvars.iv46 to i64, !dbg !98
  br label %for.body6, !dbg !99

for.cond.cleanup:                                 ; preds = %for.cond.cleanup5, %entry
  ret void, !dbg !100

for.cond.cleanup5:                                ; preds = %for.inc, %for.cond1.preheader
  %inc21 = add nuw nsw i32 %i.045, 1, !dbg !101
  call void @llvm.dbg.value(metadata i32 %inc21, metadata !81, metadata !DIExpression()), !dbg !93
  %indvars.iv.next47 = add i32 %indvars.iv46, -1, !dbg !95
  %exitcond48 = icmp eq i32 %inc21, %0, !dbg !94
  br i1 %exitcond48, label %for.cond.cleanup, label %for.cond1.preheader, !dbg !95, !llvm.loop !102

for.body6:                                        ; preds = %for.inc, %for.body6.preheader
  %indvars.iv = phi i64 [ 0, %for.body6.preheader ], [ %indvars.iv.next, %for.inc ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !83, metadata !DIExpression()), !dbg !96
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !104
  %2 = load i32, i32* %arrayidx, align 4, !dbg !104, !tbaa !58
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !105
  %arrayidx8 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next, !dbg !106
  %3 = load i32, i32* %arrayidx8, align 4, !dbg !106, !tbaa !58
  %cmp9 = icmp sgt i32 %2, %3, !dbg !107
  br i1 %cmp9, label %if.then, label %for.inc, !dbg !108

if.then:                                          ; preds = %for.body6
  call void @llvm.dbg.value(metadata i32 %2, metadata !87, metadata !DIExpression()), !dbg !109
  store i32 %3, i32* %arrayidx, align 4, !dbg !110, !tbaa !58
  store i32 %2, i32* %arrayidx8, align 4, !dbg !111, !tbaa !58
  br label %for.inc, !dbg !112

for.inc:                                          ; preds = %for.body6, %if.then
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !83, metadata !DIExpression()), !dbg !96
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !98
  br i1 %exitcond, label %for.cond.cleanup5, label %for.body6, !dbg !99, !llvm.loop !113
}

; Function Attrs: norecurse nounwind readonly uwtable
define internal fastcc i32 @binary_search(i32* nocapture readonly %arr, i32 %n) unnamed_addr #4 !dbg !115 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !119, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 %n, metadata !120, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 17, metadata !121, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 0, metadata !122, metadata !DIExpression()), !dbg !126
  %sub = add nsw i32 %n, -1, !dbg !127
  call void @llvm.dbg.value(metadata i32 %sub, metadata !123, metadata !DIExpression()), !dbg !126
  br label %while.cond, !dbg !128

while.cond:                                       ; preds = %cleanup, %entry
  %left.0 = phi i32 [ 0, %entry ], [ %left.2, %cleanup ], !dbg !129
  %right.0 = phi i32 [ %sub, %entry ], [ %right.2, %cleanup ], !dbg !130
  %retval.0 = phi i32 [ undef, %entry ], [ %retval.1, %cleanup ]
  call void @llvm.dbg.value(metadata i32 %right.0, metadata !123, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 %left.0, metadata !122, metadata !DIExpression()), !dbg !126
  %cmp = icmp slt i32 %right.0, %left.0, !dbg !131
  br i1 %cmp, label %cleanup11, label %while.body, !dbg !128

while.body:                                       ; preds = %while.cond
  %sub1 = sub nsw i32 %right.0, %left.0, !dbg !132
  %div = sdiv i32 %sub1, 2, !dbg !133
  %add = add nsw i32 %div, %left.0, !dbg !134
  call void @llvm.dbg.value(metadata i32 %add, metadata !124, metadata !DIExpression()), !dbg !135
  %idxprom = sext i32 %add to i64, !dbg !136
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !136
  %0 = load i32, i32* %arrayidx, align 4, !dbg !136, !tbaa !58
  %cmp2 = icmp eq i32 %0, 17, !dbg !138
  br i1 %cmp2, label %cleanup, label %if.else, !dbg !139

if.else:                                          ; preds = %while.body
  %cmp5 = icmp slt i32 %0, 17, !dbg !140
  %add7 = add nsw i32 %add, 1, !dbg !142
  %sub9 = add nsw i32 %add, -1, !dbg !142
  %left.1 = select i1 %cmp5, i32 %add7, i32 %left.0, !dbg !142
  %right.1 = select i1 %cmp5, i32 %right.0, i32 %sub9, !dbg !142
  br label %cleanup, !dbg !142

cleanup:                                          ; preds = %if.else, %while.body
  %left.2 = phi i32 [ %left.0, %while.body ], [ %left.1, %if.else ], !dbg !126
  %right.2 = phi i32 [ %right.0, %while.body ], [ %right.1, %if.else ], !dbg !130
  %retval.1 = phi i32 [ %add, %while.body ], [ %retval.0, %if.else ]
  %cleanup.dest.slot.0 = phi i1 [ false, %while.body ], [ true, %if.else ]
  call void @llvm.dbg.value(metadata i32 %right.2, metadata !123, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 %left.2, metadata !122, metadata !DIExpression()), !dbg !126
  br i1 %cleanup.dest.slot.0, label %while.cond, label %cleanup11, !llvm.loop !143

cleanup11:                                        ; preds = %while.cond, %cleanup
  %retval.2 = phi i32 [ %retval.1, %cleanup ], [ -1, %while.cond ], !dbg !126
  ret i32 %retval.2, !dbg !145
}

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { norecurse nounwind readonly uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 25, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/binary_search_17.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 27, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 57, type: !26, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35, !37, !38}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 57, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 57, type: !28)
!33 = !DILocalVariable(name: "count", scope: !25, file: !10, line: 62, type: !7)
!34 = !DILocalVariable(name: "arr", scope: !25, file: !10, line: 63, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 68, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 68, column: 5)
!37 = !DILocalVariable(name: "target", scope: !25, file: !10, line: 74, type: !7)
!38 = !DILocalVariable(name: "found_index", scope: !25, file: !10, line: 75, type: !7)
!39 = !DILocation(line: 0, scope: !25)
!40 = !DILocation(line: 58, column: 14, scope: !41)
!41 = distinct !DILexicalBlock(scope: !25, file: !10, line: 58, column: 9)
!42 = !DILocation(line: 58, column: 9, scope: !25)
!43 = !DILocation(line: 62, column: 22, scope: !25)
!44 = !DILocation(line: 63, column: 47, scope: !25)
!45 = !DILocation(line: 63, column: 53, scope: !25)
!46 = !DILocation(line: 63, column: 24, scope: !25)
!47 = !DILocation(line: 63, column: 16, scope: !25)
!48 = !DILocation(line: 64, column: 10, scope: !49)
!49 = distinct !DILexicalBlock(scope: !25, file: !10, line: 64, column: 9)
!50 = !DILocation(line: 64, column: 9, scope: !25)
!51 = !DILocation(line: 0, scope: !36)
!52 = !DILocation(line: 68, column: 23, scope: !53)
!53 = distinct !DILexicalBlock(scope: !36, file: !10, line: 68, column: 5)
!54 = !DILocation(line: 68, column: 5, scope: !36)
!55 = !DILocation(line: 72, column: 5, scope: !25)
!56 = !DILocation(line: 75, column: 23, scope: !25)
!57 = !DILocation(line: 77, column: 12, scope: !25)
!58 = !{!59, !59, i64 0}
!59 = !{!"int", !60, i64 0}
!60 = !{!"omnipotent char", !61, i64 0}
!61 = !{!"Simple C/C++ TBAA"}
!62 = !DILocation(line: 79, column: 5, scope: !25)
!63 = !DILocation(line: 81, column: 5, scope: !25)
!64 = !DILocation(line: 69, column: 30, scope: !65)
!65 = distinct !DILexicalBlock(scope: !53, file: !10, line: 68, column: 37)
!66 = !DILocation(line: 69, column: 23, scope: !65)
!67 = !{!68, !68, i64 0}
!68 = !{!"any pointer", !60, i64 0}
!69 = !DILocation(line: 69, column: 18, scope: !65)
!70 = !DILocation(line: 69, column: 9, scope: !65)
!71 = !DILocation(line: 69, column: 16, scope: !65)
!72 = distinct !{!72, !54, !73}
!73 = !DILocation(line: 70, column: 5, scope: !36)
!74 = !DILocation(line: 84, column: 1, scope: !25)
!75 = distinct !DISubprogram(name: "bubble_sort", scope: !10, file: !10, line: 29, type: !76, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !78)
!76 = !DISubroutineType(types: !77)
!77 = !{null, !6, !7}
!78 = !{!79, !80, !81, !83, !87}
!79 = !DILocalVariable(name: "arr", arg: 1, scope: !75, file: !10, line: 29, type: !6)
!80 = !DILocalVariable(name: "n", arg: 2, scope: !75, file: !10, line: 29, type: !7)
!81 = !DILocalVariable(name: "i", scope: !82, file: !10, line: 30, type: !7)
!82 = distinct !DILexicalBlock(scope: !75, file: !10, line: 30, column: 5)
!83 = !DILocalVariable(name: "j", scope: !84, file: !10, line: 31, type: !7)
!84 = distinct !DILexicalBlock(scope: !85, file: !10, line: 31, column: 9)
!85 = distinct !DILexicalBlock(scope: !86, file: !10, line: 30, column: 37)
!86 = distinct !DILexicalBlock(scope: !82, file: !10, line: 30, column: 5)
!87 = !DILocalVariable(name: "tmp", scope: !88, file: !10, line: 33, type: !7)
!88 = distinct !DILexicalBlock(scope: !89, file: !10, line: 32, column: 38)
!89 = distinct !DILexicalBlock(scope: !90, file: !10, line: 32, column: 17)
!90 = distinct !DILexicalBlock(scope: !91, file: !10, line: 31, column: 45)
!91 = distinct !DILexicalBlock(scope: !84, file: !10, line: 31, column: 9)
!92 = !DILocation(line: 0, scope: !75)
!93 = !DILocation(line: 0, scope: !82)
!94 = !DILocation(line: 30, column: 23, scope: !86)
!95 = !DILocation(line: 30, column: 5, scope: !82)
!96 = !DILocation(line: 0, scope: !84)
!97 = !DILocation(line: 31, column: 35, scope: !91)
!98 = !DILocation(line: 31, column: 27, scope: !91)
!99 = !DILocation(line: 31, column: 9, scope: !84)
!100 = !DILocation(line: 39, column: 1, scope: !75)
!101 = !DILocation(line: 30, column: 32, scope: !86)
!102 = distinct !{!102, !95, !103}
!103 = !DILocation(line: 38, column: 5, scope: !82)
!104 = !DILocation(line: 32, column: 17, scope: !89)
!105 = !DILocation(line: 32, column: 32, scope: !89)
!106 = !DILocation(line: 32, column: 26, scope: !89)
!107 = !DILocation(line: 32, column: 24, scope: !89)
!108 = !DILocation(line: 32, column: 17, scope: !90)
!109 = !DILocation(line: 0, scope: !88)
!110 = !DILocation(line: 34, column: 24, scope: !88)
!111 = !DILocation(line: 35, column: 28, scope: !88)
!112 = !DILocation(line: 36, column: 13, scope: !88)
!113 = distinct !{!113, !99, !114}
!114 = !DILocation(line: 37, column: 9, scope: !84)
!115 = distinct !DISubprogram(name: "binary_search", scope: !10, file: !10, line: 41, type: !116, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !118)
!116 = !DISubroutineType(types: !117)
!117 = !{!7, !6, !7, !7}
!118 = !{!119, !120, !121, !122, !123, !124}
!119 = !DILocalVariable(name: "arr", arg: 1, scope: !115, file: !10, line: 41, type: !6)
!120 = !DILocalVariable(name: "n", arg: 2, scope: !115, file: !10, line: 41, type: !7)
!121 = !DILocalVariable(name: "target", arg: 3, scope: !115, file: !10, line: 41, type: !7)
!122 = !DILocalVariable(name: "left", scope: !115, file: !10, line: 42, type: !7)
!123 = !DILocalVariable(name: "right", scope: !115, file: !10, line: 43, type: !7)
!124 = !DILocalVariable(name: "mid", scope: !125, file: !10, line: 45, type: !7)
!125 = distinct !DILexicalBlock(scope: !115, file: !10, line: 44, column: 27)
!126 = !DILocation(line: 0, scope: !115)
!127 = !DILocation(line: 43, column: 19, scope: !115)
!128 = !DILocation(line: 44, column: 5, scope: !115)
!129 = !DILocation(line: 42, column: 9, scope: !115)
!130 = !DILocation(line: 43, column: 9, scope: !115)
!131 = !DILocation(line: 44, column: 17, scope: !115)
!132 = !DILocation(line: 45, column: 33, scope: !125)
!133 = !DILocation(line: 45, column: 41, scope: !125)
!134 = !DILocation(line: 45, column: 24, scope: !125)
!135 = !DILocation(line: 0, scope: !125)
!136 = !DILocation(line: 46, column: 13, scope: !137)
!137 = distinct !DILexicalBlock(scope: !125, file: !10, line: 46, column: 13)
!138 = !DILocation(line: 46, column: 22, scope: !137)
!139 = !DILocation(line: 46, column: 13, scope: !125)
!140 = !DILocation(line: 48, column: 29, scope: !141)
!141 = distinct !DILexicalBlock(scope: !137, file: !10, line: 48, column: 20)
!142 = !DILocation(line: 48, column: 20, scope: !137)
!143 = distinct !{!143, !128, !144}
!144 = !DILocation(line: 53, column: 5, scope: !115)
!145 = !DILocation(line: 55, column: 1, scope: !115)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c"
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
  %conv = sext i32 %sub to i64, !dbg !42
  %mul = shl nsw i64 %conv, 2, !dbg !43
  %call = call i8* @malloc(i64 %mul), !dbg !44
  %0 = bitcast i8* %call to i32*, !dbg !45
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !37
  %tobool = icmp eq i8* %call, null, !dbg !46
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !48

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !49
  %cmp324 = icmp sgt i32 %argc, 1, !dbg !50
  br i1 %cmp324, label %for.body.preheader, label %for.cond.cleanup, !dbg !52

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !52
  %wide.trip.count = zext i32 %1 to i64, !dbg !50
  br label %for.body, !dbg !52

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  call fastcc void @pancake_sort(i32* nonnull %0, i32 %sub), !dbg !53
  %2 = load i32, i32* %0, align 4, !dbg !54, !tbaa !55
  store i32 %2, i32* @result, align 4, !dbg !59, !tbaa !55
  call void @free(i8* %call), !dbg !60
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !61
  br label %return, !dbg !62

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !35, metadata !DIExpression()), !dbg !49
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !63
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !65
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !65, !tbaa !66
  %call5 = call i32 @atoi(i8* %3), !dbg !68
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !69
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !70, !tbaa !55
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !35, metadata !DIExpression()), !dbg !49
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !50
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !52, !llvm.loop !71

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !37
  ret i32 %retval.1, !dbg !73
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nofree norecurse nounwind uwtable
define internal fastcc void @pancake_sort(i32* nocapture %arr, i32 %n) unnamed_addr #3 !dbg !74 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !78, metadata !DIExpression()), !dbg !85
  call void @llvm.dbg.value(metadata i32 %n, metadata !79, metadata !DIExpression()), !dbg !85
  call void @llvm.dbg.value(metadata i32 %n, metadata !80, metadata !DIExpression()), !dbg !86
  %cmp18 = icmp sgt i32 %n, 1, !dbg !87
  br i1 %cmp18, label %for.body, label %for.cond.cleanup, !dbg !88

for.cond.cleanup:                                 ; preds = %cleanup, %entry
  ret void, !dbg !89

for.body:                                         ; preds = %entry, %cleanup
  %curr_size.019 = phi i32 [ %sub, %cleanup ], [ %n, %entry ]
  call void @llvm.dbg.value(metadata i32 %curr_size.019, metadata !80, metadata !DIExpression()), !dbg !86
  %call = call fastcc i32 @max_index(i32* %arr, i32 %curr_size.019), !dbg !90
  call void @llvm.dbg.value(metadata i32 %call, metadata !82, metadata !DIExpression()), !dbg !91
  %sub = add nsw i32 %curr_size.019, -1, !dbg !92
  %cmp1 = icmp eq i32 %call, %sub, !dbg !94
  br i1 %cmp1, label %cleanup, label %if.end, !dbg !95

if.end:                                           ; preds = %for.body
  %cmp2 = icmp sgt i32 %call, 0, !dbg !96
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !98

if.then3:                                         ; preds = %if.end
  call fastcc void @flip(i32* %arr, i32 %call), !dbg !99
  br label %if.end4, !dbg !101

if.end4:                                          ; preds = %if.then3, %if.end
  call fastcc void @flip(i32* %arr, i32 %sub), !dbg !102
  br label %cleanup, !dbg !103

cleanup:                                          ; preds = %for.body, %if.end4
  call void @llvm.dbg.value(metadata i32 %sub, metadata !80, metadata !DIExpression()), !dbg !86
  %cmp = icmp sgt i32 %curr_size.019, 2, !dbg !87
  br i1 %cmp, label %for.body, label %for.cond.cleanup, !dbg !88, !llvm.loop !104
}

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: norecurse nounwind readonly uwtable
define internal fastcc i32 @max_index(i32* nocapture readonly %arr, i32 %n) unnamed_addr #5 !dbg !106 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !110, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %n, metadata !111, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 0, metadata !112, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 1, metadata !113, metadata !DIExpression()), !dbg !116
  %cmp11 = icmp sgt i32 %n, 1, !dbg !117
  br i1 %cmp11, label %for.body.preheader, label %for.cond.cleanup, !dbg !119

for.body.preheader:                               ; preds = %entry
  %wide.trip.count = zext i32 %n to i64, !dbg !117
  br label %for.body, !dbg !119

for.cond.cleanup:                                 ; preds = %for.body, %entry
  %idx.0.lcssa = phi i32 [ 0, %entry ], [ %spec.select, %for.body ], !dbg !115
  call void @llvm.dbg.value(metadata i32 %idx.0.lcssa, metadata !112, metadata !DIExpression()), !dbg !115
  ret i32 %idx.0.lcssa, !dbg !120

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %idx.012 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !113, metadata !DIExpression()), !dbg !116
  call void @llvm.dbg.value(metadata i32 %idx.012, metadata !112, metadata !DIExpression()), !dbg !115
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !121
  %0 = load i32, i32* %arrayidx, align 4, !dbg !121, !tbaa !55
  %idxprom1 = sext i32 %idx.012 to i64, !dbg !124
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %idxprom1, !dbg !124
  %1 = load i32, i32* %arrayidx2, align 4, !dbg !124, !tbaa !55
  %cmp3 = icmp sgt i32 %0, %1, !dbg !125
  %2 = trunc i64 %indvars.iv to i32, !dbg !126
  %spec.select = select i1 %cmp3, i32 %2, i32 %idx.012, !dbg !126
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !112, metadata !DIExpression()), !dbg !115
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !113, metadata !DIExpression()), !dbg !116
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !117
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !119, !llvm.loop !128
}

; Function Attrs: nofree norecurse nounwind uwtable
define internal fastcc void @flip(i32* nocapture %arr, i32 %k) unnamed_addr #3 !dbg !130 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !132, metadata !DIExpression()), !dbg !137
  call void @llvm.dbg.value(metadata i32 %k, metadata !133, metadata !DIExpression()), !dbg !137
  call void @llvm.dbg.value(metadata i32 0, metadata !134, metadata !DIExpression()), !dbg !137
  %cmp18 = icmp sgt i32 %k, 0, !dbg !138
  br i1 %cmp18, label %while.body.preheader, label %while.end, !dbg !139

while.body.preheader:                             ; preds = %entry
  %0 = sext i32 %k to i64, !dbg !139
  br label %while.body, !dbg !139

while.body:                                       ; preds = %while.body.preheader, %while.body
  %indvars.iv21 = phi i64 [ 0, %while.body.preheader ], [ %indvars.iv.next22, %while.body ]
  %indvars.iv = phi i64 [ %0, %while.body.preheader ], [ %indvars.iv.next, %while.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !133, metadata !DIExpression()), !dbg !137
  call void @llvm.dbg.value(metadata i64 %indvars.iv21, metadata !134, metadata !DIExpression()), !dbg !137
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv21, !dbg !140
  %1 = load i32, i32* %arrayidx, align 4, !dbg !140, !tbaa !55
  call void @llvm.dbg.value(metadata i32 %1, metadata !135, metadata !DIExpression()), !dbg !141
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !142
  %2 = load i32, i32* %arrayidx2, align 4, !dbg !142, !tbaa !55
  store i32 %2, i32* %arrayidx, align 4, !dbg !143, !tbaa !55
  store i32 %1, i32* %arrayidx2, align 4, !dbg !144, !tbaa !55
  %indvars.iv.next22 = add nuw nsw i64 %indvars.iv21, 1, !dbg !145
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next22, metadata !134, metadata !DIExpression()), !dbg !137
  %indvars.iv.next = add nsw i64 %indvars.iv, -1, !dbg !146
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !133, metadata !DIExpression()), !dbg !137
  %cmp = icmp slt i64 %indvars.iv.next22, %indvars.iv.next, !dbg !138
  br i1 %cmp, label %while.body, label %while.end, !dbg !139, !llvm.loop !147

while.end:                                        ; preds = %while.body, %entry
  ret void, !dbg !149
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { norecurse nounwind readonly uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact")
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
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 59, type: !26, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 59, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 59, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 65, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 68, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 72, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 72, column: 5)
!37 = !DILocation(line: 0, scope: !25)
!38 = !DILocation(line: 61, column: 14, scope: !39)
!39 = distinct !DILexicalBlock(scope: !25, file: !10, line: 61, column: 9)
!40 = !DILocation(line: 61, column: 9, scope: !25)
!41 = !DILocation(line: 65, column: 18, scope: !25)
!42 = !DILocation(line: 68, column: 31, scope: !25)
!43 = !DILocation(line: 68, column: 48, scope: !25)
!44 = !DILocation(line: 68, column: 24, scope: !25)
!45 = !DILocation(line: 68, column: 17, scope: !25)
!46 = !DILocation(line: 69, column: 10, scope: !47)
!47 = distinct !DILexicalBlock(scope: !25, file: !10, line: 69, column: 9)
!48 = !DILocation(line: 69, column: 9, scope: !25)
!49 = !DILocation(line: 0, scope: !36)
!50 = !DILocation(line: 72, column: 23, scope: !51)
!51 = distinct !DILexicalBlock(scope: !36, file: !10, line: 72, column: 5)
!52 = !DILocation(line: 72, column: 5, scope: !36)
!53 = !DILocation(line: 77, column: 5, scope: !25)
!54 = !DILocation(line: 80, column: 14, scope: !25)
!55 = !{!56, !56, i64 0}
!56 = !{!"int", !57, i64 0}
!57 = !{!"omnipotent char", !58, i64 0}
!58 = !{!"Simple C/C++ TBAA"}
!59 = !DILocation(line: 80, column: 12, scope: !25)
!60 = !DILocation(line: 82, column: 5, scope: !25)
!61 = !DILocation(line: 84, column: 5, scope: !25)
!62 = !DILocation(line: 85, column: 5, scope: !25)
!63 = !DILocation(line: 73, column: 31, scope: !64)
!64 = distinct !DILexicalBlock(scope: !51, file: !10, line: 72, column: 33)
!65 = !DILocation(line: 73, column: 24, scope: !64)
!66 = !{!67, !67, i64 0}
!67 = !{!"any pointer", !57, i64 0}
!68 = !DILocation(line: 73, column: 19, scope: !64)
!69 = !DILocation(line: 73, column: 9, scope: !64)
!70 = !DILocation(line: 73, column: 17, scope: !64)
!71 = distinct !{!71, !52, !72}
!72 = !DILocation(line: 74, column: 5, scope: !36)
!73 = !DILocation(line: 86, column: 1, scope: !25)
!74 = distinct !DISubprogram(name: "pancake_sort", scope: !10, file: !10, line: 45, type: !75, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !77)
!75 = !DISubroutineType(types: !76)
!76 = !{null, !6, !7}
!77 = !{!78, !79, !80, !82}
!78 = !DILocalVariable(name: "arr", arg: 1, scope: !74, file: !10, line: 45, type: !6)
!79 = !DILocalVariable(name: "n", arg: 2, scope: !74, file: !10, line: 45, type: !7)
!80 = !DILocalVariable(name: "curr_size", scope: !81, file: !10, line: 47, type: !7)
!81 = distinct !DILexicalBlock(scope: !74, file: !10, line: 47, column: 5)
!82 = !DILocalVariable(name: "max_idx", scope: !83, file: !10, line: 48, type: !7)
!83 = distinct !DILexicalBlock(scope: !84, file: !10, line: 47, column: 57)
!84 = distinct !DILexicalBlock(scope: !81, file: !10, line: 47, column: 5)
!85 = !DILocation(line: 0, scope: !74)
!86 = !DILocation(line: 0, scope: !81)
!87 = !DILocation(line: 47, column: 39, scope: !84)
!88 = !DILocation(line: 47, column: 5, scope: !81)
!89 = !DILocation(line: 57, column: 1, scope: !74)
!90 = !DILocation(line: 48, column: 23, scope: !83)
!91 = !DILocation(line: 0, scope: !83)
!92 = !DILocation(line: 50, column: 34, scope: !93)
!93 = distinct !DILexicalBlock(scope: !83, file: !10, line: 50, column: 13)
!94 = !DILocation(line: 50, column: 21, scope: !93)
!95 = !DILocation(line: 50, column: 13, scope: !83)
!96 = !DILocation(line: 52, column: 21, scope: !97)
!97 = distinct !DILexicalBlock(scope: !83, file: !10, line: 52, column: 13)
!98 = !DILocation(line: 52, column: 13, scope: !83)
!99 = !DILocation(line: 53, column: 13, scope: !100)
!100 = distinct !DILexicalBlock(scope: !97, file: !10, line: 52, column: 26)
!101 = !DILocation(line: 54, column: 9, scope: !100)
!102 = !DILocation(line: 55, column: 9, scope: !83)
!103 = !DILocation(line: 56, column: 5, scope: !84)
!104 = distinct !{!104, !88, !105}
!105 = !DILocation(line: 56, column: 5, scope: !81)
!106 = distinct !DISubprogram(name: "max_index", scope: !10, file: !10, line: 35, type: !107, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !109)
!107 = !DISubroutineType(types: !108)
!108 = !{!7, !6, !7}
!109 = !{!110, !111, !112, !113}
!110 = !DILocalVariable(name: "arr", arg: 1, scope: !106, file: !10, line: 35, type: !6)
!111 = !DILocalVariable(name: "n", arg: 2, scope: !106, file: !10, line: 35, type: !7)
!112 = !DILocalVariable(name: "idx", scope: !106, file: !10, line: 37, type: !7)
!113 = !DILocalVariable(name: "i", scope: !114, file: !10, line: 38, type: !7)
!114 = distinct !DILexicalBlock(scope: !106, file: !10, line: 38, column: 5)
!115 = !DILocation(line: 0, scope: !106)
!116 = !DILocation(line: 0, scope: !114)
!117 = !DILocation(line: 38, column: 23, scope: !118)
!118 = distinct !DILexicalBlock(scope: !114, file: !10, line: 38, column: 5)
!119 = !DILocation(line: 38, column: 5, scope: !114)
!120 = !DILocation(line: 41, column: 5, scope: !106)
!121 = !DILocation(line: 39, column: 13, scope: !122)
!122 = distinct !DILexicalBlock(scope: !123, file: !10, line: 39, column: 13)
!123 = distinct !DILexicalBlock(scope: !118, file: !10, line: 38, column: 33)
!124 = !DILocation(line: 39, column: 22, scope: !122)
!125 = !DILocation(line: 39, column: 20, scope: !122)
!126 = !DILocation(line: 39, column: 13, scope: !123)
!127 = !DILocation(line: 38, column: 28, scope: !118)
!128 = distinct !{!128, !119, !129}
!129 = !DILocation(line: 40, column: 5, scope: !114)
!130 = distinct !DISubprogram(name: "flip", scope: !10, file: !10, line: 22, type: !75, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !131)
!131 = !{!132, !133, !134, !135}
!132 = !DILocalVariable(name: "arr", arg: 1, scope: !130, file: !10, line: 22, type: !6)
!133 = !DILocalVariable(name: "k", arg: 2, scope: !130, file: !10, line: 22, type: !7)
!134 = !DILocalVariable(name: "i", scope: !130, file: !10, line: 24, type: !7)
!135 = !DILocalVariable(name: "tmp", scope: !136, file: !10, line: 26, type: !7)
!136 = distinct !DILexicalBlock(scope: !130, file: !10, line: 25, column: 19)
!137 = !DILocation(line: 0, scope: !130)
!138 = !DILocation(line: 25, column: 14, scope: !130)
!139 = !DILocation(line: 25, column: 5, scope: !130)
!140 = !DILocation(line: 26, column: 23, scope: !136)
!141 = !DILocation(line: 0, scope: !136)
!142 = !DILocation(line: 27, column: 23, scope: !136)
!143 = !DILocation(line: 27, column: 21, scope: !136)
!144 = !DILocation(line: 28, column: 21, scope: !136)
!145 = !DILocation(line: 29, column: 9, scope: !136)
!146 = !DILocation(line: 30, column: 9, scope: !136)
!147 = distinct !{!147, !139, !148}
!148 = !DILocation(line: 31, column: 5, scope: !130)
!149 = !DILocation(line: 32, column: 1, scope: !130)

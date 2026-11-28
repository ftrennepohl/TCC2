; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_prime(i32 %n) local_unnamed_addr #0 !dbg !28 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !32, metadata !DIExpression()), !dbg !35
  %cmp = icmp slt i32 %n, 2, !dbg !36
  br i1 %cmp, label %cleanup, label %if.end, !dbg !38

if.end:                                           ; preds = %entry
  %0 = or i32 %n, 1, !dbg !39
  %1 = icmp eq i32 %0, 3, !dbg !39
  br i1 %1, label %cleanup, label %if.end4, !dbg !39

if.end4:                                          ; preds = %if.end
  %2 = and i32 %n, 1, !dbg !41
  %cmp5 = icmp eq i32 %2, 0, !dbg !41
  br i1 %cmp5, label %cleanup, label %for.cond.preheader, !dbg !43

for.cond.preheader:                               ; preds = %if.end4
  call void @llvm.dbg.value(metadata i32 3, metadata !33, metadata !DIExpression()), !dbg !44
  %cmp823 = icmp slt i32 %n, 9, !dbg !45
  br i1 %cmp823, label %cleanup, label %for.body, !dbg !47

for.cond:                                         ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %add, metadata !33, metadata !DIExpression()), !dbg !44
  %mul = mul nsw i32 %add, %add, !dbg !48
  %cmp8 = icmp sgt i32 %mul, %n, !dbg !45
  br i1 %cmp8, label %cleanup, label %for.body, !dbg !47, !llvm.loop !49

for.body:                                         ; preds = %for.cond.preheader, %for.cond
  %i.024 = phi i32 [ %add, %for.cond ], [ 3, %for.cond.preheader ]
  call void @llvm.dbg.value(metadata i32 %i.024, metadata !33, metadata !DIExpression()), !dbg !44
  %rem9 = srem i32 %n, %i.024, !dbg !51
  %cmp10 = icmp eq i32 %rem9, 0, !dbg !54
  %add = add nuw nsw i32 %i.024, 2, !dbg !55
  call void @llvm.dbg.value(metadata i32 %add, metadata !33, metadata !DIExpression()), !dbg !44
  br i1 %cmp10, label %cleanup, label %for.cond, !dbg !56

cleanup:                                          ; preds = %for.cond, %for.body, %for.cond.preheader, %entry, %if.end, %if.end4
  %cleanup.dest.slot.0 = phi i32 [ 0, %entry ], [ 1, %if.end ], [ 0, %if.end4 ], [ 1, %for.cond.preheader ], [ 0, %for.body ], [ 1, %for.cond ]
  ret i32 %cleanup.dest.slot.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !57 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !63, metadata !DIExpression()), !dbg !78
  call void @llvm.dbg.value(metadata i8** %argv, metadata !64, metadata !DIExpression()), !dbg !78
  %cmp = icmp slt i32 %argc, 2, !dbg !79
  br i1 %cmp, label %return, label %if.end, !dbg !81

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !82
  %conv = sext i32 %sub to i64, !dbg !83
  %mul = shl nsw i64 %conv, 3, !dbg !84
  %call = call i8* @malloc(i64 %mul), !dbg !85
  %0 = bitcast i8* %call to %struct.Pair*, !dbg !86
  call void @llvm.dbg.value(metadata %struct.Pair* %0, metadata !65, metadata !DIExpression()), !dbg !78
  %tobool = icmp eq i8* %call, null, !dbg !87
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !89

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 1, metadata !67, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.value(metadata i32 0, metadata !66, metadata !DIExpression()), !dbg !78
  %cmp391 = icmp sgt i32 %argc, 1, !dbg !91
  br i1 %cmp391, label %for.body.preheader, label %for.cond36.preheader, !dbg !92

for.body.preheader:                               ; preds = %for.cond.preheader
  %wide.trip.count103 = zext i32 %argc to i64, !dbg !91
  br label %for.body, !dbg !92

for.cond36.preheader:                             ; preds = %if.end30, %for.cond.preheader
  %hist_size.0.lcssa = phi i32 [ 0, %for.cond.preheader ], [ %hist_size.1, %if.end30 ], !dbg !93
  call void @llvm.dbg.value(metadata i32 %hist_size.0.lcssa, metadata !66, metadata !DIExpression()), !dbg !78
  call void @llvm.dbg.value(metadata i32 0, metadata !76, metadata !DIExpression()), !dbg !94
  call void @llvm.dbg.value(metadata i32 0, metadata !75, metadata !DIExpression()), !dbg !78
  %cmp3786 = icmp sgt i32 %hist_size.0.lcssa, 0, !dbg !95
  br i1 %cmp3786, label %for.body40.preheader, label %for.cond.cleanup39, !dbg !97

for.body40.preheader:                             ; preds = %for.cond36.preheader
  %wide.trip.count = zext i32 %hist_size.0.lcssa to i64, !dbg !95
  br label %for.body40, !dbg !97

for.body:                                         ; preds = %if.end30, %for.body.preheader
  %indvars.iv101 = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next102, %if.end30 ]
  %hist_size.092 = phi i32 [ 0, %for.body.preheader ], [ %hist_size.1, %if.end30 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv101, metadata !67, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.value(metadata i32 %hist_size.092, metadata !66, metadata !DIExpression()), !dbg !78
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv101, !dbg !98
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !98, !tbaa !99
  %call5 = call i32 @atoi(i8* %1), !dbg !103
  call void @llvm.dbg.value(metadata i32 %call5, metadata !69, metadata !DIExpression()), !dbg !104
  call void @llvm.dbg.value(metadata i32 0, metadata !72, metadata !DIExpression()), !dbg !104
  call void @llvm.dbg.value(metadata i32 0, metadata !73, metadata !DIExpression()), !dbg !105
  %cmp789 = icmp sgt i32 %hist_size.092, 0, !dbg !106
  br i1 %cmp789, label %for.body10.preheader, label %if.then22, !dbg !108

for.body10.preheader:                             ; preds = %for.body
  %wide.trip.count99 = zext i32 %hist_size.092 to i64, !dbg !106
  br label %for.body10, !dbg !108

for.cond6:                                        ; preds = %for.body10
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next98, metadata !73, metadata !DIExpression()), !dbg !105
  %exitcond100 = icmp eq i64 %indvars.iv.next98, %wide.trip.count99, !dbg !106
  br i1 %exitcond100, label %if.then22, label %for.body10, !dbg !108, !llvm.loop !109

for.body10:                                       ; preds = %for.cond6, %for.body10.preheader
  %indvars.iv97 = phi i64 [ 0, %for.body10.preheader ], [ %indvars.iv.next98, %for.cond6 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !73, metadata !DIExpression()), !dbg !105
  %value13 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv97, i32 0, !dbg !111
  %2 = load i32, i32* %value13, align 4, !dbg !111, !tbaa !114
  %cmp14 = icmp eq i32 %2, %call5, !dbg !117
  %indvars.iv.next98 = add nuw nsw i64 %indvars.iv97, 1, !dbg !118
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next98, metadata !73, metadata !DIExpression()), !dbg !105
  br i1 %cmp14, label %if.then16, label %for.cond6, !dbg !119

if.then16:                                        ; preds = %for.body10
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !73, metadata !DIExpression()), !dbg !105
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !73, metadata !DIExpression()), !dbg !105
  %idxprom11.le = and i64 %indvars.iv97, 4294967295, !dbg !120
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !73, metadata !DIExpression()), !dbg !105
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom11.le, i32 1, !dbg !121
  %3 = load i32, i32* %count, align 4, !dbg !123, !tbaa !124
  %inc = add nsw i32 %3, 1, !dbg !123
  store i32 %inc, i32* %count, align 4, !dbg !123, !tbaa !124
  call void @llvm.dbg.value(metadata i32 undef, metadata !72, metadata !DIExpression()), !dbg !104
  br label %if.end30, !dbg !125

if.then22:                                        ; preds = %for.cond6, %for.body
  call void @llvm.dbg.value(metadata i32 undef, metadata !72, metadata !DIExpression()), !dbg !104
  %idxprom23 = sext i32 %hist_size.092 to i64, !dbg !126
  %value25 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom23, i32 0, !dbg !129
  store i32 %call5, i32* %value25, align 4, !dbg !130, !tbaa !114
  %count28 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom23, i32 1, !dbg !131
  store i32 1, i32* %count28, align 4, !dbg !132, !tbaa !124
  %inc29 = add nsw i32 %hist_size.092, 1, !dbg !133
  call void @llvm.dbg.value(metadata i32 %inc29, metadata !66, metadata !DIExpression()), !dbg !78
  br label %if.end30, !dbg !134

if.end30:                                         ; preds = %if.then16, %if.then22
  %hist_size.1 = phi i32 [ %inc29, %if.then22 ], [ %hist_size.092, %if.then16 ], !dbg !78
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !66, metadata !DIExpression()), !dbg !78
  %indvars.iv.next102 = add nuw nsw i64 %indvars.iv101, 1, !dbg !135
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next102, metadata !67, metadata !DIExpression()), !dbg !90
  %exitcond104 = icmp eq i64 %indvars.iv.next102, %wide.trip.count103, !dbg !91
  br i1 %exitcond104, label %for.cond36.preheader, label %for.body, !dbg !92, !llvm.loop !136

for.cond.cleanup39:                               ; preds = %for.body40, %for.cond36.preheader
  %prime_freq_count.0.lcssa = phi i32 [ 0, %for.cond36.preheader ], [ %spec.select, %for.body40 ], !dbg !78
  call void @llvm.dbg.value(metadata i32 %prime_freq_count.0.lcssa, metadata !75, metadata !DIExpression()), !dbg !78
  store i32 %prime_freq_count.0.lcssa, i32* @result, align 4, !dbg !138, !tbaa !139
  call void @free(i8* %call), !dbg !140
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !141
  br label %return

for.body40:                                       ; preds = %for.body40, %for.body40.preheader
  %indvars.iv = phi i64 [ 0, %for.body40.preheader ], [ %indvars.iv.next, %for.body40 ]
  %prime_freq_count.087 = phi i32 [ 0, %for.body40.preheader ], [ %spec.select, %for.body40 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !76, metadata !DIExpression()), !dbg !94
  call void @llvm.dbg.value(metadata i32 %prime_freq_count.087, metadata !75, metadata !DIExpression()), !dbg !78
  %count43 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv, i32 1, !dbg !142
  %4 = load i32, i32* %count43, align 4, !dbg !142, !tbaa !124
  %call44 = call i32 @is_prime(i32 %4), !dbg !145
  %tobool45 = icmp ne i32 %call44, 0, !dbg !145
  %inc47 = zext i1 %tobool45 to i32, !dbg !146
  %spec.select = add nuw nsw i32 %prime_freq_count.087, %inc47, !dbg !146
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !75, metadata !DIExpression()), !dbg !78
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !147
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !76, metadata !DIExpression()), !dbg !94
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !95
  br i1 %exitcond, label %for.cond.cleanup39, label %for.body40, !dbg !97, !llvm.loop !148

return:                                           ; preds = %for.cond.cleanup39, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup39 ], [ 1, %if.end ], !dbg !78
  ret i32 %retval.1, !dbg !150
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #2

; Function Attrs: nofree nounwind readonly
declare !dbg !13 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !19 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #5

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #6

attributes #0 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind readnone speculatable willreturn }
attributes #6 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!24, !25, !26}
!llvm.ident = !{!27}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !23, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !13, !19}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !DISubprogram(name: "atoi", scope: !8, file: !8, line: 23, type: !14, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!14 = !DISubroutineType(types: !15)
!15 = !{!11, !16}
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!19 = !DISubprogram(name: "free", scope: !8, file: !8, line: 25, type: !20, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!20 = !DISubroutineType(types: !21)
!21 = !{null, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!23 = !{!0}
!24 = !{i32 7, !"Dwarf Version", i32 4}
!25 = !{i32 2, !"Debug Info Version", i32 3}
!26 = !{i32 1, !"wchar_size", i32 4}
!27 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!28 = distinct !DISubprogram(name: "is_prime", scope: !8, file: !8, line: 32, type: !29, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !31)
!29 = !DISubroutineType(types: !30)
!30 = !{!11, !11}
!31 = !{!32, !33}
!32 = !DILocalVariable(name: "n", arg: 1, scope: !28, file: !8, line: 32, type: !11)
!33 = !DILocalVariable(name: "i", scope: !34, file: !8, line: 36, type: !11)
!34 = distinct !DILexicalBlock(scope: !28, file: !8, line: 36, column: 5)
!35 = !DILocation(line: 0, scope: !28)
!36 = !DILocation(line: 33, column: 11, scope: !37)
!37 = distinct !DILexicalBlock(scope: !28, file: !8, line: 33, column: 9)
!38 = !DILocation(line: 33, column: 9, scope: !28)
!39 = !DILocation(line: 34, column: 16, scope: !40)
!40 = distinct !DILexicalBlock(scope: !28, file: !8, line: 34, column: 9)
!41 = !DILocation(line: 35, column: 15, scope: !42)
!42 = distinct !DILexicalBlock(scope: !28, file: !8, line: 35, column: 9)
!43 = !DILocation(line: 35, column: 9, scope: !28)
!44 = !DILocation(line: 0, scope: !34)
!45 = !DILocation(line: 36, column: 27, scope: !46)
!46 = distinct !DILexicalBlock(scope: !34, file: !8, line: 36, column: 5)
!47 = !DILocation(line: 36, column: 5, scope: !34)
!48 = !DILocation(line: 36, column: 23, scope: !46)
!49 = distinct !{!49, !47, !50}
!50 = !DILocation(line: 38, column: 5, scope: !34)
!51 = !DILocation(line: 37, column: 15, scope: !52)
!52 = distinct !DILexicalBlock(scope: !53, file: !8, line: 37, column: 13)
!53 = distinct !DILexicalBlock(scope: !46, file: !8, line: 36, column: 41)
!54 = !DILocation(line: 37, column: 19, scope: !52)
!55 = !DILocation(line: 36, column: 35, scope: !46)
!56 = !DILocation(line: 37, column: 13, scope: !53)
!57 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 42, type: !58, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !62)
!58 = !DISubroutineType(types: !59)
!59 = !{!11, !11, !60}
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 64)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!62 = !{!63, !64, !65, !66, !67, !69, !72, !73, !75, !76}
!63 = !DILocalVariable(name: "argc", arg: 1, scope: !57, file: !8, line: 42, type: !11)
!64 = !DILocalVariable(name: "argv", arg: 2, scope: !57, file: !8, line: 42, type: !60)
!65 = !DILocalVariable(name: "hist", scope: !57, file: !8, line: 48, type: !6)
!66 = !DILocalVariable(name: "hist_size", scope: !57, file: !8, line: 53, type: !11)
!67 = !DILocalVariable(name: "i", scope: !68, file: !8, line: 55, type: !11)
!68 = distinct !DILexicalBlock(scope: !57, file: !8, line: 55, column: 5)
!69 = !DILocalVariable(name: "value", scope: !70, file: !8, line: 56, type: !11)
!70 = distinct !DILexicalBlock(scope: !71, file: !8, line: 55, column: 36)
!71 = distinct !DILexicalBlock(scope: !68, file: !8, line: 55, column: 5)
!72 = !DILocalVariable(name: "found", scope: !70, file: !8, line: 57, type: !11)
!73 = !DILocalVariable(name: "j", scope: !74, file: !8, line: 58, type: !11)
!74 = distinct !DILexicalBlock(scope: !70, file: !8, line: 58, column: 9)
!75 = !DILocalVariable(name: "prime_freq_count", scope: !57, file: !8, line: 73, type: !11)
!76 = !DILocalVariable(name: "i", scope: !77, file: !8, line: 74, type: !11)
!77 = distinct !DILexicalBlock(scope: !57, file: !8, line: 74, column: 5)
!78 = !DILocation(line: 0, scope: !57)
!79 = !DILocation(line: 43, column: 14, scope: !80)
!80 = distinct !DILexicalBlock(scope: !57, file: !8, line: 43, column: 9)
!81 = !DILocation(line: 43, column: 9, scope: !57)
!82 = !DILocation(line: 48, column: 53, scope: !57)
!83 = !DILocation(line: 48, column: 47, scope: !57)
!84 = !DILocation(line: 48, column: 58, scope: !57)
!85 = !DILocation(line: 48, column: 40, scope: !57)
!86 = !DILocation(line: 48, column: 25, scope: !57)
!87 = !DILocation(line: 49, column: 10, scope: !88)
!88 = distinct !DILexicalBlock(scope: !57, file: !8, line: 49, column: 9)
!89 = !DILocation(line: 49, column: 9, scope: !57)
!90 = !DILocation(line: 0, scope: !68)
!91 = !DILocation(line: 55, column: 23, scope: !71)
!92 = !DILocation(line: 55, column: 5, scope: !68)
!93 = !DILocation(line: 53, column: 9, scope: !57)
!94 = !DILocation(line: 0, scope: !77)
!95 = !DILocation(line: 74, column: 23, scope: !96)
!96 = distinct !DILexicalBlock(scope: !77, file: !8, line: 74, column: 5)
!97 = !DILocation(line: 74, column: 5, scope: !77)
!98 = !DILocation(line: 56, column: 26, scope: !70)
!99 = !{!100, !100, i64 0}
!100 = !{!"any pointer", !101, i64 0}
!101 = !{!"omnipotent char", !102, i64 0}
!102 = !{!"Simple C/C++ TBAA"}
!103 = !DILocation(line: 56, column: 21, scope: !70)
!104 = !DILocation(line: 0, scope: !70)
!105 = !DILocation(line: 0, scope: !74)
!106 = !DILocation(line: 58, column: 27, scope: !107)
!107 = distinct !DILexicalBlock(scope: !74, file: !8, line: 58, column: 9)
!108 = !DILocation(line: 58, column: 9, scope: !74)
!109 = distinct !{!109, !108, !110}
!110 = !DILocation(line: 64, column: 9, scope: !74)
!111 = !DILocation(line: 59, column: 25, scope: !112)
!112 = distinct !DILexicalBlock(scope: !113, file: !8, line: 59, column: 17)
!113 = distinct !DILexicalBlock(scope: !107, file: !8, line: 58, column: 45)
!114 = !{!115, !116, i64 0}
!115 = !{!"Pair", !116, i64 0, !116, i64 4}
!116 = !{!"int", !101, i64 0}
!117 = !DILocation(line: 59, column: 31, scope: !112)
!118 = !DILocation(line: 58, column: 40, scope: !107)
!119 = !DILocation(line: 59, column: 17, scope: !113)
!120 = !DILocation(line: 59, column: 17, scope: !112)
!121 = !DILocation(line: 60, column: 25, scope: !122)
!122 = distinct !DILexicalBlock(scope: !112, file: !8, line: 59, column: 41)
!123 = !DILocation(line: 60, column: 30, scope: !122)
!124 = !{!115, !116, i64 4}
!125 = !DILocation(line: 65, column: 13, scope: !70)
!126 = !DILocation(line: 66, column: 13, scope: !127)
!127 = distinct !DILexicalBlock(scope: !128, file: !8, line: 65, column: 21)
!128 = distinct !DILexicalBlock(scope: !70, file: !8, line: 65, column: 13)
!129 = !DILocation(line: 66, column: 29, scope: !127)
!130 = !DILocation(line: 66, column: 35, scope: !127)
!131 = !DILocation(line: 67, column: 29, scope: !127)
!132 = !DILocation(line: 67, column: 35, scope: !127)
!133 = !DILocation(line: 68, column: 22, scope: !127)
!134 = !DILocation(line: 69, column: 9, scope: !127)
!135 = !DILocation(line: 55, column: 31, scope: !71)
!136 = distinct !{!136, !92, !137}
!137 = !DILocation(line: 70, column: 5, scope: !68)
!138 = !DILocation(line: 80, column: 12, scope: !57)
!139 = !{!116, !116, i64 0}
!140 = !DILocation(line: 82, column: 5, scope: !57)
!141 = !DILocation(line: 84, column: 5, scope: !57)
!142 = !DILocation(line: 75, column: 30, scope: !143)
!143 = distinct !DILexicalBlock(scope: !144, file: !8, line: 75, column: 13)
!144 = distinct !DILexicalBlock(scope: !96, file: !8, line: 74, column: 41)
!145 = !DILocation(line: 75, column: 13, scope: !143)
!146 = !DILocation(line: 75, column: 13, scope: !144)
!147 = !DILocation(line: 74, column: 36, scope: !96)
!148 = distinct !{!148, !97, !149}
!149 = !DILocation(line: 78, column: 5, scope: !77)
!150 = !DILocation(line: 87, column: 1, scope: !57)

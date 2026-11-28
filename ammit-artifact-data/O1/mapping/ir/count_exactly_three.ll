; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_exactly_three.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_exactly_three.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !28 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !34, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i8** %argv, metadata !35, metadata !DIExpression()), !dbg !49
  %cmp = icmp slt i32 %argc, 2, !dbg !50
  br i1 %cmp, label %return, label %if.end, !dbg !52

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !53
  %conv = sext i32 %sub to i64, !dbg !54
  %mul = shl nsw i64 %conv, 3, !dbg !55
  %call = call i8* @malloc(i64 %mul), !dbg !56
  %0 = bitcast i8* %call to %struct.Pair*, !dbg !57
  call void @llvm.dbg.value(metadata %struct.Pair* %0, metadata !36, metadata !DIExpression()), !dbg !49
  %tobool = icmp eq i8* %call, null, !dbg !58
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !60

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 1, metadata !38, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !49
  %cmp391 = icmp sgt i32 %argc, 1, !dbg !62
  br i1 %cmp391, label %for.body.preheader, label %for.cond36.preheader, !dbg !63

for.body.preheader:                               ; preds = %for.cond.preheader
  %wide.trip.count103 = zext i32 %argc to i64, !dbg !62
  br label %for.body, !dbg !63

for.cond36.preheader:                             ; preds = %if.end30, %for.cond.preheader
  %hist_size.0.lcssa = phi i32 [ 0, %for.cond.preheader ], [ %hist_size.1, %if.end30 ], !dbg !64
  call void @llvm.dbg.value(metadata i32 %hist_size.0.lcssa, metadata !37, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 0, metadata !47, metadata !DIExpression()), !dbg !65
  call void @llvm.dbg.value(metadata i32 0, metadata !46, metadata !DIExpression()), !dbg !49
  %cmp3786 = icmp sgt i32 %hist_size.0.lcssa, 0, !dbg !66
  br i1 %cmp3786, label %for.body40.preheader, label %for.cond.cleanup39, !dbg !68

for.body40.preheader:                             ; preds = %for.cond36.preheader
  %wide.trip.count = zext i32 %hist_size.0.lcssa to i64, !dbg !66
  br label %for.body40, !dbg !68

for.body:                                         ; preds = %if.end30, %for.body.preheader
  %indvars.iv101 = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next102, %if.end30 ]
  %hist_size.092 = phi i32 [ 0, %for.body.preheader ], [ %hist_size.1, %if.end30 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv101, metadata !38, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 %hist_size.092, metadata !37, metadata !DIExpression()), !dbg !49
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv101, !dbg !69
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !69, !tbaa !70
  %call5 = call i32 @atoi(i8* %1), !dbg !74
  call void @llvm.dbg.value(metadata i32 %call5, metadata !40, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 0, metadata !43, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 0, metadata !44, metadata !DIExpression()), !dbg !76
  %cmp789 = icmp sgt i32 %hist_size.092, 0, !dbg !77
  br i1 %cmp789, label %for.body10.preheader, label %if.then22, !dbg !79

for.body10.preheader:                             ; preds = %for.body
  %wide.trip.count99 = zext i32 %hist_size.092 to i64, !dbg !77
  br label %for.body10, !dbg !79

for.cond6:                                        ; preds = %for.body10
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next98, metadata !44, metadata !DIExpression()), !dbg !76
  %exitcond100 = icmp eq i64 %indvars.iv.next98, %wide.trip.count99, !dbg !77
  br i1 %exitcond100, label %if.then22, label %for.body10, !dbg !79, !llvm.loop !80

for.body10:                                       ; preds = %for.cond6, %for.body10.preheader
  %indvars.iv97 = phi i64 [ 0, %for.body10.preheader ], [ %indvars.iv.next98, %for.cond6 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !76
  %value13 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv97, i32 0, !dbg !82
  %2 = load i32, i32* %value13, align 4, !dbg !82, !tbaa !85
  %cmp14 = icmp eq i32 %2, %call5, !dbg !88
  %indvars.iv.next98 = add nuw nsw i64 %indvars.iv97, 1, !dbg !89
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next98, metadata !44, metadata !DIExpression()), !dbg !76
  br i1 %cmp14, label %if.then16, label %for.cond6, !dbg !90

if.then16:                                        ; preds = %for.body10
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !76
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !76
  %idxprom11.le = and i64 %indvars.iv97, 4294967295, !dbg !91
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !76
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom11.le, i32 1, !dbg !92
  %3 = load i32, i32* %count, align 4, !dbg !94, !tbaa !95
  %inc = add nsw i32 %3, 1, !dbg !94
  store i32 %inc, i32* %count, align 4, !dbg !94, !tbaa !95
  call void @llvm.dbg.value(metadata i32 undef, metadata !43, metadata !DIExpression()), !dbg !75
  br label %if.end30, !dbg !96

if.then22:                                        ; preds = %for.cond6, %for.body
  call void @llvm.dbg.value(metadata i32 undef, metadata !43, metadata !DIExpression()), !dbg !75
  %idxprom23 = sext i32 %hist_size.092 to i64, !dbg !97
  %value25 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom23, i32 0, !dbg !100
  store i32 %call5, i32* %value25, align 4, !dbg !101, !tbaa !85
  %count28 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom23, i32 1, !dbg !102
  store i32 1, i32* %count28, align 4, !dbg !103, !tbaa !95
  %inc29 = add nsw i32 %hist_size.092, 1, !dbg !104
  call void @llvm.dbg.value(metadata i32 %inc29, metadata !37, metadata !DIExpression()), !dbg !49
  br label %if.end30, !dbg !105

if.end30:                                         ; preds = %if.then16, %if.then22
  %hist_size.1 = phi i32 [ %inc29, %if.then22 ], [ %hist_size.092, %if.then16 ], !dbg !49
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  %indvars.iv.next102 = add nuw nsw i64 %indvars.iv101, 1, !dbg !106
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next102, metadata !38, metadata !DIExpression()), !dbg !61
  %exitcond104 = icmp eq i64 %indvars.iv.next102, %wide.trip.count103, !dbg !62
  br i1 %exitcond104, label %for.cond36.preheader, label %for.body, !dbg !63, !llvm.loop !107

for.cond.cleanup39:                               ; preds = %for.body40, %for.cond36.preheader
  %count_exact_three.0.lcssa = phi i32 [ 0, %for.cond36.preheader ], [ %spec.select, %for.body40 ], !dbg !49
  call void @llvm.dbg.value(metadata i32 %count_exact_three.0.lcssa, metadata !46, metadata !DIExpression()), !dbg !49
  store i32 %count_exact_three.0.lcssa, i32* @result, align 4, !dbg !109, !tbaa !110
  call void @free(i8* %call), !dbg !111
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !112
  br label %return

for.body40:                                       ; preds = %for.body40, %for.body40.preheader
  %indvars.iv = phi i64 [ 0, %for.body40.preheader ], [ %indvars.iv.next, %for.body40 ]
  %count_exact_three.087 = phi i32 [ 0, %for.body40.preheader ], [ %spec.select, %for.body40 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !47, metadata !DIExpression()), !dbg !65
  call void @llvm.dbg.value(metadata i32 %count_exact_three.087, metadata !46, metadata !DIExpression()), !dbg !49
  %count43 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv, i32 1, !dbg !113
  %4 = load i32, i32* %count43, align 4, !dbg !113, !tbaa !95
  %cmp44 = icmp eq i32 %4, 3, !dbg !116
  %inc47 = zext i1 %cmp44 to i32, !dbg !117
  %spec.select = add nuw nsw i32 %count_exact_three.087, %inc47, !dbg !117
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !118
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !47, metadata !DIExpression()), !dbg !65
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !66
  br i1 %exitcond, label %for.cond.cleanup39, label %for.body40, !dbg !68, !llvm.loop !119

return:                                           ; preds = %for.cond.cleanup39, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup39 ], [ 1, %if.end ], !dbg !49
  ret i32 %retval.1, !dbg !121
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !13 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !19 dso_local void @free(i8* nocapture) local_unnamed_addr #3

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
!llvm.module.flags = !{!24, !25, !26}
!llvm.ident = !{!27}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !23, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_exactly_three.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !13, !19}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_exactly_three.c", directory: "/CC-Artifact")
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
!28 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !29, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !33)
!29 = !DISubroutineType(types: !30)
!30 = !{!11, !11, !31}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!33 = !{!34, !35, !36, !37, !38, !40, !43, !44, !46, !47}
!34 = !DILocalVariable(name: "argc", arg: 1, scope: !28, file: !8, line: 32, type: !11)
!35 = !DILocalVariable(name: "argv", arg: 2, scope: !28, file: !8, line: 32, type: !31)
!36 = !DILocalVariable(name: "hist", scope: !28, file: !8, line: 38, type: !6)
!37 = !DILocalVariable(name: "hist_size", scope: !28, file: !8, line: 43, type: !11)
!38 = !DILocalVariable(name: "i", scope: !39, file: !8, line: 45, type: !11)
!39 = distinct !DILexicalBlock(scope: !28, file: !8, line: 45, column: 5)
!40 = !DILocalVariable(name: "value", scope: !41, file: !8, line: 46, type: !11)
!41 = distinct !DILexicalBlock(scope: !42, file: !8, line: 45, column: 36)
!42 = distinct !DILexicalBlock(scope: !39, file: !8, line: 45, column: 5)
!43 = !DILocalVariable(name: "found", scope: !41, file: !8, line: 47, type: !11)
!44 = !DILocalVariable(name: "j", scope: !45, file: !8, line: 48, type: !11)
!45 = distinct !DILexicalBlock(scope: !41, file: !8, line: 48, column: 9)
!46 = !DILocalVariable(name: "count_exact_three", scope: !28, file: !8, line: 63, type: !11)
!47 = !DILocalVariable(name: "i", scope: !48, file: !8, line: 64, type: !11)
!48 = distinct !DILexicalBlock(scope: !28, file: !8, line: 64, column: 5)
!49 = !DILocation(line: 0, scope: !28)
!50 = !DILocation(line: 33, column: 14, scope: !51)
!51 = distinct !DILexicalBlock(scope: !28, file: !8, line: 33, column: 9)
!52 = !DILocation(line: 33, column: 9, scope: !28)
!53 = !DILocation(line: 38, column: 53, scope: !28)
!54 = !DILocation(line: 38, column: 47, scope: !28)
!55 = !DILocation(line: 38, column: 58, scope: !28)
!56 = !DILocation(line: 38, column: 40, scope: !28)
!57 = !DILocation(line: 38, column: 25, scope: !28)
!58 = !DILocation(line: 39, column: 10, scope: !59)
!59 = distinct !DILexicalBlock(scope: !28, file: !8, line: 39, column: 9)
!60 = !DILocation(line: 39, column: 9, scope: !28)
!61 = !DILocation(line: 0, scope: !39)
!62 = !DILocation(line: 45, column: 23, scope: !42)
!63 = !DILocation(line: 45, column: 5, scope: !39)
!64 = !DILocation(line: 43, column: 9, scope: !28)
!65 = !DILocation(line: 0, scope: !48)
!66 = !DILocation(line: 64, column: 23, scope: !67)
!67 = distinct !DILexicalBlock(scope: !48, file: !8, line: 64, column: 5)
!68 = !DILocation(line: 64, column: 5, scope: !48)
!69 = !DILocation(line: 46, column: 26, scope: !41)
!70 = !{!71, !71, i64 0}
!71 = !{!"any pointer", !72, i64 0}
!72 = !{!"omnipotent char", !73, i64 0}
!73 = !{!"Simple C/C++ TBAA"}
!74 = !DILocation(line: 46, column: 21, scope: !41)
!75 = !DILocation(line: 0, scope: !41)
!76 = !DILocation(line: 0, scope: !45)
!77 = !DILocation(line: 48, column: 27, scope: !78)
!78 = distinct !DILexicalBlock(scope: !45, file: !8, line: 48, column: 9)
!79 = !DILocation(line: 48, column: 9, scope: !45)
!80 = distinct !{!80, !79, !81}
!81 = !DILocation(line: 54, column: 9, scope: !45)
!82 = !DILocation(line: 49, column: 25, scope: !83)
!83 = distinct !DILexicalBlock(scope: !84, file: !8, line: 49, column: 17)
!84 = distinct !DILexicalBlock(scope: !78, file: !8, line: 48, column: 45)
!85 = !{!86, !87, i64 0}
!86 = !{!"Pair", !87, i64 0, !87, i64 4}
!87 = !{!"int", !72, i64 0}
!88 = !DILocation(line: 49, column: 31, scope: !83)
!89 = !DILocation(line: 48, column: 40, scope: !78)
!90 = !DILocation(line: 49, column: 17, scope: !84)
!91 = !DILocation(line: 49, column: 17, scope: !83)
!92 = !DILocation(line: 50, column: 25, scope: !93)
!93 = distinct !DILexicalBlock(scope: !83, file: !8, line: 49, column: 41)
!94 = !DILocation(line: 50, column: 30, scope: !93)
!95 = !{!86, !87, i64 4}
!96 = !DILocation(line: 55, column: 13, scope: !41)
!97 = !DILocation(line: 56, column: 13, scope: !98)
!98 = distinct !DILexicalBlock(scope: !99, file: !8, line: 55, column: 21)
!99 = distinct !DILexicalBlock(scope: !41, file: !8, line: 55, column: 13)
!100 = !DILocation(line: 56, column: 29, scope: !98)
!101 = !DILocation(line: 56, column: 35, scope: !98)
!102 = !DILocation(line: 57, column: 29, scope: !98)
!103 = !DILocation(line: 57, column: 35, scope: !98)
!104 = !DILocation(line: 58, column: 22, scope: !98)
!105 = !DILocation(line: 59, column: 9, scope: !98)
!106 = !DILocation(line: 45, column: 31, scope: !42)
!107 = distinct !{!107, !63, !108}
!108 = !DILocation(line: 60, column: 5, scope: !39)
!109 = !DILocation(line: 70, column: 12, scope: !28)
!110 = !{!87, !87, i64 0}
!111 = !DILocation(line: 72, column: 5, scope: !28)
!112 = !DILocation(line: 74, column: 5, scope: !28)
!113 = !DILocation(line: 65, column: 21, scope: !114)
!114 = distinct !DILexicalBlock(scope: !115, file: !8, line: 65, column: 13)
!115 = distinct !DILexicalBlock(scope: !67, file: !8, line: 64, column: 41)
!116 = !DILocation(line: 65, column: 27, scope: !114)
!117 = !DILocation(line: 65, column: 13, scope: !115)
!118 = !DILocation(line: 64, column: 36, scope: !67)
!119 = distinct !{!119, !68, !120}
!120 = !DILocation(line: 68, column: 5, scope: !48)
!121 = !DILocation(line: 77, column: 1, scope: !28)

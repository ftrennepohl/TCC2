; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !44
  %cmp = icmp slt i32 %argc, 2, !dbg !45
  br i1 %cmp, label %return, label %if.end, !dbg !47

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !48
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !44
  %conv = sext i32 %sub to i64, !dbg !49
  %mul = shl nuw nsw i64 %conv, 2, !dbg !50
  %call = tail call i8* @malloc(i64 %mul), !dbg !51
  %0 = bitcast i8* %call to i32*, !dbg !52
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !44
  %tobool = icmp eq i8* %call, null, !dbg !53
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !55

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !56
  %wide.trip.count = zext i32 %sub to i64, !dbg !57
  br label %for.body, !dbg !59

for.cond14.preheader.preheader:                   ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i32 0, metadata !36, metadata !DIExpression()), !dbg !44
  %wide.trip.count80 = zext i32 %sub to i64, !dbg !61
  br label %for.cond14.preheader, !dbg !62

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv82 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next83, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv82, metadata !34, metadata !DIExpression()), !dbg !56
  %indvars.iv.next83 = add nuw nsw i64 %indvars.iv82, 1, !dbg !63
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next83, !dbg !65
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !65, !tbaa !66
  %call5 = tail call i32 @atoi(i8* %1), !dbg !70
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv82, !dbg !71
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !72, !tbaa !73
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next83, metadata !34, metadata !DIExpression()), !dbg !56
  %exitcond84 = icmp eq i64 %indvars.iv.next83, %wide.trip.count, !dbg !57
  br i1 %exitcond84, label %for.cond14.preheader.preheader, label %for.body, !dbg !59, !llvm.loop !75

for.cond14.preheader:                             ; preds = %cleanup, %for.cond14.preheader.preheader
  %indvars.iv78 = phi i64 [ 0, %for.cond14.preheader.preheader ], [ %indvars.iv.next79, %cleanup ]
  %unique_count.071 = phi i32 [ 0, %for.cond14.preheader.preheader ], [ %4, %cleanup ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv78, metadata !37, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i32 %unique_count.071, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i32 0, metadata !42, metadata !DIExpression()), !dbg !77
  %cmp1568 = icmp eq i64 %indvars.iv78, 0, !dbg !78
  br i1 %cmp1568, label %for.cond14._crit_edge, label %for.body18.lr.ph, !dbg !80

for.body18.lr.ph:                                 ; preds = %for.cond14.preheader
  %arrayidx20 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv78, !dbg !81
  %2 = load i32, i32* %arrayidx20, align 4, !dbg !81, !tbaa !73
  br label %for.body18, !dbg !80

for.cond.cleanup12:                               ; preds = %cleanup
  call void @llvm.dbg.value(metadata i32 %4, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i32 %4, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i32 %4, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i32 %4, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i32 %4, metadata !36, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata i32 %4, metadata !36, metadata !DIExpression()), !dbg !44
  store i32 %4, i32* @result, align 4, !dbg !84, !tbaa !73
  tail call void @free(i8* %call), !dbg !85
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !86
  br label %return

for.cond14:                                       ; preds = %for.body18
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !42, metadata !DIExpression()), !dbg !77
  %exitcond = icmp eq i64 %indvars.iv.next, %indvars.iv78, !dbg !78
  br i1 %exitcond, label %for.cond14._crit_edge, label %for.body18, !dbg !80, !llvm.loop !87

for.body18:                                       ; preds = %for.cond14, %for.body18.lr.ph
  %indvars.iv = phi i64 [ 0, %for.body18.lr.ph ], [ %indvars.iv.next, %for.cond14 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !42, metadata !DIExpression()), !dbg !77
  %arrayidx22 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !89
  %3 = load i32, i32* %arrayidx22, align 4, !dbg !89, !tbaa !73
  %cmp23 = icmp eq i32 %2, %3, !dbg !90
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !91
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !42, metadata !DIExpression()), !dbg !77
  br i1 %cmp23, label %cleanup, label %for.cond14, !dbg !92

for.cond14._crit_edge:                            ; preds = %for.cond14, %for.cond14.preheader
  call void @llvm.dbg.value(metadata i32 undef, metadata !39, metadata !DIExpression()), !dbg !93
  %inc3266 = add nsw i32 %unique_count.071, 1, !dbg !94
  br label %cleanup, !dbg !97

cleanup:                                          ; preds = %for.body18, %for.cond14._crit_edge
  %4 = phi i32 [ %inc3266, %for.cond14._crit_edge ], [ %unique_count.071, %for.body18 ]
  call void @llvm.dbg.value(metadata i32 %4, metadata !36, metadata !DIExpression()), !dbg !44
  %indvars.iv.next79 = add nuw nsw i64 %indvars.iv78, 1, !dbg !98
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next79, metadata !37, metadata !DIExpression()), !dbg !60
  %exitcond81 = icmp eq i64 %indvars.iv.next79, %wide.trip.count80, !dbg !61
  br i1 %exitcond81, label %for.cond.cleanup12, label %for.cond14.preheader, !dbg !62, !llvm.loop !99

return:                                           ; preds = %for.cond.cleanup12, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup12 ], [ 1, %if.end ], !dbg !44
  ret i32 %retval.1, !dbg !101
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !8 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #3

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
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 20, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/unique.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 22, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !25, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !29)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!29 = !{!30, !31, !32, !33, !34, !36, !37, !39, !42}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 24, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 24, type: !27)
!32 = !DILocalVariable(name: "count", scope: !24, file: !9, line: 29, type: !7)
!33 = !DILocalVariable(name: "values", scope: !24, file: !9, line: 30, type: !6)
!34 = !DILocalVariable(name: "i", scope: !35, file: !9, line: 36, type: !7)
!35 = distinct !DILexicalBlock(scope: !24, file: !9, line: 36, column: 5)
!36 = !DILocalVariable(name: "unique_count", scope: !24, file: !9, line: 40, type: !7)
!37 = !DILocalVariable(name: "i", scope: !38, file: !9, line: 43, type: !7)
!38 = distinct !DILexicalBlock(scope: !24, file: !9, line: 43, column: 5)
!39 = !DILocalVariable(name: "is_unique", scope: !40, file: !9, line: 44, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !9, line: 43, column: 37)
!41 = distinct !DILexicalBlock(scope: !38, file: !9, line: 43, column: 5)
!42 = !DILocalVariable(name: "j", scope: !43, file: !9, line: 45, type: !7)
!43 = distinct !DILexicalBlock(scope: !40, file: !9, line: 45, column: 9)
!44 = !DILocation(line: 0, scope: !24)
!45 = !DILocation(line: 25, column: 14, scope: !46)
!46 = distinct !DILexicalBlock(scope: !24, file: !9, line: 25, column: 9)
!47 = !DILocation(line: 25, column: 9, scope: !24)
!48 = !DILocation(line: 29, column: 22, scope: !24)
!49 = !DILocation(line: 30, column: 33, scope: !24)
!50 = !DILocation(line: 30, column: 39, scope: !24)
!51 = !DILocation(line: 30, column: 26, scope: !24)
!52 = !DILocation(line: 30, column: 19, scope: !24)
!53 = !DILocation(line: 31, column: 10, scope: !54)
!54 = distinct !DILexicalBlock(scope: !24, file: !9, line: 31, column: 9)
!55 = !DILocation(line: 31, column: 9, scope: !24)
!56 = !DILocation(line: 0, scope: !35)
!57 = !DILocation(line: 36, column: 23, scope: !58)
!58 = distinct !DILexicalBlock(scope: !35, file: !9, line: 36, column: 5)
!59 = !DILocation(line: 36, column: 5, scope: !35)
!60 = !DILocation(line: 0, scope: !38)
!61 = !DILocation(line: 43, column: 23, scope: !41)
!62 = !DILocation(line: 43, column: 5, scope: !38)
!63 = !DILocation(line: 37, column: 33, scope: !64)
!64 = distinct !DILexicalBlock(scope: !58, file: !9, line: 36, column: 37)
!65 = !DILocation(line: 37, column: 26, scope: !64)
!66 = !{!67, !67, i64 0}
!67 = !{!"any pointer", !68, i64 0}
!68 = !{!"omnipotent char", !69, i64 0}
!69 = !{!"Simple C/C++ TBAA"}
!70 = !DILocation(line: 37, column: 21, scope: !64)
!71 = !DILocation(line: 37, column: 9, scope: !64)
!72 = !DILocation(line: 37, column: 19, scope: !64)
!73 = !{!74, !74, i64 0}
!74 = !{!"int", !68, i64 0}
!75 = distinct !{!75, !59, !76}
!76 = !DILocation(line: 38, column: 5, scope: !35)
!77 = !DILocation(line: 0, scope: !43)
!78 = !DILocation(line: 45, column: 27, scope: !79)
!79 = distinct !DILexicalBlock(scope: !43, file: !9, line: 45, column: 9)
!80 = !DILocation(line: 45, column: 9, scope: !43)
!81 = !DILocation(line: 0, scope: !82)
!82 = distinct !DILexicalBlock(scope: !83, file: !9, line: 46, column: 17)
!83 = distinct !DILexicalBlock(scope: !79, file: !9, line: 45, column: 37)
!84 = !DILocation(line: 56, column: 12, scope: !24)
!85 = !DILocation(line: 58, column: 5, scope: !24)
!86 = !DILocation(line: 60, column: 5, scope: !24)
!87 = distinct !{!87, !80, !88}
!88 = !DILocation(line: 50, column: 9, scope: !43)
!89 = !DILocation(line: 46, column: 30, scope: !82)
!90 = !DILocation(line: 46, column: 27, scope: !82)
!91 = !DILocation(line: 45, column: 32, scope: !79)
!92 = !DILocation(line: 46, column: 17, scope: !83)
!93 = !DILocation(line: 0, scope: !40)
!94 = !DILocation(line: 52, column: 25, scope: !95)
!95 = distinct !DILexicalBlock(scope: !96, file: !9, line: 51, column: 24)
!96 = distinct !DILexicalBlock(scope: !40, file: !9, line: 51, column: 13)
!97 = !DILocation(line: 51, column: 13, scope: !40)
!98 = !DILocation(line: 43, column: 32, scope: !41)
!99 = distinct !{!99, !62, !100}
!100 = !DILocation(line: 54, column: 5, scope: !38)
!101 = !DILocation(line: 63, column: 1, scope: !24)

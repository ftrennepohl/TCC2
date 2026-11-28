; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @swap(i32* nocapture %a, i32* nocapture %b) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !29, metadata !DIExpression()), !dbg !32
  call void @llvm.dbg.value(metadata i32* %b, metadata !30, metadata !DIExpression()), !dbg !32
  %0 = load i32, i32* %a, align 4, !dbg !33, !tbaa !34
  call void @llvm.dbg.value(metadata i32 %0, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %b, align 4, !dbg !38, !tbaa !34
  store i32 %1, i32* %a, align 4, !dbg !39, !tbaa !34
  store i32 %0, i32* %b, align 4, !dbg !40, !tbaa !34
  ret void, !dbg !41
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @stooge_sort(i32* %arr, i32 %l, i32 %h) local_unnamed_addr #1 !dbg !42 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !46, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %l, metadata !47, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %h, metadata !48, metadata !DIExpression()), !dbg !52
  %cmp41 = icmp sgt i32 %h, %l, !dbg !53
  br i1 %cmp41, label %if.end.lr.ph, label %if.end17, !dbg !55

if.end.lr.ph:                                     ; preds = %entry
  %idxprom = sext i32 %l to i64, !dbg !56
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !56
  br label %if.end, !dbg !55

if.end:                                           ; preds = %if.end.lr.ph, %if.then11
  %h.tr42 = phi i32 [ %h, %if.end.lr.ph ], [ %sub14, %if.then11 ]
  call void @llvm.dbg.value(metadata i32 %h.tr42, metadata !48, metadata !DIExpression()), !dbg !52
  %0 = load i32, i32* %arrayidx, align 4, !dbg !58, !tbaa !34
  %idxprom1 = sext i32 %h.tr42 to i64, !dbg !59
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %idxprom1, !dbg !59
  %1 = load i32, i32* %arrayidx2, align 4, !dbg !59, !tbaa !34
  %cmp3 = icmp sgt i32 %0, %1, !dbg !60
  br i1 %cmp3, label %if.then4, label %if.end9, !dbg !61

if.then4:                                         ; preds = %if.end
  call void @llvm.dbg.value(metadata i32* %arrayidx, metadata !29, metadata !DIExpression()), !dbg !62
  call void @llvm.dbg.value(metadata i32* %arrayidx2, metadata !30, metadata !DIExpression()), !dbg !62
  call void @llvm.dbg.value(metadata i32 %0, metadata !31, metadata !DIExpression()), !dbg !62
  store i32 %1, i32* %arrayidx, align 4, !dbg !65, !tbaa !34
  store i32 %0, i32* %arrayidx2, align 4, !dbg !66, !tbaa !34
  br label %if.end9, !dbg !67

if.end9:                                          ; preds = %if.then4, %if.end
  %sub = sub nsw i32 %h.tr42, %l, !dbg !68
  %cmp10 = icmp sgt i32 %sub, 1, !dbg !69
  br i1 %cmp10, label %if.then11, label %if.end17, !dbg !70

if.then11:                                        ; preds = %if.end9
  %add = add nuw nsw i32 %sub, 1, !dbg !71
  %div = sdiv i32 %add, 3, !dbg !72
  call void @llvm.dbg.value(metadata i32 %div, metadata !49, metadata !DIExpression()), !dbg !73
  %sub14 = sub nsw i32 %h.tr42, %div, !dbg !74
  tail call void @stooge_sort(i32* nonnull %arr, i32 %l, i32 %sub14), !dbg !75
  %add15 = add nsw i32 %div, %l, !dbg !76
  tail call void @stooge_sort(i32* nonnull %arr, i32 %add15, i32 %h.tr42), !dbg !77
  call void @llvm.dbg.value(metadata i32* %arr, metadata !46, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %l, metadata !47, metadata !DIExpression()), !dbg !52
  call void @llvm.dbg.value(metadata i32 %sub14, metadata !48, metadata !DIExpression()), !dbg !52
  %cmp = icmp sgt i32 %sub14, %l, !dbg !53
  br i1 %cmp, label %if.end, label %if.end17, !dbg !55

if.end17:                                         ; preds = %if.end9, %if.then11, %entry
  ret void, !dbg !78
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !79 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !85, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.value(metadata i8** %argv, metadata !86, metadata !DIExpression()), !dbg !91
  %cmp = icmp slt i32 %argc, 2, !dbg !92
  br i1 %cmp, label %return, label %if.end, !dbg !94

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !95
  call void @llvm.dbg.value(metadata i32 %sub, metadata !87, metadata !DIExpression()), !dbg !91
  %conv = sext i32 %sub to i64, !dbg !96
  %mul = shl nuw nsw i64 %conv, 2, !dbg !97
  %call = tail call i8* @malloc(i64 %mul), !dbg !98
  %0 = bitcast i8* %call to i32*, !dbg !99
  call void @llvm.dbg.value(metadata i32* %0, metadata !88, metadata !DIExpression()), !dbg !91
  %tobool = icmp eq i8* %call, null, !dbg !100
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !102

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !89, metadata !DIExpression()), !dbg !103
  %wide.trip.count = zext i32 %sub to i64, !dbg !104
  br label %for.body, !dbg !106

for.cond.cleanup:                                 ; preds = %for.body
  %sub8 = add nsw i32 %argc, -2, !dbg !107
  tail call void @stooge_sort(i32* nonnull %0, i32 0, i32 %sub8), !dbg !108
  %1 = load i32, i32* %0, align 4, !dbg !109, !tbaa !34
  store i32 %1, i32* @result, align 4, !dbg !110, !tbaa !34
  tail call void @free(i8* nonnull %call), !dbg !111
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !112
  br label %return, !dbg !113

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !89, metadata !DIExpression()), !dbg !103
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !114
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !116
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !116, !tbaa !117
  %call5 = tail call i32 @atoi(i8* %2), !dbg !119
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !120
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !121, !tbaa !34
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !89, metadata !DIExpression()), !dbg !103
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !104
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !106, !llvm.loop !122

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !91
  ret i32 %retval.1, !dbg !124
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

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 20, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/stooge_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 22, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 24, type: !26, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !6}
!28 = !{!29, !30, !31}
!29 = !DILocalVariable(name: "a", arg: 1, scope: !25, file: !10, line: 24, type: !6)
!30 = !DILocalVariable(name: "b", arg: 2, scope: !25, file: !10, line: 24, type: !6)
!31 = !DILocalVariable(name: "t", scope: !25, file: !10, line: 25, type: !7)
!32 = !DILocation(line: 0, scope: !25)
!33 = !DILocation(line: 25, column: 13, scope: !25)
!34 = !{!35, !35, i64 0}
!35 = !{!"int", !36, i64 0}
!36 = !{!"omnipotent char", !37, i64 0}
!37 = !{!"Simple C/C++ TBAA"}
!38 = !DILocation(line: 26, column: 10, scope: !25)
!39 = !DILocation(line: 26, column: 8, scope: !25)
!40 = !DILocation(line: 27, column: 8, scope: !25)
!41 = !DILocation(line: 28, column: 1, scope: !25)
!42 = distinct !DISubprogram(name: "stooge_sort", scope: !10, file: !10, line: 30, type: !43, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !45)
!43 = !DISubroutineType(types: !44)
!44 = !{null, !6, !7, !7}
!45 = !{!46, !47, !48, !49}
!46 = !DILocalVariable(name: "arr", arg: 1, scope: !42, file: !10, line: 30, type: !6)
!47 = !DILocalVariable(name: "l", arg: 2, scope: !42, file: !10, line: 30, type: !7)
!48 = !DILocalVariable(name: "h", arg: 3, scope: !42, file: !10, line: 30, type: !7)
!49 = !DILocalVariable(name: "t", scope: !50, file: !10, line: 38, type: !7)
!50 = distinct !DILexicalBlock(scope: !51, file: !10, line: 37, column: 24)
!51 = distinct !DILexicalBlock(scope: !42, file: !10, line: 37, column: 9)
!52 = !DILocation(line: 0, scope: !42)
!53 = !DILocation(line: 31, column: 11, scope: !54)
!54 = distinct !DILexicalBlock(scope: !42, file: !10, line: 31, column: 9)
!55 = !DILocation(line: 31, column: 9, scope: !42)
!56 = !DILocation(line: 0, scope: !57)
!57 = distinct !DILexicalBlock(scope: !42, file: !10, line: 33, column: 9)
!58 = !DILocation(line: 33, column: 9, scope: !57)
!59 = !DILocation(line: 33, column: 18, scope: !57)
!60 = !DILocation(line: 33, column: 16, scope: !57)
!61 = !DILocation(line: 33, column: 9, scope: !42)
!62 = !DILocation(line: 0, scope: !25, inlinedAt: !63)
!63 = distinct !DILocation(line: 34, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !57, file: !10, line: 33, column: 26)
!65 = !DILocation(line: 26, column: 8, scope: !25, inlinedAt: !63)
!66 = !DILocation(line: 27, column: 8, scope: !25, inlinedAt: !63)
!67 = !DILocation(line: 35, column: 5, scope: !64)
!68 = !DILocation(line: 37, column: 11, scope: !51)
!69 = !DILocation(line: 37, column: 19, scope: !51)
!70 = !DILocation(line: 37, column: 9, scope: !42)
!71 = !DILocation(line: 37, column: 15, scope: !51)
!72 = !DILocation(line: 38, column: 29, scope: !50)
!73 = !DILocation(line: 0, scope: !50)
!74 = !DILocation(line: 39, column: 31, scope: !50)
!75 = !DILocation(line: 39, column: 9, scope: !50)
!76 = !DILocation(line: 40, column: 28, scope: !50)
!77 = !DILocation(line: 40, column: 9, scope: !50)
!78 = !DILocation(line: 43, column: 1, scope: !42)
!79 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 45, type: !80, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !84)
!80 = !DISubroutineType(types: !81)
!81 = !{!7, !7, !82}
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 64)
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!84 = !{!85, !86, !87, !88, !89}
!85 = !DILocalVariable(name: "argc", arg: 1, scope: !79, file: !10, line: 45, type: !7)
!86 = !DILocalVariable(name: "argv", arg: 2, scope: !79, file: !10, line: 45, type: !82)
!87 = !DILocalVariable(name: "n", scope: !79, file: !10, line: 50, type: !7)
!88 = !DILocalVariable(name: "arr", scope: !79, file: !10, line: 51, type: !6)
!89 = !DILocalVariable(name: "i", scope: !90, file: !10, line: 54, type: !7)
!90 = distinct !DILexicalBlock(scope: !79, file: !10, line: 54, column: 5)
!91 = !DILocation(line: 0, scope: !79)
!92 = !DILocation(line: 46, column: 14, scope: !93)
!93 = distinct !DILexicalBlock(scope: !79, file: !10, line: 46, column: 9)
!94 = !DILocation(line: 46, column: 9, scope: !79)
!95 = !DILocation(line: 50, column: 18, scope: !79)
!96 = !DILocation(line: 51, column: 30, scope: !79)
!97 = !DILocation(line: 51, column: 47, scope: !79)
!98 = !DILocation(line: 51, column: 23, scope: !79)
!99 = !DILocation(line: 51, column: 16, scope: !79)
!100 = !DILocation(line: 52, column: 10, scope: !101)
!101 = distinct !DILexicalBlock(scope: !79, file: !10, line: 52, column: 9)
!102 = !DILocation(line: 52, column: 9, scope: !79)
!103 = !DILocation(line: 0, scope: !90)
!104 = !DILocation(line: 54, column: 23, scope: !105)
!105 = distinct !DILexicalBlock(scope: !90, file: !10, line: 54, column: 5)
!106 = !DILocation(line: 54, column: 5, scope: !90)
!107 = !DILocation(line: 58, column: 27, scope: !79)
!108 = !DILocation(line: 58, column: 5, scope: !79)
!109 = !DILocation(line: 60, column: 14, scope: !79)
!110 = !DILocation(line: 60, column: 12, scope: !79)
!111 = !DILocation(line: 62, column: 5, scope: !79)
!112 = !DILocation(line: 64, column: 5, scope: !79)
!113 = !DILocation(line: 65, column: 5, scope: !79)
!114 = !DILocation(line: 55, column: 30, scope: !115)
!115 = distinct !DILexicalBlock(scope: !105, file: !10, line: 54, column: 33)
!116 = !DILocation(line: 55, column: 23, scope: !115)
!117 = !{!118, !118, i64 0}
!118 = !{!"any pointer", !36, i64 0}
!119 = !DILocation(line: 55, column: 18, scope: !115)
!120 = !DILocation(line: 55, column: 9, scope: !115)
!121 = !DILocation(line: 55, column: 16, scope: !115)
!122 = distinct !{!122, !106, !123}
!123 = !DILocation(line: 56, column: 5, scope: !90)
!124 = !DILocation(line: 66, column: 1, scope: !79)

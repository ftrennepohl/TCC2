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
  %cmp = icmp sgt i32 %h, %l, !dbg !53
  br i1 %cmp, label %if.end, label %if.end17, !dbg !55

if.end:                                           ; preds = %entry
  %idxprom = sext i32 %l to i64, !dbg !56
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !56
  %0 = load i32, i32* %arrayidx, align 4, !dbg !56, !tbaa !34
  %idxprom1 = sext i32 %h to i64, !dbg !58
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %idxprom1, !dbg !58
  %1 = load i32, i32* %arrayidx2, align 4, !dbg !58, !tbaa !34
  %cmp3 = icmp sgt i32 %0, %1, !dbg !59
  br i1 %cmp3, label %if.then4, label %if.end9, !dbg !60

if.then4:                                         ; preds = %if.end
  call void @swap(i32* nonnull %arrayidx, i32* nonnull %arrayidx2), !dbg !61
  br label %if.end9, !dbg !63

if.end9:                                          ; preds = %if.then4, %if.end
  %sub = sub nsw i32 %h, %l, !dbg !64
  %cmp10 = icmp sgt i32 %sub, 1, !dbg !65
  br i1 %cmp10, label %if.then11, label %if.end17, !dbg !66

if.then11:                                        ; preds = %if.end9
  %add = add nsw i32 %sub, 1, !dbg !67
  %div = sdiv i32 %add, 3, !dbg !68
  call void @llvm.dbg.value(metadata i32 %div, metadata !49, metadata !DIExpression()), !dbg !69
  %sub14 = sub nsw i32 %h, %div, !dbg !70
  call void @stooge_sort(i32* %arr, i32 %l, i32 %sub14), !dbg !71
  %add15 = add nsw i32 %div, %l, !dbg !72
  call void @stooge_sort(i32* %arr, i32 %add15, i32 %h), !dbg !73
  call void @stooge_sort(i32* %arr, i32 %l, i32 %sub14), !dbg !74
  br label %if.end17, !dbg !75

if.end17:                                         ; preds = %entry, %if.then11, %if.end9
  ret void, !dbg !76
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !77 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !83, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i8** %argv, metadata !84, metadata !DIExpression()), !dbg !89
  %cmp = icmp slt i32 %argc, 2, !dbg !90
  br i1 %cmp, label %return, label %if.end, !dbg !92

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !93
  call void @llvm.dbg.value(metadata i32 %sub, metadata !85, metadata !DIExpression()), !dbg !89
  %conv = sext i32 %sub to i64, !dbg !94
  %mul = shl nsw i64 %conv, 2, !dbg !95
  %call = call i8* @malloc(i64 %mul), !dbg !96
  %0 = bitcast i8* %call to i32*, !dbg !97
  call void @llvm.dbg.value(metadata i32* %0, metadata !86, metadata !DIExpression()), !dbg !89
  %tobool = icmp eq i8* %call, null, !dbg !98
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !100

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !87, metadata !DIExpression()), !dbg !101
  %cmp325 = icmp sgt i32 %argc, 1, !dbg !102
  br i1 %cmp325, label %for.body.preheader, label %for.cond.cleanup, !dbg !104

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !104
  %wide.trip.count = zext i32 %1 to i64, !dbg !102
  br label %for.body, !dbg !104

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %sub8 = add nsw i32 %argc, -2, !dbg !105
  call void @stooge_sort(i32* nonnull %0, i32 0, i32 %sub8), !dbg !106
  %2 = load i32, i32* %0, align 4, !dbg !107, !tbaa !34
  store i32 %2, i32* @result, align 4, !dbg !108, !tbaa !34
  call void @free(i8* %call), !dbg !109
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !110
  br label %return, !dbg !111

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !87, metadata !DIExpression()), !dbg !101
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !112
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !114
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !114, !tbaa !115
  %call5 = call i32 @atoi(i8* %3), !dbg !117
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !118
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !119, !tbaa !34
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !87, metadata !DIExpression()), !dbg !101
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !102
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !104, !llvm.loop !120

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !89
  ret i32 %retval.1, !dbg !122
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
!56 = !DILocation(line: 33, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !42, file: !10, line: 33, column: 9)
!58 = !DILocation(line: 33, column: 18, scope: !57)
!59 = !DILocation(line: 33, column: 16, scope: !57)
!60 = !DILocation(line: 33, column: 9, scope: !42)
!61 = !DILocation(line: 34, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !57, file: !10, line: 33, column: 26)
!63 = !DILocation(line: 35, column: 5, scope: !62)
!64 = !DILocation(line: 37, column: 11, scope: !51)
!65 = !DILocation(line: 37, column: 19, scope: !51)
!66 = !DILocation(line: 37, column: 9, scope: !42)
!67 = !DILocation(line: 37, column: 15, scope: !51)
!68 = !DILocation(line: 38, column: 29, scope: !50)
!69 = !DILocation(line: 0, scope: !50)
!70 = !DILocation(line: 39, column: 31, scope: !50)
!71 = !DILocation(line: 39, column: 9, scope: !50)
!72 = !DILocation(line: 40, column: 28, scope: !50)
!73 = !DILocation(line: 40, column: 9, scope: !50)
!74 = !DILocation(line: 41, column: 9, scope: !50)
!75 = !DILocation(line: 42, column: 5, scope: !50)
!76 = !DILocation(line: 43, column: 1, scope: !42)
!77 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 45, type: !78, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !82)
!78 = !DISubroutineType(types: !79)
!79 = !{!7, !7, !80}
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!82 = !{!83, !84, !85, !86, !87}
!83 = !DILocalVariable(name: "argc", arg: 1, scope: !77, file: !10, line: 45, type: !7)
!84 = !DILocalVariable(name: "argv", arg: 2, scope: !77, file: !10, line: 45, type: !80)
!85 = !DILocalVariable(name: "n", scope: !77, file: !10, line: 50, type: !7)
!86 = !DILocalVariable(name: "arr", scope: !77, file: !10, line: 51, type: !6)
!87 = !DILocalVariable(name: "i", scope: !88, file: !10, line: 54, type: !7)
!88 = distinct !DILexicalBlock(scope: !77, file: !10, line: 54, column: 5)
!89 = !DILocation(line: 0, scope: !77)
!90 = !DILocation(line: 46, column: 14, scope: !91)
!91 = distinct !DILexicalBlock(scope: !77, file: !10, line: 46, column: 9)
!92 = !DILocation(line: 46, column: 9, scope: !77)
!93 = !DILocation(line: 50, column: 18, scope: !77)
!94 = !DILocation(line: 51, column: 30, scope: !77)
!95 = !DILocation(line: 51, column: 47, scope: !77)
!96 = !DILocation(line: 51, column: 23, scope: !77)
!97 = !DILocation(line: 51, column: 16, scope: !77)
!98 = !DILocation(line: 52, column: 10, scope: !99)
!99 = distinct !DILexicalBlock(scope: !77, file: !10, line: 52, column: 9)
!100 = !DILocation(line: 52, column: 9, scope: !77)
!101 = !DILocation(line: 0, scope: !88)
!102 = !DILocation(line: 54, column: 23, scope: !103)
!103 = distinct !DILexicalBlock(scope: !88, file: !10, line: 54, column: 5)
!104 = !DILocation(line: 54, column: 5, scope: !88)
!105 = !DILocation(line: 58, column: 27, scope: !77)
!106 = !DILocation(line: 58, column: 5, scope: !77)
!107 = !DILocation(line: 60, column: 14, scope: !77)
!108 = !DILocation(line: 60, column: 12, scope: !77)
!109 = !DILocation(line: 62, column: 5, scope: !77)
!110 = !DILocation(line: 64, column: 5, scope: !77)
!111 = !DILocation(line: 65, column: 5, scope: !77)
!112 = !DILocation(line: 55, column: 30, scope: !113)
!113 = distinct !DILexicalBlock(scope: !103, file: !10, line: 54, column: 33)
!114 = !DILocation(line: 55, column: 23, scope: !113)
!115 = !{!116, !116, i64 0}
!116 = !{!"any pointer", !36, i64 0}
!117 = !DILocation(line: 55, column: 18, scope: !113)
!118 = !DILocation(line: 55, column: 9, scope: !113)
!119 = !DILocation(line: 55, column: 16, scope: !113)
!120 = distinct !{!120, !104, !121}
!121 = !DILocation(line: 56, column: 5, scope: !88)
!122 = !DILocation(line: 66, column: 1, scope: !77)

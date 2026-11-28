; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !46
  %cmp = icmp slt i32 %argc, 2, !dbg !47
  br i1 %cmp, label %return, label %if.end, !dbg !49

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !50
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !46
  %conv = sext i32 %sub to i64, !dbg !51
  %mul = shl nsw i64 %conv, 2, !dbg !52
  %call = call i8* @malloc(i64 %mul), !dbg !53
  %0 = bitcast i8* %call to i32*, !dbg !54
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !46
  %tobool = icmp eq i8* %call, null, !dbg !55
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !57

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !58
  %cmp379 = icmp sgt i32 %argc, 1, !dbg !59
  br i1 %cmp379, label %for.body.preheader, label %do.body.preheader, !dbg !61

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !61
  %wide.trip.count = zext i32 %1 to i64, !dbg !59
  br label %for.body, !dbg !61

do.body.preheader:                                ; preds = %for.body, %for.cond.preheader
  %2 = add i32 %argc, -2, !dbg !62
  %3 = zext i32 %2 to i64, !dbg !62
  br label %do.body, !dbg !62

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv85 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next86, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv85, metadata !35, metadata !DIExpression()), !dbg !58
  %indvars.iv.next86 = add nuw nsw i64 %indvars.iv85, 1, !dbg !63
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next86, !dbg !65
  %4 = load i8*, i8** %arrayidx, align 8, !dbg !65, !tbaa !66
  %call5 = call i32 @atoi(i8* %4), !dbg !70
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv85, !dbg !71
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !72, !tbaa !73
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next86, metadata !35, metadata !DIExpression()), !dbg !58
  %exitcond87 = icmp eq i64 %indvars.iv.next86, %wide.trip.count, !dbg !59
  br i1 %exitcond87, label %do.body.preheader, label %for.body, !dbg !61, !llvm.loop !75

do.body:                                          ; preds = %do.body.preheader, %for.cond.cleanup13
  %indvars.iv83 = phi i64 [ %3, %do.body.preheader ], [ %indvars.iv.next84, %for.cond.cleanup13 ], !dbg !46
  %n.0 = phi i32 [ %sub, %do.body.preheader ], [ %sub10, %for.cond.cleanup13 ], !dbg !46
  call void @llvm.dbg.value(metadata i32 %n.0, metadata !33, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 0, metadata !38, metadata !DIExpression()), !dbg !77
  %sub10 = add nsw i32 %n.0, -1, !dbg !78
  %cmp1175 = icmp sgt i32 %n.0, 1, !dbg !79
  br i1 %cmp1175, label %for.body14, label %for.cond.cleanup13, !dbg !80

for.cond.cleanup13:                               ; preds = %for.inc34, %do.body
  %swapped.0.lcssa = phi i32 [ 0, %do.body ], [ %swapped.1, %for.inc34 ], !dbg !81
  call void @llvm.dbg.value(metadata i32 %swapped.0.lcssa, metadata !37, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 %sub10, metadata !33, metadata !DIExpression()), !dbg !46
  %tobool37 = icmp ne i32 %swapped.0.lcssa, 0, !dbg !82
  %cmp38 = icmp sgt i32 %n.0, 2, !dbg !83
  %5 = and i1 %cmp38, %tobool37, !dbg !83
  %indvars.iv.next84 = add nsw i64 %indvars.iv83, -1, !dbg !84
  br i1 %5, label %do.body, label %do.end, !dbg !84, !llvm.loop !85

for.body14:                                       ; preds = %do.body, %for.inc34
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.inc34 ], [ 0, %do.body ]
  %swapped.076 = phi i32 [ %swapped.1, %for.inc34 ], [ 0, %do.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !38, metadata !DIExpression()), !dbg !77
  call void @llvm.dbg.value(metadata i32 %swapped.076, metadata !37, metadata !DIExpression()), !dbg !46
  %arrayidx16 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !87
  %6 = load i32, i32* %arrayidx16, align 4, !dbg !87, !tbaa !73
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !88
  %arrayidx19 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next, !dbg !89
  %7 = load i32, i32* %arrayidx19, align 4, !dbg !89, !tbaa !73
  %cmp20 = icmp sgt i32 %6, %7, !dbg !90
  br i1 %cmp20, label %if.then22, label %for.inc34, !dbg !91

if.then22:                                        ; preds = %for.body14
  call void @llvm.dbg.value(metadata i32 %6, metadata !41, metadata !DIExpression()), !dbg !92
  store i32 %7, i32* %arrayidx16, align 4, !dbg !93, !tbaa !73
  store i32 %6, i32* %arrayidx19, align 4, !dbg !94, !tbaa !73
  call void @llvm.dbg.value(metadata i32 1, metadata !37, metadata !DIExpression()), !dbg !46
  br label %for.inc34, !dbg !95

for.inc34:                                        ; preds = %for.body14, %if.then22
  %swapped.1 = phi i32 [ 1, %if.then22 ], [ %swapped.076, %for.body14 ], !dbg !81
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !38, metadata !DIExpression()), !dbg !77
  call void @llvm.dbg.value(metadata i32 %swapped.1, metadata !37, metadata !DIExpression()), !dbg !46
  %exitcond = icmp eq i64 %indvars.iv.next, %indvars.iv83, !dbg !79
  br i1 %exitcond, label %for.cond.cleanup13, label %for.body14, !dbg !80, !llvm.loop !96

do.end:                                           ; preds = %for.cond.cleanup13
  %8 = load i32, i32* %0, align 4, !dbg !98, !tbaa !73
  store i32 %8, i32* @result, align 4, !dbg !99, !tbaa !73
  call void @free(i8* %call), !dbg !100
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !101
  br label %return

return:                                           ; preds = %do.end, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %do.end ], [ 1, %if.end ], !dbg !46
  ret i32 %retval.1, !dbg !102
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #3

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
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact")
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
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !26, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35, !37, !38, !41}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 21, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 21, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 27, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 30, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 34, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 34, column: 5)
!37 = !DILocalVariable(name: "swapped", scope: !25, file: !10, line: 39, type: !7)
!38 = !DILocalVariable(name: "i", scope: !39, file: !10, line: 42, type: !7)
!39 = distinct !DILexicalBlock(scope: !40, file: !10, line: 42, column: 9)
!40 = distinct !DILexicalBlock(scope: !25, file: !10, line: 40, column: 8)
!41 = !DILocalVariable(name: "tmp", scope: !42, file: !10, line: 44, type: !7)
!42 = distinct !DILexicalBlock(scope: !43, file: !10, line: 43, column: 40)
!43 = distinct !DILexicalBlock(scope: !44, file: !10, line: 43, column: 17)
!44 = distinct !DILexicalBlock(scope: !45, file: !10, line: 42, column: 41)
!45 = distinct !DILexicalBlock(scope: !39, file: !10, line: 42, column: 9)
!46 = !DILocation(line: 0, scope: !25)
!47 = !DILocation(line: 23, column: 14, scope: !48)
!48 = distinct !DILexicalBlock(scope: !25, file: !10, line: 23, column: 9)
!49 = !DILocation(line: 23, column: 9, scope: !25)
!50 = !DILocation(line: 27, column: 18, scope: !25)
!51 = !DILocation(line: 30, column: 31, scope: !25)
!52 = !DILocation(line: 30, column: 48, scope: !25)
!53 = !DILocation(line: 30, column: 24, scope: !25)
!54 = !DILocation(line: 30, column: 17, scope: !25)
!55 = !DILocation(line: 31, column: 10, scope: !56)
!56 = distinct !DILexicalBlock(scope: !25, file: !10, line: 31, column: 9)
!57 = !DILocation(line: 31, column: 9, scope: !25)
!58 = !DILocation(line: 0, scope: !36)
!59 = !DILocation(line: 34, column: 23, scope: !60)
!60 = distinct !DILexicalBlock(scope: !36, file: !10, line: 34, column: 5)
!61 = !DILocation(line: 34, column: 5, scope: !36)
!62 = !DILocation(line: 40, column: 5, scope: !25)
!63 = !DILocation(line: 35, column: 31, scope: !64)
!64 = distinct !DILexicalBlock(scope: !60, file: !10, line: 34, column: 33)
!65 = !DILocation(line: 35, column: 24, scope: !64)
!66 = !{!67, !67, i64 0}
!67 = !{!"any pointer", !68, i64 0}
!68 = !{!"omnipotent char", !69, i64 0}
!69 = !{!"Simple C/C++ TBAA"}
!70 = !DILocation(line: 35, column: 19, scope: !64)
!71 = !DILocation(line: 35, column: 9, scope: !64)
!72 = !DILocation(line: 35, column: 17, scope: !64)
!73 = !{!74, !74, i64 0}
!74 = !{!"int", !68, i64 0}
!75 = distinct !{!75, !61, !76}
!76 = !DILocation(line: 36, column: 5, scope: !36)
!77 = !DILocation(line: 0, scope: !39)
!78 = !DILocation(line: 42, column: 31, scope: !45)
!79 = !DILocation(line: 42, column: 27, scope: !45)
!80 = !DILocation(line: 42, column: 9, scope: !39)
!81 = !DILocation(line: 0, scope: !40)
!82 = !DILocation(line: 53, column: 14, scope: !25)
!83 = !DILocation(line: 53, column: 22, scope: !25)
!84 = !DILocation(line: 53, column: 5, scope: !40)
!85 = distinct !{!85, !62, !86}
!86 = !DILocation(line: 53, column: 30, scope: !25)
!87 = !DILocation(line: 43, column: 17, scope: !43)
!88 = !DILocation(line: 43, column: 34, scope: !43)
!89 = !DILocation(line: 43, column: 27, scope: !43)
!90 = !DILocation(line: 43, column: 25, scope: !43)
!91 = !DILocation(line: 43, column: 17, scope: !44)
!92 = !DILocation(line: 0, scope: !42)
!93 = !DILocation(line: 45, column: 29, scope: !42)
!94 = !DILocation(line: 46, column: 29, scope: !42)
!95 = !DILocation(line: 48, column: 13, scope: !42)
!96 = distinct !{!96, !80, !97}
!97 = !DILocation(line: 49, column: 9, scope: !39)
!98 = !DILocation(line: 56, column: 14, scope: !25)
!99 = !DILocation(line: 56, column: 12, scope: !25)
!100 = !DILocation(line: 58, column: 5, scope: !25)
!101 = !DILocation(line: 60, column: 5, scope: !25)
!102 = !DILocation(line: 62, column: 1, scope: !25)

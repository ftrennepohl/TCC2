; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !38
  %cmp = icmp slt i32 %argc, 2, !dbg !39
  br i1 %cmp, label %return, label %if.end, !dbg !41

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !42
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !38
  %conv = sext i32 %sub to i64, !dbg !43
  %mul = shl nsw i64 %conv, 2, !dbg !44
  %call = call i8* @malloc(i64 %mul), !dbg !45
  %0 = bitcast i8* %call to i32*, !dbg !46
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !38
  %tobool = icmp eq i8* %call, null, !dbg !47
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !49

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !50
  %cmp357 = icmp sgt i32 %argc, 1, !dbg !51
  br i1 %cmp357, label %for.body.preheader, label %while.cond.preheader, !dbg !53

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !53
  %wide.trip.count = zext i32 %1 to i64, !dbg !51
  br label %for.body, !dbg !53

while.cond.preheader:                             ; preds = %for.body, %for.cond.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !38
  %cmp854 = icmp sgt i32 %argc, 1, !dbg !54
  br i1 %cmp854, label %while.body, label %while.end, !dbg !55

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !35, metadata !DIExpression()), !dbg !50
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !56
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !58
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !58, !tbaa !59
  %call5 = call i32 @atoi(i8* %2), !dbg !63
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !64
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !65, !tbaa !66
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !35, metadata !DIExpression()), !dbg !50
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !51
  br i1 %exitcond, label %while.cond.preheader, label %for.body, !dbg !53, !llvm.loop !68

while.body:                                       ; preds = %while.cond.preheader, %if.end26
  %index.055 = phi i32 [ %index.1, %if.end26 ], [ 0, %while.cond.preheader ]
  call void @llvm.dbg.value(metadata i32 %index.055, metadata !37, metadata !DIExpression()), !dbg !38
  %cmp10 = icmp eq i32 %index.055, 0, !dbg !70
  br i1 %cmp10, label %if.then19, label %lor.lhs.false, !dbg !73

lor.lhs.false:                                    ; preds = %while.body
  %idxprom12 = sext i32 %index.055 to i64, !dbg !74
  %arrayidx13 = getelementptr inbounds i32, i32* %0, i64 %idxprom12, !dbg !74
  %3 = load i32, i32* %arrayidx13, align 4, !dbg !74, !tbaa !66
  %sub14 = add nsw i32 %index.055, -1, !dbg !75
  %idxprom15 = sext i32 %sub14 to i64, !dbg !76
  %arrayidx16 = getelementptr inbounds i32, i32* %0, i64 %idxprom15, !dbg !76
  %4 = load i32, i32* %arrayidx16, align 4, !dbg !76, !tbaa !66
  %cmp17 = icmp slt i32 %3, %4, !dbg !77
  br i1 %cmp17, label %if.else, label %if.then19, !dbg !78

if.then19:                                        ; preds = %lor.lhs.false, %while.body
  %inc20 = add nsw i32 %index.055, 1, !dbg !79
  call void @llvm.dbg.value(metadata i32 %inc20, metadata !37, metadata !DIExpression()), !dbg !38
  br label %if.end26, !dbg !81

if.else:                                          ; preds = %lor.lhs.false
  call fastcc void @swap(i32* nonnull %arrayidx13, i32* nonnull %arrayidx16), !dbg !82
  call void @llvm.dbg.value(metadata i32 %sub14, metadata !37, metadata !DIExpression()), !dbg !38
  br label %if.end26

if.end26:                                         ; preds = %if.else, %if.then19
  %index.1 = phi i32 [ %inc20, %if.then19 ], [ %sub14, %if.else ], !dbg !84
  call void @llvm.dbg.value(metadata i32 %index.1, metadata !37, metadata !DIExpression()), !dbg !38
  %cmp8 = icmp slt i32 %index.1, %sub, !dbg !54
  br i1 %cmp8, label %while.body, label %while.end, !dbg !55, !llvm.loop !85

while.end:                                        ; preds = %if.end26, %while.cond.preheader
  %5 = load i32, i32* %0, align 4, !dbg !87, !tbaa !66
  store i32 %5, i32* @result, align 4, !dbg !88, !tbaa !66
  call void @free(i8* %call), !dbg !89
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !90
  br label %return

return:                                           ; preds = %while.end, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %while.end ], [ 1, %if.end ], !dbg !38
  ret i32 %retval.1, !dbg !91
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: inlinehint nofree norecurse nounwind uwtable
define internal fastcc void @swap(i32* nocapture %a, i32* nocapture %b) unnamed_addr #3 !dbg !92 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !96, metadata !DIExpression()), !dbg !99
  call void @llvm.dbg.value(metadata i32* %b, metadata !97, metadata !DIExpression()), !dbg !99
  %0 = load i32, i32* %a, align 4, !dbg !100, !tbaa !66
  call void @llvm.dbg.value(metadata i32 %0, metadata !98, metadata !DIExpression()), !dbg !99
  %1 = load i32, i32* %b, align 4, !dbg !101, !tbaa !66
  store i32 %1, i32* %a, align 4, !dbg !102, !tbaa !66
  store i32 %0, i32* %b, align 4, !dbg !103, !tbaa !66
  ret void, !dbg !104
}

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #5

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #6

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { inlinehint nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind readnone speculatable willreturn }
attributes #6 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/gnome_sort.c", directory: "/CC-Artifact")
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
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 28, type: !26, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35, !37}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 28, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 28, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 34, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 37, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 41, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 41, column: 5)
!37 = !DILocalVariable(name: "index", scope: !25, file: !10, line: 46, type: !7)
!38 = !DILocation(line: 0, scope: !25)
!39 = !DILocation(line: 30, column: 14, scope: !40)
!40 = distinct !DILexicalBlock(scope: !25, file: !10, line: 30, column: 9)
!41 = !DILocation(line: 30, column: 9, scope: !25)
!42 = !DILocation(line: 34, column: 18, scope: !25)
!43 = !DILocation(line: 37, column: 31, scope: !25)
!44 = !DILocation(line: 37, column: 48, scope: !25)
!45 = !DILocation(line: 37, column: 24, scope: !25)
!46 = !DILocation(line: 37, column: 17, scope: !25)
!47 = !DILocation(line: 38, column: 10, scope: !48)
!48 = distinct !DILexicalBlock(scope: !25, file: !10, line: 38, column: 9)
!49 = !DILocation(line: 38, column: 9, scope: !25)
!50 = !DILocation(line: 0, scope: !36)
!51 = !DILocation(line: 41, column: 23, scope: !52)
!52 = distinct !DILexicalBlock(scope: !36, file: !10, line: 41, column: 5)
!53 = !DILocation(line: 41, column: 5, scope: !36)
!54 = !DILocation(line: 47, column: 18, scope: !25)
!55 = !DILocation(line: 47, column: 5, scope: !25)
!56 = !DILocation(line: 42, column: 31, scope: !57)
!57 = distinct !DILexicalBlock(scope: !52, file: !10, line: 41, column: 33)
!58 = !DILocation(line: 42, column: 24, scope: !57)
!59 = !{!60, !60, i64 0}
!60 = !{!"any pointer", !61, i64 0}
!61 = !{!"omnipotent char", !62, i64 0}
!62 = !{!"Simple C/C++ TBAA"}
!63 = !DILocation(line: 42, column: 19, scope: !57)
!64 = !DILocation(line: 42, column: 9, scope: !57)
!65 = !DILocation(line: 42, column: 17, scope: !57)
!66 = !{!67, !67, i64 0}
!67 = !{!"int", !61, i64 0}
!68 = distinct !{!68, !53, !69}
!69 = !DILocation(line: 43, column: 5, scope: !36)
!70 = !DILocation(line: 48, column: 19, scope: !71)
!71 = distinct !DILexicalBlock(scope: !72, file: !10, line: 48, column: 13)
!72 = distinct !DILexicalBlock(scope: !25, file: !10, line: 47, column: 23)
!73 = !DILocation(line: 48, column: 24, scope: !71)
!74 = !DILocation(line: 48, column: 27, scope: !71)
!75 = !DILocation(line: 48, column: 53, scope: !71)
!76 = !DILocation(line: 48, column: 42, scope: !71)
!77 = !DILocation(line: 48, column: 39, scope: !71)
!78 = !DILocation(line: 48, column: 13, scope: !72)
!79 = !DILocation(line: 49, column: 13, scope: !80)
!80 = distinct !DILexicalBlock(scope: !71, file: !10, line: 48, column: 59)
!81 = !DILocation(line: 50, column: 9, scope: !80)
!82 = !DILocation(line: 51, column: 13, scope: !83)
!83 = distinct !DILexicalBlock(scope: !71, file: !10, line: 50, column: 16)
!84 = !DILocation(line: 0, scope: !71)
!85 = distinct !{!85, !55, !86}
!86 = !DILocation(line: 54, column: 5, scope: !25)
!87 = !DILocation(line: 57, column: 14, scope: !25)
!88 = !DILocation(line: 57, column: 12, scope: !25)
!89 = !DILocation(line: 59, column: 5, scope: !25)
!90 = !DILocation(line: 61, column: 5, scope: !25)
!91 = !DILocation(line: 63, column: 1, scope: !25)
!92 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 21, type: !93, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !95)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !6, !6}
!95 = !{!96, !97, !98}
!96 = !DILocalVariable(name: "a", arg: 1, scope: !92, file: !10, line: 21, type: !6)
!97 = !DILocalVariable(name: "b", arg: 2, scope: !92, file: !10, line: 21, type: !6)
!98 = !DILocalVariable(name: "tmp", scope: !92, file: !10, line: 23, type: !7)
!99 = !DILocation(line: 0, scope: !92)
!100 = !DILocation(line: 23, column: 15, scope: !92)
!101 = !DILocation(line: 24, column: 10, scope: !92)
!102 = !DILocation(line: 24, column: 8, scope: !92)
!103 = !DILocation(line: 25, column: 8, scope: !92)
!104 = !DILocation(line: 26, column: 1, scope: !92)

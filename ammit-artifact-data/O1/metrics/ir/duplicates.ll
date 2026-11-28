; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/duplicates.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/duplicates.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !43
  %cmp = icmp slt i32 %argc, 2, !dbg !44
  br i1 %cmp, label %return, label %if.end, !dbg !46

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !47
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !43
  %conv = sext i32 %sub to i64, !dbg !48
  %mul = shl nsw i64 %conv, 2, !dbg !49
  %call = call i8* @malloc(i64 %mul), !dbg !50
  %0 = bitcast i8* %call to i32*, !dbg !51
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !43
  %tobool = icmp eq i8* %call, null, !dbg !52
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !54

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !55
  %cmp368 = icmp sgt i32 %argc, 1, !dbg !56
  br i1 %cmp368, label %for.body.preheader, label %for.cond9.preheader, !dbg !58

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !58
  %wide.trip.count78 = zext i32 %1 to i64, !dbg !56
  br label %for.body, !dbg !58

for.cond9.preheader:                              ; preds = %for.body, %for.cond.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 0, metadata !36, metadata !DIExpression()), !dbg !43
  %cmp1065 = icmp sgt i32 %argc, 1, !dbg !60
  br i1 %cmp1065, label %for.body13.preheader, label %for.cond.cleanup12, !dbg !61

for.body13.preheader:                             ; preds = %for.cond9.preheader
  %2 = add i32 %argc, -1, !dbg !61
  %3 = sext i32 %sub to i64, !dbg !61
  %wide.trip.count74 = zext i32 %2 to i64, !dbg !60
  br label %for.body13, !dbg !61

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv76 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next77, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv76, metadata !34, metadata !DIExpression()), !dbg !55
  %indvars.iv.next77 = add nuw nsw i64 %indvars.iv76, 1, !dbg !62
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next77, !dbg !64
  %4 = load i8*, i8** %arrayidx, align 8, !dbg !64, !tbaa !65
  %call5 = call i32 @atoi(i8* %4), !dbg !69
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv76, !dbg !70
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !71, !tbaa !72
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next77, metadata !34, metadata !DIExpression()), !dbg !55
  %exitcond79 = icmp eq i64 %indvars.iv.next77, %wide.trip.count78, !dbg !56
  br i1 %exitcond79, label %for.cond9.preheader, label %for.body, !dbg !58, !llvm.loop !74

for.cond.cleanup12:                               ; preds = %cleanup, %for.cond9.preheader
  %duplicates.0.lcssa = phi i32 [ 0, %for.cond9.preheader ], [ %duplicates.1, %cleanup ], !dbg !43
  call void @llvm.dbg.value(metadata i32 %duplicates.0.lcssa, metadata !36, metadata !DIExpression()), !dbg !43
  store i32 %duplicates.0.lcssa, i32* @result, align 4, !dbg !76, !tbaa !72
  call void @free(i8* %call), !dbg !77
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !78
  br label %return

for.body13:                                       ; preds = %cleanup, %for.body13.preheader
  %indvars.iv72 = phi i64 [ 0, %for.body13.preheader ], [ %indvars.iv.next73, %cleanup ]
  %indvars.iv = phi i64 [ 1, %for.body13.preheader ], [ %indvars.iv.next, %cleanup ]
  %duplicates.066 = phi i32 [ 0, %for.body13.preheader ], [ %duplicates.1, %cleanup ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv72, metadata !37, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %duplicates.066, metadata !36, metadata !DIExpression()), !dbg !43
  %indvars.iv.next73 = add nuw nsw i64 %indvars.iv72, 1, !dbg !79
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next73, metadata !39, metadata !DIExpression()), !dbg !80
  %cmp1663 = icmp slt i64 %indvars.iv.next73, %3, !dbg !81
  br i1 %cmp1663, label %for.body19.lr.ph, label %cleanup, !dbg !83

for.body19.lr.ph:                                 ; preds = %for.body13
  %arrayidx21 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv72, !dbg !84
  %5 = load i32, i32* %arrayidx21, align 4, !dbg !84, !tbaa !72
  %wide.trip.count = zext i32 %2 to i64, !dbg !81
  br label %for.body19, !dbg !83

for.cond15:                                       ; preds = %for.body19
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71, metadata !39, metadata !DIExpression()), !dbg !80
  %exitcond = icmp eq i64 %indvars.iv.next71, %wide.trip.count, !dbg !81
  br i1 %exitcond, label %cleanup, label %for.body19, !dbg !83, !llvm.loop !87

for.body19:                                       ; preds = %for.cond15, %for.body19.lr.ph
  %indvars.iv70 = phi i64 [ %indvars.iv, %for.body19.lr.ph ], [ %indvars.iv.next71, %for.cond15 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv70, metadata !39, metadata !DIExpression()), !dbg !80
  %arrayidx23 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv70, !dbg !89
  %6 = load i32, i32* %arrayidx23, align 4, !dbg !89, !tbaa !72
  %cmp24 = icmp eq i32 %5, %6, !dbg !90
  %indvars.iv.next71 = add nuw nsw i64 %indvars.iv70, 1, !dbg !91
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71, metadata !39, metadata !DIExpression()), !dbg !80
  br i1 %cmp24, label %if.then26, label %for.cond15, !dbg !92

if.then26:                                        ; preds = %for.body19
  %inc27 = add nsw i32 %duplicates.066, 1, !dbg !93
  call void @llvm.dbg.value(metadata i32 %inc27, metadata !36, metadata !DIExpression()), !dbg !43
  br label %cleanup, !dbg !95

cleanup:                                          ; preds = %for.cond15, %for.body13, %if.then26
  %duplicates.1 = phi i32 [ %inc27, %if.then26 ], [ %duplicates.066, %for.body13 ], [ %duplicates.066, %for.cond15 ], !dbg !43
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next73, metadata !37, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %duplicates.1, metadata !36, metadata !DIExpression()), !dbg !43
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !61
  %exitcond75 = icmp eq i64 %indvars.iv.next73, %wide.trip.count74, !dbg !60
  br i1 %exitcond75, label %for.cond.cleanup12, label %for.body13, !dbg !61, !llvm.loop !96

return:                                           ; preds = %for.cond.cleanup12, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup12 ], [ 1, %if.end ], !dbg !43
  ret i32 %retval.1, !dbg !98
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/duplicates.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 20, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/duplicates.c", directory: "/CC-Artifact")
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
!29 = !{!30, !31, !32, !33, !34, !36, !37, !39}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 24, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 24, type: !27)
!32 = !DILocalVariable(name: "count", scope: !24, file: !9, line: 29, type: !7)
!33 = !DILocalVariable(name: "values", scope: !24, file: !9, line: 30, type: !6)
!34 = !DILocalVariable(name: "i", scope: !35, file: !9, line: 36, type: !7)
!35 = distinct !DILexicalBlock(scope: !24, file: !9, line: 36, column: 5)
!36 = !DILocalVariable(name: "duplicates", scope: !24, file: !9, line: 40, type: !7)
!37 = !DILocalVariable(name: "i", scope: !38, file: !9, line: 43, type: !7)
!38 = distinct !DILexicalBlock(scope: !24, file: !9, line: 43, column: 5)
!39 = !DILocalVariable(name: "j", scope: !40, file: !9, line: 44, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !9, line: 44, column: 9)
!41 = distinct !DILexicalBlock(scope: !42, file: !9, line: 43, column: 37)
!42 = distinct !DILexicalBlock(scope: !38, file: !9, line: 43, column: 5)
!43 = !DILocation(line: 0, scope: !24)
!44 = !DILocation(line: 25, column: 14, scope: !45)
!45 = distinct !DILexicalBlock(scope: !24, file: !9, line: 25, column: 9)
!46 = !DILocation(line: 25, column: 9, scope: !24)
!47 = !DILocation(line: 29, column: 22, scope: !24)
!48 = !DILocation(line: 30, column: 33, scope: !24)
!49 = !DILocation(line: 30, column: 39, scope: !24)
!50 = !DILocation(line: 30, column: 26, scope: !24)
!51 = !DILocation(line: 30, column: 19, scope: !24)
!52 = !DILocation(line: 31, column: 10, scope: !53)
!53 = distinct !DILexicalBlock(scope: !24, file: !9, line: 31, column: 9)
!54 = !DILocation(line: 31, column: 9, scope: !24)
!55 = !DILocation(line: 0, scope: !35)
!56 = !DILocation(line: 36, column: 23, scope: !57)
!57 = distinct !DILexicalBlock(scope: !35, file: !9, line: 36, column: 5)
!58 = !DILocation(line: 36, column: 5, scope: !35)
!59 = !DILocation(line: 0, scope: !38)
!60 = !DILocation(line: 43, column: 23, scope: !42)
!61 = !DILocation(line: 43, column: 5, scope: !38)
!62 = !DILocation(line: 37, column: 33, scope: !63)
!63 = distinct !DILexicalBlock(scope: !57, file: !9, line: 36, column: 37)
!64 = !DILocation(line: 37, column: 26, scope: !63)
!65 = !{!66, !66, i64 0}
!66 = !{!"any pointer", !67, i64 0}
!67 = !{!"omnipotent char", !68, i64 0}
!68 = !{!"Simple C/C++ TBAA"}
!69 = !DILocation(line: 37, column: 21, scope: !63)
!70 = !DILocation(line: 37, column: 9, scope: !63)
!71 = !DILocation(line: 37, column: 19, scope: !63)
!72 = !{!73, !73, i64 0}
!73 = !{!"int", !67, i64 0}
!74 = distinct !{!74, !58, !75}
!75 = !DILocation(line: 38, column: 5, scope: !35)
!76 = !DILocation(line: 52, column: 12, scope: !24)
!77 = !DILocation(line: 54, column: 5, scope: !24)
!78 = !DILocation(line: 56, column: 5, scope: !24)
!79 = !DILocation(line: 44, column: 24, scope: !40)
!80 = !DILocation(line: 0, scope: !40)
!81 = !DILocation(line: 44, column: 31, scope: !82)
!82 = distinct !DILexicalBlock(scope: !40, file: !9, line: 44, column: 9)
!83 = !DILocation(line: 44, column: 9, scope: !40)
!84 = !DILocation(line: 0, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !9, line: 45, column: 17)
!86 = distinct !DILexicalBlock(scope: !82, file: !9, line: 44, column: 45)
!87 = distinct !{!87, !83, !88}
!88 = !DILocation(line: 49, column: 9, scope: !40)
!89 = !DILocation(line: 45, column: 30, scope: !85)
!90 = !DILocation(line: 45, column: 27, scope: !85)
!91 = !DILocation(line: 44, column: 40, scope: !82)
!92 = !DILocation(line: 45, column: 17, scope: !86)
!93 = !DILocation(line: 46, column: 27, scope: !94)
!94 = distinct !DILexicalBlock(scope: !85, file: !9, line: 45, column: 41)
!95 = !DILocation(line: 47, column: 17, scope: !94)
!96 = distinct !{!96, !61, !97}
!97 = !DILocation(line: 50, column: 5, scope: !38)
!98 = !DILocation(line: 59, column: 1, scope: !24)

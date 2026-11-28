; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !46
  %cmp = icmp slt i32 %argc, 2, !dbg !47
  br i1 %cmp, label %return, label %if.end, !dbg !49

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !50
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !46
  %conv = sext i32 %sub to i64, !dbg !51
  %mul = shl nsw i64 %conv, 2, !dbg !52
  %call = call i8* @malloc(i64 %mul), !dbg !53
  %0 = bitcast i8* %call to i32*, !dbg !54
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !46
  %call3 = call i8* @malloc(i64 %mul), !dbg !55
  %1 = bitcast i8* %call3 to i32*, !dbg !56
  call void @llvm.dbg.value(metadata i32* %1, metadata !34, metadata !DIExpression()), !dbg !46
  %tobool = icmp ne i8* %call, null, !dbg !57
  %tobool4 = icmp ne i8* %call3, null, !dbg !59
  %or.cond = and i1 %tobool, %tobool4, !dbg !60
  br i1 %or.cond, label %for.cond.preheader, label %return, !dbg !60

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !61
  %cmp7121 = icmp sgt i32 %argc, 1, !dbg !62
  br i1 %cmp7121, label %for.body.preheader, label %for.cond15.preheader, !dbg !64

for.body.preheader:                               ; preds = %for.cond.preheader
  %2 = add i32 %argc, -1, !dbg !64
  %wide.trip.count133 = zext i32 %2 to i64, !dbg !62
  br label %for.body, !dbg !64

for.cond15.preheader:                             ; preds = %for.body, %for.cond.preheader
  call void @llvm.dbg.value(metadata i32 1, metadata !37, metadata !DIExpression()), !dbg !65
  %cmp16119 = icmp sgt i32 %argc, 2, !dbg !66
  br i1 %cmp16119, label %for.cond20.preheader.preheader, label %for.cond52.preheader, !dbg !67

for.cond20.preheader.preheader:                   ; preds = %for.cond15.preheader
  %3 = add i32 %argc, -1, !dbg !67
  %wide.trip.count129 = zext i32 %3 to i64, !dbg !66
  br label %for.cond20.preheader, !dbg !67

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv131 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next132, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv131, metadata !35, metadata !DIExpression()), !dbg !61
  %indvars.iv.next132 = add nuw nsw i64 %indvars.iv131, 1, !dbg !68
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next132, !dbg !70
  %4 = load i8*, i8** %arrayidx, align 8, !dbg !70, !tbaa !71
  %call9 = call i32 @atoi(i8* %4), !dbg !75
  %arrayidx11 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv131, !dbg !76
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !77, !tbaa !78
  %arrayidx13 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv131, !dbg !80
  store i32 1, i32* %arrayidx13, align 4, !dbg !81, !tbaa !78
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next132, metadata !35, metadata !DIExpression()), !dbg !61
  %exitcond134 = icmp eq i64 %indvars.iv.next132, %wide.trip.count133, !dbg !62
  br i1 %exitcond134, label %for.cond15.preheader, label %for.body, !dbg !64, !llvm.loop !82

for.cond20.preheader:                             ; preds = %for.cond.cleanup23, %for.cond20.preheader.preheader
  %indvars.iv127 = phi i64 [ 1, %for.cond20.preheader.preheader ], [ %indvars.iv.next128, %for.cond.cleanup23 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv127, metadata !37, metadata !DIExpression()), !dbg !65
  call void @llvm.dbg.value(metadata i32 0, metadata !39, metadata !DIExpression()), !dbg !84
  %arrayidx26 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv127, !dbg !85
  %5 = load i32, i32* %arrayidx26, align 4, !dbg !85, !tbaa !78
  %arrayidx32 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv127, !dbg !85
  br label %for.body24, !dbg !89

for.cond52.preheader:                             ; preds = %for.cond.cleanup23, %for.cond15.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !44, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.value(metadata i32 0, metadata !43, metadata !DIExpression()), !dbg !46
  %cmp53115 = icmp sgt i32 %argc, 1, !dbg !91
  br i1 %cmp53115, label %for.body56.preheader, label %for.cond.cleanup55, !dbg !93

for.body56.preheader:                             ; preds = %for.cond52.preheader
  %6 = add i32 %argc, -1, !dbg !93
  %wide.trip.count = zext i32 %6 to i64, !dbg !91
  br label %for.body56, !dbg !93

for.cond.cleanup23:                               ; preds = %for.inc45
  %indvars.iv.next128 = add nuw nsw i64 %indvars.iv127, 1, !dbg !94
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next128, metadata !37, metadata !DIExpression()), !dbg !65
  %exitcond130 = icmp eq i64 %indvars.iv.next128, %wide.trip.count129, !dbg !66
  br i1 %exitcond130, label %for.cond52.preheader, label %for.cond20.preheader, !dbg !67, !llvm.loop !95

for.body24:                                       ; preds = %for.inc45, %for.cond20.preheader
  %indvars.iv123 = phi i64 [ 0, %for.cond20.preheader ], [ %indvars.iv.next124, %for.inc45 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv123, metadata !39, metadata !DIExpression()), !dbg !84
  %arrayidx28 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv123, !dbg !97
  %7 = load i32, i32* %arrayidx28, align 4, !dbg !97, !tbaa !78
  %cmp29 = icmp slt i32 %5, %7, !dbg !98
  br i1 %cmp29, label %land.lhs.true, label %for.inc45, !dbg !99

land.lhs.true:                                    ; preds = %for.body24
  %8 = load i32, i32* %arrayidx32, align 4, !dbg !100, !tbaa !78
  %arrayidx34 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv123, !dbg !101
  %9 = load i32, i32* %arrayidx34, align 4, !dbg !101, !tbaa !78
  %cmp36 = icmp sgt i32 %8, %9, !dbg !102
  br i1 %cmp36, label %for.inc45, label %if.then38, !dbg !103

if.then38:                                        ; preds = %land.lhs.true
  %add35 = add nsw i32 %9, 1, !dbg !104
  store i32 %add35, i32* %arrayidx32, align 4, !dbg !105, !tbaa !78
  br label %for.inc45, !dbg !107

for.inc45:                                        ; preds = %land.lhs.true, %for.body24, %if.then38
  %indvars.iv.next124 = add nuw nsw i64 %indvars.iv123, 1, !dbg !108
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next124, metadata !39, metadata !DIExpression()), !dbg !84
  %exitcond126 = icmp eq i64 %indvars.iv.next124, %indvars.iv127, !dbg !109
  br i1 %exitcond126, label %for.cond.cleanup23, label %for.body24, !dbg !89, !llvm.loop !110

for.cond.cleanup55:                               ; preds = %for.body56, %for.cond52.preheader
  %max_len.0.lcssa = phi i32 [ 0, %for.cond52.preheader ], [ %spec.select, %for.body56 ], !dbg !46
  call void @llvm.dbg.value(metadata i32 %max_len.0.lcssa, metadata !43, metadata !DIExpression()), !dbg !46
  store i32 %max_len.0.lcssa, i32* @result, align 4, !dbg !112, !tbaa !78
  call void @free(i8* %call), !dbg !113
  call void @free(i8* %call3), !dbg !114
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !115
  br label %return

for.body56:                                       ; preds = %for.body56, %for.body56.preheader
  %indvars.iv = phi i64 [ 0, %for.body56.preheader ], [ %indvars.iv.next, %for.body56 ]
  %max_len.0116 = phi i32 [ 0, %for.body56.preheader ], [ %spec.select, %for.body56 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !44, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.value(metadata i32 %max_len.0116, metadata !43, metadata !DIExpression()), !dbg !46
  %arrayidx58 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv, !dbg !116
  %10 = load i32, i32* %arrayidx58, align 4, !dbg !116, !tbaa !78
  %cmp59 = icmp sgt i32 %10, %max_len.0116, !dbg !119
  %spec.select = select i1 %cmp59, i32 %10, i32 %max_len.0116, !dbg !120
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !43, metadata !DIExpression()), !dbg !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !121
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !44, metadata !DIExpression()), !dbg !90
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !91
  br i1 %exitcond, label %for.cond.cleanup55, label %for.body56, !dbg !93, !llvm.loop !122

return:                                           ; preds = %for.cond.cleanup55, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup55 ], [ 1, %if.end ], !dbg !46
  ret i32 %retval.1, !dbg !124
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 21, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/lds.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 23, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !25, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !29)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!29 = !{!30, !31, !32, !33, !34, !35, !37, !39, !43, !44}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 25, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 25, type: !27)
!32 = !DILocalVariable(name: "n", scope: !24, file: !9, line: 30, type: !7)
!33 = !DILocalVariable(name: "arr", scope: !24, file: !9, line: 31, type: !6)
!34 = !DILocalVariable(name: "lds", scope: !24, file: !9, line: 32, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !9, line: 37, type: !7)
!36 = distinct !DILexicalBlock(scope: !24, file: !9, line: 37, column: 5)
!37 = !DILocalVariable(name: "i", scope: !38, file: !9, line: 42, type: !7)
!38 = distinct !DILexicalBlock(scope: !24, file: !9, line: 42, column: 5)
!39 = !DILocalVariable(name: "j", scope: !40, file: !9, line: 43, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !9, line: 43, column: 9)
!41 = distinct !DILexicalBlock(scope: !42, file: !9, line: 42, column: 33)
!42 = distinct !DILexicalBlock(scope: !38, file: !9, line: 42, column: 5)
!43 = !DILocalVariable(name: "max_len", scope: !24, file: !9, line: 50, type: !7)
!44 = !DILocalVariable(name: "i", scope: !45, file: !9, line: 51, type: !7)
!45 = distinct !DILexicalBlock(scope: !24, file: !9, line: 51, column: 5)
!46 = !DILocation(line: 0, scope: !24)
!47 = !DILocation(line: 26, column: 14, scope: !48)
!48 = distinct !DILexicalBlock(scope: !24, file: !9, line: 26, column: 9)
!49 = !DILocation(line: 26, column: 9, scope: !24)
!50 = !DILocation(line: 30, column: 18, scope: !24)
!51 = !DILocation(line: 31, column: 30, scope: !24)
!52 = !DILocation(line: 31, column: 32, scope: !24)
!53 = !DILocation(line: 31, column: 23, scope: !24)
!54 = !DILocation(line: 31, column: 16, scope: !24)
!55 = !DILocation(line: 32, column: 23, scope: !24)
!56 = !DILocation(line: 32, column: 16, scope: !24)
!57 = !DILocation(line: 33, column: 10, scope: !58)
!58 = distinct !DILexicalBlock(scope: !24, file: !9, line: 33, column: 9)
!59 = !DILocation(line: 33, column: 18, scope: !58)
!60 = !DILocation(line: 33, column: 14, scope: !58)
!61 = !DILocation(line: 0, scope: !36)
!62 = !DILocation(line: 37, column: 23, scope: !63)
!63 = distinct !DILexicalBlock(scope: !36, file: !9, line: 37, column: 5)
!64 = !DILocation(line: 37, column: 5, scope: !36)
!65 = !DILocation(line: 0, scope: !38)
!66 = !DILocation(line: 42, column: 23, scope: !42)
!67 = !DILocation(line: 42, column: 5, scope: !38)
!68 = !DILocation(line: 38, column: 30, scope: !69)
!69 = distinct !DILexicalBlock(scope: !63, file: !9, line: 37, column: 33)
!70 = !DILocation(line: 38, column: 23, scope: !69)
!71 = !{!72, !72, i64 0}
!72 = !{!"any pointer", !73, i64 0}
!73 = !{!"omnipotent char", !74, i64 0}
!74 = !{!"Simple C/C++ TBAA"}
!75 = !DILocation(line: 38, column: 18, scope: !69)
!76 = !DILocation(line: 38, column: 9, scope: !69)
!77 = !DILocation(line: 38, column: 16, scope: !69)
!78 = !{!79, !79, i64 0}
!79 = !{!"int", !73, i64 0}
!80 = !DILocation(line: 39, column: 9, scope: !69)
!81 = !DILocation(line: 39, column: 16, scope: !69)
!82 = distinct !{!82, !64, !83}
!83 = !DILocation(line: 40, column: 5, scope: !36)
!84 = !DILocation(line: 0, scope: !40)
!85 = !DILocation(line: 0, scope: !86)
!86 = distinct !DILexicalBlock(scope: !87, file: !9, line: 44, column: 17)
!87 = distinct !DILexicalBlock(scope: !88, file: !9, line: 43, column: 37)
!88 = distinct !DILexicalBlock(scope: !40, file: !9, line: 43, column: 9)
!89 = !DILocation(line: 43, column: 9, scope: !40)
!90 = !DILocation(line: 0, scope: !45)
!91 = !DILocation(line: 51, column: 23, scope: !92)
!92 = distinct !DILexicalBlock(scope: !45, file: !9, line: 51, column: 5)
!93 = !DILocation(line: 51, column: 5, scope: !45)
!94 = !DILocation(line: 42, column: 28, scope: !42)
!95 = distinct !{!95, !67, !96}
!96 = !DILocation(line: 48, column: 5, scope: !38)
!97 = !DILocation(line: 44, column: 26, scope: !86)
!98 = !DILocation(line: 44, column: 24, scope: !86)
!99 = !DILocation(line: 44, column: 33, scope: !86)
!100 = !DILocation(line: 44, column: 36, scope: !86)
!101 = !DILocation(line: 44, column: 45, scope: !86)
!102 = !DILocation(line: 44, column: 43, scope: !86)
!103 = !DILocation(line: 44, column: 17, scope: !87)
!104 = !DILocation(line: 44, column: 52, scope: !86)
!105 = !DILocation(line: 45, column: 24, scope: !106)
!106 = distinct !DILexicalBlock(scope: !86, file: !9, line: 44, column: 57)
!107 = !DILocation(line: 46, column: 13, scope: !106)
!108 = !DILocation(line: 43, column: 32, scope: !88)
!109 = !DILocation(line: 43, column: 27, scope: !88)
!110 = distinct !{!110, !89, !111}
!111 = !DILocation(line: 47, column: 9, scope: !40)
!112 = !DILocation(line: 57, column: 12, scope: !24)
!113 = !DILocation(line: 59, column: 5, scope: !24)
!114 = !DILocation(line: 60, column: 5, scope: !24)
!115 = !DILocation(line: 62, column: 5, scope: !24)
!116 = !DILocation(line: 52, column: 13, scope: !117)
!117 = distinct !DILexicalBlock(scope: !118, file: !9, line: 52, column: 13)
!118 = distinct !DILexicalBlock(scope: !92, file: !9, line: 51, column: 33)
!119 = !DILocation(line: 52, column: 20, scope: !117)
!120 = !DILocation(line: 52, column: 13, scope: !118)
!121 = !DILocation(line: 51, column: 28, scope: !92)
!122 = distinct !{!122, !93, !123}
!123 = !DILocation(line: 55, column: 5, scope: !45)
!124 = !DILocation(line: 64, column: 1, scope: !24)

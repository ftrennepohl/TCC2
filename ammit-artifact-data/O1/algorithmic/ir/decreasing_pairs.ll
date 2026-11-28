; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c"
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
  %mul = shl nsw i64 %conv, 2, !dbg !50
  %call = call i8* @malloc(i64 %mul), !dbg !51
  %0 = bitcast i8* %call to i32*, !dbg !52
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !44
  %tobool = icmp eq i8* %call, null, !dbg !53
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !55

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !56
  %cmp368 = icmp sgt i32 %argc, 1, !dbg !57
  br i1 %cmp368, label %for.body.preheader, label %for.cond9.preheader, !dbg !59

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !59
  %wide.trip.count78 = zext i32 %1 to i64, !dbg !57
  br label %for.body, !dbg !59

for.cond9.preheader:                              ; preds = %for.body, %for.cond.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !38, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i64 0, metadata !36, metadata !DIExpression()), !dbg !44
  %cmp1064 = icmp sgt i32 %argc, 1, !dbg !61
  br i1 %cmp1064, label %for.body13.preheader, label %for.cond.cleanup12, !dbg !62

for.body13.preheader:                             ; preds = %for.cond9.preheader
  %2 = add i32 %argc, -1, !dbg !63
  %3 = sext i32 %sub to i64, !dbg !63
  %wide.trip.count74 = zext i32 %2 to i64, !dbg !61
  br label %for.body13, !dbg !63

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv76 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next77, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv76, metadata !34, metadata !DIExpression()), !dbg !56
  %indvars.iv.next77 = add nuw nsw i64 %indvars.iv76, 1, !dbg !64
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next77, !dbg !66
  %4 = load i8*, i8** %arrayidx, align 8, !dbg !66, !tbaa !67
  %call5 = call i32 @atoi(i8* %4), !dbg !71
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv76, !dbg !72
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !73, !tbaa !74
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next77, metadata !34, metadata !DIExpression()), !dbg !56
  %exitcond79 = icmp eq i64 %indvars.iv.next77, %wide.trip.count78, !dbg !57
  br i1 %exitcond79, label %for.cond9.preheader, label %for.body, !dbg !59, !llvm.loop !76

for.cond9.loopexit:                               ; preds = %for.body19, %for.body13
  %count.1.lcssa = phi i64 [ %count.065, %for.body13 ], [ %spec.select, %for.body19 ], !dbg !44
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next73, metadata !38, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i64 %count.1.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !62
  %exitcond75 = icmp eq i64 %indvars.iv.next73, %wide.trip.count74, !dbg !61
  br i1 %exitcond75, label %for.cond.cleanup12, label %for.body13, !dbg !62

for.cond.cleanup12:                               ; preds = %for.cond9.loopexit, %for.cond9.preheader
  %count.0.lcssa = phi i64 [ 0, %for.cond9.preheader ], [ %count.1.lcssa, %for.cond9.loopexit ], !dbg !78
  call void @llvm.dbg.value(metadata i64 %count.0.lcssa, metadata !36, metadata !DIExpression()), !dbg !44
  %conv35 = trunc i64 %count.0.lcssa to i32, !dbg !79
  store i32 %conv35, i32* @result, align 4, !dbg !80, !tbaa !74
  call void @free(i8* %call), !dbg !81
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !82
  br label %return

for.body13:                                       ; preds = %for.cond9.loopexit, %for.body13.preheader
  %indvars.iv72 = phi i64 [ 0, %for.body13.preheader ], [ %indvars.iv.next73, %for.cond9.loopexit ]
  %indvars.iv = phi i64 [ 1, %for.body13.preheader ], [ %indvars.iv.next, %for.cond9.loopexit ]
  %count.065 = phi i64 [ 0, %for.body13.preheader ], [ %count.1.lcssa, %for.cond9.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv72, metadata !38, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i64 %count.065, metadata !36, metadata !DIExpression()), !dbg !44
  %indvars.iv.next73 = add nuw nsw i64 %indvars.iv72, 1, !dbg !83
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next73, metadata !40, metadata !DIExpression()), !dbg !84
  call void @llvm.dbg.value(metadata i64 %count.065, metadata !36, metadata !DIExpression()), !dbg !44
  %cmp1661 = icmp slt i64 %indvars.iv.next73, %3, !dbg !85
  br i1 %cmp1661, label %for.body19.lr.ph, label %for.cond9.loopexit, !dbg !63, !llvm.loop !87

for.body19.lr.ph:                                 ; preds = %for.body13
  %arrayidx21 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv72, !dbg !89
  %5 = load i32, i32* %arrayidx21, align 4, !dbg !89, !tbaa !74
  %wide.trip.count = zext i32 %2 to i64, !dbg !85
  br label %for.body19, !dbg !63

for.body19:                                       ; preds = %for.body19, %for.body19.lr.ph
  %indvars.iv70 = phi i64 [ %indvars.iv, %for.body19.lr.ph ], [ %indvars.iv.next71, %for.body19 ]
  %count.162 = phi i64 [ %count.065, %for.body19.lr.ph ], [ %spec.select, %for.body19 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv70, metadata !40, metadata !DIExpression()), !dbg !84
  call void @llvm.dbg.value(metadata i64 %count.162, metadata !36, metadata !DIExpression()), !dbg !44
  %arrayidx23 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv70, !dbg !92
  %6 = load i32, i32* %arrayidx23, align 4, !dbg !92, !tbaa !74
  %cmp24 = icmp sgt i32 %5, %6, !dbg !93
  %inc27 = zext i1 %cmp24 to i64, !dbg !94
  %spec.select = add nsw i64 %count.162, %inc27, !dbg !94
  call void @llvm.dbg.value(metadata i64 %spec.select, metadata !36, metadata !DIExpression()), !dbg !44
  %indvars.iv.next71 = add nuw nsw i64 %indvars.iv70, 1, !dbg !95
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71, metadata !40, metadata !DIExpression()), !dbg !84
  %exitcond = icmp eq i64 %indvars.iv.next71, %wide.trip.count, !dbg !85
  br i1 %exitcond, label %for.cond9.loopexit, label %for.body19, !dbg !63, !llvm.loop !96

return:                                           ; preds = %for.cond.cleanup12, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup12 ], [ 1, %if.end ], !dbg !44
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !7, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 23, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 25, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !25, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !29)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!29 = !{!30, !31, !32, !33, !34, !36, !38, !40}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 27, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 27, type: !27)
!32 = !DILocalVariable(name: "n", scope: !24, file: !9, line: 32, type: !7)
!33 = !DILocalVariable(name: "arr", scope: !24, file: !9, line: 33, type: !6)
!34 = !DILocalVariable(name: "i", scope: !35, file: !9, line: 38, type: !7)
!35 = distinct !DILexicalBlock(scope: !24, file: !9, line: 38, column: 5)
!36 = !DILocalVariable(name: "count", scope: !24, file: !9, line: 42, type: !37)
!37 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!38 = !DILocalVariable(name: "i", scope: !39, file: !9, line: 43, type: !7)
!39 = distinct !DILexicalBlock(scope: !24, file: !9, line: 43, column: 5)
!40 = !DILocalVariable(name: "j", scope: !41, file: !9, line: 44, type: !7)
!41 = distinct !DILexicalBlock(scope: !42, file: !9, line: 44, column: 9)
!42 = distinct !DILexicalBlock(scope: !43, file: !9, line: 43, column: 33)
!43 = distinct !DILexicalBlock(scope: !39, file: !9, line: 43, column: 5)
!44 = !DILocation(line: 0, scope: !24)
!45 = !DILocation(line: 28, column: 14, scope: !46)
!46 = distinct !DILexicalBlock(scope: !24, file: !9, line: 28, column: 9)
!47 = !DILocation(line: 28, column: 9, scope: !24)
!48 = !DILocation(line: 32, column: 18, scope: !24)
!49 = !DILocation(line: 33, column: 30, scope: !24)
!50 = !DILocation(line: 33, column: 32, scope: !24)
!51 = !DILocation(line: 33, column: 23, scope: !24)
!52 = !DILocation(line: 33, column: 16, scope: !24)
!53 = !DILocation(line: 34, column: 10, scope: !54)
!54 = distinct !DILexicalBlock(scope: !24, file: !9, line: 34, column: 9)
!55 = !DILocation(line: 34, column: 9, scope: !24)
!56 = !DILocation(line: 0, scope: !35)
!57 = !DILocation(line: 38, column: 23, scope: !58)
!58 = distinct !DILexicalBlock(scope: !35, file: !9, line: 38, column: 5)
!59 = !DILocation(line: 38, column: 5, scope: !35)
!60 = !DILocation(line: 0, scope: !39)
!61 = !DILocation(line: 43, column: 23, scope: !43)
!62 = !DILocation(line: 43, column: 5, scope: !39)
!63 = !DILocation(line: 44, column: 9, scope: !41)
!64 = !DILocation(line: 39, column: 30, scope: !65)
!65 = distinct !DILexicalBlock(scope: !58, file: !9, line: 38, column: 33)
!66 = !DILocation(line: 39, column: 23, scope: !65)
!67 = !{!68, !68, i64 0}
!68 = !{!"any pointer", !69, i64 0}
!69 = !{!"omnipotent char", !70, i64 0}
!70 = !{!"Simple C/C++ TBAA"}
!71 = !DILocation(line: 39, column: 18, scope: !65)
!72 = !DILocation(line: 39, column: 9, scope: !65)
!73 = !DILocation(line: 39, column: 16, scope: !65)
!74 = !{!75, !75, i64 0}
!75 = !{!"int", !69, i64 0}
!76 = distinct !{!76, !59, !77}
!77 = !DILocation(line: 40, column: 5, scope: !35)
!78 = !DILocation(line: 42, column: 10, scope: !24)
!79 = !DILocation(line: 51, column: 14, scope: !24)
!80 = !DILocation(line: 51, column: 12, scope: !24)
!81 = !DILocation(line: 53, column: 5, scope: !24)
!82 = !DILocation(line: 55, column: 5, scope: !24)
!83 = !DILocation(line: 44, column: 24, scope: !41)
!84 = !DILocation(line: 0, scope: !41)
!85 = !DILocation(line: 44, column: 31, scope: !86)
!86 = distinct !DILexicalBlock(scope: !41, file: !9, line: 44, column: 9)
!87 = distinct !{!87, !62, !88}
!88 = !DILocation(line: 49, column: 5, scope: !39)
!89 = !DILocation(line: 0, scope: !90)
!90 = distinct !DILexicalBlock(scope: !91, file: !9, line: 45, column: 17)
!91 = distinct !DILexicalBlock(scope: !86, file: !9, line: 44, column: 41)
!92 = !DILocation(line: 45, column: 26, scope: !90)
!93 = !DILocation(line: 45, column: 24, scope: !90)
!94 = !DILocation(line: 45, column: 17, scope: !91)
!95 = !DILocation(line: 44, column: 36, scope: !86)
!96 = distinct !{!96, !63, !97}
!97 = !DILocation(line: 48, column: 9, scope: !41)
!98 = !DILocation(line: 57, column: 1, scope: !24)

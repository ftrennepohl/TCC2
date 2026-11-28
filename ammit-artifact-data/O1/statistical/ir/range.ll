; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !41
  %cmp = icmp slt i32 %argc, 2, !dbg !42
  br i1 %cmp, label %return, label %if.end, !dbg !44

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !45
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !41
  %conv = sext i32 %sub to i64, !dbg !46
  %mul = shl nsw i64 %conv, 2, !dbg !47
  %call = call i8* @malloc(i64 %mul), !dbg !48
  %0 = bitcast i8* %call to i32*, !dbg !49
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !41
  %tobool = icmp eq i8* %call, null, !dbg !50
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !52

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !53
  %cmp373 = icmp sgt i32 %argc, 1, !dbg !54
  br i1 %cmp373, label %for.body.preheader, label %for.cond.cleanup, !dbg !56

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !56
  %wide.trip.count77 = zext i32 %1 to i64, !dbg !54
  br label %for.body, !dbg !56

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %2 = load i32, i32* %0, align 4, !dbg !57, !tbaa !58
  call void @llvm.dbg.value(metadata i32 %2, metadata !36, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i32 %2, metadata !37, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i32 1, metadata !38, metadata !DIExpression()), !dbg !62
  %cmp1268 = icmp sgt i32 %argc, 2, !dbg !63
  br i1 %cmp1268, label %for.body15.preheader, label %for.cond.cleanup14, !dbg !65

for.body15.preheader:                             ; preds = %for.cond.cleanup
  %3 = add i32 %argc, -1, !dbg !65
  %wide.trip.count = zext i32 %3 to i64, !dbg !63
  br label %for.body15, !dbg !65

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv75 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next76, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv75, metadata !34, metadata !DIExpression()), !dbg !53
  %indvars.iv.next76 = add nuw nsw i64 %indvars.iv75, 1, !dbg !66
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next76, !dbg !68
  %4 = load i8*, i8** %arrayidx, align 8, !dbg !68, !tbaa !69
  %call5 = call i32 @atoi(i8* %4), !dbg !71
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv75, !dbg !72
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !73, !tbaa !58
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next76, metadata !34, metadata !DIExpression()), !dbg !53
  %exitcond78 = icmp eq i64 %indvars.iv.next76, %wide.trip.count77, !dbg !54
  br i1 %exitcond78, label %for.cond.cleanup, label %for.body, !dbg !56, !llvm.loop !74

for.cond.cleanup14:                               ; preds = %for.body15, %for.cond.cleanup
  %min.0.lcssa = phi i32 [ %2, %for.cond.cleanup ], [ %spec.select, %for.body15 ], !dbg !41
  %max.0.lcssa = phi i32 [ %2, %for.cond.cleanup ], [ %max.1, %for.body15 ], !dbg !41
  call void @llvm.dbg.value(metadata i32 %min.0.lcssa, metadata !36, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i32 %max.0.lcssa, metadata !37, metadata !DIExpression()), !dbg !41
  %sub35 = sub nsw i32 %max.0.lcssa, %min.0.lcssa, !dbg !76
  call void @llvm.dbg.value(metadata i32 %sub35, metadata !40, metadata !DIExpression()), !dbg !41
  store i32 %sub35, i32* @result, align 4, !dbg !77, !tbaa !58
  call void @free(i8* %call), !dbg !78
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !79
  br label %return

for.body15:                                       ; preds = %for.body15, %for.body15.preheader
  %indvars.iv = phi i64 [ 1, %for.body15.preheader ], [ %indvars.iv.next, %for.body15 ]
  %max.070 = phi i32 [ %2, %for.body15.preheader ], [ %max.1, %for.body15 ]
  %min.069 = phi i32 [ %2, %for.body15.preheader ], [ %spec.select, %for.body15 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !38, metadata !DIExpression()), !dbg !62
  call void @llvm.dbg.value(metadata i32 %max.070, metadata !37, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i32 %min.069, metadata !36, metadata !DIExpression()), !dbg !41
  %arrayidx17 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !80
  %5 = load i32, i32* %arrayidx17, align 4, !dbg !80, !tbaa !58
  %cmp18 = icmp slt i32 %5, %min.069, !dbg !83
  %spec.select = select i1 %cmp18, i32 %5, i32 %min.069, !dbg !84
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !36, metadata !DIExpression()), !dbg !41
  %cmp26 = icmp sgt i32 %5, %max.070, !dbg !85
  %max.1 = select i1 %cmp26, i32 %5, i32 %max.070, !dbg !87
  call void @llvm.dbg.value(metadata i32 %max.1, metadata !37, metadata !DIExpression()), !dbg !41
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !88
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !38, metadata !DIExpression()), !dbg !62
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !63
  br i1 %exitcond, label %for.cond.cleanup14, label %for.body15, !dbg !65, !llvm.loop !89

return:                                           ; preds = %for.cond.cleanup14, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup14 ], [ 1, %if.end ], !dbg !41
  ret i32 %retval.1, !dbg !91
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 18, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 20, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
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
!29 = !{!30, !31, !32, !33, !34, !36, !37, !38, !40}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 24, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 24, type: !27)
!32 = !DILocalVariable(name: "n", scope: !24, file: !9, line: 29, type: !7)
!33 = !DILocalVariable(name: "arr", scope: !24, file: !9, line: 30, type: !6)
!34 = !DILocalVariable(name: "i", scope: !35, file: !9, line: 35, type: !7)
!35 = distinct !DILexicalBlock(scope: !24, file: !9, line: 35, column: 5)
!36 = !DILocalVariable(name: "min", scope: !24, file: !9, line: 39, type: !7)
!37 = !DILocalVariable(name: "max", scope: !24, file: !9, line: 40, type: !7)
!38 = !DILocalVariable(name: "i", scope: !39, file: !9, line: 42, type: !7)
!39 = distinct !DILexicalBlock(scope: !24, file: !9, line: 42, column: 5)
!40 = !DILocalVariable(name: "range", scope: !24, file: !9, line: 51, type: !7)
!41 = !DILocation(line: 0, scope: !24)
!42 = !DILocation(line: 25, column: 14, scope: !43)
!43 = distinct !DILexicalBlock(scope: !24, file: !9, line: 25, column: 9)
!44 = !DILocation(line: 25, column: 9, scope: !24)
!45 = !DILocation(line: 29, column: 18, scope: !24)
!46 = !DILocation(line: 30, column: 30, scope: !24)
!47 = !DILocation(line: 30, column: 32, scope: !24)
!48 = !DILocation(line: 30, column: 23, scope: !24)
!49 = !DILocation(line: 30, column: 16, scope: !24)
!50 = !DILocation(line: 31, column: 10, scope: !51)
!51 = distinct !DILexicalBlock(scope: !24, file: !9, line: 31, column: 9)
!52 = !DILocation(line: 31, column: 9, scope: !24)
!53 = !DILocation(line: 0, scope: !35)
!54 = !DILocation(line: 35, column: 23, scope: !55)
!55 = distinct !DILexicalBlock(scope: !35, file: !9, line: 35, column: 5)
!56 = !DILocation(line: 35, column: 5, scope: !35)
!57 = !DILocation(line: 39, column: 15, scope: !24)
!58 = !{!59, !59, i64 0}
!59 = !{!"int", !60, i64 0}
!60 = !{!"omnipotent char", !61, i64 0}
!61 = !{!"Simple C/C++ TBAA"}
!62 = !DILocation(line: 0, scope: !39)
!63 = !DILocation(line: 42, column: 23, scope: !64)
!64 = distinct !DILexicalBlock(scope: !39, file: !9, line: 42, column: 5)
!65 = !DILocation(line: 42, column: 5, scope: !39)
!66 = !DILocation(line: 36, column: 30, scope: !67)
!67 = distinct !DILexicalBlock(scope: !55, file: !9, line: 35, column: 33)
!68 = !DILocation(line: 36, column: 23, scope: !67)
!69 = !{!70, !70, i64 0}
!70 = !{!"any pointer", !60, i64 0}
!71 = !DILocation(line: 36, column: 18, scope: !67)
!72 = !DILocation(line: 36, column: 9, scope: !67)
!73 = !DILocation(line: 36, column: 16, scope: !67)
!74 = distinct !{!74, !56, !75}
!75 = !DILocation(line: 37, column: 5, scope: !35)
!76 = !DILocation(line: 51, column: 21, scope: !24)
!77 = !DILocation(line: 52, column: 12, scope: !24)
!78 = !DILocation(line: 54, column: 5, scope: !24)
!79 = !DILocation(line: 56, column: 5, scope: !24)
!80 = !DILocation(line: 43, column: 13, scope: !81)
!81 = distinct !DILexicalBlock(scope: !82, file: !9, line: 43, column: 13)
!82 = distinct !DILexicalBlock(scope: !64, file: !9, line: 42, column: 33)
!83 = !DILocation(line: 43, column: 20, scope: !81)
!84 = !DILocation(line: 43, column: 13, scope: !82)
!85 = !DILocation(line: 46, column: 20, scope: !86)
!86 = distinct !DILexicalBlock(scope: !82, file: !9, line: 46, column: 13)
!87 = !DILocation(line: 46, column: 13, scope: !82)
!88 = !DILocation(line: 42, column: 28, scope: !64)
!89 = distinct !{!89, !65, !90}
!90 = !DILocation(line: 49, column: 5, scope: !39)
!91 = !DILocation(line: 59, column: 1, scope: !24)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !37
  %cmp = icmp slt i32 %argc, 2, !dbg !38
  br i1 %cmp, label %return, label %for.cond.preheader, !dbg !40

for.cond.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 0, metadata !27, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 2, metadata !28, metadata !DIExpression()), !dbg !41
  %cmp139 = icmp eq i32 %argc, 2, !dbg !42
  br i1 %cmp139, label %for.cond.cleanup, label %for.body.preheader, !dbg !43

for.body.preheader:                               ; preds = %for.cond.preheader
  %wide.trip.count = zext i32 %argc to i64, !dbg !42
  %arrayidx.phi.trans.insert = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !44
  %.pre = load i8*, i8** %arrayidx.phi.trans.insert, align 8, !dbg !45, !tbaa !46
  br label %for.body, !dbg !43

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %count_breaks.0.lcssa = phi i32 [ 0, %for.cond.preheader ], [ %spec.select38, %for.body ], !dbg !37
  call void @llvm.dbg.value(metadata i32 %count_breaks.0.lcssa, metadata !27, metadata !DIExpression()), !dbg !37
  %arrayidx9 = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !50
  %0 = load i8*, i8** %arrayidx9, align 8, !dbg !50, !tbaa !46
  %call10 = tail call i32 @atoi(i8* %0), !dbg !51
  call void @llvm.dbg.value(metadata i32 %call10, metadata !34, metadata !DIExpression()), !dbg !37
  %sub11 = add nsw i32 %argc, -1, !dbg !52
  %idxprom12 = sext i32 %sub11 to i64, !dbg !53
  %arrayidx13 = getelementptr inbounds i8*, i8** %argv, i64 %idxprom12, !dbg !53
  %1 = load i8*, i8** %arrayidx13, align 8, !dbg !53, !tbaa !46
  %call14 = tail call i32 @atoi(i8* %1), !dbg !54
  call void @llvm.dbg.value(metadata i32 %call14, metadata !35, metadata !DIExpression()), !dbg !37
  %cmp15 = icmp slt i32 %call10, %call14, !dbg !55
  %inc17 = zext i1 %cmp15 to i32, !dbg !57
  %spec.select = add nuw nsw i32 %count_breaks.0.lcssa, %inc17, !dbg !57
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !27, metadata !DIExpression()), !dbg !37
  %cmp19 = icmp ult i32 %spec.select, 2, !dbg !58
  %conv = zext i1 %cmp19 to i32, !dbg !58
  call void @llvm.dbg.value(metadata i32 %conv, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %conv, i32* @result, align 4, !dbg !59, !tbaa !60
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !62
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %2 = phi i8* [ %.pre, %for.body.preheader ], [ %3, %for.body ], !dbg !45
  %indvars.iv = phi i64 [ 2, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %count_breaks.041 = phi i32 [ 0, %for.body.preheader ], [ %spec.select38, %for.body ]
  call void @llvm.dbg.value(metadata i32 %count_breaks.041, metadata !27, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !41
  %call = tail call i32 @atoi(i8* %2), !dbg !63
  call void @llvm.dbg.value(metadata i32 %call, metadata !30, metadata !DIExpression()), !dbg !44
  %arrayidx3 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !64
  %3 = load i8*, i8** %arrayidx3, align 8, !dbg !64, !tbaa !46
  %call4 = tail call i32 @atoi(i8* %3), !dbg !65
  call void @llvm.dbg.value(metadata i32 %call4, metadata !33, metadata !DIExpression()), !dbg !44
  %cmp5 = icmp slt i32 %call4, %call, !dbg !66
  %inc = zext i1 %cmp5 to i32, !dbg !68
  %spec.select38 = add nuw nsw i32 %count_breaks.041, %inc, !dbg !68
  call void @llvm.dbg.value(metadata i32 %spec.select38, metadata !27, metadata !DIExpression()), !dbg !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !69
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !41
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !42
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !43, !llvm.loop !70

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !37
  ret i32 %retval.0, !dbg !72
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #1

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #2

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #3

attributes #0 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone speculatable willreturn }
attributes #3 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 24, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 27, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_rotated_sorted.c", directory: "/CC-Artifact")
!8 = !DISubroutineType(types: !9)
!9 = !{!10, !11}
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!14 = !{!0}
!15 = !{i32 7, !"Dwarf Version", i32 4}
!16 = !{i32 2, !"Debug Info Version", i32 3}
!17 = !{i32 1, !"wchar_size", i32 4}
!18 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 29, type: !20, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !30, !33, !34, !35, !36}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 29, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 29, type: !22)
!27 = !DILocalVariable(name: "count_breaks", scope: !19, file: !7, line: 34, type: !10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 36, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 36, column: 5)
!30 = !DILocalVariable(name: "prev", scope: !31, file: !7, line: 37, type: !10)
!31 = distinct !DILexicalBlock(scope: !32, file: !7, line: 36, column: 36)
!32 = distinct !DILexicalBlock(scope: !29, file: !7, line: 36, column: 5)
!33 = !DILocalVariable(name: "curr", scope: !31, file: !7, line: 38, type: !10)
!34 = !DILocalVariable(name: "first", scope: !19, file: !7, line: 45, type: !10)
!35 = !DILocalVariable(name: "last", scope: !19, file: !7, line: 46, type: !10)
!36 = !DILocalVariable(name: "is_rotated_sorted", scope: !19, file: !7, line: 52, type: !10)
!37 = !DILocation(line: 0, scope: !19)
!38 = !DILocation(line: 30, column: 14, scope: !39)
!39 = distinct !DILexicalBlock(scope: !19, file: !7, line: 30, column: 9)
!40 = !DILocation(line: 30, column: 9, scope: !19)
!41 = !DILocation(line: 0, scope: !29)
!42 = !DILocation(line: 36, column: 23, scope: !32)
!43 = !DILocation(line: 36, column: 5, scope: !29)
!44 = !DILocation(line: 0, scope: !31)
!45 = !DILocation(line: 37, column: 25, scope: !31)
!46 = !{!47, !47, i64 0}
!47 = !{!"any pointer", !48, i64 0}
!48 = !{!"omnipotent char", !49, i64 0}
!49 = !{!"Simple C/C++ TBAA"}
!50 = !DILocation(line: 45, column: 22, scope: !19)
!51 = !DILocation(line: 45, column: 17, scope: !19)
!52 = !DILocation(line: 46, column: 31, scope: !19)
!53 = !DILocation(line: 46, column: 21, scope: !19)
!54 = !DILocation(line: 46, column: 16, scope: !19)
!55 = !DILocation(line: 47, column: 15, scope: !56)
!56 = distinct !DILexicalBlock(scope: !19, file: !7, line: 47, column: 9)
!57 = !DILocation(line: 47, column: 9, scope: !19)
!58 = !DILocation(line: 52, column: 43, scope: !19)
!59 = !DILocation(line: 55, column: 12, scope: !19)
!60 = !{!61, !61, i64 0}
!61 = !{!"int", !48, i64 0}
!62 = !DILocation(line: 57, column: 5, scope: !19)
!63 = !DILocation(line: 37, column: 20, scope: !31)
!64 = !DILocation(line: 38, column: 25, scope: !31)
!65 = !DILocation(line: 38, column: 20, scope: !31)
!66 = !DILocation(line: 39, column: 18, scope: !67)
!67 = distinct !DILexicalBlock(scope: !31, file: !7, line: 39, column: 13)
!68 = !DILocation(line: 39, column: 13, scope: !31)
!69 = !DILocation(line: 36, column: 31, scope: !32)
!70 = distinct !{!70, !43, !71}
!71 = !DILocation(line: 42, column: 5, scope: !29)
!72 = !DILocation(line: 60, column: 1, scope: !19)

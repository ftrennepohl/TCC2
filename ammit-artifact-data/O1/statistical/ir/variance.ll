; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !48
  %cmp = icmp slt i32 %argc, 2, !dbg !49
  br i1 %cmp, label %return, label %if.end, !dbg !51

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !52
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !48
  %conv = sext i32 %sub to i64, !dbg !53
  %mul = shl nsw i64 %conv, 2, !dbg !54
  %call = call i8* @malloc(i64 %mul), !dbg !55
  %0 = bitcast i8* %call to i32*, !dbg !56
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !48
  %tobool = icmp eq i8* %call, null, !dbg !57
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !59

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !60
  %cmp356 = icmp sgt i32 %argc, 1, !dbg !61
  br i1 %cmp356, label %for.body.preheader, label %for.cond.cleanup, !dbg !62

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !62
  %wide.trip.count62 = zext i32 %1 to i64, !dbg !61
  br label %for.body, !dbg !62

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %sum.0.lcssa = phi i32 [ 0, %for.cond.preheader ], [ %add8, %for.body ], !dbg !48
  call void @llvm.dbg.value(metadata i32 %sum.0.lcssa, metadata !34, metadata !DIExpression()), !dbg !48
  %div = sdiv i32 %sum.0.lcssa, %sub, !dbg !63
  call void @llvm.dbg.value(metadata i32 %div, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 0, metadata !41, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 0, metadata !42, metadata !DIExpression()), !dbg !64
  %cmp1153 = icmp sgt i32 %argc, 1, !dbg !65
  br i1 %cmp1153, label %for.body14.preheader, label %for.cond.cleanup13, !dbg !66

for.body14.preheader:                             ; preds = %for.cond.cleanup
  %2 = add i32 %argc, -1, !dbg !66
  %wide.trip.count = zext i32 %2 to i64, !dbg !65
  br label %for.body14, !dbg !66

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv60 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next61, %for.body ]
  %sum.058 = phi i32 [ 0, %for.body.preheader ], [ %add8, %for.body ]
  call void @llvm.dbg.value(metadata i32 %sum.058, metadata !34, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i64 %indvars.iv60, metadata !35, metadata !DIExpression()), !dbg !60
  %indvars.iv.next61 = add nuw nsw i64 %indvars.iv60, 1, !dbg !67
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next61, !dbg !68
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !68, !tbaa !69
  %call5 = call i32 @atoi(i8* %3), !dbg !73
  call void @llvm.dbg.value(metadata i32 %call5, metadata !37, metadata !DIExpression()), !dbg !74
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv60, !dbg !75
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !76, !tbaa !77
  %add8 = add nsw i32 %call5, %sum.058, !dbg !79
  call void @llvm.dbg.value(metadata i32 %add8, metadata !34, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next61, metadata !35, metadata !DIExpression()), !dbg !60
  %exitcond63 = icmp eq i64 %indvars.iv.next61, %wide.trip.count62, !dbg !61
  br i1 %exitcond63, label %for.cond.cleanup, label %for.body, !dbg !62, !llvm.loop !80

for.cond.cleanup13:                               ; preds = %for.body14, %for.cond.cleanup
  %squared_diff_sum.0.lcssa = phi i32 [ 0, %for.cond.cleanup ], [ %add19, %for.body14 ], !dbg !48
  call void @llvm.dbg.value(metadata i32 %squared_diff_sum.0.lcssa, metadata !41, metadata !DIExpression()), !dbg !48
  %div23 = sdiv i32 %squared_diff_sum.0.lcssa, %sub, !dbg !82
  call void @llvm.dbg.value(metadata i32 %div23, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 %div23, i32* @result, align 4, !dbg !83, !tbaa !77
  call void @free(i8* %call), !dbg !84
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !85
  br label %return

for.body14:                                       ; preds = %for.body14, %for.body14.preheader
  %indvars.iv = phi i64 [ 0, %for.body14.preheader ], [ %indvars.iv.next, %for.body14 ]
  %squared_diff_sum.054 = phi i32 [ 0, %for.body14.preheader ], [ %add19, %for.body14 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !42, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %squared_diff_sum.054, metadata !41, metadata !DIExpression()), !dbg !48
  %arrayidx16 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !86
  %4 = load i32, i32* %arrayidx16, align 4, !dbg !86, !tbaa !77
  %sub17 = sub nsw i32 %4, %div, !dbg !87
  call void @llvm.dbg.value(metadata i32 %sub17, metadata !44, metadata !DIExpression()), !dbg !88
  %mul18 = mul nsw i32 %sub17, %sub17, !dbg !89
  %add19 = add nuw nsw i32 %mul18, %squared_diff_sum.054, !dbg !90
  call void @llvm.dbg.value(metadata i32 %add19, metadata !41, metadata !DIExpression()), !dbg !48
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !91
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !42, metadata !DIExpression()), !dbg !64
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !65
  br i1 %exitcond, label %for.cond.cleanup13, label %for.body14, !dbg !66, !llvm.loop !92

return:                                           ; preds = %for.cond.cleanup13, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup13 ], [ 1, %if.end ], !dbg !48
  ret i32 %retval.1, !dbg !94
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 18, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact")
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
!29 = !{!30, !31, !32, !33, !34, !35, !37, !40, !41, !42, !44, !47}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 24, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 24, type: !27)
!32 = !DILocalVariable(name: "n", scope: !24, file: !9, line: 29, type: !7)
!33 = !DILocalVariable(name: "values", scope: !24, file: !9, line: 30, type: !6)
!34 = !DILocalVariable(name: "sum", scope: !24, file: !9, line: 35, type: !7)
!35 = !DILocalVariable(name: "i", scope: !36, file: !9, line: 36, type: !7)
!36 = distinct !DILexicalBlock(scope: !24, file: !9, line: 36, column: 5)
!37 = !DILocalVariable(name: "val", scope: !38, file: !9, line: 37, type: !7)
!38 = distinct !DILexicalBlock(scope: !39, file: !9, line: 36, column: 33)
!39 = distinct !DILexicalBlock(scope: !36, file: !9, line: 36, column: 5)
!40 = !DILocalVariable(name: "mean", scope: !24, file: !9, line: 42, type: !7)
!41 = !DILocalVariable(name: "squared_diff_sum", scope: !24, file: !9, line: 44, type: !7)
!42 = !DILocalVariable(name: "i", scope: !43, file: !9, line: 45, type: !7)
!43 = distinct !DILexicalBlock(scope: !24, file: !9, line: 45, column: 5)
!44 = !DILocalVariable(name: "diff", scope: !45, file: !9, line: 46, type: !7)
!45 = distinct !DILexicalBlock(scope: !46, file: !9, line: 45, column: 33)
!46 = distinct !DILexicalBlock(scope: !43, file: !9, line: 45, column: 5)
!47 = !DILocalVariable(name: "variance", scope: !24, file: !9, line: 50, type: !7)
!48 = !DILocation(line: 0, scope: !24)
!49 = !DILocation(line: 25, column: 14, scope: !50)
!50 = distinct !DILexicalBlock(scope: !24, file: !9, line: 25, column: 9)
!51 = !DILocation(line: 25, column: 9, scope: !24)
!52 = !DILocation(line: 29, column: 18, scope: !24)
!53 = !DILocation(line: 30, column: 33, scope: !24)
!54 = !DILocation(line: 30, column: 35, scope: !24)
!55 = !DILocation(line: 30, column: 26, scope: !24)
!56 = !DILocation(line: 30, column: 19, scope: !24)
!57 = !DILocation(line: 31, column: 10, scope: !58)
!58 = distinct !DILexicalBlock(scope: !24, file: !9, line: 31, column: 9)
!59 = !DILocation(line: 31, column: 9, scope: !24)
!60 = !DILocation(line: 0, scope: !36)
!61 = !DILocation(line: 36, column: 23, scope: !39)
!62 = !DILocation(line: 36, column: 5, scope: !36)
!63 = !DILocation(line: 42, column: 20, scope: !24)
!64 = !DILocation(line: 0, scope: !43)
!65 = !DILocation(line: 45, column: 23, scope: !46)
!66 = !DILocation(line: 45, column: 5, scope: !43)
!67 = !DILocation(line: 37, column: 31, scope: !38)
!68 = !DILocation(line: 37, column: 24, scope: !38)
!69 = !{!70, !70, i64 0}
!70 = !{!"any pointer", !71, i64 0}
!71 = !{!"omnipotent char", !72, i64 0}
!72 = !{!"Simple C/C++ TBAA"}
!73 = !DILocation(line: 37, column: 19, scope: !38)
!74 = !DILocation(line: 0, scope: !38)
!75 = !DILocation(line: 38, column: 9, scope: !38)
!76 = !DILocation(line: 38, column: 19, scope: !38)
!77 = !{!78, !78, i64 0}
!78 = !{!"int", !71, i64 0}
!79 = !DILocation(line: 39, column: 13, scope: !38)
!80 = distinct !{!80, !62, !81}
!81 = !DILocation(line: 40, column: 5, scope: !36)
!82 = !DILocation(line: 50, column: 37, scope: !24)
!83 = !DILocation(line: 52, column: 12, scope: !24)
!84 = !DILocation(line: 54, column: 5, scope: !24)
!85 = !DILocation(line: 56, column: 5, scope: !24)
!86 = !DILocation(line: 46, column: 20, scope: !45)
!87 = !DILocation(line: 46, column: 30, scope: !45)
!88 = !DILocation(line: 0, scope: !45)
!89 = !DILocation(line: 47, column: 34, scope: !45)
!90 = !DILocation(line: 47, column: 26, scope: !45)
!91 = !DILocation(line: 45, column: 28, scope: !46)
!92 = distinct !{!92, !66, !93}
!93 = !DILocation(line: 48, column: 5, scope: !43)
!94 = !DILocation(line: 59, column: 1, scope: !24)

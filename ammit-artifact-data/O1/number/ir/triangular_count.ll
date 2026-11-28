; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_perfect_square(i64 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i64 %n, metadata !24, metadata !DIExpression()), !dbg !26
  %cmp = icmp slt i64 %n, 0, !dbg !27
  br i1 %cmp, label %return, label %while.body, !dbg !29

while.cond:                                       ; preds = %while.body
  call void @llvm.dbg.value(metadata i64 %inc, metadata !25, metadata !DIExpression()), !dbg !26
  %mul = mul nsw i64 %inc, %inc, !dbg !30
  %cmp1 = icmp sgt i64 %mul, %n, !dbg !31
  br i1 %cmp1, label %return, label %while.body, !dbg !32, !llvm.loop !33

while.body:                                       ; preds = %entry, %while.cond
  %mul15 = phi i64 [ %mul, %while.cond ], [ 0, %entry ]
  %i.014 = phi i64 [ %inc, %while.cond ], [ 0, %entry ]
  call void @llvm.dbg.value(metadata i64 %i.014, metadata !25, metadata !DIExpression()), !dbg !26
  %cmp3 = icmp eq i64 %mul15, %n, !dbg !35
  %inc = add nuw nsw i64 %i.014, 1, !dbg !38
  call void @llvm.dbg.value(metadata i64 %inc, metadata !25, metadata !DIExpression()), !dbg !26
  br i1 %cmp3, label %return, label %while.cond, !dbg !39

return:                                           ; preds = %while.cond, %while.body, %entry
  %retval.1 = phi i32 [ 0, %entry ], [ 1, %while.body ], [ 0, %while.cond ], !dbg !26
  ret i32 %retval.1, !dbg !40
}

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_triangular(i32 %x) local_unnamed_addr #0 !dbg !41 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !45, metadata !DIExpression()), !dbg !47
  %cmp = icmp slt i32 %x, 1, !dbg !48
  br i1 %cmp, label %return, label %if.end, !dbg !50

if.end:                                           ; preds = %entry
  %conv = sext i32 %x to i64, !dbg !51
  %mul = shl nsw i64 %conv, 3, !dbg !52
  %add = or i64 %mul, 1, !dbg !53
  call void @llvm.dbg.value(metadata i64 %add, metadata !46, metadata !DIExpression()), !dbg !47
  %call = call i32 @is_perfect_square(i64 %add), !dbg !54
  br label %return

return:                                           ; preds = %entry, %if.end
  %retval.0 = phi i32 [ %call, %if.end ], [ 0, %entry ], !dbg !47
  ret i32 %retval.0, !dbg !55
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !56 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !62, metadata !DIExpression()), !dbg !70
  call void @llvm.dbg.value(metadata i8** %argv, metadata !63, metadata !DIExpression()), !dbg !70
  %cmp = icmp slt i32 %argc, 2, !dbg !71
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !73

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !65, metadata !DIExpression()), !dbg !74
  call void @llvm.dbg.value(metadata i32 0, metadata !64, metadata !DIExpression()), !dbg !70
  %wide.trip.count = zext i32 %argc to i64, !dbg !75
  br label %for.body, !dbg !76

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !64, metadata !DIExpression()), !dbg !70
  store i32 %spec.select, i32* @result, align 4, !dbg !77, !tbaa !78
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !82
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %triangular_count.015 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !65, metadata !DIExpression()), !dbg !74
  call void @llvm.dbg.value(metadata i32 %triangular_count.015, metadata !64, metadata !DIExpression()), !dbg !70
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !83
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !83, !tbaa !84
  %call = call i32 @atoi(i8* %0), !dbg !86
  call void @llvm.dbg.value(metadata i32 %call, metadata !67, metadata !DIExpression()), !dbg !87
  %call2 = call i32 @is_triangular(i32 %call), !dbg !88
  %tobool = icmp ne i32 %call2, 0, !dbg !88
  %inc = zext i1 %tobool to i32, !dbg !90
  %spec.select = add nuw nsw i32 %triangular_count.015, %inc, !dbg !90
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !64, metadata !DIExpression()), !dbg !70
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !91
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !65, metadata !DIExpression()), !dbg !74
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !75
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !76, !llvm.loop !92

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !70
  ret i32 %retval.0, !dbg !94
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #3

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #4

attributes #0 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind readnone speculatable willreturn }
attributes #4 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 19, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 22, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_perfect_square", scope: !7, file: !7, line: 25, type: !20, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !23)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !22}
!22 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 25, type: !22)
!25 = !DILocalVariable(name: "i", scope: !19, file: !7, line: 29, type: !22)
!26 = !DILocation(line: 0, scope: !19)
!27 = !DILocation(line: 26, column: 11, scope: !28)
!28 = distinct !DILexicalBlock(scope: !19, file: !7, line: 26, column: 9)
!29 = !DILocation(line: 26, column: 9, scope: !19)
!30 = !DILocation(line: 30, column: 14, scope: !19)
!31 = !DILocation(line: 30, column: 18, scope: !19)
!32 = !DILocation(line: 30, column: 5, scope: !19)
!33 = distinct !{!33, !32, !34}
!34 = !DILocation(line: 35, column: 5, scope: !19)
!35 = !DILocation(line: 31, column: 19, scope: !36)
!36 = distinct !DILexicalBlock(scope: !37, file: !7, line: 31, column: 13)
!37 = distinct !DILexicalBlock(scope: !19, file: !7, line: 30, column: 24)
!38 = !DILocation(line: 34, column: 10, scope: !37)
!39 = !DILocation(line: 31, column: 13, scope: !37)
!40 = !DILocation(line: 37, column: 1, scope: !19)
!41 = distinct !DISubprogram(name: "is_triangular", scope: !7, file: !7, line: 41, type: !42, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !44)
!42 = !DISubroutineType(types: !43)
!43 = !{!10, !10}
!44 = !{!45, !46}
!45 = !DILocalVariable(name: "x", arg: 1, scope: !41, file: !7, line: 41, type: !10)
!46 = !DILocalVariable(name: "val", scope: !41, file: !7, line: 45, type: !22)
!47 = !DILocation(line: 0, scope: !41)
!48 = !DILocation(line: 42, column: 11, scope: !49)
!49 = distinct !DILexicalBlock(scope: !41, file: !7, line: 42, column: 9)
!50 = !DILocation(line: 42, column: 9, scope: !41)
!51 = !DILocation(line: 45, column: 27, scope: !41)
!52 = !DILocation(line: 45, column: 25, scope: !41)
!53 = !DILocation(line: 45, column: 29, scope: !41)
!54 = !DILocation(line: 46, column: 12, scope: !41)
!55 = !DILocation(line: 47, column: 1, scope: !41)
!56 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 49, type: !57, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !61)
!57 = !DISubroutineType(types: !58)
!58 = !{!10, !10, !59}
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!61 = !{!62, !63, !64, !65, !67}
!62 = !DILocalVariable(name: "argc", arg: 1, scope: !56, file: !7, line: 49, type: !10)
!63 = !DILocalVariable(name: "argv", arg: 2, scope: !56, file: !7, line: 49, type: !59)
!64 = !DILocalVariable(name: "triangular_count", scope: !56, file: !7, line: 54, type: !10)
!65 = !DILocalVariable(name: "i", scope: !66, file: !7, line: 56, type: !10)
!66 = distinct !DILexicalBlock(scope: !56, file: !7, line: 56, column: 5)
!67 = !DILocalVariable(name: "value", scope: !68, file: !7, line: 57, type: !10)
!68 = distinct !DILexicalBlock(scope: !69, file: !7, line: 56, column: 36)
!69 = distinct !DILexicalBlock(scope: !66, file: !7, line: 56, column: 5)
!70 = !DILocation(line: 0, scope: !56)
!71 = !DILocation(line: 50, column: 14, scope: !72)
!72 = distinct !DILexicalBlock(scope: !56, file: !7, line: 50, column: 9)
!73 = !DILocation(line: 50, column: 9, scope: !56)
!74 = !DILocation(line: 0, scope: !66)
!75 = !DILocation(line: 56, column: 23, scope: !69)
!76 = !DILocation(line: 56, column: 5, scope: !66)
!77 = !DILocation(line: 63, column: 12, scope: !56)
!78 = !{!79, !79, i64 0}
!79 = !{!"int", !80, i64 0}
!80 = !{!"omnipotent char", !81, i64 0}
!81 = !{!"Simple C/C++ TBAA"}
!82 = !DILocation(line: 65, column: 5, scope: !56)
!83 = !DILocation(line: 57, column: 26, scope: !68)
!84 = !{!85, !85, i64 0}
!85 = !{!"any pointer", !80, i64 0}
!86 = !DILocation(line: 57, column: 21, scope: !68)
!87 = !DILocation(line: 0, scope: !68)
!88 = !DILocation(line: 58, column: 13, scope: !89)
!89 = distinct !DILexicalBlock(scope: !68, file: !7, line: 58, column: 13)
!90 = !DILocation(line: 58, column: 13, scope: !68)
!91 = !DILocation(line: 56, column: 31, scope: !69)
!92 = distinct !{!92, !76, !93}
!93 = !DILocation(line: 61, column: 5, scope: !66)
!94 = !DILocation(line: 68, column: 1, scope: !56)

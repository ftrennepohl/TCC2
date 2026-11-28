; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_perfect_square(i32 %n) local_unnamed_addr #0 !dbg !20 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !24, metadata !DIExpression()), !dbg !27
  %cmp = icmp slt i32 %n, 0, !dbg !28
  br i1 %cmp, label %cleanup, label %for.body, !dbg !30

for.cond:                                         ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %inc, metadata !25, metadata !DIExpression()), !dbg !31
  %mul = mul nsw i32 %inc, %inc, !dbg !32
  %cmp1 = icmp sgt i32 %mul, %n, !dbg !34
  br i1 %cmp1, label %cleanup, label %for.body, !dbg !35, !llvm.loop !36

for.body:                                         ; preds = %entry, %for.cond
  %mul16 = phi i32 [ %mul, %for.cond ], [ 0, %entry ]
  %i.015 = phi i32 [ %inc, %for.cond ], [ 0, %entry ]
  call void @llvm.dbg.value(metadata i32 %i.015, metadata !25, metadata !DIExpression()), !dbg !31
  %cmp3 = icmp eq i32 %mul16, %n, !dbg !38
  %inc = add nuw nsw i32 %i.015, 1, !dbg !41
  call void @llvm.dbg.value(metadata i32 %inc, metadata !25, metadata !DIExpression()), !dbg !31
  br i1 %cmp3, label %cleanup, label %for.cond, !dbg !42

cleanup:                                          ; preds = %for.cond, %for.body, %entry
  %cleanup.dest.slot.0 = phi i32 [ 0, %entry ], [ 1, %for.body ], [ 0, %for.cond ]
  ret i32 %cleanup.dest.slot.0
}

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_fibonacci(i32 %n) local_unnamed_addr #0 !dbg !43 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !45, metadata !DIExpression()), !dbg !49
  %cmp = icmp slt i32 %n, 0, !dbg !50
  br i1 %cmp, label %return, label %if.end, !dbg !52

if.end:                                           ; preds = %entry
  call void @llvm.dbg.value(metadata i32 %n, metadata !46, metadata !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value)), !dbg !49
  %mul = mul i32 %n, 5, !dbg !53
  %mul1 = mul i32 %mul, %n, !dbg !54
  call void @llvm.dbg.value(metadata i64 undef, metadata !47, metadata !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value)), !dbg !49
  call void @llvm.dbg.value(metadata i64 undef, metadata !48, metadata !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value)), !dbg !49
  %conv4 = add i32 %mul1, 4, !dbg !55
  %call = call i32 @is_perfect_square(i32 %conv4), !dbg !56
  %tobool = icmp eq i32 %call, 0, !dbg !56
  br i1 %tobool, label %lor.rhs, label %return, !dbg !57

lor.rhs:                                          ; preds = %if.end
  call void @llvm.dbg.value(metadata i64 undef, metadata !48, metadata !DIExpression(DW_OP_plus_uconst, 4294967292, DW_OP_stack_value)), !dbg !49
  %conv5 = add i32 %mul1, -4, !dbg !58
  %call6 = call i32 @is_perfect_square(i32 %conv5), !dbg !59
  %tobool7 = icmp ne i32 %call6, 0, !dbg !57
  %phitmp = zext i1 %tobool7 to i32, !dbg !57
  br label %return, !dbg !57

return:                                           ; preds = %lor.rhs, %if.end, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ 1, %if.end ], [ %phitmp, %lor.rhs ], !dbg !49
  ret i32 %retval.0, !dbg !60
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !61 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !67, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i8** %argv, metadata !68, metadata !DIExpression()), !dbg !75
  %cmp = icmp slt i32 %argc, 2, !dbg !76
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !78

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !70, metadata !DIExpression()), !dbg !79
  call void @llvm.dbg.value(metadata i32 0, metadata !69, metadata !DIExpression()), !dbg !75
  %wide.trip.count = zext i32 %argc to i64, !dbg !80
  br label %for.body, !dbg !81

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !69, metadata !DIExpression()), !dbg !75
  store i32 %spec.select, i32* @result, align 4, !dbg !82, !tbaa !83
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !87
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %fibonacci_count.015 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !70, metadata !DIExpression()), !dbg !79
  call void @llvm.dbg.value(metadata i32 %fibonacci_count.015, metadata !69, metadata !DIExpression()), !dbg !75
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !88
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !88, !tbaa !89
  %call = call i32 @atoi(i8* %0), !dbg !91
  call void @llvm.dbg.value(metadata i32 %call, metadata !72, metadata !DIExpression()), !dbg !92
  %call2 = call i32 @is_fibonacci(i32 %call), !dbg !93
  %tobool = icmp ne i32 %call2, 0, !dbg !93
  %inc = zext i1 %tobool to i32, !dbg !95
  %spec.select = add nuw nsw i32 %fibonacci_count.015, %inc, !dbg !95
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !69, metadata !DIExpression()), !dbg !75
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !96
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !70, metadata !DIExpression()), !dbg !79
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !80
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !81, !llvm.loop !97

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !75
  ret i32 %retval.0, !dbg !99
}

; Function Attrs: nofree nounwind readonly
declare !dbg !8 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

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
!llvm.module.flags = !{!16, !17, !18}
!llvm.ident = !{!19}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !15, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7, !8}
!6 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 23, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/number/fibonacci_count.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !{!0}
!16 = !{i32 7, !"Dwarf Version", i32 4}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 4}
!19 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!20 = distinct !DISubprogram(name: "is_perfect_square", scope: !9, file: !9, line: 26, type: !21, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !23)
!21 = !DISubroutineType(types: !22)
!22 = !{!7, !7}
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "n", arg: 1, scope: !20, file: !9, line: 26, type: !7)
!25 = !DILocalVariable(name: "i", scope: !26, file: !9, line: 30, type: !7)
!26 = distinct !DILexicalBlock(scope: !20, file: !9, line: 30, column: 5)
!27 = !DILocation(line: 0, scope: !20)
!28 = !DILocation(line: 27, column: 11, scope: !29)
!29 = distinct !DILexicalBlock(scope: !20, file: !9, line: 27, column: 9)
!30 = !DILocation(line: 27, column: 9, scope: !20)
!31 = !DILocation(line: 0, scope: !26)
!32 = !DILocation(line: 30, column: 23, scope: !33)
!33 = distinct !DILexicalBlock(scope: !26, file: !9, line: 30, column: 5)
!34 = !DILocation(line: 30, column: 27, scope: !33)
!35 = !DILocation(line: 30, column: 5, scope: !26)
!36 = distinct !{!36, !35, !37}
!37 = !DILocation(line: 34, column: 5, scope: !26)
!38 = !DILocation(line: 31, column: 19, scope: !39)
!39 = distinct !DILexicalBlock(scope: !40, file: !9, line: 31, column: 13)
!40 = distinct !DILexicalBlock(scope: !33, file: !9, line: 30, column: 38)
!41 = !DILocation(line: 30, column: 34, scope: !33)
!42 = !DILocation(line: 31, column: 13, scope: !40)
!43 = distinct !DISubprogram(name: "is_fibonacci", scope: !9, file: !9, line: 40, type: !21, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !44)
!44 = !{!45, !46, !47, !48}
!45 = !DILocalVariable(name: "n", arg: 1, scope: !43, file: !9, line: 40, type: !7)
!46 = !DILocalVariable(name: "x", scope: !43, file: !9, line: 44, type: !6)
!47 = !DILocalVariable(name: "test1", scope: !43, file: !9, line: 45, type: !6)
!48 = !DILocalVariable(name: "test2", scope: !43, file: !9, line: 46, type: !6)
!49 = !DILocation(line: 0, scope: !43)
!50 = !DILocation(line: 41, column: 11, scope: !51)
!51 = distinct !DILexicalBlock(scope: !43, file: !9, line: 41, column: 9)
!52 = !DILocation(line: 41, column: 9, scope: !43)
!53 = !DILocation(line: 45, column: 25, scope: !43)
!54 = !DILocation(line: 45, column: 29, scope: !43)
!55 = !DILocation(line: 47, column: 30, scope: !43)
!56 = !DILocation(line: 47, column: 12, scope: !43)
!57 = !DILocation(line: 47, column: 42, scope: !43)
!58 = !DILocation(line: 47, column: 63, scope: !43)
!59 = !DILocation(line: 47, column: 45, scope: !43)
!60 = !DILocation(line: 48, column: 1, scope: !43)
!61 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 50, type: !62, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !66)
!62 = !DISubroutineType(types: !63)
!63 = !{!7, !7, !64}
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!66 = !{!67, !68, !69, !70, !72}
!67 = !DILocalVariable(name: "argc", arg: 1, scope: !61, file: !9, line: 50, type: !7)
!68 = !DILocalVariable(name: "argv", arg: 2, scope: !61, file: !9, line: 50, type: !64)
!69 = !DILocalVariable(name: "fibonacci_count", scope: !61, file: !9, line: 55, type: !7)
!70 = !DILocalVariable(name: "i", scope: !71, file: !9, line: 57, type: !7)
!71 = distinct !DILexicalBlock(scope: !61, file: !9, line: 57, column: 5)
!72 = !DILocalVariable(name: "value", scope: !73, file: !9, line: 58, type: !7)
!73 = distinct !DILexicalBlock(scope: !74, file: !9, line: 57, column: 36)
!74 = distinct !DILexicalBlock(scope: !71, file: !9, line: 57, column: 5)
!75 = !DILocation(line: 0, scope: !61)
!76 = !DILocation(line: 51, column: 14, scope: !77)
!77 = distinct !DILexicalBlock(scope: !61, file: !9, line: 51, column: 9)
!78 = !DILocation(line: 51, column: 9, scope: !61)
!79 = !DILocation(line: 0, scope: !71)
!80 = !DILocation(line: 57, column: 23, scope: !74)
!81 = !DILocation(line: 57, column: 5, scope: !71)
!82 = !DILocation(line: 64, column: 12, scope: !61)
!83 = !{!84, !84, i64 0}
!84 = !{!"int", !85, i64 0}
!85 = !{!"omnipotent char", !86, i64 0}
!86 = !{!"Simple C/C++ TBAA"}
!87 = !DILocation(line: 66, column: 5, scope: !61)
!88 = !DILocation(line: 58, column: 26, scope: !73)
!89 = !{!90, !90, i64 0}
!90 = !{!"any pointer", !85, i64 0}
!91 = !DILocation(line: 58, column: 21, scope: !73)
!92 = !DILocation(line: 0, scope: !73)
!93 = !DILocation(line: 59, column: 13, scope: !94)
!94 = distinct !DILexicalBlock(scope: !73, file: !9, line: 59, column: 13)
!95 = !DILocation(line: 59, column: 13, scope: !73)
!96 = !DILocation(line: 57, column: 31, scope: !74)
!97 = distinct !{!97, !81, !98}
!98 = !DILocation(line: 62, column: 5, scope: !71)
!99 = !DILocation(line: 69, column: 1, scope: !61)

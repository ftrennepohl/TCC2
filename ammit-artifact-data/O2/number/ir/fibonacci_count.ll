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
  %mul17 = phi i32 [ %mul, %for.cond ], [ 0, %entry ]
  %i.016 = phi i32 [ %inc, %for.cond ], [ 0, %entry ]
  call void @llvm.dbg.value(metadata i32 %i.016, metadata !25, metadata !DIExpression()), !dbg !31
  %cmp3 = icmp eq i32 %mul17, %n, !dbg !38
  %inc = add nuw nsw i32 %i.016, 1, !dbg !41
  call void @llvm.dbg.value(metadata i32 %inc, metadata !25, metadata !DIExpression()), !dbg !31
  br i1 %cmp3, label %cleanup, label %for.cond, !dbg !42

cleanup:                                          ; preds = %for.body, %for.cond, %entry
  %0 = phi i32 [ 0, %entry ], [ 1, %for.body ], [ 0, %for.cond ]
  ret i32 %0
}

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_fibonacci(i32 %n) local_unnamed_addr #0 !dbg !43 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !45, metadata !DIExpression()), !dbg !49
  %cmp = icmp slt i32 %n, 0, !dbg !50
  br i1 %cmp, label %return, label %if.end, !dbg !52

if.end:                                           ; preds = %entry
  call void @llvm.dbg.value(metadata i32 %n, metadata !46, metadata !DIExpression()), !dbg !49
  %mul = mul i32 %n, 5, !dbg !53
  %mul1 = mul i32 %mul, %n, !dbg !54
  call void @llvm.dbg.value(metadata i64 undef, metadata !47, metadata !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value)), !dbg !49
  call void @llvm.dbg.value(metadata i64 undef, metadata !48, metadata !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value)), !dbg !49
  %conv4 = add i32 %mul1, 4, !dbg !55
  call void @llvm.dbg.value(metadata i32 %conv4, metadata !24, metadata !DIExpression()), !dbg !56
  %cmp.i = icmp slt i32 %conv4, 0, !dbg !58
  br i1 %cmp.i, label %lor.rhs, label %for.body.i, !dbg !59

for.cond.i:                                       ; preds = %for.body.i
  call void @llvm.dbg.value(metadata i32 %inc.i, metadata !25, metadata !DIExpression()), !dbg !60
  %mul.i = mul nsw i32 %inc.i, %inc.i, !dbg !61
  %cmp1.i = icmp sgt i32 %mul.i, %conv4, !dbg !62
  br i1 %cmp1.i, label %lor.rhs, label %for.body.i, !dbg !63, !llvm.loop !64

for.body.i:                                       ; preds = %if.end, %for.cond.i
  %mul17.i = phi i32 [ %mul.i, %for.cond.i ], [ 0, %if.end ]
  %i.016.i = phi i32 [ %inc.i, %for.cond.i ], [ 0, %if.end ]
  call void @llvm.dbg.value(metadata i32 %i.016.i, metadata !25, metadata !DIExpression()), !dbg !60
  %cmp3.i = icmp eq i32 %mul17.i, %conv4, !dbg !66
  %inc.i = add nuw nsw i32 %i.016.i, 1, !dbg !67
  call void @llvm.dbg.value(metadata i32 %inc.i, metadata !25, metadata !DIExpression()), !dbg !60
  br i1 %cmp3.i, label %return, label %for.cond.i, !dbg !68

lor.rhs:                                          ; preds = %for.cond.i, %if.end
  call void @llvm.dbg.value(metadata i64 undef, metadata !48, metadata !DIExpression(DW_OP_plus_uconst, 4294967292, DW_OP_stack_value)), !dbg !49
  %conv5 = add i32 %mul1, -4, !dbg !69
  call void @llvm.dbg.value(metadata i32 %conv5, metadata !24, metadata !DIExpression()), !dbg !70
  %cmp.i15 = icmp slt i32 %conv5, 0, !dbg !72
  br i1 %cmp.i15, label %return, label %for.body.i23, !dbg !73

for.cond.i18:                                     ; preds = %for.body.i23
  call void @llvm.dbg.value(metadata i32 %inc.i22, metadata !25, metadata !DIExpression()), !dbg !74
  %mul.i16 = mul nsw i32 %inc.i22, %inc.i22, !dbg !75
  %cmp1.i17 = icmp sgt i32 %mul.i16, %conv5, !dbg !76
  br i1 %cmp1.i17, label %return, label %for.body.i23, !dbg !77, !llvm.loop !78

for.body.i23:                                     ; preds = %lor.rhs, %for.cond.i18
  %mul17.i19 = phi i32 [ %mul.i16, %for.cond.i18 ], [ 0, %lor.rhs ]
  %i.016.i20 = phi i32 [ %inc.i22, %for.cond.i18 ], [ 0, %lor.rhs ]
  call void @llvm.dbg.value(metadata i32 %i.016.i20, metadata !25, metadata !DIExpression()), !dbg !74
  %cmp3.i21 = icmp eq i32 %mul17.i19, %conv5, !dbg !80
  %inc.i22 = add nuw nsw i32 %i.016.i20, 1, !dbg !81
  call void @llvm.dbg.value(metadata i32 %inc.i22, metadata !25, metadata !DIExpression()), !dbg !74
  br i1 %cmp3.i21, label %return, label %for.cond.i18, !dbg !82

return:                                           ; preds = %for.body.i, %for.body.i23, %for.cond.i18, %lor.rhs, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ 0, %lor.rhs ], [ 0, %for.cond.i18 ], [ 1, %for.body.i23 ], [ 1, %for.body.i ], !dbg !49
  ret i32 %retval.0, !dbg !83
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !84 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !90, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i8** %argv, metadata !91, metadata !DIExpression()), !dbg !98
  %cmp = icmp slt i32 %argc, 2, !dbg !99
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !101

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !93, metadata !DIExpression()), !dbg !102
  call void @llvm.dbg.value(metadata i32 0, metadata !92, metadata !DIExpression()), !dbg !98
  %wide.trip.count = zext i32 %argc to i64, !dbg !103
  br label %for.body, !dbg !104

for.cond.cleanup:                                 ; preds = %for.cond
  call void @llvm.dbg.value(metadata i32 %1, metadata !92, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %1, metadata !92, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %1, metadata !92, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %1, metadata !92, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %1, metadata !92, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %1, metadata !92, metadata !DIExpression()), !dbg !98
  store i32 %1, i32* @result, align 4, !dbg !105, !tbaa !106
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !110
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  %fibonacci_count.019 = phi i32 [ 0, %for.body.preheader ], [ %1, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !93, metadata !DIExpression()), !dbg !102
  call void @llvm.dbg.value(metadata i32 %fibonacci_count.019, metadata !92, metadata !DIExpression()), !dbg !98
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !111
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !111, !tbaa !112
  %call = tail call i32 @atoi(i8* %0), !dbg !114
  call void @llvm.dbg.value(metadata i32 %call, metadata !95, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %call, metadata !45, metadata !DIExpression()), !dbg !116
  %cmp.i = icmp slt i32 %call, 0, !dbg !119
  br i1 %cmp.i, label %for.cond, label %if.end.i, !dbg !120

if.end.i:                                         ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %call, metadata !46, metadata !DIExpression()), !dbg !116
  %mul.i = mul i32 %call, 5, !dbg !121
  %mul1.i = mul i32 %mul.i, %call, !dbg !122
  call void @llvm.dbg.value(metadata i64 undef, metadata !47, metadata !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value)), !dbg !116
  call void @llvm.dbg.value(metadata i64 undef, metadata !48, metadata !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value)), !dbg !116
  %conv4.i = add i32 %mul1.i, 4, !dbg !123
  call void @llvm.dbg.value(metadata i32 %conv4.i, metadata !24, metadata !DIExpression()), !dbg !124
  %cmp.i.i = icmp slt i32 %conv4.i, 0, !dbg !126
  br i1 %cmp.i.i, label %lor.rhs.i, label %for.body.i.i, !dbg !127

for.cond.i.i:                                     ; preds = %for.body.i.i
  call void @llvm.dbg.value(metadata i32 %inc.i.i, metadata !25, metadata !DIExpression()), !dbg !128
  %mul.i.i = mul nsw i32 %inc.i.i, %inc.i.i, !dbg !129
  %cmp1.i.i = icmp sgt i32 %mul.i.i, %conv4.i, !dbg !130
  br i1 %cmp1.i.i, label %lor.rhs.i, label %for.body.i.i, !dbg !131, !llvm.loop !132

for.body.i.i:                                     ; preds = %if.end.i, %for.cond.i.i
  %mul17.i.i = phi i32 [ %mul.i.i, %for.cond.i.i ], [ 0, %if.end.i ]
  %i.016.i.i = phi i32 [ %inc.i.i, %for.cond.i.i ], [ 0, %if.end.i ]
  call void @llvm.dbg.value(metadata i32 %i.016.i.i, metadata !25, metadata !DIExpression()), !dbg !128
  %cmp3.i.i = icmp eq i32 %mul17.i.i, %conv4.i, !dbg !134
  %inc.i.i = add nuw nsw i32 %i.016.i.i, 1, !dbg !135
  call void @llvm.dbg.value(metadata i32 %inc.i.i, metadata !25, metadata !DIExpression()), !dbg !128
  br i1 %cmp3.i.i, label %is_fibonacci.exit, label %for.cond.i.i, !dbg !136

lor.rhs.i:                                        ; preds = %for.cond.i.i, %if.end.i
  call void @llvm.dbg.value(metadata i64 undef, metadata !48, metadata !DIExpression(DW_OP_plus_uconst, 4294967292, DW_OP_stack_value)), !dbg !116
  %conv5.i = add i32 %mul1.i, -4, !dbg !137
  call void @llvm.dbg.value(metadata i32 %conv5.i, metadata !24, metadata !DIExpression()), !dbg !138
  %cmp.i15.i = icmp slt i32 %conv5.i, 0, !dbg !140
  br i1 %cmp.i15.i, label %for.cond, label %for.body.i23.i, !dbg !141

for.cond.i18.i:                                   ; preds = %for.body.i23.i
  call void @llvm.dbg.value(metadata i32 %inc.i22.i, metadata !25, metadata !DIExpression()), !dbg !142
  %mul.i16.i = mul nsw i32 %inc.i22.i, %inc.i22.i, !dbg !143
  %cmp1.i17.i = icmp sgt i32 %mul.i16.i, %conv5.i, !dbg !144
  br i1 %cmp1.i17.i, label %for.cond, label %for.body.i23.i, !dbg !145, !llvm.loop !146

for.body.i23.i:                                   ; preds = %lor.rhs.i, %for.cond.i18.i
  %mul17.i19.i = phi i32 [ %mul.i16.i, %for.cond.i18.i ], [ 0, %lor.rhs.i ]
  %i.016.i20.i = phi i32 [ %inc.i22.i, %for.cond.i18.i ], [ 0, %lor.rhs.i ]
  call void @llvm.dbg.value(metadata i32 %i.016.i20.i, metadata !25, metadata !DIExpression()), !dbg !142
  %cmp3.i21.i = icmp eq i32 %mul17.i19.i, %conv5.i, !dbg !148
  %inc.i22.i = add nuw nsw i32 %i.016.i20.i, 1, !dbg !149
  call void @llvm.dbg.value(metadata i32 %inc.i22.i, metadata !25, metadata !DIExpression()), !dbg !142
  br i1 %cmp3.i21.i, label %is_fibonacci.exit, label %for.cond.i18.i, !dbg !150

is_fibonacci.exit:                                ; preds = %for.body.i.i, %for.body.i23.i
  %inc = add nsw i32 %fibonacci_count.019, 1, !dbg !151
  br label %for.cond, !dbg !153

for.cond:                                         ; preds = %for.cond.i18.i, %lor.rhs.i, %for.body, %is_fibonacci.exit
  %1 = phi i32 [ %inc, %is_fibonacci.exit ], [ %fibonacci_count.019, %for.body ], [ %fibonacci_count.019, %lor.rhs.i ], [ %fibonacci_count.019, %for.cond.i18.i ]
  call void @llvm.dbg.value(metadata i32 %1, metadata !92, metadata !DIExpression()), !dbg !98
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !154
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !93, metadata !DIExpression()), !dbg !102
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !103
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !104, !llvm.loop !155

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !98
  ret i32 %retval.0, !dbg !157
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
!56 = !DILocation(line: 0, scope: !20, inlinedAt: !57)
!57 = distinct !DILocation(line: 47, column: 12, scope: !43)
!58 = !DILocation(line: 27, column: 11, scope: !29, inlinedAt: !57)
!59 = !DILocation(line: 27, column: 9, scope: !20, inlinedAt: !57)
!60 = !DILocation(line: 0, scope: !26, inlinedAt: !57)
!61 = !DILocation(line: 30, column: 23, scope: !33, inlinedAt: !57)
!62 = !DILocation(line: 30, column: 27, scope: !33, inlinedAt: !57)
!63 = !DILocation(line: 30, column: 5, scope: !26, inlinedAt: !57)
!64 = distinct !{!64, !63, !65}
!65 = !DILocation(line: 34, column: 5, scope: !26, inlinedAt: !57)
!66 = !DILocation(line: 31, column: 19, scope: !39, inlinedAt: !57)
!67 = !DILocation(line: 30, column: 34, scope: !33, inlinedAt: !57)
!68 = !DILocation(line: 31, column: 13, scope: !40, inlinedAt: !57)
!69 = !DILocation(line: 47, column: 63, scope: !43)
!70 = !DILocation(line: 0, scope: !20, inlinedAt: !71)
!71 = distinct !DILocation(line: 47, column: 45, scope: !43)
!72 = !DILocation(line: 27, column: 11, scope: !29, inlinedAt: !71)
!73 = !DILocation(line: 27, column: 9, scope: !20, inlinedAt: !71)
!74 = !DILocation(line: 0, scope: !26, inlinedAt: !71)
!75 = !DILocation(line: 30, column: 23, scope: !33, inlinedAt: !71)
!76 = !DILocation(line: 30, column: 27, scope: !33, inlinedAt: !71)
!77 = !DILocation(line: 30, column: 5, scope: !26, inlinedAt: !71)
!78 = distinct !{!78, !77, !79}
!79 = !DILocation(line: 34, column: 5, scope: !26, inlinedAt: !71)
!80 = !DILocation(line: 31, column: 19, scope: !39, inlinedAt: !71)
!81 = !DILocation(line: 30, column: 34, scope: !33, inlinedAt: !71)
!82 = !DILocation(line: 31, column: 13, scope: !40, inlinedAt: !71)
!83 = !DILocation(line: 48, column: 1, scope: !43)
!84 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 50, type: !85, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !89)
!85 = !DISubroutineType(types: !86)
!86 = !{!7, !7, !87}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 64)
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!89 = !{!90, !91, !92, !93, !95}
!90 = !DILocalVariable(name: "argc", arg: 1, scope: !84, file: !9, line: 50, type: !7)
!91 = !DILocalVariable(name: "argv", arg: 2, scope: !84, file: !9, line: 50, type: !87)
!92 = !DILocalVariable(name: "fibonacci_count", scope: !84, file: !9, line: 55, type: !7)
!93 = !DILocalVariable(name: "i", scope: !94, file: !9, line: 57, type: !7)
!94 = distinct !DILexicalBlock(scope: !84, file: !9, line: 57, column: 5)
!95 = !DILocalVariable(name: "value", scope: !96, file: !9, line: 58, type: !7)
!96 = distinct !DILexicalBlock(scope: !97, file: !9, line: 57, column: 36)
!97 = distinct !DILexicalBlock(scope: !94, file: !9, line: 57, column: 5)
!98 = !DILocation(line: 0, scope: !84)
!99 = !DILocation(line: 51, column: 14, scope: !100)
!100 = distinct !DILexicalBlock(scope: !84, file: !9, line: 51, column: 9)
!101 = !DILocation(line: 51, column: 9, scope: !84)
!102 = !DILocation(line: 0, scope: !94)
!103 = !DILocation(line: 57, column: 23, scope: !97)
!104 = !DILocation(line: 57, column: 5, scope: !94)
!105 = !DILocation(line: 64, column: 12, scope: !84)
!106 = !{!107, !107, i64 0}
!107 = !{!"int", !108, i64 0}
!108 = !{!"omnipotent char", !109, i64 0}
!109 = !{!"Simple C/C++ TBAA"}
!110 = !DILocation(line: 66, column: 5, scope: !84)
!111 = !DILocation(line: 58, column: 26, scope: !96)
!112 = !{!113, !113, i64 0}
!113 = !{!"any pointer", !108, i64 0}
!114 = !DILocation(line: 58, column: 21, scope: !96)
!115 = !DILocation(line: 0, scope: !96)
!116 = !DILocation(line: 0, scope: !43, inlinedAt: !117)
!117 = distinct !DILocation(line: 59, column: 13, scope: !118)
!118 = distinct !DILexicalBlock(scope: !96, file: !9, line: 59, column: 13)
!119 = !DILocation(line: 41, column: 11, scope: !51, inlinedAt: !117)
!120 = !DILocation(line: 41, column: 9, scope: !43, inlinedAt: !117)
!121 = !DILocation(line: 45, column: 25, scope: !43, inlinedAt: !117)
!122 = !DILocation(line: 45, column: 29, scope: !43, inlinedAt: !117)
!123 = !DILocation(line: 47, column: 30, scope: !43, inlinedAt: !117)
!124 = !DILocation(line: 0, scope: !20, inlinedAt: !125)
!125 = distinct !DILocation(line: 47, column: 12, scope: !43, inlinedAt: !117)
!126 = !DILocation(line: 27, column: 11, scope: !29, inlinedAt: !125)
!127 = !DILocation(line: 27, column: 9, scope: !20, inlinedAt: !125)
!128 = !DILocation(line: 0, scope: !26, inlinedAt: !125)
!129 = !DILocation(line: 30, column: 23, scope: !33, inlinedAt: !125)
!130 = !DILocation(line: 30, column: 27, scope: !33, inlinedAt: !125)
!131 = !DILocation(line: 30, column: 5, scope: !26, inlinedAt: !125)
!132 = distinct !{!132, !131, !133}
!133 = !DILocation(line: 34, column: 5, scope: !26, inlinedAt: !125)
!134 = !DILocation(line: 31, column: 19, scope: !39, inlinedAt: !125)
!135 = !DILocation(line: 30, column: 34, scope: !33, inlinedAt: !125)
!136 = !DILocation(line: 31, column: 13, scope: !40, inlinedAt: !125)
!137 = !DILocation(line: 47, column: 63, scope: !43, inlinedAt: !117)
!138 = !DILocation(line: 0, scope: !20, inlinedAt: !139)
!139 = distinct !DILocation(line: 47, column: 45, scope: !43, inlinedAt: !117)
!140 = !DILocation(line: 27, column: 11, scope: !29, inlinedAt: !139)
!141 = !DILocation(line: 27, column: 9, scope: !20, inlinedAt: !139)
!142 = !DILocation(line: 0, scope: !26, inlinedAt: !139)
!143 = !DILocation(line: 30, column: 23, scope: !33, inlinedAt: !139)
!144 = !DILocation(line: 30, column: 27, scope: !33, inlinedAt: !139)
!145 = !DILocation(line: 30, column: 5, scope: !26, inlinedAt: !139)
!146 = distinct !{!146, !145, !147}
!147 = !DILocation(line: 34, column: 5, scope: !26, inlinedAt: !139)
!148 = !DILocation(line: 31, column: 19, scope: !39, inlinedAt: !139)
!149 = !DILocation(line: 30, column: 34, scope: !33, inlinedAt: !139)
!150 = !DILocation(line: 31, column: 13, scope: !40, inlinedAt: !139)
!151 = !DILocation(line: 60, column: 28, scope: !152)
!152 = distinct !DILexicalBlock(scope: !118, file: !9, line: 59, column: 34)
!153 = !DILocation(line: 59, column: 13, scope: !96)
!154 = !DILocation(line: 57, column: 31, scope: !97)
!155 = distinct !{!155, !104, !156}
!156 = !DILocation(line: 62, column: 5, scope: !94)
!157 = !DILocation(line: 69, column: 1, scope: !84)

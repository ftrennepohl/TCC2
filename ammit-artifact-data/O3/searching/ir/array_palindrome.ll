; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !33
  %cmp = icmp slt i32 %argc, 2, !dbg !34
  br i1 %cmp, label %return, label %while.cond.preheader, !dbg !36

while.cond.preheader:                             ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 1, metadata !29, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 %argc, metadata !28, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !33
  %cmp130 = icmp eq i32 %argc, 2, !dbg !37
  br i1 %cmp130, label %while.end, label %while.body.preheader, !dbg !38

while.body.preheader:                             ; preds = %while.cond.preheader
  %0 = zext i32 %argc to i64, !dbg !39
  %1 = add nsw i64 %0, -1, !dbg !39
  br label %while.body, !dbg !39

while.cond:                                       ; preds = %while.body
  %indvars.iv.next = add nsw i64 %indvars.iv, -1, !dbg !40
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next35, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 1, metadata !29, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !33
  %cmp1 = icmp slt i64 %indvars.iv.next35, %indvars.iv.next, !dbg !37
  br i1 %cmp1, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.body.preheader, %while.cond
  %indvars.iv34 = phi i64 [ 1, %while.body.preheader ], [ %indvars.iv.next35, %while.cond ]
  %indvars.iv = phi i64 [ %1, %while.body.preheader ], [ %indvars.iv.next, %while.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv34, metadata !27, metadata !DIExpression()), !dbg !33
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv34, !dbg !41
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !41, !tbaa !42
  %call = tail call i32 @atoi(i8* %2), !dbg !46
  call void @llvm.dbg.value(metadata i32 %call, metadata !30, metadata !DIExpression()), !dbg !47
  %arrayidx3 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !48
  %3 = load i8*, i8** %arrayidx3, align 8, !dbg !48, !tbaa !42
  %call4 = tail call i32 @atoi(i8* %3), !dbg !49
  call void @llvm.dbg.value(metadata i32 %call4, metadata !32, metadata !DIExpression()), !dbg !47
  %cmp5 = icmp eq i32 %call, %call4, !dbg !50
  %indvars.iv.next35 = add nuw nsw i64 %indvars.iv34, 1, !dbg !52
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next35, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 1, metadata !29, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !33
  br i1 %cmp5, label %while.cond, label %while.end, !dbg !39

while.end:                                        ; preds = %while.cond, %while.body, %while.cond.preheader
  %is_palindrome.2 = phi i32 [ 1, %while.cond.preheader ], [ 0, %while.body ], [ 1, %while.cond ], !dbg !33
  call void @llvm.dbg.value(metadata i32 %is_palindrome.2, metadata !29, metadata !DIExpression()), !dbg !33
  store i32 %is_palindrome.2, i32* @result, align 4, !dbg !53, !tbaa !54
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !56
  br label %return

return:                                           ; preds = %entry, %while.end
  %retval.0 = phi i32 [ 0, %while.end ], [ 1, %entry ], !dbg !33
  ret i32 %retval.0, !dbg !57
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 27, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_palindrome.c", directory: "/CC-Artifact")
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
!24 = !{!25, !26, !27, !28, !29, !30, !32}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 29, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 29, type: !22)
!27 = !DILocalVariable(name: "left", scope: !19, file: !7, line: 34, type: !10)
!28 = !DILocalVariable(name: "right", scope: !19, file: !7, line: 35, type: !10)
!29 = !DILocalVariable(name: "is_palindrome", scope: !19, file: !7, line: 36, type: !10)
!30 = !DILocalVariable(name: "lval", scope: !31, file: !7, line: 39, type: !10)
!31 = distinct !DILexicalBlock(scope: !19, file: !7, line: 38, column: 26)
!32 = !DILocalVariable(name: "rval", scope: !31, file: !7, line: 40, type: !10)
!33 = !DILocation(line: 0, scope: !19)
!34 = !DILocation(line: 30, column: 14, scope: !35)
!35 = distinct !DILexicalBlock(scope: !19, file: !7, line: 30, column: 9)
!36 = !DILocation(line: 30, column: 9, scope: !19)
!37 = !DILocation(line: 38, column: 17, scope: !19)
!38 = !DILocation(line: 38, column: 5, scope: !19)
!39 = !DILocation(line: 41, column: 13, scope: !31)
!40 = !DILocation(line: 35, column: 9, scope: !19)
!41 = !DILocation(line: 39, column: 25, scope: !31)
!42 = !{!43, !43, i64 0}
!43 = !{!"any pointer", !44, i64 0}
!44 = !{!"omnipotent char", !45, i64 0}
!45 = !{!"Simple C/C++ TBAA"}
!46 = !DILocation(line: 39, column: 20, scope: !31)
!47 = !DILocation(line: 0, scope: !31)
!48 = !DILocation(line: 40, column: 25, scope: !31)
!49 = !DILocation(line: 40, column: 20, scope: !31)
!50 = !DILocation(line: 41, column: 18, scope: !51)
!51 = distinct !DILexicalBlock(scope: !31, file: !7, line: 41, column: 13)
!52 = !DILocation(line: 45, column: 13, scope: !31)
!53 = !DILocation(line: 50, column: 12, scope: !19)
!54 = !{!55, !55, i64 0}
!55 = !{!"int", !44, i64 0}
!56 = !DILocation(line: 52, column: 5, scope: !19)
!57 = !DILocation(line: 55, column: 1, scope: !19)

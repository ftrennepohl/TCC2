; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c"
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
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !36

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !28, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 -1, metadata !27, metadata !DIExpression()), !dbg !33
  %wide.trip.count = zext i32 %argc to i64, !dbg !38
  br label %for.body, !dbg !39

for.cond.cleanup:                                 ; preds = %for.cond
  call void @llvm.dbg.value(metadata i32 %4, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 %4, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 %4, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 %4, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 %4, metadata !27, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata i32 %4, metadata !27, metadata !DIExpression()), !dbg !33
  store i32 %4, i32* @result, align 4, !dbg !40, !tbaa !41
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !45
  br label %return

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  %last_index.017 = phi i32 [ -1, %for.body.preheader ], [ %4, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %last_index.017, metadata !27, metadata !DIExpression()), !dbg !33
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !46
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !46, !tbaa !47
  %call = tail call i32 @atoi(i8* %0), !dbg !49
  call void @llvm.dbg.value(metadata i32 %call, metadata !30, metadata !DIExpression()), !dbg !50
  call void @llvm.dbg.value(metadata i32 %call, metadata !51, metadata !DIExpression()), !dbg !60
  %cmp.i = icmp slt i32 %call, 0, !dbg !63
  br i1 %cmp.i, label %is_palindrome.exit.thread, label %while.cond.preheader.i, !dbg !65

while.cond.preheader.i:                           ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 0, metadata !57, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i32 %call, metadata !51, metadata !DIExpression()), !dbg !60
  %cmp113.i = icmp eq i32 %call, 0, !dbg !66
  br i1 %cmp113.i, label %is_palindrome.exit, label %while.body.i, !dbg !67

while.body.i:                                     ; preds = %while.cond.preheader.i, %while.body.i
  %reversed.015.i = phi i32 [ %add.i, %while.body.i ], [ 0, %while.cond.preheader.i ]
  %n.addr.014.i = phi i32 [ %div12.i, %while.body.i ], [ %call, %while.cond.preheader.i ]
  call void @llvm.dbg.value(metadata i32 %reversed.015.i, metadata !57, metadata !DIExpression()), !dbg !60
  call void @llvm.dbg.value(metadata i32 %n.addr.014.i, metadata !51, metadata !DIExpression()), !dbg !60
  %rem11.i = urem i32 %n.addr.014.i, 10, !dbg !68
  call void @llvm.dbg.value(metadata i32 %rem11.i, metadata !58, metadata !DIExpression()), !dbg !69
  %mul.i = mul nsw i32 %reversed.015.i, 10, !dbg !70
  %add.i = add nsw i32 %rem11.i, %mul.i, !dbg !71
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !57, metadata !DIExpression()), !dbg !60
  %div12.i = udiv i32 %n.addr.014.i, 10, !dbg !72
  call void @llvm.dbg.value(metadata i32 %div12.i, metadata !51, metadata !DIExpression()), !dbg !60
  %1 = icmp ugt i32 %n.addr.014.i, 9, !dbg !66
  br i1 %1, label %while.body.i, label %is_palindrome.exit, !dbg !67, !llvm.loop !73

is_palindrome.exit:                               ; preds = %while.body.i, %while.cond.preheader.i
  %reversed.0.lcssa.i = phi i32 [ 0, %while.cond.preheader.i ], [ %add.i, %while.body.i ], !dbg !60
  call void @llvm.dbg.value(metadata i32 %reversed.0.lcssa.i, metadata !57, metadata !DIExpression()), !dbg !60
  %cmp2.i = icmp eq i32 %reversed.0.lcssa.i, %call, !dbg !75
  %2 = trunc i64 %indvars.iv to i32, !dbg !76
  %3 = add i32 %2, -1, !dbg !76
  br i1 %cmp2.i, label %for.cond, label %is_palindrome.exit.thread, !dbg !76

is_palindrome.exit.thread:                        ; preds = %is_palindrome.exit, %for.body
  br label %for.cond, !dbg !76

for.cond:                                         ; preds = %is_palindrome.exit, %is_palindrome.exit.thread
  %4 = phi i32 [ %last_index.017, %is_palindrome.exit.thread ], [ %3, %is_palindrome.exit ]
  call void @llvm.dbg.value(metadata i32 %4, metadata !27, metadata !DIExpression()), !dbg !33
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !77
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !37
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !38
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !39, !llvm.loop !78

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !33
  ret i32 %retval.0, !dbg !80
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 27, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 43, type: !20, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !30}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 43, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 43, type: !22)
!27 = !DILocalVariable(name: "last_index", scope: !19, file: !7, line: 48, type: !10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 50, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 50, column: 5)
!30 = !DILocalVariable(name: "value", scope: !31, file: !7, line: 51, type: !10)
!31 = distinct !DILexicalBlock(scope: !32, file: !7, line: 50, column: 36)
!32 = distinct !DILexicalBlock(scope: !29, file: !7, line: 50, column: 5)
!33 = !DILocation(line: 0, scope: !19)
!34 = !DILocation(line: 44, column: 14, scope: !35)
!35 = distinct !DILexicalBlock(scope: !19, file: !7, line: 44, column: 9)
!36 = !DILocation(line: 44, column: 9, scope: !19)
!37 = !DILocation(line: 0, scope: !29)
!38 = !DILocation(line: 50, column: 23, scope: !32)
!39 = !DILocation(line: 50, column: 5, scope: !29)
!40 = !DILocation(line: 58, column: 12, scope: !19)
!41 = !{!42, !42, i64 0}
!42 = !{!"int", !43, i64 0}
!43 = !{!"omnipotent char", !44, i64 0}
!44 = !{!"Simple C/C++ TBAA"}
!45 = !DILocation(line: 60, column: 5, scope: !19)
!46 = !DILocation(line: 51, column: 26, scope: !31)
!47 = !{!48, !48, i64 0}
!48 = !{!"any pointer", !43, i64 0}
!49 = !DILocation(line: 51, column: 21, scope: !31)
!50 = !DILocation(line: 0, scope: !31)
!51 = !DILocalVariable(name: "n", arg: 1, scope: !52, file: !7, line: 29, type: !10)
!52 = distinct !DISubprogram(name: "is_palindrome", scope: !7, file: !7, line: 29, type: !53, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !55)
!53 = !DISubroutineType(types: !54)
!54 = !{!10, !10}
!55 = !{!51, !56, !57, !58}
!56 = !DILocalVariable(name: "original", scope: !52, file: !7, line: 33, type: !10)
!57 = !DILocalVariable(name: "reversed", scope: !52, file: !7, line: 34, type: !10)
!58 = !DILocalVariable(name: "digit", scope: !59, file: !7, line: 36, type: !10)
!59 = distinct !DILexicalBlock(scope: !52, file: !7, line: 35, column: 19)
!60 = !DILocation(line: 0, scope: !52, inlinedAt: !61)
!61 = distinct !DILocation(line: 52, column: 13, scope: !62)
!62 = distinct !DILexicalBlock(scope: !31, file: !7, line: 52, column: 13)
!63 = !DILocation(line: 30, column: 11, scope: !64, inlinedAt: !61)
!64 = distinct !DILexicalBlock(scope: !52, file: !7, line: 30, column: 9)
!65 = !DILocation(line: 30, column: 9, scope: !52, inlinedAt: !61)
!66 = !DILocation(line: 35, column: 14, scope: !52, inlinedAt: !61)
!67 = !DILocation(line: 35, column: 5, scope: !52, inlinedAt: !61)
!68 = !DILocation(line: 36, column: 23, scope: !59, inlinedAt: !61)
!69 = !DILocation(line: 0, scope: !59, inlinedAt: !61)
!70 = !DILocation(line: 37, column: 29, scope: !59, inlinedAt: !61)
!71 = !DILocation(line: 37, column: 34, scope: !59, inlinedAt: !61)
!72 = !DILocation(line: 38, column: 11, scope: !59, inlinedAt: !61)
!73 = distinct !{!73, !67, !74}
!74 = !DILocation(line: 39, column: 5, scope: !52, inlinedAt: !61)
!75 = !DILocation(line: 40, column: 21, scope: !52, inlinedAt: !61)
!76 = !DILocation(line: 52, column: 13, scope: !31)
!77 = !DILocation(line: 50, column: 31, scope: !32)
!78 = distinct !{!78, !39, !79}
!79 = !DILocation(line: 55, column: 5, scope: !29)
!80 = !DILocation(line: 63, column: 1, scope: !19)

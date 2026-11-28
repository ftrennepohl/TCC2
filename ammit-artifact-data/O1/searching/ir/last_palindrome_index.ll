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

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !27, metadata !DIExpression()), !dbg !33
  store i32 %spec.select, i32* @result, align 4, !dbg !40, !tbaa !41
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !45
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %last_index.014 = phi i32 [ -1, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %last_index.014, metadata !27, metadata !DIExpression()), !dbg !33
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !46
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !46, !tbaa !47
  %call = call i32 @atoi(i8* %0), !dbg !49
  call void @llvm.dbg.value(metadata i32 %call, metadata !30, metadata !DIExpression()), !dbg !50
  %call2 = call fastcc i32 @is_palindrome(i32 %call), !dbg !51
  %tobool = icmp eq i32 %call2, 0, !dbg !51
  %1 = trunc i64 %indvars.iv to i32, !dbg !53
  %2 = add i32 %1, -1, !dbg !53
  %spec.select = select i1 %tobool, i32 %last_index.014, i32 %2, !dbg !53
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !27, metadata !DIExpression()), !dbg !33
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !54
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !37
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !38
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !39, !llvm.loop !55

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !33
  ret i32 %retval.0, !dbg !57
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #1

; Function Attrs: norecurse nounwind readnone uwtable
define internal fastcc i32 @is_palindrome(i32 %n) unnamed_addr #2 !dbg !58 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !62, metadata !DIExpression()), !dbg !67
  %cmp = icmp slt i32 %n, 0, !dbg !68
  br i1 %cmp, label %return, label %while.cond.preheader, !dbg !70

while.cond.preheader:                             ; preds = %entry
  call void @llvm.dbg.value(metadata i32 0, metadata !64, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %n, metadata !62, metadata !DIExpression()), !dbg !67
  %cmp111 = icmp eq i32 %n, 0, !dbg !71
  br i1 %cmp111, label %while.end, label %while.body, !dbg !72

while.body:                                       ; preds = %while.cond.preheader, %while.body
  %reversed.013 = phi i32 [ %add, %while.body ], [ 0, %while.cond.preheader ]
  %n.addr.012 = phi i32 [ %div, %while.body ], [ %n, %while.cond.preheader ]
  call void @llvm.dbg.value(metadata i32 %reversed.013, metadata !64, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %n.addr.012, metadata !62, metadata !DIExpression()), !dbg !67
  %rem = srem i32 %n.addr.012, 10, !dbg !73
  call void @llvm.dbg.value(metadata i32 %rem, metadata !65, metadata !DIExpression()), !dbg !74
  %mul = mul nsw i32 %reversed.013, 10, !dbg !75
  %add = add nsw i32 %mul, %rem, !dbg !76
  call void @llvm.dbg.value(metadata i32 %add, metadata !64, metadata !DIExpression()), !dbg !67
  %div = sdiv i32 %n.addr.012, 10, !dbg !77
  call void @llvm.dbg.value(metadata i32 %div, metadata !62, metadata !DIExpression()), !dbg !67
  %cmp1 = icmp sgt i32 %n.addr.012, 9, !dbg !71
  br i1 %cmp1, label %while.body, label %while.end, !dbg !72, !llvm.loop !78

while.end:                                        ; preds = %while.body, %while.cond.preheader
  %reversed.0.lcssa = phi i32 [ 0, %while.cond.preheader ], [ %add, %while.body ], !dbg !67
  call void @llvm.dbg.value(metadata i32 %reversed.0.lcssa, metadata !64, metadata !DIExpression()), !dbg !67
  %cmp2 = icmp eq i32 %reversed.0.lcssa, %n, !dbg !80
  %conv = zext i1 %cmp2 to i32, !dbg !80
  br label %return

return:                                           ; preds = %entry, %while.end
  %retval.0 = phi i32 [ %conv, %while.end ], [ 0, %entry ], !dbg !67
  ret i32 %retval.0, !dbg !81
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #3

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #4

attributes #0 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind readnone speculatable willreturn }
attributes #4 = { nofree nounwind }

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
!51 = !DILocation(line: 52, column: 13, scope: !52)
!52 = distinct !DILexicalBlock(scope: !31, file: !7, line: 52, column: 13)
!53 = !DILocation(line: 52, column: 13, scope: !31)
!54 = !DILocation(line: 50, column: 31, scope: !32)
!55 = distinct !{!55, !39, !56}
!56 = !DILocation(line: 55, column: 5, scope: !29)
!57 = !DILocation(line: 63, column: 1, scope: !19)
!58 = distinct !DISubprogram(name: "is_palindrome", scope: !7, file: !7, line: 29, type: !59, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !61)
!59 = !DISubroutineType(types: !60)
!60 = !{!10, !10}
!61 = !{!62, !63, !64, !65}
!62 = !DILocalVariable(name: "n", arg: 1, scope: !58, file: !7, line: 29, type: !10)
!63 = !DILocalVariable(name: "original", scope: !58, file: !7, line: 33, type: !10)
!64 = !DILocalVariable(name: "reversed", scope: !58, file: !7, line: 34, type: !10)
!65 = !DILocalVariable(name: "digit", scope: !66, file: !7, line: 36, type: !10)
!66 = distinct !DILexicalBlock(scope: !58, file: !7, line: 35, column: 19)
!67 = !DILocation(line: 0, scope: !58)
!68 = !DILocation(line: 30, column: 11, scope: !69)
!69 = distinct !DILexicalBlock(scope: !58, file: !7, line: 30, column: 9)
!70 = !DILocation(line: 30, column: 9, scope: !58)
!71 = !DILocation(line: 35, column: 14, scope: !58)
!72 = !DILocation(line: 35, column: 5, scope: !58)
!73 = !DILocation(line: 36, column: 23, scope: !66)
!74 = !DILocation(line: 0, scope: !66)
!75 = !DILocation(line: 37, column: 29, scope: !66)
!76 = !DILocation(line: 37, column: 34, scope: !66)
!77 = !DILocation(line: 38, column: 11, scope: !66)
!78 = distinct !{!78, !72, !79}
!79 = !DILocation(line: 39, column: 5, scope: !58)
!80 = !DILocation(line: 40, column: 21, scope: !58)
!81 = !DILocation(line: 41, column: 1, scope: !58)

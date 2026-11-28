; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !36
  %cmp = icmp slt i32 %argc, 2, !dbg !37
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !39

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !31, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 0, metadata !30, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 0, metadata !29, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 0, metadata !28, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 1, metadata !27, metadata !DIExpression()), !dbg !36
  %wide.trip.count = zext i32 %argc to i64, !dbg !41
  br label %for.body, !dbg !42

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %total.1, metadata !30, metadata !DIExpression()), !dbg !36
  store i32 %total.1, i32* @result, align 4, !dbg !43, !tbaa !44
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !48
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %total.028 = phi i32 [ 0, %for.body.preheader ], [ %total.1, %for.body ]
  %prefix_sum.027 = phi i32 [ 0, %for.body.preheader ], [ %add, %for.body ]
  %odd_count.026 = phi i32 [ 0, %for.body.preheader ], [ %odd_count.1, %for.body ]
  %even_count.025 = phi i32 [ 1, %for.body.preheader ], [ %even_count.1, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !31, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 %total.028, metadata !30, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %prefix_sum.027, metadata !29, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %odd_count.026, metadata !28, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %even_count.025, metadata !27, metadata !DIExpression()), !dbg !36
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !49
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !49, !tbaa !50
  %call = tail call i32 @atoi(i8* %0), !dbg !52
  call void @llvm.dbg.value(metadata i32 %call, metadata !33, metadata !DIExpression()), !dbg !53
  %add = add nsw i32 %call, %prefix_sum.027, !dbg !54
  call void @llvm.dbg.value(metadata i32 %add, metadata !29, metadata !DIExpression()), !dbg !36
  %and = and i32 %add, 1, !dbg !55
  %cmp2 = icmp eq i32 %and, 0, !dbg !57
  call void @llvm.dbg.value(metadata i32 undef, metadata !30, metadata !DIExpression()), !dbg !36
  %1 = xor i32 %and, 1, !dbg !58
  %even_count.1 = add nuw nsw i32 %1, %even_count.025, !dbg !58
  %not.cmp2 = xor i1 %cmp2, true, !dbg !58
  %inc6 = zext i1 %not.cmp2 to i32, !dbg !58
  %odd_count.1 = add nuw nsw i32 %odd_count.026, %inc6, !dbg !58
  %even_count.0.pn = select i1 %cmp2, i32 %even_count.025, i32 %odd_count.026, !dbg !58
  %total.1 = add nuw nsw i32 %even_count.0.pn, %total.028, !dbg !59
  call void @llvm.dbg.value(metadata i32 %total.1, metadata !30, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %odd_count.1, metadata !28, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %even_count.1, metadata !27, metadata !DIExpression()), !dbg !36
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !60
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !31, metadata !DIExpression()), !dbg !40
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !41
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !42, !llvm.loop !61

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !36
  ret i32 %retval.0, !dbg !63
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 20, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 23, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 25, type: !20, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !29, !30, !31, !33}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 25, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 25, type: !22)
!27 = !DILocalVariable(name: "even_count", scope: !19, file: !7, line: 31, type: !10)
!28 = !DILocalVariable(name: "odd_count", scope: !19, file: !7, line: 32, type: !10)
!29 = !DILocalVariable(name: "prefix_sum", scope: !19, file: !7, line: 33, type: !10)
!30 = !DILocalVariable(name: "total", scope: !19, file: !7, line: 34, type: !10)
!31 = !DILocalVariable(name: "i", scope: !32, file: !7, line: 36, type: !10)
!32 = distinct !DILexicalBlock(scope: !19, file: !7, line: 36, column: 5)
!33 = !DILocalVariable(name: "value", scope: !34, file: !7, line: 37, type: !10)
!34 = distinct !DILexicalBlock(scope: !35, file: !7, line: 36, column: 36)
!35 = distinct !DILexicalBlock(scope: !32, file: !7, line: 36, column: 5)
!36 = !DILocation(line: 0, scope: !19)
!37 = !DILocation(line: 26, column: 14, scope: !38)
!38 = distinct !DILexicalBlock(scope: !19, file: !7, line: 26, column: 9)
!39 = !DILocation(line: 26, column: 9, scope: !19)
!40 = !DILocation(line: 0, scope: !32)
!41 = !DILocation(line: 36, column: 23, scope: !35)
!42 = !DILocation(line: 36, column: 5, scope: !32)
!43 = !DILocation(line: 51, column: 12, scope: !19)
!44 = !{!45, !45, i64 0}
!45 = !{!"int", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C/C++ TBAA"}
!48 = !DILocation(line: 53, column: 5, scope: !19)
!49 = !DILocation(line: 37, column: 26, scope: !34)
!50 = !{!51, !51, i64 0}
!51 = !{!"any pointer", !46, i64 0}
!52 = !DILocation(line: 37, column: 21, scope: !34)
!53 = !DILocation(line: 0, scope: !34)
!54 = !DILocation(line: 38, column: 20, scope: !34)
!55 = !DILocation(line: 40, column: 25, scope: !56)
!56 = distinct !DILexicalBlock(scope: !34, file: !7, line: 40, column: 13)
!57 = !DILocation(line: 40, column: 30, scope: !56)
!58 = !DILocation(line: 40, column: 13, scope: !34)
!59 = !DILocation(line: 0, scope: !56)
!60 = !DILocation(line: 36, column: 31, scope: !35)
!61 = distinct !{!61, !42, !62}
!62 = !DILocation(line: 49, column: 5, scope: !32)
!63 = !DILocation(line: 56, column: 1, scope: !19)

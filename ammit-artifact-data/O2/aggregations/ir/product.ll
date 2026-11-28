; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/product.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/product.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !30
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !30
  %cmp = icmp slt i32 %argc, 2, !dbg !31
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !33

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !28, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i32 1, metadata !27, metadata !DIExpression()), !dbg !30
  %wide.trip.count = zext i32 %argc to i64, !dbg !35
  br label %for.body, !dbg !37

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %mul, metadata !27, metadata !DIExpression()), !dbg !30
  store i32 %mul, i32* @result, align 4, !dbg !38, !tbaa !39
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !43
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %product.010 = phi i32 [ 1, %for.body.preheader ], [ %mul, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i32 %product.010, metadata !27, metadata !DIExpression()), !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !44
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !44, !tbaa !46
  %call = tail call i32 @atoi(i8* %0), !dbg !48
  %mul = mul nsw i32 %call, %product.010, !dbg !49
  call void @llvm.dbg.value(metadata i32 %mul, metadata !27, metadata !DIExpression()), !dbg !30
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !50
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !34
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !35
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !37, !llvm.loop !51

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !30
  ret i32 %retval.0, !dbg !53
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 16, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/product.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 19, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/product.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 21, type: !20, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 21, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 21, type: !22)
!27 = !DILocalVariable(name: "product", scope: !19, file: !7, line: 26, type: !10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 28, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 28, column: 5)
!30 = !DILocation(line: 0, scope: !19)
!31 = !DILocation(line: 22, column: 14, scope: !32)
!32 = distinct !DILexicalBlock(scope: !19, file: !7, line: 22, column: 9)
!33 = !DILocation(line: 22, column: 9, scope: !19)
!34 = !DILocation(line: 0, scope: !29)
!35 = !DILocation(line: 28, column: 23, scope: !36)
!36 = distinct !DILexicalBlock(scope: !29, file: !7, line: 28, column: 5)
!37 = !DILocation(line: 28, column: 5, scope: !29)
!38 = !DILocation(line: 32, column: 12, scope: !19)
!39 = !{!40, !40, i64 0}
!40 = !{!"int", !41, i64 0}
!41 = !{!"omnipotent char", !42, i64 0}
!42 = !{!"Simple C/C++ TBAA"}
!43 = !DILocation(line: 34, column: 5, scope: !19)
!44 = !DILocation(line: 29, column: 25, scope: !45)
!45 = distinct !DILexicalBlock(scope: !36, file: !7, line: 28, column: 36)
!46 = !{!47, !47, i64 0}
!47 = !{!"any pointer", !41, i64 0}
!48 = !DILocation(line: 29, column: 20, scope: !45)
!49 = !DILocation(line: 29, column: 17, scope: !45)
!50 = !DILocation(line: 28, column: 31, scope: !36)
!51 = distinct !{!51, !37, !52}
!52 = !DILocation(line: 30, column: 5, scope: !29)
!53 = !DILocation(line: 37, column: 1, scope: !19)

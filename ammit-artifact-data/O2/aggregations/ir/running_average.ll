; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !31
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !31
  %cmp = icmp slt i32 %argc, 2, !dbg !32
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !34

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !29, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 0, metadata !28, metadata !DIExpression()), !dbg !31
  call void @llvm.dbg.value(metadata i32 0, metadata !27, metadata !DIExpression()), !dbg !31
  %wide.trip.count = zext i32 %argc to i64, !dbg !36
  br label %for.body, !dbg !38

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %add2, metadata !28, metadata !DIExpression()), !dbg !31
  store i32 %add2, i32* @result, align 4, !dbg !39, !tbaa !40
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !44
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %total_running_average.015 = phi i32 [ 0, %for.body.preheader ], [ %add2, %for.body ]
  %sum.014 = phi i32 [ 0, %for.body.preheader ], [ %add, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !29, metadata !DIExpression()), !dbg !35
  call void @llvm.dbg.value(metadata i32 %total_running_average.015, metadata !28, metadata !DIExpression()), !dbg !31
  call void @llvm.dbg.value(metadata i32 %sum.014, metadata !27, metadata !DIExpression()), !dbg !31
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !45
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !45, !tbaa !47
  %call = tail call i32 @atoi(i8* %0), !dbg !49
  %add = add nsw i32 %call, %sum.014, !dbg !50
  call void @llvm.dbg.value(metadata i32 %add, metadata !27, metadata !DIExpression()), !dbg !31
  %1 = trunc i64 %indvars.iv to i32, !dbg !51
  %div = sdiv i32 %add, %1, !dbg !51
  %add2 = add nsw i32 %div, %total_running_average.015, !dbg !52
  call void @llvm.dbg.value(metadata i32 %add2, metadata !28, metadata !DIExpression()), !dbg !31
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !29, metadata !DIExpression()), !dbg !35
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !36
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !38, !llvm.loop !54

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !31
  ret i32 %retval.0, !dbg !56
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 21, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 24, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/running_average.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 26, type: !20, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !24)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !{!25, !26, !27, !28, !29}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 26, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 26, type: !22)
!27 = !DILocalVariable(name: "sum", scope: !19, file: !7, line: 31, type: !10)
!28 = !DILocalVariable(name: "total_running_average", scope: !19, file: !7, line: 32, type: !10)
!29 = !DILocalVariable(name: "i", scope: !30, file: !7, line: 34, type: !10)
!30 = distinct !DILexicalBlock(scope: !19, file: !7, line: 34, column: 5)
!31 = !DILocation(line: 0, scope: !19)
!32 = !DILocation(line: 27, column: 14, scope: !33)
!33 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 9)
!34 = !DILocation(line: 27, column: 9, scope: !19)
!35 = !DILocation(line: 0, scope: !30)
!36 = !DILocation(line: 34, column: 23, scope: !37)
!37 = distinct !DILexicalBlock(scope: !30, file: !7, line: 34, column: 5)
!38 = !DILocation(line: 34, column: 5, scope: !30)
!39 = !DILocation(line: 39, column: 12, scope: !19)
!40 = !{!41, !41, i64 0}
!41 = !{!"int", !42, i64 0}
!42 = !{!"omnipotent char", !43, i64 0}
!43 = !{!"Simple C/C++ TBAA"}
!44 = !DILocation(line: 41, column: 5, scope: !19)
!45 = !DILocation(line: 35, column: 21, scope: !46)
!46 = distinct !DILexicalBlock(scope: !37, file: !7, line: 34, column: 36)
!47 = !{!48, !48, i64 0}
!48 = !{!"any pointer", !42, i64 0}
!49 = !DILocation(line: 35, column: 16, scope: !46)
!50 = !DILocation(line: 35, column: 13, scope: !46)
!51 = !DILocation(line: 36, column: 38, scope: !46)
!52 = !DILocation(line: 36, column: 31, scope: !46)
!53 = !DILocation(line: 34, column: 31, scope: !37)
!54 = distinct !{!54, !38, !55}
!55 = !DILocation(line: 37, column: 5, scope: !30)
!56 = !DILocation(line: 44, column: 1, scope: !19)

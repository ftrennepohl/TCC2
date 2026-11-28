; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind readnone uwtable
define dso_local i32 @is_power_of_two(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = tail call i32 @llvm.ctpop.i32(i32 %n), !dbg !25, !range !26
  %cmp1 = icmp ult i32 %0, 2, !dbg !25
  %cmp.inv = icmp sgt i32 %n, 0, !dbg !25
  %narrow = and i1 %cmp.inv, %cmp1, !dbg !25
  %retval.0 = zext i1 %narrow to i32, !dbg !25
  ret i32 %retval.0, !dbg !27
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !28 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !34, metadata !DIExpression()), !dbg !42
  call void @llvm.dbg.value(metadata i8** %argv, metadata !35, metadata !DIExpression()), !dbg !42
  %cmp = icmp slt i32 %argc, 2, !dbg !43
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !45

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !37, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 0, metadata !36, metadata !DIExpression()), !dbg !42
  %wide.trip.count = zext i32 %argc to i64, !dbg !47
  br label %for.body, !dbg !48

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !36, metadata !DIExpression()), !dbg !42
  store i32 %spec.select, i32* @result, align 4, !dbg !49, !tbaa !50
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !54
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %count.015 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !37, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 %count.015, metadata !36, metadata !DIExpression()), !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !55
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !55, !tbaa !56
  %call = tail call i32 @atoi(i8* %0), !dbg !58
  call void @llvm.dbg.value(metadata i32 %call, metadata !39, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %call, metadata !23, metadata !DIExpression()) #5, !dbg !60
  %1 = tail call i32 @llvm.ctpop.i32(i32 %call) #5, !dbg !63, !range !26
  %cmp1.i = icmp ult i32 %1, 2, !dbg !63
  %cmp.inv.i = icmp sgt i32 %call, 0, !dbg !63
  %not.tobool = and i1 %cmp.inv.i, %cmp1.i, !dbg !64
  %inc = zext i1 %not.tobool to i32, !dbg !64
  %spec.select = add nuw nsw i32 %count.015, %inc, !dbg !64
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !36, metadata !DIExpression()), !dbg !42
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !65
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !37, metadata !DIExpression()), !dbg !46
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !47
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !48, !llvm.loop !66

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !42
  ret i32 %retval.0, !dbg !68
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #3

; Function Attrs: nounwind readnone speculatable willreturn
declare i32 @llvm.ctpop.i32(i32) #3

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #4

attributes #0 = { nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind readnone speculatable willreturn }
attributes #4 = { nofree nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 17, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 20, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/powers_of_two.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_power_of_two", scope: !7, file: !7, line: 22, type: !20, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 22, type: !10)
!24 = !DILocation(line: 0, scope: !19)
!25 = !DILocation(line: 23, column: 9, scope: !19)
!26 = !{i32 0, i32 33}
!27 = !DILocation(line: 28, column: 1, scope: !19)
!28 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 30, type: !29, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !33)
!29 = !DISubroutineType(types: !30)
!30 = !{!10, !10, !31}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!33 = !{!34, !35, !36, !37, !39}
!34 = !DILocalVariable(name: "argc", arg: 1, scope: !28, file: !7, line: 30, type: !10)
!35 = !DILocalVariable(name: "argv", arg: 2, scope: !28, file: !7, line: 30, type: !31)
!36 = !DILocalVariable(name: "count", scope: !28, file: !7, line: 35, type: !10)
!37 = !DILocalVariable(name: "i", scope: !38, file: !7, line: 37, type: !10)
!38 = distinct !DILexicalBlock(scope: !28, file: !7, line: 37, column: 5)
!39 = !DILocalVariable(name: "value", scope: !40, file: !7, line: 38, type: !10)
!40 = distinct !DILexicalBlock(scope: !41, file: !7, line: 37, column: 36)
!41 = distinct !DILexicalBlock(scope: !38, file: !7, line: 37, column: 5)
!42 = !DILocation(line: 0, scope: !28)
!43 = !DILocation(line: 31, column: 14, scope: !44)
!44 = distinct !DILexicalBlock(scope: !28, file: !7, line: 31, column: 9)
!45 = !DILocation(line: 31, column: 9, scope: !28)
!46 = !DILocation(line: 0, scope: !38)
!47 = !DILocation(line: 37, column: 23, scope: !41)
!48 = !DILocation(line: 37, column: 5, scope: !38)
!49 = !DILocation(line: 45, column: 12, scope: !28)
!50 = !{!51, !51, i64 0}
!51 = !{!"int", !52, i64 0}
!52 = !{!"omnipotent char", !53, i64 0}
!53 = !{!"Simple C/C++ TBAA"}
!54 = !DILocation(line: 47, column: 5, scope: !28)
!55 = !DILocation(line: 38, column: 26, scope: !40)
!56 = !{!57, !57, i64 0}
!57 = !{!"any pointer", !52, i64 0}
!58 = !DILocation(line: 38, column: 21, scope: !40)
!59 = !DILocation(line: 0, scope: !40)
!60 = !DILocation(line: 0, scope: !19, inlinedAt: !61)
!61 = distinct !DILocation(line: 39, column: 13, scope: !62)
!62 = distinct !DILexicalBlock(scope: !40, file: !7, line: 39, column: 13)
!63 = !DILocation(line: 23, column: 9, scope: !19, inlinedAt: !61)
!64 = !DILocation(line: 39, column: 13, scope: !40)
!65 = !DILocation(line: 37, column: 31, scope: !41)
!66 = distinct !{!66, !48, !67}
!67 = !DILocation(line: 42, column: 5, scope: !38)
!68 = !DILocation(line: 50, column: 1, scope: !28)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !34
  %cmp = icmp slt i32 %argc, 2, !dbg !35
  br i1 %cmp, label %return, label %for.cond.preheader, !dbg !37

for.cond.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !27, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i32 2, metadata !28, metadata !DIExpression()), !dbg !38
  %cmp121 = icmp eq i32 %argc, 2, !dbg !39
  br i1 %cmp121, label %cleanup9, label %for.body.preheader, !dbg !40

for.body.preheader:                               ; preds = %for.cond.preheader
  %0 = zext i32 %argc to i64, !dbg !40
  %arrayidx.phi.trans.insert = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !41
  %.pre = load i8*, i8** %arrayidx.phi.trans.insert, align 8, !dbg !42, !tbaa !43
  br label %for.body, !dbg !40

for.body:                                         ; preds = %for.body, %for.body.preheader
  %1 = phi i8* [ %2, %for.body ], [ %.pre, %for.body.preheader ], !dbg !42
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body ], [ 2, %for.body.preheader ]
  %is_sorted.023 = phi i32 [ %.is_sorted.0, %for.body ], [ 1, %for.body.preheader ]
  call void @llvm.dbg.value(metadata i32 %is_sorted.023, metadata !27, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !28, metadata !DIExpression()), !dbg !38
  %call = tail call i32 @atoi(i8* %1), !dbg !47
  call void @llvm.dbg.value(metadata i32 %call, metadata !30, metadata !DIExpression()), !dbg !41
  %arrayidx3 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !48
  %2 = load i8*, i8** %arrayidx3, align 8, !dbg !48, !tbaa !43
  %call4 = tail call i32 @atoi(i8* %2), !dbg !49
  call void @llvm.dbg.value(metadata i32 %call4, metadata !33, metadata !DIExpression()), !dbg !41
  %cmp5 = icmp slt i32 %call4, %call, !dbg !50
  %.is_sorted.0 = select i1 %cmp5, i32 0, i32 %is_sorted.023, !dbg !52
  call void @llvm.dbg.value(metadata i32 %.is_sorted.0, metadata !27, metadata !DIExpression()), !dbg !34
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !38
  %cmp5.not = xor i1 %cmp5, true
  %cmp1 = icmp ult i64 %indvars.iv.next, %0, !dbg !39
  %or.cond = and i1 %cmp1, %cmp5.not
  call void @llvm.dbg.value(metadata i32 %.is_sorted.0, metadata !27, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !28, metadata !DIExpression()), !dbg !38
  br i1 %or.cond, label %for.body, label %cleanup9, !llvm.loop !54

cleanup9:                                         ; preds = %for.body, %for.cond.preheader
  %is_sorted.2 = phi i32 [ 1, %for.cond.preheader ], [ %.is_sorted.0, %for.body ], !dbg !34
  call void @llvm.dbg.value(metadata i32 %is_sorted.2, metadata !27, metadata !DIExpression()), !dbg !34
  store i32 %is_sorted.2, i32* @result, align 4, !dbg !56, !tbaa !57
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !59
  br label %return

return:                                           ; preds = %entry, %cleanup9
  %retval.0 = phi i32 [ 0, %cleanup9 ], [ 1, %entry ], !dbg !34
  ret i32 %retval.0, !dbg !60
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 24, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_sorted.c", directory: "/CC-Artifact")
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
!24 = !{!25, !26, !27, !28, !30, !33}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 26, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 26, type: !22)
!27 = !DILocalVariable(name: "is_sorted", scope: !19, file: !7, line: 31, type: !10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 33, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 33, column: 5)
!30 = !DILocalVariable(name: "prev", scope: !31, file: !7, line: 34, type: !10)
!31 = distinct !DILexicalBlock(scope: !32, file: !7, line: 33, column: 36)
!32 = distinct !DILexicalBlock(scope: !29, file: !7, line: 33, column: 5)
!33 = !DILocalVariable(name: "curr", scope: !31, file: !7, line: 35, type: !10)
!34 = !DILocation(line: 0, scope: !19)
!35 = !DILocation(line: 27, column: 14, scope: !36)
!36 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 9)
!37 = !DILocation(line: 27, column: 9, scope: !19)
!38 = !DILocation(line: 0, scope: !29)
!39 = !DILocation(line: 33, column: 23, scope: !32)
!40 = !DILocation(line: 33, column: 5, scope: !29)
!41 = !DILocation(line: 0, scope: !31)
!42 = !DILocation(line: 34, column: 25, scope: !31)
!43 = !{!44, !44, i64 0}
!44 = !{!"any pointer", !45, i64 0}
!45 = !{!"omnipotent char", !46, i64 0}
!46 = !{!"Simple C/C++ TBAA"}
!47 = !DILocation(line: 34, column: 20, scope: !31)
!48 = !DILocation(line: 35, column: 25, scope: !31)
!49 = !DILocation(line: 35, column: 20, scope: !31)
!50 = !DILocation(line: 36, column: 18, scope: !51)
!51 = distinct !DILexicalBlock(scope: !31, file: !7, line: 36, column: 13)
!52 = !DILocation(line: 0, scope: !32)
!53 = !DILocation(line: 33, column: 31, scope: !32)
!54 = distinct !{!54, !40, !55}
!55 = !DILocation(line: 40, column: 5, scope: !29)
!56 = !DILocation(line: 43, column: 12, scope: !19)
!57 = !{!58, !58, i64 0}
!58 = !{!"int", !45, i64 0}
!59 = !DILocation(line: 45, column: 5, scope: !19)
!60 = !DILocation(line: 48, column: 1, scope: !19)

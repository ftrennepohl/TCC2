; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c"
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
  br i1 %cmp, label %return, label %for.cond.preheader, !dbg !39

for.cond.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 0, metadata !28, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 2, metadata !30, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 1, metadata !29, metadata !DIExpression()), !dbg !36
  %cmp126 = icmp eq i32 %argc, 2, !dbg !41
  br i1 %cmp126, label %for.cond.cleanup, label %for.body.preheader, !dbg !42

for.body.preheader:                               ; preds = %for.cond.preheader
  %wide.trip.count = zext i32 %argc to i64, !dbg !41
  %arrayidx.phi.trans.insert = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !43
  %.pre = load i8*, i8** %arrayidx.phi.trans.insert, align 8, !dbg !44, !tbaa !45
  br label %for.body, !dbg !42

for.cond.cleanup.loopexit:                        ; preds = %for.body
  %phitmp = add i32 %add, 1, !dbg !49
  br label %for.cond.cleanup, !dbg !49

for.cond.cleanup:                                 ; preds = %for.cond.cleanup.loopexit, %for.cond.preheader
  %total.0.lcssa = phi i32 [ 1, %for.cond.preheader ], [ %phitmp, %for.cond.cleanup.loopexit ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !28, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %total.0.lcssa, metadata !28, metadata !DIExpression()), !dbg !36
  store i32 %total.0.lcssa, i32* @result, align 4, !dbg !50, !tbaa !51
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !53
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %0 = phi i8* [ %.pre, %for.body.preheader ], [ %1, %for.body ], !dbg !44
  %indvars.iv = phi i64 [ 2, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %total.029 = phi i32 [ 0, %for.body.preheader ], [ %add, %for.body ]
  %length.027 = phi i32 [ 1, %for.body.preheader ], [ %length.1, %for.body ]
  call void @llvm.dbg.value(metadata i32 %total.029, metadata !28, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !30, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata i32 %length.027, metadata !29, metadata !DIExpression()), !dbg !36
  %call = tail call i32 @atoi(i8* %0), !dbg !54
  call void @llvm.dbg.value(metadata i32 %call, metadata !32, metadata !DIExpression()), !dbg !43
  %arrayidx4 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !55
  %1 = load i8*, i8** %arrayidx4, align 8, !dbg !55, !tbaa !45
  %call5 = tail call i32 @atoi(i8* %1), !dbg !56
  call void @llvm.dbg.value(metadata i32 %call5, metadata !35, metadata !DIExpression()), !dbg !43
  %cmp6 = icmp sgt i32 %call5, %call, !dbg !57
  %inc = add nsw i32 %length.027, 1, !dbg !59
  %length.1 = select i1 %cmp6, i32 %inc, i32 1, !dbg !59
  call void @llvm.dbg.value(metadata i32 %length.1, metadata !29, metadata !DIExpression()), !dbg !36
  %add = add nsw i32 %length.1, %total.029, !dbg !60
  call void @llvm.dbg.value(metadata i32 %add, metadata !28, metadata !DIExpression()), !dbg !36
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !61
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !30, metadata !DIExpression()), !dbg !40
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !41
  br i1 %exitcond, label %for.cond.cleanup.loopexit, label %for.body, !dbg !42, !llvm.loop !62

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !36
  ret i32 %retval.0, !dbg !64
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 27, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c", directory: "/CC-Artifact")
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
!24 = !{!25, !26, !27, !28, !29, !30, !32, !35}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 29, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 29, type: !22)
!27 = !DILocalVariable(name: "n", scope: !19, file: !7, line: 34, type: !10)
!28 = !DILocalVariable(name: "total", scope: !19, file: !7, line: 35, type: !10)
!29 = !DILocalVariable(name: "length", scope: !19, file: !7, line: 36, type: !10)
!30 = !DILocalVariable(name: "i", scope: !31, file: !7, line: 38, type: !10)
!31 = distinct !DILexicalBlock(scope: !19, file: !7, line: 38, column: 5)
!32 = !DILocalVariable(name: "prev", scope: !33, file: !7, line: 39, type: !10)
!33 = distinct !DILexicalBlock(scope: !34, file: !7, line: 38, column: 34)
!34 = distinct !DILexicalBlock(scope: !31, file: !7, line: 38, column: 5)
!35 = !DILocalVariable(name: "curr", scope: !33, file: !7, line: 40, type: !10)
!36 = !DILocation(line: 0, scope: !19)
!37 = !DILocation(line: 30, column: 14, scope: !38)
!38 = distinct !DILexicalBlock(scope: !19, file: !7, line: 30, column: 9)
!39 = !DILocation(line: 30, column: 9, scope: !19)
!40 = !DILocation(line: 0, scope: !31)
!41 = !DILocation(line: 38, column: 23, scope: !34)
!42 = !DILocation(line: 38, column: 5, scope: !31)
!43 = !DILocation(line: 0, scope: !33)
!44 = !DILocation(line: 39, column: 25, scope: !33)
!45 = !{!46, !46, i64 0}
!46 = !{!"any pointer", !47, i64 0}
!47 = !{!"omnipotent char", !48, i64 0}
!48 = !{!"Simple C/C++ TBAA"}
!49 = !DILocation(line: 50, column: 11, scope: !19)
!50 = !DILocation(line: 53, column: 12, scope: !19)
!51 = !{!52, !52, i64 0}
!52 = !{!"int", !47, i64 0}
!53 = !DILocation(line: 55, column: 5, scope: !19)
!54 = !DILocation(line: 39, column: 20, scope: !33)
!55 = !DILocation(line: 40, column: 25, scope: !33)
!56 = !DILocation(line: 40, column: 20, scope: !33)
!57 = !DILocation(line: 41, column: 18, scope: !58)
!58 = distinct !DILexicalBlock(scope: !33, file: !7, line: 41, column: 13)
!59 = !DILocation(line: 41, column: 13, scope: !33)
!60 = !DILocation(line: 46, column: 15, scope: !33)
!61 = !DILocation(line: 38, column: 30, scope: !34)
!62 = distinct !{!62, !42, !63}
!63 = !DILocation(line: 47, column: 5, scope: !31)
!64 = !DILocation(line: 58, column: 1, scope: !19)

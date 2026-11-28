; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !25, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i8** %argv, metadata !26, metadata !DIExpression()), !dbg !37
  %cmp = icmp slt i32 %argc, 3, !dbg !38
  br i1 %cmp, label %return, label %if.end, !dbg !40

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !41
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !41, !tbaa !42
  %call = tail call i32 @atoi(i8* %0), !dbg !46
  call void @llvm.dbg.value(metadata i32 %call, metadata !27, metadata !DIExpression()), !dbg !37
  %arrayidx1 = getelementptr inbounds i8*, i8** %argv, i64 2, !dbg !47
  %1 = load i8*, i8** %arrayidx1, align 8, !dbg !47, !tbaa !42
  %call2 = tail call i32 @atoi(i8* %1), !dbg !48
  call void @llvm.dbg.value(metadata i32 %call2, metadata !28, metadata !DIExpression()), !dbg !37
  %cmp3 = icmp slt i32 %call2, %call, !dbg !49
  %spec.select = select i1 %cmp3, i32 %call, i32 %call2, !dbg !50
  call void @llvm.dbg.value(metadata i32 undef, metadata !27, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !28, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 3, metadata !32, metadata !DIExpression()), !dbg !51
  %cmp640 = icmp eq i32 %argc, 3, !dbg !52
  br i1 %cmp640, label %for.cond.cleanup, label %for.body.preheader, !dbg !53

for.body.preheader:                               ; preds = %if.end
  %spec.select38 = select i1 %cmp3, i32 %call2, i32 %call, !dbg !50
  call void @llvm.dbg.value(metadata i32 %spec.select38, metadata !27, metadata !DIExpression()), !dbg !37
  %wide.trip.count = zext i32 %argc to i64, !dbg !52
  br label %for.body, !dbg !53

for.cond.cleanup:                                 ; preds = %for.body, %if.end
  %second.1.lcssa = phi i32 [ %spec.select, %if.end ], [ %second.2, %for.body ], !dbg !37
  call void @llvm.dbg.value(metadata i32 %second.1.lcssa, metadata !28, metadata !DIExpression()), !dbg !37
  store i32 %second.1.lcssa, i32* @result, align 4, !dbg !54, !tbaa !55
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !57
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 3, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %first.142 = phi i32 [ %spec.select38, %for.body.preheader ], [ %first.2, %for.body ]
  %second.141 = phi i32 [ %spec.select, %for.body.preheader ], [ %second.2, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !32, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %first.142, metadata !27, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %second.141, metadata !28, metadata !DIExpression()), !dbg !37
  %arrayidx7 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !58
  %2 = load i8*, i8** %arrayidx7, align 8, !dbg !58, !tbaa !42
  %call8 = tail call i32 @atoi(i8* %2), !dbg !59
  call void @llvm.dbg.value(metadata i32 %call8, metadata !34, metadata !DIExpression()), !dbg !60
  %cmp9 = icmp slt i32 %call8, %first.142, !dbg !61
  %cmp11 = icmp sge i32 %call8, %second.141, !dbg !63
  %cmp12 = icmp eq i32 %call8, %first.142, !dbg !63
  %or.cond = or i1 %cmp11, %cmp12, !dbg !63
  %spec.select39 = select i1 %or.cond, i32 %second.141, i32 %call8, !dbg !63
  %second.2 = select i1 %cmp9, i32 %first.142, i32 %spec.select39, !dbg !63
  %first.2 = select i1 %cmp9, i32 %call8, i32 %first.142, !dbg !63
  call void @llvm.dbg.value(metadata i32 %first.2, metadata !27, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %second.2, metadata !28, metadata !DIExpression()), !dbg !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !64
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !32, metadata !DIExpression()), !dbg !51
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !52
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !53, !llvm.loop !65

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !37
  ret i32 %retval.0, !dbg !67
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 19, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/second_smallest.c", directory: "/CC-Artifact")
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
!24 = !{!25, !26, !27, !28, !29, !32, !34}
!25 = !DILocalVariable(name: "argc", arg: 1, scope: !19, file: !7, line: 21, type: !10)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !19, file: !7, line: 21, type: !22)
!27 = !DILocalVariable(name: "first", scope: !19, file: !7, line: 26, type: !10)
!28 = !DILocalVariable(name: "second", scope: !19, file: !7, line: 27, type: !10)
!29 = !DILocalVariable(name: "temp", scope: !30, file: !7, line: 30, type: !10)
!30 = distinct !DILexicalBlock(scope: !31, file: !7, line: 29, column: 25)
!31 = distinct !DILexicalBlock(scope: !19, file: !7, line: 29, column: 9)
!32 = !DILocalVariable(name: "i", scope: !33, file: !7, line: 35, type: !10)
!33 = distinct !DILexicalBlock(scope: !19, file: !7, line: 35, column: 5)
!34 = !DILocalVariable(name: "value", scope: !35, file: !7, line: 36, type: !10)
!35 = distinct !DILexicalBlock(scope: !36, file: !7, line: 35, column: 36)
!36 = distinct !DILexicalBlock(scope: !33, file: !7, line: 35, column: 5)
!37 = !DILocation(line: 0, scope: !19)
!38 = !DILocation(line: 22, column: 14, scope: !39)
!39 = distinct !DILexicalBlock(scope: !19, file: !7, line: 22, column: 9)
!40 = !DILocation(line: 22, column: 9, scope: !19)
!41 = !DILocation(line: 26, column: 22, scope: !19)
!42 = !{!43, !43, i64 0}
!43 = !{!"any pointer", !44, i64 0}
!44 = !{!"omnipotent char", !45, i64 0}
!45 = !{!"Simple C/C++ TBAA"}
!46 = !DILocation(line: 26, column: 17, scope: !19)
!47 = !DILocation(line: 27, column: 23, scope: !19)
!48 = !DILocation(line: 27, column: 18, scope: !19)
!49 = !DILocation(line: 29, column: 16, scope: !31)
!50 = !DILocation(line: 29, column: 9, scope: !19)
!51 = !DILocation(line: 0, scope: !33)
!52 = !DILocation(line: 35, column: 23, scope: !36)
!53 = !DILocation(line: 35, column: 5, scope: !33)
!54 = !DILocation(line: 46, column: 12, scope: !19)
!55 = !{!56, !56, i64 0}
!56 = !{!"int", !44, i64 0}
!57 = !DILocation(line: 48, column: 5, scope: !19)
!58 = !DILocation(line: 36, column: 26, scope: !35)
!59 = !DILocation(line: 36, column: 21, scope: !35)
!60 = !DILocation(line: 0, scope: !35)
!61 = !DILocation(line: 37, column: 19, scope: !62)
!62 = distinct !DILexicalBlock(scope: !35, file: !7, line: 37, column: 13)
!63 = !DILocation(line: 37, column: 13, scope: !35)
!64 = !DILocation(line: 35, column: 31, scope: !36)
!65 = distinct !{!65, !53, !66}
!66 = !DILocation(line: 43, column: 5, scope: !33)
!67 = !DILocation(line: 51, column: 1, scope: !19)

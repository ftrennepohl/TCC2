; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !43
  %cmp = icmp slt i32 %argc, 2, !dbg !44
  br i1 %cmp, label %return, label %if.end, !dbg !46

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !47
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !43
  %conv = sext i32 %sub to i64, !dbg !48
  %mul = shl nuw nsw i64 %conv, 2, !dbg !49
  %call = tail call i8* @malloc(i64 %mul), !dbg !50
  %0 = bitcast i8* %call to i32*, !dbg !51
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !43
  %tobool = icmp eq i8* %call, null, !dbg !52
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !54

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !55
  %wide.trip.count79 = zext i32 %sub to i64, !dbg !56
  br label %for.body, !dbg !58

for.cond9.preheader:                              ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 1, metadata !37, metadata !DIExpression()), !dbg !59
  %cmp1071 = icmp sgt i32 %argc, 2, !dbg !60
  br i1 %cmp1071, label %for.body13.preheader, label %for.cond.cleanup12, !dbg !61

for.body13.preheader:                             ; preds = %for.cond9.preheader
  %wide.trip.count = zext i32 %sub to i64, !dbg !60
  br label %for.body13, !dbg !61

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv77 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next78, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv77, metadata !35, metadata !DIExpression()), !dbg !55
  %indvars.iv.next78 = add nuw nsw i64 %indvars.iv77, 1, !dbg !62
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next78, !dbg !64
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !64, !tbaa !65
  %call5 = tail call i32 @atoi(i8* %1), !dbg !69
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv77, !dbg !70
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !71, !tbaa !72
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next78, metadata !35, metadata !DIExpression()), !dbg !55
  %exitcond80 = icmp eq i64 %indvars.iv.next78, %wide.trip.count79, !dbg !56
  br i1 %exitcond80, label %for.cond9.preheader, label %for.body, !dbg !58, !llvm.loop !74

for.cond.cleanup12:                               ; preds = %while.end, %for.cond9.preheader
  %2 = load i32, i32* %0, align 4, !dbg !76, !tbaa !72
  store i32 %2, i32* @result, align 4, !dbg !77, !tbaa !72
  tail call void @free(i8* nonnull %call), !dbg !78
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !79
  br label %return, !dbg !80

for.body13:                                       ; preds = %while.end, %for.body13.preheader
  %indvars.iv = phi i64 [ 1, %for.body13.preheader ], [ %indvars.iv.next, %while.end ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !37, metadata !DIExpression()), !dbg !59
  %arrayidx15 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !81
  %3 = load i32, i32* %arrayidx15, align 4, !dbg !81, !tbaa !72
  call void @llvm.dbg.value(metadata i32 %3, metadata !39, metadata !DIExpression()), !dbg !82
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !42, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !82
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !42, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !82
  br label %land.rhs, !dbg !83

land.rhs:                                         ; preds = %for.body13, %while.body
  %indvars.iv75 = phi i64 [ %indvars.iv, %for.body13 ], [ %indvars.iv.next76, %while.body ]
  %j.070 = shl i64 %indvars.iv75, 32, !dbg !84
  %sext = add i64 %j.070, -4294967296, !dbg !84
  %idxprom19 = ashr exact i64 %sext, 32, !dbg !84
  %arrayidx20 = getelementptr inbounds i32, i32* %0, i64 %idxprom19, !dbg !84
  %4 = load i32, i32* %arrayidx20, align 4, !dbg !84, !tbaa !72
  %cmp21 = icmp sgt i32 %4, %3, !dbg !85
  br i1 %cmp21, label %while.body, label %while.end, !dbg !86

while.body:                                       ; preds = %land.rhs
  %arrayidx27 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv75, !dbg !87
  store i32 %4, i32* %arrayidx27, align 4, !dbg !89, !tbaa !72
  call void @llvm.dbg.value(metadata i64 %indvars.iv75, metadata !42, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !82
  call void @llvm.dbg.value(metadata i64 %indvars.iv75, metadata !42, metadata !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !82
  %5 = icmp sgt i64 %indvars.iv75, 1
  %indvars.iv.next76 = add nsw i64 %indvars.iv75, -1, !dbg !82
  br i1 %5, label %land.rhs, label %while.end, !dbg !83, !llvm.loop !90

while.end:                                        ; preds = %while.body, %land.rhs
  %j.0.in.lcssa = phi i64 [ 0, %while.body ], [ %indvars.iv75, %land.rhs ]
  %sext81 = shl i64 %j.0.in.lcssa, 32, !dbg !92
  %idxprom29 = ashr exact i64 %sext81, 32, !dbg !92
  %arrayidx30 = getelementptr inbounds i32, i32* %0, i64 %idxprom29, !dbg !92
  store i32 %3, i32* %arrayidx30, align 4, !dbg !93, !tbaa !72
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !94
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !37, metadata !DIExpression()), !dbg !59
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !60
  br i1 %exitcond, label %for.cond.cleanup12, label %for.body13, !dbg !61, !llvm.loop !95

return:                                           ; preds = %for.cond.cleanup12, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup12 ], [ 1, %if.end ], !dbg !43
  ret i32 %retval.1, !dbg !97
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #4

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #5

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind readnone speculatable willreturn }
attributes #5 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/insertion_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 19, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !26, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35, !37, !39, !42}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 21, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 21, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 27, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 30, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 34, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 34, column: 5)
!37 = !DILocalVariable(name: "i", scope: !38, file: !10, line: 39, type: !7)
!38 = distinct !DILexicalBlock(scope: !25, file: !10, line: 39, column: 5)
!39 = !DILocalVariable(name: "key", scope: !40, file: !10, line: 40, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !10, line: 39, column: 33)
!41 = distinct !DILexicalBlock(scope: !38, file: !10, line: 39, column: 5)
!42 = !DILocalVariable(name: "j", scope: !40, file: !10, line: 41, type: !7)
!43 = !DILocation(line: 0, scope: !25)
!44 = !DILocation(line: 23, column: 14, scope: !45)
!45 = distinct !DILexicalBlock(scope: !25, file: !10, line: 23, column: 9)
!46 = !DILocation(line: 23, column: 9, scope: !25)
!47 = !DILocation(line: 27, column: 18, scope: !25)
!48 = !DILocation(line: 30, column: 31, scope: !25)
!49 = !DILocation(line: 30, column: 48, scope: !25)
!50 = !DILocation(line: 30, column: 24, scope: !25)
!51 = !DILocation(line: 30, column: 17, scope: !25)
!52 = !DILocation(line: 31, column: 10, scope: !53)
!53 = distinct !DILexicalBlock(scope: !25, file: !10, line: 31, column: 9)
!54 = !DILocation(line: 31, column: 9, scope: !25)
!55 = !DILocation(line: 0, scope: !36)
!56 = !DILocation(line: 34, column: 23, scope: !57)
!57 = distinct !DILexicalBlock(scope: !36, file: !10, line: 34, column: 5)
!58 = !DILocation(line: 34, column: 5, scope: !36)
!59 = !DILocation(line: 0, scope: !38)
!60 = !DILocation(line: 39, column: 23, scope: !41)
!61 = !DILocation(line: 39, column: 5, scope: !38)
!62 = !DILocation(line: 35, column: 31, scope: !63)
!63 = distinct !DILexicalBlock(scope: !57, file: !10, line: 34, column: 33)
!64 = !DILocation(line: 35, column: 24, scope: !63)
!65 = !{!66, !66, i64 0}
!66 = !{!"any pointer", !67, i64 0}
!67 = !{!"omnipotent char", !68, i64 0}
!68 = !{!"Simple C/C++ TBAA"}
!69 = !DILocation(line: 35, column: 19, scope: !63)
!70 = !DILocation(line: 35, column: 9, scope: !63)
!71 = !DILocation(line: 35, column: 17, scope: !63)
!72 = !{!73, !73, i64 0}
!73 = !{!"int", !67, i64 0}
!74 = distinct !{!74, !58, !75}
!75 = !DILocation(line: 36, column: 5, scope: !36)
!76 = !DILocation(line: 51, column: 14, scope: !25)
!77 = !DILocation(line: 51, column: 12, scope: !25)
!78 = !DILocation(line: 53, column: 5, scope: !25)
!79 = !DILocation(line: 55, column: 5, scope: !25)
!80 = !DILocation(line: 56, column: 5, scope: !25)
!81 = !DILocation(line: 40, column: 19, scope: !40)
!82 = !DILocation(line: 0, scope: !40)
!83 = !DILocation(line: 43, column: 23, scope: !40)
!84 = !DILocation(line: 43, column: 26, scope: !40)
!85 = !DILocation(line: 43, column: 34, scope: !40)
!86 = !DILocation(line: 43, column: 9, scope: !40)
!87 = !DILocation(line: 44, column: 13, scope: !88)
!88 = distinct !DILexicalBlock(scope: !40, file: !10, line: 43, column: 41)
!89 = !DILocation(line: 44, column: 25, scope: !88)
!90 = distinct !{!90, !86, !91}
!91 = !DILocation(line: 46, column: 9, scope: !40)
!92 = !DILocation(line: 47, column: 9, scope: !40)
!93 = !DILocation(line: 47, column: 21, scope: !40)
!94 = !DILocation(line: 39, column: 28, scope: !41)
!95 = distinct !{!95, !61, !96}
!96 = !DILocation(line: 48, column: 5, scope: !38)
!97 = !DILocation(line: 57, column: 1, scope: !25)

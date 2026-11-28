; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !39
  %cmp = icmp slt i32 %argc, 2, !dbg !40
  br i1 %cmp, label %return, label %if.end, !dbg !42

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !43
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !39
  %conv = sext i32 %sub to i64, !dbg !44
  %mul = shl nuw nsw i64 %conv, 2, !dbg !45
  %call = tail call i8* @malloc(i64 %mul), !dbg !46
  %0 = bitcast i8* %call to i32*, !dbg !47
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !39
  %tobool = icmp eq i8* %call, null, !dbg !48
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !50

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !51
  %wide.trip.count = zext i32 %sub to i64, !dbg !52
  br label %for.body, !dbg !54

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32* %0, metadata !55, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32 %sub, metadata !60, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32 0, metadata !61, metadata !DIExpression()), !dbg !74
  %cmp44.i = icmp sgt i32 %argc, 2, !dbg !75
  br i1 %cmp44.i, label %for.cond1.preheader.preheader.i, label %while.body.preheader.i, !dbg !76

for.cond1.preheader.preheader.i:                  ; preds = %for.cond.cleanup
  %1 = add nsw i32 %argc, -2, !dbg !76
  %2 = add i32 %argc, -2, !dbg !76
  br label %for.cond1.preheader.i, !dbg !76

for.cond1.preheader.i:                            ; preds = %for.cond.cleanup5.i, %for.cond1.preheader.preheader.i
  %i.045.i = phi i32 [ 0, %for.cond1.preheader.preheader.i ], [ %inc21.i, %for.cond.cleanup5.i ]
  call void @llvm.dbg.value(metadata i32 %i.045.i, metadata !61, metadata !DIExpression()), !dbg !74
  call void @llvm.dbg.value(metadata i32 0, metadata !63, metadata !DIExpression()), !dbg !77
  %3 = sub i32 %2, %i.045.i, !dbg !78
  %4 = zext i32 %3 to i64, !dbg !78
  %5 = xor i32 %i.045.i, -1, !dbg !78
  %sub3.i = add i32 %sub, %5, !dbg !78
  %cmp442.i = icmp sgt i32 %sub3.i, 0, !dbg !79
  br i1 %cmp442.i, label %for.body6.preheader.i, label %for.cond.cleanup5.i, !dbg !80

for.body6.preheader.i:                            ; preds = %for.cond1.preheader.i
  %.pre.i = load i32, i32* %0, align 4, !dbg !81, !tbaa !82
  %xtraiter = and i64 %4, 1, !dbg !80
  %6 = icmp eq i32 %3, 1, !dbg !80
  br i1 %6, label %for.cond.cleanup5.i.loopexit.unr-lcssa, label %for.body6.preheader.i.new, !dbg !80

for.body6.preheader.i.new:                        ; preds = %for.body6.preheader.i
  %unroll_iter = sub nsw i64 %4, %xtraiter, !dbg !80
  br label %for.body6.i, !dbg !80

for.cond.cleanup5.i.loopexit.unr-lcssa:           ; preds = %for.inc.i.1, %for.body6.preheader.i
  %.unr = phi i32 [ %.pre.i, %for.body6.preheader.i ], [ %14, %for.inc.i.1 ]
  %indvars.iv.i.unr = phi i64 [ 0, %for.body6.preheader.i ], [ %indvars.iv.next.i.1, %for.inc.i.1 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !86
  br i1 %lcmp.mod, label %for.cond.cleanup5.i, label %for.body6.i.epil, !dbg !86

for.body6.i.epil:                                 ; preds = %for.cond.cleanup5.i.loopexit.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i.unr, metadata !63, metadata !DIExpression()), !dbg !77
  %indvars.iv.next.i.epil = add nuw nsw i64 %indvars.iv.i.unr, 1, !dbg !87
  %arrayidx8.i.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i.epil, !dbg !88
  %7 = load i32, i32* %arrayidx8.i.epil, align 4, !dbg !88, !tbaa !82
  %cmp9.i.epil = icmp sgt i32 %.unr, %7, !dbg !89
  br i1 %cmp9.i.epil, label %if.then.i.epil, label %for.cond.cleanup5.i, !dbg !86

if.then.i.epil:                                   ; preds = %for.body6.i.epil
  %arrayidx.i.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i.unr, !dbg !81
  call void @llvm.dbg.value(metadata i32 %.unr, metadata !67, metadata !DIExpression()), !dbg !90
  store i32 %7, i32* %arrayidx.i.epil, align 4, !dbg !91, !tbaa !82
  store i32 %.unr, i32* %arrayidx8.i.epil, align 4, !dbg !92, !tbaa !82
  br label %for.cond.cleanup5.i, !dbg !93

for.cond.cleanup5.i:                              ; preds = %for.cond.cleanup5.i.loopexit.unr-lcssa, %for.body6.i.epil, %if.then.i.epil, %for.cond1.preheader.i
  %inc21.i = add nuw nsw i32 %i.045.i, 1, !dbg !94
  call void @llvm.dbg.value(metadata i32 %inc21.i, metadata !61, metadata !DIExpression()), !dbg !74
  %exitcond48.i = icmp eq i32 %inc21.i, %1, !dbg !75
  br i1 %exitcond48.i, label %while.body.preheader.i, label %for.cond1.preheader.i, !dbg !76, !llvm.loop !95

for.body6.i:                                      ; preds = %for.inc.i.1, %for.body6.preheader.i.new
  %8 = phi i32 [ %.pre.i, %for.body6.preheader.i.new ], [ %14, %for.inc.i.1 ], !dbg !81
  %indvars.iv.i = phi i64 [ 0, %for.body6.preheader.i.new ], [ %indvars.iv.next.i.1, %for.inc.i.1 ]
  %niter = phi i64 [ %unroll_iter, %for.body6.preheader.i.new ], [ %niter.nsub.1, %for.inc.i.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !63, metadata !DIExpression()), !dbg !77
  %indvars.iv.next.i = or i64 %indvars.iv.i, 1, !dbg !87
  %arrayidx8.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i, !dbg !88
  %9 = load i32, i32* %arrayidx8.i, align 4, !dbg !88, !tbaa !82
  %cmp9.i = icmp sgt i32 %8, %9, !dbg !89
  br i1 %cmp9.i, label %if.then.i, label %for.inc.i, !dbg !86

if.then.i:                                        ; preds = %for.body6.i
  %arrayidx.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i, !dbg !81
  call void @llvm.dbg.value(metadata i32 %8, metadata !67, metadata !DIExpression()), !dbg !90
  store i32 %9, i32* %arrayidx.i, align 4, !dbg !91, !tbaa !82
  store i32 %8, i32* %arrayidx8.i, align 4, !dbg !92, !tbaa !82
  br label %for.inc.i, !dbg !93

for.inc.i:                                        ; preds = %if.then.i, %for.body6.i
  %10 = phi i32 [ %9, %for.body6.i ], [ %8, %if.then.i ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i, metadata !63, metadata !DIExpression()), !dbg !77
  %indvars.iv.next.i.1 = add nuw nsw i64 %indvars.iv.i, 2, !dbg !87
  %arrayidx8.i.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i.1, !dbg !88
  %11 = load i32, i32* %arrayidx8.i.1, align 4, !dbg !88, !tbaa !82
  %cmp9.i.1 = icmp sgt i32 %10, %11, !dbg !89
  br i1 %cmp9.i.1, label %if.then.i.1, label %for.inc.i.1, !dbg !86

while.body.preheader.i:                           ; preds = %for.cond.cleanup5.i, %for.cond.cleanup
  call void @llvm.dbg.value(metadata i32 17, metadata !37, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32* %0, metadata !97, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %sub, metadata !102, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 17, metadata !103, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 0, metadata !104, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %sub, metadata !105, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !108
  call void @llvm.dbg.value(metadata i32 0, metadata !104, metadata !DIExpression()), !dbg !108
  %sub.i = add nsw i32 %argc, -2, !dbg !110
  call void @llvm.dbg.value(metadata i32 %sub.i, metadata !105, metadata !DIExpression()), !dbg !108
  br label %while.body.i, !dbg !111

while.body.i:                                     ; preds = %cleanup.i, %while.body.preheader.i
  %right.08.i = phi i32 [ %right.1.i, %cleanup.i ], [ %sub.i, %while.body.preheader.i ]
  %left.07.i = phi i32 [ %left.1.i, %cleanup.i ], [ 0, %while.body.preheader.i ]
  call void @llvm.dbg.value(metadata i32 %right.08.i, metadata !105, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %left.07.i, metadata !104, metadata !DIExpression()), !dbg !108
  %sub1.i = sub nsw i32 %right.08.i, %left.07.i, !dbg !112
  %div.i = sdiv i32 %sub1.i, 2, !dbg !113
  %add.i = add nsw i32 %div.i, %left.07.i, !dbg !114
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !106, metadata !DIExpression()), !dbg !115
  %idxprom.i = sext i32 %add.i to i64, !dbg !116
  %arrayidx.i27 = getelementptr inbounds i32, i32* %0, i64 %idxprom.i, !dbg !116
  %12 = load i32, i32* %arrayidx.i27, align 4, !dbg !116, !tbaa !82
  %cmp2.i = icmp eq i32 %12, 17, !dbg !118
  br i1 %cmp2.i, label %binary_search.exit, label %cleanup.i, !dbg !111

cleanup.i:                                        ; preds = %while.body.i
  %cmp5.i = icmp slt i32 %12, 17, !dbg !119
  %add7.i = add nsw i32 %add.i, 1, !dbg !121
  %sub9.i = add nsw i32 %add.i, -1, !dbg !121
  %left.1.i = select i1 %cmp5.i, i32 %add7.i, i32 %left.07.i, !dbg !121
  %right.1.i = select i1 %cmp5.i, i32 %right.08.i, i32 %sub9.i, !dbg !121
  call void @llvm.dbg.value(metadata i32 %right.1.i, metadata !105, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %left.1.i, metadata !104, metadata !DIExpression()), !dbg !108
  %cmp.i = icmp slt i32 %right.1.i, %left.1.i, !dbg !122
  br i1 %cmp.i, label %binary_search.exit, label %while.body.i, !dbg !123

binary_search.exit:                               ; preds = %while.body.i, %cleanup.i
  %retval.2.i.ph = phi i32 [ %add.i, %while.body.i ], [ -1, %cleanup.i ]
  call void @llvm.dbg.value(metadata i32 %retval.2.i.ph, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %retval.2.i.ph, i32* @result, align 4, !dbg !124, !tbaa !82
  tail call void @free(i8* %call), !dbg !125
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !126
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !35, metadata !DIExpression()), !dbg !51
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !127
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !129
  %13 = load i8*, i8** %arrayidx, align 8, !dbg !129, !tbaa !130
  %call5 = tail call i32 @atoi(i8* %13), !dbg !132
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !133
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !134, !tbaa !82
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !35, metadata !DIExpression()), !dbg !51
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !52
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !54, !llvm.loop !135

return:                                           ; preds = %binary_search.exit, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %binary_search.exit ], [ 1, %if.end ], !dbg !39
  ret i32 %retval.1, !dbg !137

if.then.i.1:                                      ; preds = %for.inc.i
  %arrayidx.i.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i, !dbg !81
  call void @llvm.dbg.value(metadata i32 %10, metadata !67, metadata !DIExpression()), !dbg !90
  store i32 %11, i32* %arrayidx.i.1, align 4, !dbg !91, !tbaa !82
  store i32 %10, i32* %arrayidx8.i.1, align 4, !dbg !92, !tbaa !82
  br label %for.inc.i.1, !dbg !93

for.inc.i.1:                                      ; preds = %if.then.i.1, %for.inc.i
  %14 = phi i32 [ %11, %for.inc.i ], [ %10, %if.then.i.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.1, metadata !63, metadata !DIExpression()), !dbg !77
  %niter.nsub.1 = add i64 %niter, -2, !dbg !80
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !80
  br i1 %niter.ncmp.1, label %for.cond.cleanup5.i.loopexit.unr-lcssa, label %for.body6.i, !dbg !80, !llvm.loop !138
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 25, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/binary_search_17.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 27, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 57, type: !26, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35, !37, !38}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 57, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 57, type: !28)
!33 = !DILocalVariable(name: "count", scope: !25, file: !10, line: 62, type: !7)
!34 = !DILocalVariable(name: "arr", scope: !25, file: !10, line: 63, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 68, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 68, column: 5)
!37 = !DILocalVariable(name: "target", scope: !25, file: !10, line: 74, type: !7)
!38 = !DILocalVariable(name: "found_index", scope: !25, file: !10, line: 75, type: !7)
!39 = !DILocation(line: 0, scope: !25)
!40 = !DILocation(line: 58, column: 14, scope: !41)
!41 = distinct !DILexicalBlock(scope: !25, file: !10, line: 58, column: 9)
!42 = !DILocation(line: 58, column: 9, scope: !25)
!43 = !DILocation(line: 62, column: 22, scope: !25)
!44 = !DILocation(line: 63, column: 47, scope: !25)
!45 = !DILocation(line: 63, column: 53, scope: !25)
!46 = !DILocation(line: 63, column: 24, scope: !25)
!47 = !DILocation(line: 63, column: 16, scope: !25)
!48 = !DILocation(line: 64, column: 10, scope: !49)
!49 = distinct !DILexicalBlock(scope: !25, file: !10, line: 64, column: 9)
!50 = !DILocation(line: 64, column: 9, scope: !25)
!51 = !DILocation(line: 0, scope: !36)
!52 = !DILocation(line: 68, column: 23, scope: !53)
!53 = distinct !DILexicalBlock(scope: !36, file: !10, line: 68, column: 5)
!54 = !DILocation(line: 68, column: 5, scope: !36)
!55 = !DILocalVariable(name: "arr", arg: 1, scope: !56, file: !10, line: 29, type: !6)
!56 = distinct !DISubprogram(name: "bubble_sort", scope: !10, file: !10, line: 29, type: !57, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !59)
!57 = !DISubroutineType(types: !58)
!58 = !{null, !6, !7}
!59 = !{!55, !60, !61, !63, !67}
!60 = !DILocalVariable(name: "n", arg: 2, scope: !56, file: !10, line: 29, type: !7)
!61 = !DILocalVariable(name: "i", scope: !62, file: !10, line: 30, type: !7)
!62 = distinct !DILexicalBlock(scope: !56, file: !10, line: 30, column: 5)
!63 = !DILocalVariable(name: "j", scope: !64, file: !10, line: 31, type: !7)
!64 = distinct !DILexicalBlock(scope: !65, file: !10, line: 31, column: 9)
!65 = distinct !DILexicalBlock(scope: !66, file: !10, line: 30, column: 37)
!66 = distinct !DILexicalBlock(scope: !62, file: !10, line: 30, column: 5)
!67 = !DILocalVariable(name: "tmp", scope: !68, file: !10, line: 33, type: !7)
!68 = distinct !DILexicalBlock(scope: !69, file: !10, line: 32, column: 38)
!69 = distinct !DILexicalBlock(scope: !70, file: !10, line: 32, column: 17)
!70 = distinct !DILexicalBlock(scope: !71, file: !10, line: 31, column: 45)
!71 = distinct !DILexicalBlock(scope: !64, file: !10, line: 31, column: 9)
!72 = !DILocation(line: 0, scope: !56, inlinedAt: !73)
!73 = distinct !DILocation(line: 72, column: 5, scope: !25)
!74 = !DILocation(line: 0, scope: !62, inlinedAt: !73)
!75 = !DILocation(line: 30, column: 23, scope: !66, inlinedAt: !73)
!76 = !DILocation(line: 30, column: 5, scope: !62, inlinedAt: !73)
!77 = !DILocation(line: 0, scope: !64, inlinedAt: !73)
!78 = !DILocation(line: 31, column: 35, scope: !71, inlinedAt: !73)
!79 = !DILocation(line: 31, column: 27, scope: !71, inlinedAt: !73)
!80 = !DILocation(line: 31, column: 9, scope: !64, inlinedAt: !73)
!81 = !DILocation(line: 32, column: 17, scope: !69, inlinedAt: !73)
!82 = !{!83, !83, i64 0}
!83 = !{!"int", !84, i64 0}
!84 = !{!"omnipotent char", !85, i64 0}
!85 = !{!"Simple C/C++ TBAA"}
!86 = !DILocation(line: 32, column: 17, scope: !70, inlinedAt: !73)
!87 = !DILocation(line: 32, column: 32, scope: !69, inlinedAt: !73)
!88 = !DILocation(line: 32, column: 26, scope: !69, inlinedAt: !73)
!89 = !DILocation(line: 32, column: 24, scope: !69, inlinedAt: !73)
!90 = !DILocation(line: 0, scope: !68, inlinedAt: !73)
!91 = !DILocation(line: 34, column: 24, scope: !68, inlinedAt: !73)
!92 = !DILocation(line: 35, column: 28, scope: !68, inlinedAt: !73)
!93 = !DILocation(line: 36, column: 13, scope: !68, inlinedAt: !73)
!94 = !DILocation(line: 30, column: 32, scope: !66, inlinedAt: !73)
!95 = distinct !{!95, !76, !96}
!96 = !DILocation(line: 38, column: 5, scope: !62, inlinedAt: !73)
!97 = !DILocalVariable(name: "arr", arg: 1, scope: !98, file: !10, line: 41, type: !6)
!98 = distinct !DISubprogram(name: "binary_search", scope: !10, file: !10, line: 41, type: !99, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !101)
!99 = !DISubroutineType(types: !100)
!100 = !{!7, !6, !7, !7}
!101 = !{!97, !102, !103, !104, !105, !106}
!102 = !DILocalVariable(name: "n", arg: 2, scope: !98, file: !10, line: 41, type: !7)
!103 = !DILocalVariable(name: "target", arg: 3, scope: !98, file: !10, line: 41, type: !7)
!104 = !DILocalVariable(name: "left", scope: !98, file: !10, line: 42, type: !7)
!105 = !DILocalVariable(name: "right", scope: !98, file: !10, line: 43, type: !7)
!106 = !DILocalVariable(name: "mid", scope: !107, file: !10, line: 45, type: !7)
!107 = distinct !DILexicalBlock(scope: !98, file: !10, line: 44, column: 27)
!108 = !DILocation(line: 0, scope: !98, inlinedAt: !109)
!109 = distinct !DILocation(line: 75, column: 23, scope: !25)
!110 = !DILocation(line: 43, column: 19, scope: !98, inlinedAt: !109)
!111 = !DILocation(line: 46, column: 13, scope: !107, inlinedAt: !109)
!112 = !DILocation(line: 45, column: 33, scope: !107, inlinedAt: !109)
!113 = !DILocation(line: 45, column: 41, scope: !107, inlinedAt: !109)
!114 = !DILocation(line: 45, column: 24, scope: !107, inlinedAt: !109)
!115 = !DILocation(line: 0, scope: !107, inlinedAt: !109)
!116 = !DILocation(line: 46, column: 13, scope: !117, inlinedAt: !109)
!117 = distinct !DILexicalBlock(scope: !107, file: !10, line: 46, column: 13)
!118 = !DILocation(line: 46, column: 22, scope: !117, inlinedAt: !109)
!119 = !DILocation(line: 48, column: 29, scope: !120, inlinedAt: !109)
!120 = distinct !DILexicalBlock(scope: !117, file: !10, line: 48, column: 20)
!121 = !DILocation(line: 48, column: 20, scope: !117, inlinedAt: !109)
!122 = !DILocation(line: 44, column: 17, scope: !98, inlinedAt: !109)
!123 = !DILocation(line: 44, column: 5, scope: !98, inlinedAt: !109)
!124 = !DILocation(line: 77, column: 12, scope: !25)
!125 = !DILocation(line: 79, column: 5, scope: !25)
!126 = !DILocation(line: 81, column: 5, scope: !25)
!127 = !DILocation(line: 69, column: 30, scope: !128)
!128 = distinct !DILexicalBlock(scope: !53, file: !10, line: 68, column: 37)
!129 = !DILocation(line: 69, column: 23, scope: !128)
!130 = !{!131, !131, i64 0}
!131 = !{!"any pointer", !84, i64 0}
!132 = !DILocation(line: 69, column: 18, scope: !128)
!133 = !DILocation(line: 69, column: 9, scope: !128)
!134 = !DILocation(line: 69, column: 16, scope: !128)
!135 = distinct !{!135, !54, !136}
!136 = !DILocation(line: 70, column: 5, scope: !36)
!137 = !DILocation(line: 84, column: 1, scope: !25)
!138 = distinct !{!138, !80, !139}
!139 = !DILocation(line: 37, column: 9, scope: !64, inlinedAt: !73)

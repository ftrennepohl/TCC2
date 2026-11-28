; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !47
  %cmp = icmp slt i32 %argc, 2, !dbg !48
  br i1 %cmp, label %return, label %if.end, !dbg !50

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !51
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !47
  %conv = sext i32 %sub to i64, !dbg !52
  %mul = shl nuw nsw i64 %conv, 2, !dbg !53
  %call = tail call i8* @malloc(i64 %mul), !dbg !54
  %0 = bitcast i8* %call to i32*, !dbg !55
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !47
  %tobool = icmp eq i8* %call, null, !dbg !56
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !58

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !59
  %wide.trip.count101 = zext i32 %sub to i64, !dbg !60
  br label %for.body, !dbg !62

for.cond9.preheader:                              ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !63
  %cmp1188 = icmp sgt i32 %argc, 2, !dbg !64
  br i1 %cmp1188, label %for.body14.preheader, label %for.cond.cleanup13, !dbg !65

for.body14.preheader:                             ; preds = %for.cond9.preheader
  %1 = add nsw i32 %argc, -2, !dbg !65
  %wide.trip.count97 = zext i32 %1 to i64, !dbg !64
  %wide.trip.count = zext i32 %sub to i64, !dbg !66
  %2 = add nsw i64 %wide.trip.count101, -2, !dbg !65
  br label %for.body14, !dbg !65

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv99 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next100, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv99, metadata !35, metadata !DIExpression()), !dbg !59
  %indvars.iv.next100 = add nuw nsw i64 %indvars.iv99, 1, !dbg !68
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next100, !dbg !70
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !70, !tbaa !71
  %call5 = tail call i32 @atoi(i8* %3), !dbg !75
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv99, !dbg !76
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !77, !tbaa !78
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next100, metadata !35, metadata !DIExpression()), !dbg !59
  %exitcond102 = icmp eq i64 %indvars.iv.next100, %wide.trip.count101, !dbg !60
  br i1 %exitcond102, label %for.cond9.preheader, label %for.body, !dbg !62, !llvm.loop !80

for.cond.cleanup13:                               ; preds = %if.end43, %for.cond9.preheader
  %4 = load i32, i32* %0, align 4, !dbg !82, !tbaa !78
  store i32 %4, i32* @result, align 4, !dbg !83, !tbaa !78
  tail call void @free(i8* %call), !dbg !84
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !85
  br label %return, !dbg !86

for.body14:                                       ; preds = %if.end43, %for.body14.preheader
  %indvars.iv95 = phi i64 [ 0, %for.body14.preheader ], [ %indvars.iv.next96, %if.end43 ]
  %indvars.iv = phi i64 [ 1, %for.body14.preheader ], [ %indvars.iv.next, %if.end43 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !37, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !39, metadata !DIExpression()), !dbg !87
  %5 = sub i64 %2, %indvars.iv95, !dbg !88
  %indvars.iv.next96 = add nuw nsw i64 %indvars.iv95, 1, !dbg !88
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96, metadata !42, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !39, metadata !DIExpression()), !dbg !87
  %cmp1785 = icmp slt i64 %indvars.iv.next96, %conv, !dbg !90
  %6 = trunc i64 %indvars.iv95 to i32, !dbg !91
  br i1 %cmp1785, label %for.body20.preheader, label %for.cond.cleanup19, !dbg !91

for.body20.preheader:                             ; preds = %for.body14
  %7 = xor i64 %indvars.iv95, 3, !dbg !88
  %8 = add nuw i64 %7, %wide.trip.count101, !dbg !88
  %xtraiter = and i64 %8, 3, !dbg !91
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !91
  br i1 %lcmp.mod, label %for.body20.prol.loopexit, label %for.body20.prol, !dbg !91

for.body20.prol:                                  ; preds = %for.body20.preheader, %for.body20.prol
  %indvars.iv93.prol = phi i64 [ %indvars.iv.next94.prol, %for.body20.prol ], [ %indvars.iv, %for.body20.preheader ]
  %min_idx.086.prol = phi i32 [ %spec.select.prol, %for.body20.prol ], [ %6, %for.body20.preheader ]
  %prol.iter = phi i64 [ %prol.iter.sub, %for.body20.prol ], [ %xtraiter, %for.body20.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv93.prol, metadata !42, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i32 %min_idx.086.prol, metadata !39, metadata !DIExpression()), !dbg !87
  %arrayidx22.prol = getelementptr inbounds i32, i32* %0, i64 %indvars.iv93.prol, !dbg !92
  %9 = load i32, i32* %arrayidx22.prol, align 4, !dbg !92, !tbaa !78
  %idxprom23.prol = sext i32 %min_idx.086.prol to i64, !dbg !95
  %arrayidx24.prol = getelementptr inbounds i32, i32* %0, i64 %idxprom23.prol, !dbg !95
  %10 = load i32, i32* %arrayidx24.prol, align 4, !dbg !95, !tbaa !78
  %cmp25.prol = icmp slt i32 %9, %10, !dbg !96
  %11 = trunc i64 %indvars.iv93.prol to i32, !dbg !97
  %spec.select.prol = select i1 %cmp25.prol, i32 %11, i32 %min_idx.086.prol, !dbg !97
  call void @llvm.dbg.value(metadata i32 %spec.select.prol, metadata !39, metadata !DIExpression()), !dbg !87
  %indvars.iv.next94.prol = add nuw nsw i64 %indvars.iv93.prol, 1, !dbg !98
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.prol, metadata !42, metadata !DIExpression()), !dbg !89
  %prol.iter.sub = add i64 %prol.iter, -1, !dbg !91
  %prol.iter.cmp = icmp eq i64 %prol.iter.sub, 0, !dbg !91
  br i1 %prol.iter.cmp, label %for.body20.prol.loopexit, label %for.body20.prol, !dbg !91, !llvm.loop !99

for.body20.prol.loopexit:                         ; preds = %for.body20.prol, %for.body20.preheader
  %spec.select.lcssa.unr = phi i32 [ undef, %for.body20.preheader ], [ %spec.select.prol, %for.body20.prol ]
  %indvars.iv93.unr = phi i64 [ %indvars.iv, %for.body20.preheader ], [ %indvars.iv.next94.prol, %for.body20.prol ]
  %min_idx.086.unr = phi i32 [ %6, %for.body20.preheader ], [ %spec.select.prol, %for.body20.prol ]
  %12 = icmp ult i64 %5, 3, !dbg !91
  br i1 %12, label %for.cond.cleanup19, label %for.body20, !dbg !91

for.cond.cleanup19:                               ; preds = %for.body20.prol.loopexit, %for.body20, %for.body14
  %min_idx.0.lcssa = phi i32 [ %6, %for.body14 ], [ %spec.select.lcssa.unr, %for.body20.prol.loopexit ], [ %spec.select.3, %for.body20 ], !dbg !87
  call void @llvm.dbg.value(metadata i32 %min_idx.0.lcssa, metadata !39, metadata !DIExpression()), !dbg !87
  %13 = zext i32 %min_idx.0.lcssa to i64, !dbg !101
  %cmp32 = icmp eq i64 %indvars.iv95, %13, !dbg !101
  br i1 %cmp32, label %if.end43, label %if.then34, !dbg !102

for.body20:                                       ; preds = %for.body20.prol.loopexit, %for.body20
  %indvars.iv93 = phi i64 [ %indvars.iv.next94.3, %for.body20 ], [ %indvars.iv93.unr, %for.body20.prol.loopexit ]
  %min_idx.086 = phi i32 [ %spec.select.3, %for.body20 ], [ %min_idx.086.unr, %for.body20.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv93, metadata !42, metadata !DIExpression()), !dbg !89
  call void @llvm.dbg.value(metadata i32 %min_idx.086, metadata !39, metadata !DIExpression()), !dbg !87
  %arrayidx22 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv93, !dbg !92
  %14 = load i32, i32* %arrayidx22, align 4, !dbg !92, !tbaa !78
  %idxprom23 = sext i32 %min_idx.086 to i64, !dbg !95
  %arrayidx24 = getelementptr inbounds i32, i32* %0, i64 %idxprom23, !dbg !95
  %15 = load i32, i32* %arrayidx24, align 4, !dbg !95, !tbaa !78
  %cmp25 = icmp slt i32 %14, %15, !dbg !96
  %16 = trunc i64 %indvars.iv93 to i32, !dbg !97
  %spec.select = select i1 %cmp25, i32 %16, i32 %min_idx.086, !dbg !97
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !39, metadata !DIExpression()), !dbg !87
  %indvars.iv.next94 = add nuw nsw i64 %indvars.iv93, 1, !dbg !98
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94, metadata !42, metadata !DIExpression()), !dbg !89
  %arrayidx22.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next94, !dbg !92
  %17 = load i32, i32* %arrayidx22.1, align 4, !dbg !92, !tbaa !78
  %idxprom23.1 = sext i32 %spec.select to i64, !dbg !95
  %arrayidx24.1 = getelementptr inbounds i32, i32* %0, i64 %idxprom23.1, !dbg !95
  %18 = load i32, i32* %arrayidx24.1, align 4, !dbg !95, !tbaa !78
  %cmp25.1 = icmp slt i32 %17, %18, !dbg !96
  %19 = trunc i64 %indvars.iv.next94 to i32, !dbg !97
  %spec.select.1 = select i1 %cmp25.1, i32 %19, i32 %spec.select, !dbg !97
  call void @llvm.dbg.value(metadata i32 %spec.select.1, metadata !39, metadata !DIExpression()), !dbg !87
  %indvars.iv.next94.1 = add nuw nsw i64 %indvars.iv93, 2, !dbg !98
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.1, metadata !42, metadata !DIExpression()), !dbg !89
  %arrayidx22.2 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next94.1, !dbg !92
  %20 = load i32, i32* %arrayidx22.2, align 4, !dbg !92, !tbaa !78
  %idxprom23.2 = sext i32 %spec.select.1 to i64, !dbg !95
  %arrayidx24.2 = getelementptr inbounds i32, i32* %0, i64 %idxprom23.2, !dbg !95
  %21 = load i32, i32* %arrayidx24.2, align 4, !dbg !95, !tbaa !78
  %cmp25.2 = icmp slt i32 %20, %21, !dbg !96
  %22 = trunc i64 %indvars.iv.next94.1 to i32, !dbg !97
  %spec.select.2 = select i1 %cmp25.2, i32 %22, i32 %spec.select.1, !dbg !97
  call void @llvm.dbg.value(metadata i32 %spec.select.2, metadata !39, metadata !DIExpression()), !dbg !87
  %indvars.iv.next94.2 = add nuw nsw i64 %indvars.iv93, 3, !dbg !98
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.2, metadata !42, metadata !DIExpression()), !dbg !89
  %arrayidx22.3 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next94.2, !dbg !92
  %23 = load i32, i32* %arrayidx22.3, align 4, !dbg !92, !tbaa !78
  %idxprom23.3 = sext i32 %spec.select.2 to i64, !dbg !95
  %arrayidx24.3 = getelementptr inbounds i32, i32* %0, i64 %idxprom23.3, !dbg !95
  %24 = load i32, i32* %arrayidx24.3, align 4, !dbg !95, !tbaa !78
  %cmp25.3 = icmp slt i32 %23, %24, !dbg !96
  %25 = trunc i64 %indvars.iv.next94.2 to i32, !dbg !97
  %spec.select.3 = select i1 %cmp25.3, i32 %25, i32 %spec.select.2, !dbg !97
  call void @llvm.dbg.value(metadata i32 %spec.select.3, metadata !39, metadata !DIExpression()), !dbg !87
  %indvars.iv.next94.3 = add nuw nsw i64 %indvars.iv93, 4, !dbg !98
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.3, metadata !42, metadata !DIExpression()), !dbg !89
  %exitcond.3 = icmp eq i64 %indvars.iv.next94.3, %wide.trip.count, !dbg !90
  br i1 %exitcond.3, label %for.cond.cleanup19, label %for.body20, !dbg !91, !llvm.loop !103

if.then34:                                        ; preds = %for.cond.cleanup19
  %arrayidx36 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv95, !dbg !105
  %26 = load i32, i32* %arrayidx36, align 4, !dbg !105, !tbaa !78
  call void @llvm.dbg.value(metadata i32 %26, metadata !44, metadata !DIExpression()), !dbg !106
  %idxprom37 = sext i32 %min_idx.0.lcssa to i64, !dbg !107
  %arrayidx38 = getelementptr inbounds i32, i32* %0, i64 %idxprom37, !dbg !107
  %27 = load i32, i32* %arrayidx38, align 4, !dbg !107, !tbaa !78
  store i32 %27, i32* %arrayidx36, align 4, !dbg !108, !tbaa !78
  store i32 %26, i32* %arrayidx38, align 4, !dbg !109, !tbaa !78
  br label %if.end43, !dbg !110

if.end43:                                         ; preds = %for.cond.cleanup19, %if.then34
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96, metadata !37, metadata !DIExpression()), !dbg !63
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !65
  %exitcond98 = icmp eq i64 %indvars.iv.next96, %wide.trip.count97, !dbg !64
  br i1 %exitcond98, label %for.cond.cleanup13, label %for.body14, !dbg !65, !llvm.loop !111

return:                                           ; preds = %for.cond.cleanup13, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup13 ], [ 1, %if.end ], !dbg !47
  ret i32 %retval.1, !dbg !113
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/selection_sort.c", directory: "/CC-Artifact")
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
!30 = !{!31, !32, !33, !34, !35, !37, !39, !42, !44}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 21, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 21, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 27, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 29, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 32, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 32, column: 5)
!37 = !DILocalVariable(name: "i", scope: !38, file: !10, line: 37, type: !7)
!38 = distinct !DILexicalBlock(scope: !25, file: !10, line: 37, column: 5)
!39 = !DILocalVariable(name: "min_idx", scope: !40, file: !10, line: 38, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !10, line: 37, column: 37)
!41 = distinct !DILexicalBlock(scope: !38, file: !10, line: 37, column: 5)
!42 = !DILocalVariable(name: "j", scope: !43, file: !10, line: 39, type: !7)
!43 = distinct !DILexicalBlock(scope: !40, file: !10, line: 39, column: 9)
!44 = !DILocalVariable(name: "temp", scope: !45, file: !10, line: 45, type: !7)
!45 = distinct !DILexicalBlock(scope: !46, file: !10, line: 44, column: 27)
!46 = distinct !DILexicalBlock(scope: !40, file: !10, line: 44, column: 13)
!47 = !DILocation(line: 0, scope: !25)
!48 = !DILocation(line: 23, column: 14, scope: !49)
!49 = distinct !DILexicalBlock(scope: !25, file: !10, line: 23, column: 9)
!50 = !DILocation(line: 23, column: 9, scope: !25)
!51 = !DILocation(line: 27, column: 18, scope: !25)
!52 = !DILocation(line: 29, column: 31, scope: !25)
!53 = !DILocation(line: 29, column: 48, scope: !25)
!54 = !DILocation(line: 29, column: 24, scope: !25)
!55 = !DILocation(line: 29, column: 17, scope: !25)
!56 = !DILocation(line: 30, column: 10, scope: !57)
!57 = distinct !DILexicalBlock(scope: !25, file: !10, line: 30, column: 9)
!58 = !DILocation(line: 30, column: 9, scope: !25)
!59 = !DILocation(line: 0, scope: !36)
!60 = !DILocation(line: 32, column: 23, scope: !61)
!61 = distinct !DILexicalBlock(scope: !36, file: !10, line: 32, column: 5)
!62 = !DILocation(line: 32, column: 5, scope: !36)
!63 = !DILocation(line: 0, scope: !38)
!64 = !DILocation(line: 37, column: 23, scope: !41)
!65 = !DILocation(line: 37, column: 5, scope: !38)
!66 = !DILocation(line: 0, scope: !67)
!67 = distinct !DILexicalBlock(scope: !43, file: !10, line: 39, column: 9)
!68 = !DILocation(line: 33, column: 31, scope: !69)
!69 = distinct !DILexicalBlock(scope: !61, file: !10, line: 32, column: 33)
!70 = !DILocation(line: 33, column: 24, scope: !69)
!71 = !{!72, !72, i64 0}
!72 = !{!"any pointer", !73, i64 0}
!73 = !{!"omnipotent char", !74, i64 0}
!74 = !{!"Simple C/C++ TBAA"}
!75 = !DILocation(line: 33, column: 19, scope: !69)
!76 = !DILocation(line: 33, column: 9, scope: !69)
!77 = !DILocation(line: 33, column: 17, scope: !69)
!78 = !{!79, !79, i64 0}
!79 = !{!"int", !73, i64 0}
!80 = distinct !{!80, !62, !81}
!81 = !DILocation(line: 34, column: 5, scope: !36)
!82 = !DILocation(line: 51, column: 14, scope: !25)
!83 = !DILocation(line: 51, column: 12, scope: !25)
!84 = !DILocation(line: 53, column: 5, scope: !25)
!85 = !DILocation(line: 55, column: 5, scope: !25)
!86 = !DILocation(line: 56, column: 5, scope: !25)
!87 = !DILocation(line: 0, scope: !40)
!88 = !DILocation(line: 39, column: 24, scope: !43)
!89 = !DILocation(line: 0, scope: !43)
!90 = !DILocation(line: 39, column: 31, scope: !67)
!91 = !DILocation(line: 39, column: 9, scope: !43)
!92 = !DILocation(line: 40, column: 17, scope: !93)
!93 = distinct !DILexicalBlock(scope: !94, file: !10, line: 40, column: 17)
!94 = distinct !DILexicalBlock(scope: !67, file: !10, line: 39, column: 41)
!95 = !DILocation(line: 40, column: 27, scope: !93)
!96 = !DILocation(line: 40, column: 25, scope: !93)
!97 = !DILocation(line: 40, column: 17, scope: !94)
!98 = !DILocation(line: 39, column: 36, scope: !67)
!99 = distinct !{!99, !100}
!100 = !{!"llvm.loop.unroll.disable"}
!101 = !DILocation(line: 44, column: 21, scope: !46)
!102 = !DILocation(line: 44, column: 13, scope: !40)
!103 = distinct !{!103, !91, !104}
!104 = !DILocation(line: 43, column: 9, scope: !43)
!105 = !DILocation(line: 45, column: 24, scope: !45)
!106 = !DILocation(line: 0, scope: !45)
!107 = !DILocation(line: 46, column: 23, scope: !45)
!108 = !DILocation(line: 46, column: 21, scope: !45)
!109 = !DILocation(line: 47, column: 27, scope: !45)
!110 = !DILocation(line: 48, column: 9, scope: !45)
!111 = distinct !{!111, !65, !112}
!112 = !DILocation(line: 49, column: 5, scope: !38)
!113 = !DILocation(line: 57, column: 1, scope: !25)

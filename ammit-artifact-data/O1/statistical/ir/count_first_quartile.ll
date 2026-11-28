; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_first_quartile.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_first_quartile.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @swap(i32* nocapture %a, i32* nocapture %b) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !28, metadata !DIExpression()), !dbg !31
  call void @llvm.dbg.value(metadata i32* %b, metadata !29, metadata !DIExpression()), !dbg !31
  %0 = load i32, i32* %a, align 4, !dbg !32, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %0, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* %b, align 4, !dbg !37, !tbaa !33
  store i32 %1, i32* %a, align 4, !dbg !38, !tbaa !33
  store i32 %0, i32* %b, align 4, !dbg !39, !tbaa !33
  ret void, !dbg !40
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local i32 @partition(i32* nocapture %arr, i32 %left, i32 %right, i32 %pivot_index) local_unnamed_addr #0 !dbg !41 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !45, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %left, metadata !46, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %right, metadata !47, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %pivot_index, metadata !48, metadata !DIExpression()), !dbg !53
  %idxprom = sext i32 %pivot_index to i64, !dbg !54
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !54
  %0 = load i32, i32* %arrayidx, align 4, !dbg !54, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %0, metadata !49, metadata !DIExpression()), !dbg !53
  %idxprom3 = sext i32 %right to i64, !dbg !55
  %arrayidx4 = getelementptr inbounds i32, i32* %arr, i64 %idxprom3, !dbg !55
  call void @swap(i32* nonnull %arrayidx, i32* %arrayidx4), !dbg !56
  call void @llvm.dbg.value(metadata i32 %left, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %left, metadata !51, metadata !DIExpression()), !dbg !57
  %cmp37 = icmp slt i32 %left, %right, !dbg !58
  br i1 %cmp37, label %for.body.preheader, label %for.cond.cleanup, !dbg !60

for.body.preheader:                               ; preds = %entry
  %1 = sext i32 %left to i64, !dbg !60
  br label %for.body, !dbg !60

for.cond.cleanup:                                 ; preds = %for.inc, %entry
  %store_index.0.lcssa = phi i32 [ %left, %entry ], [ %store_index.1, %for.inc ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.0.lcssa, metadata !50, metadata !DIExpression()), !dbg !53
  %idxprom15 = sext i32 %store_index.0.lcssa to i64, !dbg !61
  %arrayidx16 = getelementptr inbounds i32, i32* %arr, i64 %idxprom15, !dbg !61
  call void @swap(i32* %arrayidx4, i32* %arrayidx16), !dbg !62
  ret i32 %store_index.0.lcssa, !dbg !63

for.body:                                         ; preds = %for.inc, %for.body.preheader
  %indvars.iv = phi i64 [ %1, %for.body.preheader ], [ %indvars.iv.next, %for.inc ]
  %store_index.038 = phi i32 [ %left, %for.body.preheader ], [ %store_index.1, %for.inc ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !51, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %store_index.038, metadata !50, metadata !DIExpression()), !dbg !53
  %arrayidx6 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !64
  %2 = load i32, i32* %arrayidx6, align 4, !dbg !64, !tbaa !33
  %cmp7 = icmp slt i32 %2, %0, !dbg !67
  br i1 %cmp7, label %if.then, label %for.inc, !dbg !68

if.then:                                          ; preds = %for.body
  %idxprom8 = sext i32 %store_index.038 to i64, !dbg !69
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %idxprom8, !dbg !69
  call void @swap(i32* %arrayidx9, i32* nonnull %arrayidx6), !dbg !71
  %inc = add nsw i32 %store_index.038, 1, !dbg !72
  call void @llvm.dbg.value(metadata i32 %inc, metadata !50, metadata !DIExpression()), !dbg !53
  br label %for.inc, !dbg !73

for.inc:                                          ; preds = %for.body, %if.then
  %store_index.1 = phi i32 [ %inc, %if.then ], [ %store_index.038, %for.body ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.1, metadata !50, metadata !DIExpression()), !dbg !53
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !74
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !51, metadata !DIExpression()), !dbg !57
  %lftr.wideiv = trunc i64 %indvars.iv.next to i32, !dbg !58
  %exitcond = icmp eq i32 %lftr.wideiv, %right, !dbg !58
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !60, !llvm.loop !75
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local i32 @quickselect(i32* nocapture %arr, i32 %left, i32 %right, i32 %k) local_unnamed_addr #0 !dbg !77 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !79, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %left, metadata !80, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %right, metadata !81, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %k, metadata !82, metadata !DIExpression()), !dbg !86
  %idxprom = sext i32 %k to i64, !dbg !87
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !87
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %cleanup, %entry
  %right.addr.0 = phi i32 [ %right, %entry ], [ %right.addr.2, %cleanup ]
  %left.addr.0 = phi i32 [ %left, %entry ], [ %left.addr.2, %cleanup ]
  %retval.0 = phi i32 [ undef, %entry ], [ %retval.1, %cleanup ]
  call void @llvm.dbg.value(metadata i32 %left.addr.0, metadata !80, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %right.addr.0, metadata !81, metadata !DIExpression()), !dbg !86
  %cmp = icmp slt i32 %right.addr.0, %left.addr.0, !dbg !91
  br i1 %cmp, label %while.end, label %while.body, !dbg !90

while.body:                                       ; preds = %while.cond
  %sub = sub nsw i32 %right.addr.0, %left.addr.0, !dbg !92
  %div = sdiv i32 %sub, 2, !dbg !93
  %add = add nsw i32 %div, %left.addr.0, !dbg !94
  call void @llvm.dbg.value(metadata i32 %add, metadata !83, metadata !DIExpression()), !dbg !95
  %call = call i32 @partition(i32* %arr, i32 %left.addr.0, i32 %right.addr.0, i32 %add), !dbg !96
  call void @llvm.dbg.value(metadata i32 %call, metadata !85, metadata !DIExpression()), !dbg !95
  %cmp1 = icmp eq i32 %call, %k, !dbg !97
  br i1 %cmp1, label %if.then, label %if.else, !dbg !98

if.then:                                          ; preds = %while.body
  %0 = load i32, i32* %arrayidx, align 4, !dbg !99, !tbaa !33
  br label %cleanup, !dbg !100

if.else:                                          ; preds = %while.body
  %cmp2 = icmp slt i32 %call, %k, !dbg !101
  %add4 = add nsw i32 %call, 1, !dbg !103
  %sub6 = add nsw i32 %call, -1, !dbg !103
  %right.addr.1 = select i1 %cmp2, i32 %right.addr.0, i32 %sub6, !dbg !103
  %left.addr.1 = select i1 %cmp2, i32 %add4, i32 %left.addr.0, !dbg !103
  br label %cleanup, !dbg !103

cleanup:                                          ; preds = %if.else, %if.then
  %right.addr.2 = phi i32 [ %right.addr.0, %if.then ], [ %right.addr.1, %if.else ]
  %left.addr.2 = phi i32 [ %left.addr.0, %if.then ], [ %left.addr.1, %if.else ]
  %retval.1 = phi i32 [ %0, %if.then ], [ %retval.0, %if.else ]
  %cleanup.dest.slot.0 = phi i1 [ false, %if.then ], [ true, %if.else ]
  call void @llvm.dbg.value(metadata i32 %left.addr.2, metadata !80, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %right.addr.2, metadata !81, metadata !DIExpression()), !dbg !86
  br i1 %cleanup.dest.slot.0, label %while.cond, label %return, !llvm.loop !104

while.end:                                        ; preds = %while.cond
  call void @llvm.dbg.value(metadata i32 %left.addr.0, metadata !80, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %left.addr.0, metadata !80, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %left.addr.0, metadata !80, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 %left.addr.0, metadata !80, metadata !DIExpression()), !dbg !86
  %idxprom9 = sext i32 %left.addr.0 to i64, !dbg !106
  %arrayidx10 = getelementptr inbounds i32, i32* %arr, i64 %idxprom9, !dbg !106
  %1 = load i32, i32* %arrayidx10, align 4, !dbg !106, !tbaa !33
  br label %return, !dbg !107

return:                                           ; preds = %cleanup, %while.end
  %retval.2 = phi i32 [ %1, %while.end ], [ %retval.1, %cleanup ], !dbg !86
  ret i32 %retval.2, !dbg !108
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !109 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !115, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i8** %argv, metadata !116, metadata !DIExpression()), !dbg !126
  %cmp = icmp slt i32 %argc, 2, !dbg !127
  br i1 %cmp, label %return, label %if.end, !dbg !129

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !130
  call void @llvm.dbg.value(metadata i32 %sub, metadata !117, metadata !DIExpression()), !dbg !126
  %conv = sext i32 %sub to i64, !dbg !131
  %mul = shl nsw i64 %conv, 2, !dbg !132
  %call = call i8* @malloc(i64 %mul), !dbg !133
  %0 = bitcast i8* %call to i32*, !dbg !134
  call void @llvm.dbg.value(metadata i32* %0, metadata !118, metadata !DIExpression()), !dbg !126
  %tobool = icmp eq i8* %call, null, !dbg !135
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !137

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !119, metadata !DIExpression()), !dbg !138
  %cmp354 = icmp sgt i32 %argc, 1, !dbg !139
  br i1 %cmp354, label %for.body.preheader, label %for.cond.cleanup, !dbg !141

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !141
  %wide.trip.count58 = zext i32 %1 to i64, !dbg !139
  br label %for.body, !dbg !141

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %sub8 = add nsw i32 %argc, -2, !dbg !142
  %div = sdiv i32 %sub8, 4, !dbg !143
  call void @llvm.dbg.value(metadata i32 %div, metadata !121, metadata !DIExpression()), !dbg !126
  %call10 = call i32 @quickselect(i32* nonnull %0, i32 0, i32 %sub8, i32 %div), !dbg !144
  call void @llvm.dbg.value(metadata i32 %call10, metadata !122, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 0, metadata !123, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 0, metadata !124, metadata !DIExpression()), !dbg !145
  %cmp1351 = icmp sgt i32 %argc, 1, !dbg !146
  br i1 %cmp1351, label %for.body16.preheader, label %for.cond.cleanup15, !dbg !148

for.body16.preheader:                             ; preds = %for.cond.cleanup
  %2 = add i32 %argc, -1, !dbg !148
  %wide.trip.count = zext i32 %2 to i64, !dbg !146
  br label %for.body16, !dbg !148

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv56 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next57, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv56, metadata !119, metadata !DIExpression()), !dbg !138
  %indvars.iv.next57 = add nuw nsw i64 %indvars.iv56, 1, !dbg !149
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next57, !dbg !151
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !151, !tbaa !152
  %call5 = call i32 @atoi(i8* %3), !dbg !154
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv56, !dbg !155
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !156, !tbaa !33
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next57, metadata !119, metadata !DIExpression()), !dbg !138
  %exitcond59 = icmp eq i64 %indvars.iv.next57, %wide.trip.count58, !dbg !139
  br i1 %exitcond59, label %for.cond.cleanup, label %for.body, !dbg !141, !llvm.loop !157

for.cond.cleanup15:                               ; preds = %for.body16, %for.cond.cleanup
  %count_q1.0.lcssa = phi i32 [ 0, %for.cond.cleanup ], [ %spec.select, %for.body16 ], !dbg !126
  call void @llvm.dbg.value(metadata i32 %count_q1.0.lcssa, metadata !123, metadata !DIExpression()), !dbg !126
  store i32 %count_q1.0.lcssa, i32* @result, align 4, !dbg !159, !tbaa !33
  call void @free(i8* %call), !dbg !160
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !161
  br label %return

for.body16:                                       ; preds = %for.body16, %for.body16.preheader
  %indvars.iv = phi i64 [ 0, %for.body16.preheader ], [ %indvars.iv.next, %for.body16 ]
  %count_q1.052 = phi i32 [ 0, %for.body16.preheader ], [ %spec.select, %for.body16 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !124, metadata !DIExpression()), !dbg !145
  call void @llvm.dbg.value(metadata i32 %count_q1.052, metadata !123, metadata !DIExpression()), !dbg !126
  %arrayidx18 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !162
  %4 = load i32, i32* %arrayidx18, align 4, !dbg !162, !tbaa !33
  %cmp19 = icmp sle i32 %4, %call10, !dbg !165
  %inc22 = zext i1 %cmp19 to i32, !dbg !166
  %spec.select = add nuw nsw i32 %count_q1.052, %inc22, !dbg !166
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !123, metadata !DIExpression()), !dbg !126
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !167
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !124, metadata !DIExpression()), !dbg !145
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !146
  br i1 %exitcond, label %for.cond.cleanup15, label %for.body16, !dbg !148, !llvm.loop !168

return:                                           ; preds = %for.cond.cleanup15, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup15 ], [ 1, %if.end ], !dbg !126
  ret i32 %retval.1, !dbg !170
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #2

; Function Attrs: nofree nounwind readonly
declare !dbg !8 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #5

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #6

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind readnone speculatable willreturn }
attributes #6 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_first_quartile.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 19, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_first_quartile.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 21, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !25, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !27)
!25 = !DISubroutineType(types: !26)
!26 = !{null, !6, !6}
!27 = !{!28, !29, !30}
!28 = !DILocalVariable(name: "a", arg: 1, scope: !24, file: !9, line: 25, type: !6)
!29 = !DILocalVariable(name: "b", arg: 2, scope: !24, file: !9, line: 25, type: !6)
!30 = !DILocalVariable(name: "t", scope: !24, file: !9, line: 26, type: !7)
!31 = !DILocation(line: 0, scope: !24)
!32 = !DILocation(line: 26, column: 13, scope: !24)
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C/C++ TBAA"}
!37 = !DILocation(line: 26, column: 22, scope: !24)
!38 = !DILocation(line: 26, column: 20, scope: !24)
!39 = !DILocation(line: 26, column: 29, scope: !24)
!40 = !DILocation(line: 27, column: 1, scope: !24)
!41 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 29, type: !42, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !44)
!42 = !DISubroutineType(types: !43)
!43 = !{!7, !6, !7, !7, !7}
!44 = !{!45, !46, !47, !48, !49, !50, !51}
!45 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !9, line: 29, type: !6)
!46 = !DILocalVariable(name: "left", arg: 2, scope: !41, file: !9, line: 29, type: !7)
!47 = !DILocalVariable(name: "right", arg: 3, scope: !41, file: !9, line: 29, type: !7)
!48 = !DILocalVariable(name: "pivot_index", arg: 4, scope: !41, file: !9, line: 29, type: !7)
!49 = !DILocalVariable(name: "pivot_value", scope: !41, file: !9, line: 30, type: !7)
!50 = !DILocalVariable(name: "store_index", scope: !41, file: !9, line: 32, type: !7)
!51 = !DILocalVariable(name: "i", scope: !52, file: !9, line: 33, type: !7)
!52 = distinct !DILexicalBlock(scope: !41, file: !9, line: 33, column: 5)
!53 = !DILocation(line: 0, scope: !41)
!54 = !DILocation(line: 30, column: 23, scope: !41)
!55 = !DILocation(line: 31, column: 30, scope: !41)
!56 = !DILocation(line: 31, column: 5, scope: !41)
!57 = !DILocation(line: 0, scope: !52)
!58 = !DILocation(line: 33, column: 26, scope: !59)
!59 = distinct !DILexicalBlock(scope: !52, file: !9, line: 33, column: 5)
!60 = !DILocation(line: 33, column: 5, scope: !52)
!61 = !DILocation(line: 39, column: 24, scope: !41)
!62 = !DILocation(line: 39, column: 5, scope: !41)
!63 = !DILocation(line: 40, column: 5, scope: !41)
!64 = !DILocation(line: 34, column: 13, scope: !65)
!65 = distinct !DILexicalBlock(scope: !66, file: !9, line: 34, column: 13)
!66 = distinct !DILexicalBlock(scope: !59, file: !9, line: 33, column: 40)
!67 = !DILocation(line: 34, column: 20, scope: !65)
!68 = !DILocation(line: 34, column: 13, scope: !66)
!69 = !DILocation(line: 35, column: 19, scope: !70)
!70 = distinct !DILexicalBlock(scope: !65, file: !9, line: 34, column: 35)
!71 = !DILocation(line: 35, column: 13, scope: !70)
!72 = !DILocation(line: 36, column: 24, scope: !70)
!73 = !DILocation(line: 37, column: 9, scope: !70)
!74 = !DILocation(line: 33, column: 35, scope: !59)
!75 = distinct !{!75, !60, !76}
!76 = !DILocation(line: 38, column: 5, scope: !52)
!77 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !42, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83, !85}
!79 = !DILocalVariable(name: "arr", arg: 1, scope: !77, file: !9, line: 43, type: !6)
!80 = !DILocalVariable(name: "left", arg: 2, scope: !77, file: !9, line: 43, type: !7)
!81 = !DILocalVariable(name: "right", arg: 3, scope: !77, file: !9, line: 43, type: !7)
!82 = !DILocalVariable(name: "k", arg: 4, scope: !77, file: !9, line: 43, type: !7)
!83 = !DILocalVariable(name: "pivot_index", scope: !84, file: !9, line: 45, type: !7)
!84 = distinct !DILexicalBlock(scope: !77, file: !9, line: 44, column: 27)
!85 = !DILocalVariable(name: "pivot_new_index", scope: !84, file: !9, line: 46, type: !7)
!86 = !DILocation(line: 0, scope: !77)
!87 = !DILocation(line: 0, scope: !88)
!88 = distinct !DILexicalBlock(scope: !89, file: !9, line: 47, column: 35)
!89 = distinct !DILexicalBlock(scope: !84, file: !9, line: 47, column: 13)
!90 = !DILocation(line: 44, column: 5, scope: !77)
!91 = !DILocation(line: 44, column: 17, scope: !77)
!92 = !DILocation(line: 45, column: 41, scope: !84)
!93 = !DILocation(line: 45, column: 49, scope: !84)
!94 = !DILocation(line: 45, column: 32, scope: !84)
!95 = !DILocation(line: 0, scope: !84)
!96 = !DILocation(line: 46, column: 31, scope: !84)
!97 = !DILocation(line: 47, column: 29, scope: !89)
!98 = !DILocation(line: 47, column: 13, scope: !84)
!99 = !DILocation(line: 48, column: 20, scope: !88)
!100 = !DILocation(line: 48, column: 13, scope: !88)
!101 = !DILocation(line: 49, column: 36, scope: !102)
!102 = distinct !DILexicalBlock(scope: !89, file: !9, line: 49, column: 20)
!103 = !DILocation(line: 49, column: 20, scope: !89)
!104 = distinct !{!104, !90, !105}
!105 = !DILocation(line: 54, column: 5, scope: !77)
!106 = !DILocation(line: 55, column: 12, scope: !77)
!107 = !DILocation(line: 55, column: 5, scope: !77)
!108 = !DILocation(line: 56, column: 1, scope: !77)
!109 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !110, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !114)
!110 = !DISubroutineType(types: !111)
!111 = !{!7, !7, !112}
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!114 = !{!115, !116, !117, !118, !119, !121, !122, !123, !124}
!115 = !DILocalVariable(name: "argc", arg: 1, scope: !109, file: !9, line: 58, type: !7)
!116 = !DILocalVariable(name: "argv", arg: 2, scope: !109, file: !9, line: 58, type: !112)
!117 = !DILocalVariable(name: "n", scope: !109, file: !9, line: 63, type: !7)
!118 = !DILocalVariable(name: "values", scope: !109, file: !9, line: 64, type: !6)
!119 = !DILocalVariable(name: "i", scope: !120, file: !9, line: 69, type: !7)
!120 = distinct !DILexicalBlock(scope: !109, file: !9, line: 69, column: 5)
!121 = !DILocalVariable(name: "q1_index", scope: !109, file: !9, line: 73, type: !7)
!122 = !DILocalVariable(name: "q1_value", scope: !109, file: !9, line: 74, type: !7)
!123 = !DILocalVariable(name: "count_q1", scope: !109, file: !9, line: 76, type: !7)
!124 = !DILocalVariable(name: "i", scope: !125, file: !9, line: 77, type: !7)
!125 = distinct !DILexicalBlock(scope: !109, file: !9, line: 77, column: 5)
!126 = !DILocation(line: 0, scope: !109)
!127 = !DILocation(line: 59, column: 14, scope: !128)
!128 = distinct !DILexicalBlock(scope: !109, file: !9, line: 59, column: 9)
!129 = !DILocation(line: 59, column: 9, scope: !109)
!130 = !DILocation(line: 63, column: 18, scope: !109)
!131 = !DILocation(line: 64, column: 33, scope: !109)
!132 = !DILocation(line: 64, column: 35, scope: !109)
!133 = !DILocation(line: 64, column: 26, scope: !109)
!134 = !DILocation(line: 64, column: 19, scope: !109)
!135 = !DILocation(line: 65, column: 10, scope: !136)
!136 = distinct !DILexicalBlock(scope: !109, file: !9, line: 65, column: 9)
!137 = !DILocation(line: 65, column: 9, scope: !109)
!138 = !DILocation(line: 0, scope: !120)
!139 = !DILocation(line: 69, column: 23, scope: !140)
!140 = distinct !DILexicalBlock(scope: !120, file: !9, line: 69, column: 5)
!141 = !DILocation(line: 69, column: 5, scope: !120)
!142 = !DILocation(line: 73, column: 23, scope: !109)
!143 = !DILocation(line: 73, column: 28, scope: !109)
!144 = !DILocation(line: 74, column: 20, scope: !109)
!145 = !DILocation(line: 0, scope: !125)
!146 = !DILocation(line: 77, column: 23, scope: !147)
!147 = distinct !DILexicalBlock(scope: !125, file: !9, line: 77, column: 5)
!148 = !DILocation(line: 77, column: 5, scope: !125)
!149 = !DILocation(line: 70, column: 33, scope: !150)
!150 = distinct !DILexicalBlock(scope: !140, file: !9, line: 69, column: 33)
!151 = !DILocation(line: 70, column: 26, scope: !150)
!152 = !{!153, !153, i64 0}
!153 = !{!"any pointer", !35, i64 0}
!154 = !DILocation(line: 70, column: 21, scope: !150)
!155 = !DILocation(line: 70, column: 9, scope: !150)
!156 = !DILocation(line: 70, column: 19, scope: !150)
!157 = distinct !{!157, !141, !158}
!158 = !DILocation(line: 71, column: 5, scope: !120)
!159 = !DILocation(line: 83, column: 12, scope: !109)
!160 = !DILocation(line: 85, column: 5, scope: !109)
!161 = !DILocation(line: 87, column: 5, scope: !109)
!162 = !DILocation(line: 78, column: 13, scope: !163)
!163 = distinct !DILexicalBlock(scope: !164, file: !9, line: 78, column: 13)
!164 = distinct !DILexicalBlock(scope: !147, file: !9, line: 77, column: 33)
!165 = !DILocation(line: 78, column: 23, scope: !163)
!166 = !DILocation(line: 78, column: 13, scope: !164)
!167 = !DILocation(line: 77, column: 28, scope: !147)
!168 = distinct !{!168, !148, !169}
!169 = !DILocation(line: 81, column: 5, scope: !125)
!170 = !DILocation(line: 90, column: 1, scope: !109)

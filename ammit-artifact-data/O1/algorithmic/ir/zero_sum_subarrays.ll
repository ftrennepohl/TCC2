; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32, %struct.Pair* }

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @hash(i32 %x, i32 %size) local_unnamed_addr #0 !dbg !30 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !34, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %size, metadata !35, metadata !DIExpression()), !dbg !36
  %cmp = icmp slt i32 %x, 0, !dbg !37
  %mul = mul i32 %x, -31, !dbg !39
  %spec.select = select i1 %cmp, i32 %mul, i32 %x, !dbg !40
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !34, metadata !DIExpression()), !dbg !36
  %rem = srem i32 %spec.select, %size, !dbg !41
  ret i32 %rem, !dbg !42
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insert(%struct.Pair** nocapture %table, i32 %size, i32 %sum) local_unnamed_addr #1 !dbg !43 {
entry:
  call void @llvm.dbg.value(metadata %struct.Pair** %table, metadata !47, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %size, metadata !48, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %sum, metadata !49, metadata !DIExpression()), !dbg !53
  %call = call i32 @hash(i32 %sum, i32 %size), !dbg !54
  call void @llvm.dbg.value(metadata i32 %call, metadata !50, metadata !DIExpression()), !dbg !53
  %idxprom = sext i32 %call to i64, !dbg !55
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %table, i64 %idxprom, !dbg !55
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !51, metadata !DIExpression()), !dbg !53
  %node.026 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !53, !tbaa !56
  call void @llvm.dbg.value(metadata %struct.Pair* %node.026, metadata !51, metadata !DIExpression()), !dbg !53
  %tobool27 = icmp eq %struct.Pair* %node.026, null, !dbg !60
  br i1 %tobool27, label %while.end, label %while.body, !dbg !60

while.body:                                       ; preds = %entry, %if.end
  %node.028 = phi %struct.Pair* [ %node.0, %if.end ], [ %node.026, %entry ]
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028, i64 0, i32 0, !dbg !61
  %0 = load i32, i32* %sum1, align 8, !dbg !61, !tbaa !64
  %cmp = icmp eq i32 %0, %sum, !dbg !67
  br i1 %cmp, label %if.then, label %if.end, !dbg !68

if.then:                                          ; preds = %while.body
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028, i64 0, i32 1, !dbg !69
  %1 = load i32, i32* %count, align 4, !dbg !71, !tbaa !72
  %inc = add nsw i32 %1, 1, !dbg !71
  store i32 %inc, i32* %count, align 4, !dbg !71, !tbaa !72
  br label %cleanup, !dbg !73

if.end:                                           ; preds = %while.body
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028, i64 0, i32 2, !dbg !74
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !51, metadata !DIExpression()), !dbg !53
  %node.0 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !53, !tbaa !56
  call void @llvm.dbg.value(metadata %struct.Pair* %node.0, metadata !51, metadata !DIExpression()), !dbg !53
  %tobool = icmp eq %struct.Pair* %node.0, null, !dbg !60
  br i1 %tobool, label %while.end, label %while.body, !dbg !60, !llvm.loop !75

while.end:                                        ; preds = %if.end, %entry
  %call2 = call dereferenceable_or_null(16) i8* @malloc(i64 16), !dbg !77
  call void @llvm.dbg.value(metadata i8* %call2, metadata !52, metadata !DIExpression()), !dbg !53
  %sum3 = bitcast i8* %call2 to i32*, !dbg !78
  store i32 %sum, i32* %sum3, align 8, !dbg !79, !tbaa !64
  %count4 = getelementptr inbounds i8, i8* %call2, i64 4, !dbg !80
  %2 = bitcast i8* %count4 to i32*, !dbg !80
  store i32 1, i32* %2, align 4, !dbg !81, !tbaa !72
  %3 = bitcast %struct.Pair** %arrayidx to i64*, !dbg !82
  %4 = load i64, i64* %3, align 8, !dbg !82, !tbaa !56
  %next7 = getelementptr inbounds i8, i8* %call2, i64 8, !dbg !83
  %5 = bitcast i8* %next7 to i64*, !dbg !84
  store i64 %4, i64* %5, align 8, !dbg !84, !tbaa !85
  %6 = bitcast %struct.Pair** %arrayidx to i8**, !dbg !86
  store i8* %call2, i8** %6, align 8, !dbg !86, !tbaa !56
  br label %cleanup, !dbg !87

cleanup:                                          ; preds = %while.end, %if.then
  ret void, !dbg !87
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #2

; Function Attrs: norecurse nounwind readonly uwtable
define dso_local i32 @get(%struct.Pair** nocapture readonly %table, i32 %size, i32 %sum) local_unnamed_addr #3 !dbg !88 {
entry:
  call void @llvm.dbg.value(metadata %struct.Pair** %table, metadata !92, metadata !DIExpression()), !dbg !97
  call void @llvm.dbg.value(metadata i32 %size, metadata !93, metadata !DIExpression()), !dbg !97
  call void @llvm.dbg.value(metadata i32 %sum, metadata !94, metadata !DIExpression()), !dbg !97
  %call = call i32 @hash(i32 %sum, i32 %size), !dbg !98
  call void @llvm.dbg.value(metadata i32 %call, metadata !95, metadata !DIExpression()), !dbg !97
  %idxprom = sext i32 %call to i64, !dbg !99
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %table, i64 %idxprom, !dbg !99
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !96, metadata !DIExpression()), !dbg !97
  %node.09 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !97, !tbaa !56
  call void @llvm.dbg.value(metadata %struct.Pair* %node.09, metadata !96, metadata !DIExpression()), !dbg !97
  %tobool10 = icmp eq %struct.Pair* %node.09, null, !dbg !100
  br i1 %tobool10, label %cleanup, label %while.body, !dbg !100

while.body:                                       ; preds = %entry, %if.end
  %node.011 = phi %struct.Pair* [ %node.0, %if.end ], [ %node.09, %entry ]
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011, i64 0, i32 0, !dbg !101
  %0 = load i32, i32* %sum1, align 8, !dbg !101, !tbaa !64
  %cmp = icmp eq i32 %0, %sum, !dbg !104
  br i1 %cmp, label %if.then, label %if.end, !dbg !105

if.then:                                          ; preds = %while.body
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011, i64 0, i32 1, !dbg !106
  %1 = load i32, i32* %count, align 4, !dbg !106, !tbaa !72
  br label %cleanup, !dbg !108

if.end:                                           ; preds = %while.body
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011, i64 0, i32 2, !dbg !109
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !96, metadata !DIExpression()), !dbg !97
  %node.0 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !97, !tbaa !56
  call void @llvm.dbg.value(metadata %struct.Pair* %node.0, metadata !96, metadata !DIExpression()), !dbg !97
  %tobool = icmp eq %struct.Pair* %node.0, null, !dbg !100
  br i1 %tobool, label %cleanup, label %while.body, !dbg !100, !llvm.loop !110

cleanup:                                          ; preds = %if.end, %entry, %if.then
  %retval.0 = phi i32 [ %1, %if.then ], [ 0, %entry ], [ 0, %if.end ], !dbg !97
  ret i32 %retval.0, !dbg !112
}

; Function Attrs: nounwind uwtable
define dso_local void @free_table(%struct.Pair** nocapture %table, i32 %size) local_unnamed_addr #4 !dbg !113 {
entry:
  call void @llvm.dbg.value(metadata %struct.Pair** %table, metadata !117, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 %size, metadata !118, metadata !DIExpression()), !dbg !126
  call void @llvm.dbg.value(metadata i32 0, metadata !119, metadata !DIExpression()), !dbg !127
  %cmp11 = icmp sgt i32 %size, 0, !dbg !128
  br i1 %cmp11, label %for.body.preheader, label %for.cond.cleanup, !dbg !129

for.body.preheader:                               ; preds = %entry
  %wide.trip.count = zext i32 %size to i64, !dbg !128
  br label %for.body, !dbg !129

for.cond.cleanup:                                 ; preds = %while.end, %entry
  %0 = bitcast %struct.Pair** %table to i8*, !dbg !130
  call void @free(i8* %0), !dbg !131
  ret void, !dbg !132

for.body:                                         ; preds = %while.end, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %while.end ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !119, metadata !DIExpression()), !dbg !127
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %table, i64 %indvars.iv, !dbg !133
  %1 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !133, !tbaa !56
  call void @llvm.dbg.value(metadata %struct.Pair* %1, metadata !121, metadata !DIExpression()), !dbg !134
  %tobool9 = icmp eq %struct.Pair* %1, null, !dbg !135
  br i1 %tobool9, label %while.end, label %while.body, !dbg !135

while.body:                                       ; preds = %for.body, %while.body
  %node.010 = phi %struct.Pair* [ %2, %while.body ], [ %1, %for.body ]
  call void @llvm.dbg.value(metadata %struct.Pair* %node.010, metadata !121, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata %struct.Pair* %node.010, metadata !124, metadata !DIExpression()), !dbg !136
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %node.010, i64 0, i32 2, !dbg !137
  %2 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !137, !tbaa !85
  call void @llvm.dbg.value(metadata %struct.Pair* %2, metadata !121, metadata !DIExpression()), !dbg !134
  %3 = bitcast %struct.Pair* %node.010 to i8*, !dbg !138
  call void @free(i8* %3), !dbg !139
  %tobool = icmp eq %struct.Pair* %2, null, !dbg !135
  br i1 %tobool, label %while.end, label %while.body, !dbg !135, !llvm.loop !140

while.end:                                        ; preds = %while.body, %for.body
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !142
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !119, metadata !DIExpression()), !dbg !127
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !128
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !129, !llvm.loop !143
}

; Function Attrs: nounwind
declare !dbg !14 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #4 !dbg !145 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !151, metadata !DIExpression()), !dbg !166
  call void @llvm.dbg.value(metadata i8** %argv, metadata !152, metadata !DIExpression()), !dbg !166
  %cmp = icmp slt i32 %argc, 2, !dbg !167
  br i1 %cmp, label %return, label %if.end, !dbg !169

if.end:                                           ; preds = %entry
  call void @llvm.dbg.value(metadata i32 %argc, metadata !153, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !166
  call void @llvm.dbg.value(metadata i32 0, metadata !154, metadata !DIExpression()), !dbg !166
  call void @llvm.dbg.value(metadata i32 0, metadata !155, metadata !DIExpression()), !dbg !166
  %sub = shl i32 %argc, 1, !dbg !170
  %mul = add i32 %sub, -2, !dbg !170
  %add = or i32 %mul, 1, !dbg !171
  call void @llvm.dbg.value(metadata i32 %add, metadata !156, metadata !DIExpression()), !dbg !166
  %conv = sext i32 %add to i64, !dbg !172
  %mul1 = shl nsw i64 %conv, 3, !dbg !173
  %call = call i8* @malloc(i64 %mul1), !dbg !174
  %0 = bitcast i8* %call to %struct.Pair**, !dbg !175
  call void @llvm.dbg.value(metadata %struct.Pair** %0, metadata !157, metadata !DIExpression()), !dbg !166
  call void @llvm.dbg.value(metadata i32 0, metadata !158, metadata !DIExpression()), !dbg !176
  %cmp251 = icmp sgt i32 %add, 0, !dbg !177
  br i1 %cmp251, label %for.body.preheader, label %for.cond.cleanup, !dbg !179

for.body.preheader:                               ; preds = %if.end
  %1 = zext i32 %mul to i64, !dbg !179
  %2 = shl nuw nsw i64 %1, 3, !dbg !179
  %3 = or i64 %2, 8, !dbg !179
  call void @llvm.memset.p0i8.i64(i8* nonnull align 8 dereferenceable(1) %call, i8 0, i64 %3, i1 false), !dbg !180
  call void @llvm.dbg.value(metadata i32 undef, metadata !158, metadata !DIExpression()), !dbg !176
  br label %for.cond.cleanup, !dbg !182

for.cond.cleanup:                                 ; preds = %for.body.preheader, %if.end
  call void @insert(%struct.Pair** %0, i32 %add, i32 0), !dbg !182
  call void @llvm.dbg.value(metadata i32 1, metadata !160, metadata !DIExpression()), !dbg !183
  call void @llvm.dbg.value(metadata i32 0, metadata !154, metadata !DIExpression()), !dbg !166
  call void @llvm.dbg.value(metadata i32 0, metadata !155, metadata !DIExpression()), !dbg !166
  %cmp647 = icmp sgt i32 %argc, 1, !dbg !184
  br i1 %cmp647, label %for.body9.preheader, label %for.cond.cleanup8, !dbg !185

for.body9.preheader:                              ; preds = %for.cond.cleanup
  %wide.trip.count = zext i32 %argc to i64, !dbg !184
  br label %for.body9, !dbg !185

for.cond.cleanup8:                                ; preds = %for.body9, %for.cond.cleanup
  %total.0.lcssa = phi i32 [ 0, %for.cond.cleanup ], [ %add15, %for.body9 ], !dbg !166
  call void @llvm.dbg.value(metadata i32 %total.0.lcssa, metadata !155, metadata !DIExpression()), !dbg !166
  store i32 %total.0.lcssa, i32* @result, align 4, !dbg !186, !tbaa !187
  call void @free_table(%struct.Pair** %0, i32 %add), !dbg !188
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !189
  br label %return

for.body9:                                        ; preds = %for.body9, %for.body9.preheader
  %indvars.iv = phi i64 [ 1, %for.body9.preheader ], [ %indvars.iv.next, %for.body9 ]
  %prefix_sum.050 = phi i32 [ 0, %for.body9.preheader ], [ %add13, %for.body9 ]
  %total.048 = phi i32 [ 0, %for.body9.preheader ], [ %add15, %for.body9 ]
  call void @llvm.dbg.value(metadata i32 %prefix_sum.050, metadata !154, metadata !DIExpression()), !dbg !166
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !160, metadata !DIExpression()), !dbg !183
  call void @llvm.dbg.value(metadata i32 %total.048, metadata !155, metadata !DIExpression()), !dbg !166
  %arrayidx11 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !190
  %4 = load i8*, i8** %arrayidx11, align 8, !dbg !190, !tbaa !56
  %call12 = call i32 @atoi(i8* %4), !dbg !191
  call void @llvm.dbg.value(metadata i32 %call12, metadata !162, metadata !DIExpression()), !dbg !192
  %add13 = add nsw i32 %call12, %prefix_sum.050, !dbg !193
  call void @llvm.dbg.value(metadata i32 %add13, metadata !154, metadata !DIExpression()), !dbg !166
  %call14 = call i32 @get(%struct.Pair** %0, i32 %add, i32 %add13), !dbg !194
  call void @llvm.dbg.value(metadata i32 %call14, metadata !165, metadata !DIExpression()), !dbg !192
  %add15 = add nsw i32 %call14, %total.048, !dbg !195
  call void @llvm.dbg.value(metadata i32 %add15, metadata !155, metadata !DIExpression()), !dbg !166
  call void @insert(%struct.Pair** %0, i32 %add, i32 %add13), !dbg !196
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !197
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !160, metadata !DIExpression()), !dbg !183
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !184
  br i1 %exitcond, label %for.cond.cleanup8, label %for.body9, !dbg !185, !llvm.loop !198

return:                                           ; preds = %entry, %for.cond.cleanup8
  %retval.0 = phi i32 [ 0, %for.cond.cleanup8 ], [ 1, %entry ], !dbg !166
  ret i32 %retval.0, !dbg !200
}

; Function Attrs: nofree nounwind readonly
declare !dbg !19 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #6

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #7

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #8

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #9

attributes #0 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { norecurse nounwind readonly uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #7 = { nounwind readnone speculatable willreturn }
attributes #8 = { nofree nounwind }
attributes #9 = { argmemonly nounwind willreturn }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!26, !27, !28}
!llvm.ident = !{!29}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !25, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14, !18, !19}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact")
!9 = !{!10, !12, !13}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !7, file: !8, line: 30, baseType: !6, size: 64, offset: 64)
!14 = !DISubprogram(name: "free", scope: !8, file: !8, line: 25, type: !15, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!19 = !DISubprogram(name: "atoi", scope: !8, file: !8, line: 23, type: !20, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!20 = !DISubroutineType(types: !21)
!21 = !{!11, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!24 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!25 = !{!0}
!26 = !{i32 7, !"Dwarf Version", i32 4}
!27 = !{i32 2, !"Debug Info Version", i32 3}
!28 = !{i32 1, !"wchar_size", i32 4}
!29 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!30 = distinct !DISubprogram(name: "hash", scope: !8, file: !8, line: 34, type: !31, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !33)
!31 = !DISubroutineType(types: !32)
!32 = !{!11, !11, !11}
!33 = !{!34, !35}
!34 = !DILocalVariable(name: "x", arg: 1, scope: !30, file: !8, line: 34, type: !11)
!35 = !DILocalVariable(name: "size", arg: 2, scope: !30, file: !8, line: 34, type: !11)
!36 = !DILocation(line: 0, scope: !30)
!37 = !DILocation(line: 35, column: 11, scope: !38)
!38 = distinct !DILexicalBlock(scope: !30, file: !8, line: 35, column: 9)
!39 = !DILocation(line: 35, column: 23, scope: !38)
!40 = !DILocation(line: 35, column: 9, scope: !30)
!41 = !DILocation(line: 36, column: 14, scope: !30)
!42 = !DILocation(line: 36, column: 5, scope: !30)
!43 = distinct !DISubprogram(name: "insert", scope: !8, file: !8, line: 40, type: !44, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !46)
!44 = !DISubroutineType(types: !45)
!45 = !{null, !18, !11, !11}
!46 = !{!47, !48, !49, !50, !51, !52}
!47 = !DILocalVariable(name: "table", arg: 1, scope: !43, file: !8, line: 40, type: !18)
!48 = !DILocalVariable(name: "size", arg: 2, scope: !43, file: !8, line: 40, type: !11)
!49 = !DILocalVariable(name: "sum", arg: 3, scope: !43, file: !8, line: 40, type: !11)
!50 = !DILocalVariable(name: "h", scope: !43, file: !8, line: 41, type: !11)
!51 = !DILocalVariable(name: "node", scope: !43, file: !8, line: 42, type: !6)
!52 = !DILocalVariable(name: "new_node", scope: !43, file: !8, line: 50, type: !6)
!53 = !DILocation(line: 0, scope: !43)
!54 = !DILocation(line: 41, column: 13, scope: !43)
!55 = !DILocation(line: 42, column: 25, scope: !43)
!56 = !{!57, !57, i64 0}
!57 = !{!"any pointer", !58, i64 0}
!58 = !{!"omnipotent char", !59, i64 0}
!59 = !{!"Simple C/C++ TBAA"}
!60 = !DILocation(line: 43, column: 5, scope: !43)
!61 = !DILocation(line: 44, column: 19, scope: !62)
!62 = distinct !DILexicalBlock(scope: !63, file: !8, line: 44, column: 13)
!63 = distinct !DILexicalBlock(scope: !43, file: !8, line: 43, column: 18)
!64 = !{!65, !66, i64 0}
!65 = !{!"Pair", !66, i64 0, !66, i64 4, !57, i64 8}
!66 = !{!"int", !58, i64 0}
!67 = !DILocation(line: 44, column: 23, scope: !62)
!68 = !DILocation(line: 44, column: 13, scope: !63)
!69 = !DILocation(line: 45, column: 19, scope: !70)
!70 = distinct !DILexicalBlock(scope: !62, file: !8, line: 44, column: 31)
!71 = !DILocation(line: 45, column: 24, scope: !70)
!72 = !{!65, !66, i64 4}
!73 = !DILocation(line: 46, column: 13, scope: !70)
!74 = !DILocation(line: 48, column: 22, scope: !63)
!75 = distinct !{!75, !60, !76}
!76 = !DILocation(line: 49, column: 5, scope: !43)
!77 = !DILocation(line: 50, column: 44, scope: !43)
!78 = !DILocation(line: 51, column: 15, scope: !43)
!79 = !DILocation(line: 51, column: 19, scope: !43)
!80 = !DILocation(line: 52, column: 15, scope: !43)
!81 = !DILocation(line: 52, column: 21, scope: !43)
!82 = !DILocation(line: 53, column: 22, scope: !43)
!83 = !DILocation(line: 53, column: 15, scope: !43)
!84 = !DILocation(line: 53, column: 20, scope: !43)
!85 = !{!65, !57, i64 8}
!86 = !DILocation(line: 54, column: 14, scope: !43)
!87 = !DILocation(line: 55, column: 1, scope: !43)
!88 = distinct !DISubprogram(name: "get", scope: !8, file: !8, line: 58, type: !89, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !91)
!89 = !DISubroutineType(types: !90)
!90 = !{!11, !18, !11, !11}
!91 = !{!92, !93, !94, !95, !96}
!92 = !DILocalVariable(name: "table", arg: 1, scope: !88, file: !8, line: 58, type: !18)
!93 = !DILocalVariable(name: "size", arg: 2, scope: !88, file: !8, line: 58, type: !11)
!94 = !DILocalVariable(name: "sum", arg: 3, scope: !88, file: !8, line: 58, type: !11)
!95 = !DILocalVariable(name: "h", scope: !88, file: !8, line: 59, type: !11)
!96 = !DILocalVariable(name: "node", scope: !88, file: !8, line: 60, type: !6)
!97 = !DILocation(line: 0, scope: !88)
!98 = !DILocation(line: 59, column: 13, scope: !88)
!99 = !DILocation(line: 60, column: 25, scope: !88)
!100 = !DILocation(line: 61, column: 5, scope: !88)
!101 = !DILocation(line: 62, column: 19, scope: !102)
!102 = distinct !DILexicalBlock(scope: !103, file: !8, line: 62, column: 13)
!103 = distinct !DILexicalBlock(scope: !88, file: !8, line: 61, column: 18)
!104 = !DILocation(line: 62, column: 23, scope: !102)
!105 = !DILocation(line: 62, column: 13, scope: !103)
!106 = !DILocation(line: 63, column: 26, scope: !107)
!107 = distinct !DILexicalBlock(scope: !102, file: !8, line: 62, column: 31)
!108 = !DILocation(line: 63, column: 13, scope: !107)
!109 = !DILocation(line: 65, column: 22, scope: !103)
!110 = distinct !{!110, !100, !111}
!111 = !DILocation(line: 66, column: 5, scope: !88)
!112 = !DILocation(line: 68, column: 1, scope: !88)
!113 = distinct !DISubprogram(name: "free_table", scope: !8, file: !8, line: 71, type: !114, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !116)
!114 = !DISubroutineType(types: !115)
!115 = !{null, !18, !11}
!116 = !{!117, !118, !119, !121, !124}
!117 = !DILocalVariable(name: "table", arg: 1, scope: !113, file: !8, line: 71, type: !18)
!118 = !DILocalVariable(name: "size", arg: 2, scope: !113, file: !8, line: 71, type: !11)
!119 = !DILocalVariable(name: "i", scope: !120, file: !8, line: 72, type: !11)
!120 = distinct !DILexicalBlock(scope: !113, file: !8, line: 72, column: 5)
!121 = !DILocalVariable(name: "node", scope: !122, file: !8, line: 73, type: !6)
!122 = distinct !DILexicalBlock(scope: !123, file: !8, line: 72, column: 36)
!123 = distinct !DILexicalBlock(scope: !120, file: !8, line: 72, column: 5)
!124 = !DILocalVariable(name: "tmp", scope: !125, file: !8, line: 75, type: !6)
!125 = distinct !DILexicalBlock(scope: !122, file: !8, line: 74, column: 22)
!126 = !DILocation(line: 0, scope: !113)
!127 = !DILocation(line: 0, scope: !120)
!128 = !DILocation(line: 72, column: 23, scope: !123)
!129 = !DILocation(line: 72, column: 5, scope: !120)
!130 = !DILocation(line: 80, column: 10, scope: !113)
!131 = !DILocation(line: 80, column: 5, scope: !113)
!132 = !DILocation(line: 81, column: 1, scope: !113)
!133 = !DILocation(line: 73, column: 29, scope: !122)
!134 = !DILocation(line: 0, scope: !122)
!135 = !DILocation(line: 74, column: 9, scope: !122)
!136 = !DILocation(line: 0, scope: !125)
!137 = !DILocation(line: 76, column: 26, scope: !125)
!138 = !DILocation(line: 77, column: 18, scope: !125)
!139 = !DILocation(line: 77, column: 13, scope: !125)
!140 = distinct !{!140, !135, !141}
!141 = !DILocation(line: 78, column: 9, scope: !122)
!142 = !DILocation(line: 72, column: 32, scope: !123)
!143 = distinct !{!143, !129, !144}
!144 = !DILocation(line: 79, column: 5, scope: !120)
!145 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 83, type: !146, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !150)
!146 = !DISubroutineType(types: !147)
!147 = !{!11, !11, !148}
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 64)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!150 = !{!151, !152, !153, !154, !155, !156, !157, !158, !160, !162, !165}
!151 = !DILocalVariable(name: "argc", arg: 1, scope: !145, file: !8, line: 83, type: !11)
!152 = !DILocalVariable(name: "argv", arg: 2, scope: !145, file: !8, line: 83, type: !148)
!153 = !DILocalVariable(name: "n", scope: !145, file: !8, line: 88, type: !11)
!154 = !DILocalVariable(name: "prefix_sum", scope: !145, file: !8, line: 89, type: !11)
!155 = !DILocalVariable(name: "total", scope: !145, file: !8, line: 90, type: !11)
!156 = !DILocalVariable(name: "size", scope: !145, file: !8, line: 93, type: !11)
!157 = !DILocalVariable(name: "table", scope: !145, file: !8, line: 94, type: !18)
!158 = !DILocalVariable(name: "i", scope: !159, file: !8, line: 95, type: !11)
!159 = distinct !DILexicalBlock(scope: !145, file: !8, line: 95, column: 5)
!160 = !DILocalVariable(name: "i", scope: !161, file: !8, line: 102, type: !11)
!161 = distinct !DILexicalBlock(scope: !145, file: !8, line: 102, column: 5)
!162 = !DILocalVariable(name: "value", scope: !163, file: !8, line: 103, type: !11)
!163 = distinct !DILexicalBlock(scope: !164, file: !8, line: 102, column: 34)
!164 = distinct !DILexicalBlock(scope: !161, file: !8, line: 102, column: 5)
!165 = !DILocalVariable(name: "count", scope: !163, file: !8, line: 106, type: !11)
!166 = !DILocation(line: 0, scope: !145)
!167 = !DILocation(line: 84, column: 14, scope: !168)
!168 = distinct !DILexicalBlock(scope: !145, file: !8, line: 84, column: 9)
!169 = !DILocation(line: 84, column: 9, scope: !145)
!170 = !DILocation(line: 93, column: 18, scope: !145)
!171 = !DILocation(line: 93, column: 22, scope: !145)
!172 = !DILocation(line: 94, column: 50, scope: !145)
!173 = !DILocation(line: 94, column: 55, scope: !145)
!174 = !DILocation(line: 94, column: 43, scope: !145)
!175 = !DILocation(line: 94, column: 27, scope: !145)
!176 = !DILocation(line: 0, scope: !159)
!177 = !DILocation(line: 95, column: 23, scope: !178)
!178 = distinct !DILexicalBlock(scope: !159, file: !8, line: 95, column: 5)
!179 = !DILocation(line: 95, column: 5, scope: !159)
!180 = !DILocation(line: 96, column: 18, scope: !181)
!181 = distinct !DILexicalBlock(scope: !178, file: !8, line: 95, column: 36)
!182 = !DILocation(line: 100, column: 5, scope: !145)
!183 = !DILocation(line: 0, scope: !161)
!184 = !DILocation(line: 102, column: 23, scope: !164)
!185 = !DILocation(line: 102, column: 5, scope: !161)
!186 = !DILocation(line: 111, column: 12, scope: !145)
!187 = !{!66, !66, i64 0}
!188 = !DILocation(line: 113, column: 5, scope: !145)
!189 = !DILocation(line: 115, column: 5, scope: !145)
!190 = !DILocation(line: 103, column: 26, scope: !163)
!191 = !DILocation(line: 103, column: 21, scope: !163)
!192 = !DILocation(line: 0, scope: !163)
!193 = !DILocation(line: 104, column: 20, scope: !163)
!194 = !DILocation(line: 106, column: 21, scope: !163)
!195 = !DILocation(line: 107, column: 15, scope: !163)
!196 = !DILocation(line: 108, column: 9, scope: !163)
!197 = !DILocation(line: 102, column: 30, scope: !164)
!198 = distinct !{!198, !185, !199}
!199 = !DILocation(line: 109, column: 5, scope: !161)
!200 = !DILocation(line: 118, column: 1, scope: !145)

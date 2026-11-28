; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c"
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @quicksort(i32* %arr, i32 %left, i32 %right) local_unnamed_addr #1 !dbg !41 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !45, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %left, metadata !46, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %right, metadata !47, metadata !DIExpression()), !dbg !51
  %cmp = icmp slt i32 %left, %right, !dbg !52
  br i1 %cmp, label %if.end, label %return, !dbg !54

if.end:                                           ; preds = %entry
  %add = add nsw i32 %right, %left, !dbg !55
  %div = sdiv i32 %add, 2, !dbg !56
  %idxprom = sext i32 %div to i64, !dbg !57
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !57
  %0 = load i32, i32* %arrayidx, align 4, !dbg !57, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %0, metadata !48, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %left, metadata !49, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %right, metadata !50, metadata !DIExpression()), !dbg !51
  br label %while.cond2.preheader, !dbg !58

while.cond2.preheader:                            ; preds = %if.end, %if.end21
  %j.063 = phi i32 [ %right, %if.end ], [ %j.2, %if.end21 ]
  %i.062 = phi i32 [ %left, %if.end ], [ %i.2, %if.end21 ]
  call void @llvm.dbg.value(metadata i32 %j.063, metadata !50, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %i.062, metadata !49, metadata !DIExpression()), !dbg !51
  %1 = sext i32 %i.062 to i64, !dbg !59
  br label %while.cond2, !dbg !59

while.cond2:                                      ; preds = %while.cond2, %while.cond2.preheader
  %indvars.iv = phi i64 [ %indvars.iv.next, %while.cond2 ], [ %1, %while.cond2.preheader ], !dbg !51
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !51
  %arrayidx4 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !61
  %2 = load i32, i32* %arrayidx4, align 4, !dbg !61, !tbaa !33
  %cmp5 = icmp slt i32 %2, %0, !dbg !62
  %indvars.iv.next = add i64 %indvars.iv, 1, !dbg !63
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !49, metadata !DIExpression()), !dbg !51
  br i1 %cmp5, label %while.cond2, label %while.cond7.preheader, !dbg !59, !llvm.loop !64

while.cond7.preheader:                            ; preds = %while.cond2
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !51
  %3 = trunc i64 %indvars.iv to i32, !dbg !51
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !51
  %4 = sext i32 %j.063 to i64, !dbg !65
  br label %while.cond7, !dbg !65

while.cond7:                                      ; preds = %while.cond7, %while.cond7.preheader
  %indvars.iv65 = phi i64 [ %indvars.iv.next66, %while.cond7 ], [ %4, %while.cond7.preheader ], !dbg !51
  call void @llvm.dbg.value(metadata i64 %indvars.iv65, metadata !50, metadata !DIExpression()), !dbg !51
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv65, !dbg !66
  %5 = load i32, i32* %arrayidx9, align 4, !dbg !66, !tbaa !33
  %cmp10 = icmp sgt i32 %5, %0, !dbg !67
  %indvars.iv.next66 = add i64 %indvars.iv65, -1, !dbg !68
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next66, metadata !50, metadata !DIExpression()), !dbg !51
  br i1 %cmp10, label %while.cond7, label %while.end12, !dbg !65, !llvm.loop !69

while.end12:                                      ; preds = %while.cond7
  call void @llvm.dbg.value(metadata i64 %indvars.iv65, metadata !50, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i64 %indvars.iv65, metadata !50, metadata !DIExpression()), !dbg !51
  %6 = trunc i64 %indvars.iv65 to i32, !dbg !51
  call void @llvm.dbg.value(metadata i32 %6, metadata !50, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %6, metadata !50, metadata !DIExpression()), !dbg !51
  %cmp13 = icmp sgt i32 %3, %6, !dbg !70
  br i1 %cmp13, label %if.end21, label %if.then14, !dbg !72

if.then14:                                        ; preds = %while.end12
  %arrayidx4.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !61
  %arrayidx9.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv65, !dbg !66
  call void @swap(i32* nonnull %arrayidx4.le, i32* nonnull %arrayidx9.le), !dbg !73
  %inc19 = add nsw i32 %3, 1, !dbg !75
  call void @llvm.dbg.value(metadata i32 %inc19, metadata !49, metadata !DIExpression()), !dbg !51
  %dec20 = add nsw i32 %6, -1, !dbg !76
  call void @llvm.dbg.value(metadata i32 %dec20, metadata !50, metadata !DIExpression()), !dbg !51
  br label %if.end21, !dbg !77

if.end21:                                         ; preds = %while.end12, %if.then14
  %i.2 = phi i32 [ %inc19, %if.then14 ], [ %3, %while.end12 ], !dbg !51
  %j.2 = phi i32 [ %dec20, %if.then14 ], [ %6, %while.end12 ], !dbg !51
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !51
  %cmp1 = icmp sgt i32 %i.2, %j.2, !dbg !78
  br i1 %cmp1, label %while.end22, label %while.cond2.preheader, !dbg !58, !llvm.loop !79

while.end22:                                      ; preds = %if.end21
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !51
  %cmp23 = icmp sgt i32 %j.2, %left, !dbg !81
  br i1 %cmp23, label %if.then24, label %if.end25, !dbg !83

if.then24:                                        ; preds = %while.end22
  call void @quicksort(i32* %arr, i32 %left, i32 %j.2), !dbg !84
  br label %if.end25, !dbg !84

if.end25:                                         ; preds = %if.then24, %while.end22
  %cmp26 = icmp slt i32 %i.2, %right, !dbg !85
  br i1 %cmp26, label %if.then27, label %return, !dbg !87

if.then27:                                        ; preds = %if.end25
  call void @quicksort(i32* %arr, i32 %i.2, i32 %right), !dbg !88
  br label %return, !dbg !88

return:                                           ; preds = %if.end25, %if.then27, %entry
  ret void, !dbg !89
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !90 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !96, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i8** %argv, metadata !97, metadata !DIExpression()), !dbg !108
  %cmp = icmp slt i32 %argc, 2, !dbg !109
  br i1 %cmp, label %return, label %if.end, !dbg !111

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !112
  call void @llvm.dbg.value(metadata i32 %sub, metadata !98, metadata !DIExpression()), !dbg !108
  %conv = sext i32 %sub to i64, !dbg !113
  %mul = shl nsw i64 %conv, 2, !dbg !114
  %call = call i8* @malloc(i64 %mul), !dbg !115
  %0 = bitcast i8* %call to i32*, !dbg !116
  call void @llvm.dbg.value(metadata i32* %0, metadata !99, metadata !DIExpression()), !dbg !108
  %tobool = icmp eq i8* %call, null, !dbg !117
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !119

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !100, metadata !DIExpression()), !dbg !120
  %cmp381 = icmp sgt i32 %argc, 1, !dbg !121
  br i1 %cmp381, label %for.body.preheader, label %for.cond.cleanup, !dbg !123

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !123
  %wide.trip.count85 = zext i32 %1 to i64, !dbg !121
  br label %for.body, !dbg !123

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %sub8 = add nsw i32 %argc, -2, !dbg !124
  call void @quicksort(i32* nonnull %0, i32 0, i32 %sub8), !dbg !125
  %2 = load i32, i32* %0, align 4, !dbg !126, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %2, metadata !102, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 1, metadata !103, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %2, metadata !104, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 1, metadata !105, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 1, metadata !106, metadata !DIExpression()), !dbg !127
  %cmp1372 = icmp sgt i32 %argc, 2, !dbg !128
  br i1 %cmp1372, label %for.body16.preheader, label %for.cond.cleanup15, !dbg !130

for.body16.preheader:                             ; preds = %for.cond.cleanup
  %3 = add i32 %argc, -1, !dbg !130
  %wide.trip.count = zext i32 %3 to i64, !dbg !128
  br label %for.body16, !dbg !130

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv83 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next84, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv83, metadata !100, metadata !DIExpression()), !dbg !120
  %indvars.iv.next84 = add nuw nsw i64 %indvars.iv83, 1, !dbg !131
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next84, !dbg !133
  %4 = load i8*, i8** %arrayidx, align 8, !dbg !133, !tbaa !134
  %call5 = call i32 @atoi(i8* %4), !dbg !136
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv83, !dbg !137
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !138, !tbaa !33
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next84, metadata !100, metadata !DIExpression()), !dbg !120
  %exitcond86 = icmp eq i64 %indvars.iv.next84, %wide.trip.count85, !dbg !121
  br i1 %exitcond86, label %for.cond.cleanup, label %for.body, !dbg !123, !llvm.loop !139

for.cond.cleanup15:                               ; preds = %for.inc30, %for.cond.cleanup
  %mode.0.lcssa = phi i32 [ %2, %for.cond.cleanup ], [ %mode.2, %for.inc30 ], !dbg !141
  %mode_count.0.lcssa = phi i32 [ 1, %for.cond.cleanup ], [ %mode_count.2, %for.inc30 ], !dbg !142
  %current.0.lcssa = phi i32 [ %2, %for.cond.cleanup ], [ %current.1, %for.inc30 ], !dbg !143
  %current_count.0.lcssa = phi i32 [ 1, %for.cond.cleanup ], [ %current_count.1, %for.inc30 ], !dbg !108
  call void @llvm.dbg.value(metadata i32 %mode.0.lcssa, metadata !102, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %mode_count.0.lcssa, metadata !103, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %current.0.lcssa, metadata !104, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %current_count.0.lcssa, metadata !105, metadata !DIExpression()), !dbg !108
  %cmp33 = icmp sgt i32 %current_count.0.lcssa, %mode_count.0.lcssa, !dbg !144
  %spec.select = select i1 %cmp33, i32 %current.0.lcssa, i32 %mode.0.lcssa, !dbg !146
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !102, metadata !DIExpression()), !dbg !108
  store i32 %spec.select, i32* @result, align 4, !dbg !147, !tbaa !33
  call void @free(i8* %call), !dbg !148
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !149
  br label %return

for.body16:                                       ; preds = %for.inc30, %for.body16.preheader
  %indvars.iv = phi i64 [ 1, %for.body16.preheader ], [ %indvars.iv.next, %for.inc30 ]
  %current_count.076 = phi i32 [ 1, %for.body16.preheader ], [ %current_count.1, %for.inc30 ]
  %current.075 = phi i32 [ %2, %for.body16.preheader ], [ %current.1, %for.inc30 ]
  %mode_count.074 = phi i32 [ 1, %for.body16.preheader ], [ %mode_count.2, %for.inc30 ]
  %mode.073 = phi i32 [ %2, %for.body16.preheader ], [ %mode.2, %for.inc30 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !106, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.value(metadata i32 %current_count.076, metadata !105, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %current.075, metadata !104, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %mode_count.074, metadata !103, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %mode.073, metadata !102, metadata !DIExpression()), !dbg !108
  %arrayidx18 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !150
  %5 = load i32, i32* %arrayidx18, align 4, !dbg !150, !tbaa !33
  %cmp19 = icmp eq i32 %5, %current.075, !dbg !153
  br i1 %cmp19, label %if.then21, label %if.else, !dbg !154

if.then21:                                        ; preds = %for.body16
  %inc22 = add nsw i32 %current_count.076, 1, !dbg !155
  call void @llvm.dbg.value(metadata i32 %inc22, metadata !105, metadata !DIExpression()), !dbg !108
  br label %for.inc30, !dbg !157

if.else:                                          ; preds = %for.body16
  %cmp23 = icmp sgt i32 %current_count.076, %mode_count.074, !dbg !158
  %spec.select70 = select i1 %cmp23, i32 %current.075, i32 %mode.073, !dbg !161
  %spec.select71 = select i1 %cmp23, i32 %current_count.076, i32 %mode_count.074, !dbg !161
  call void @llvm.dbg.value(metadata i32 %spec.select71, metadata !103, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %spec.select70, metadata !102, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %5, metadata !104, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 1, metadata !105, metadata !DIExpression()), !dbg !108
  br label %for.inc30

for.inc30:                                        ; preds = %if.then21, %if.else
  %mode.2 = phi i32 [ %mode.073, %if.then21 ], [ %spec.select70, %if.else ], !dbg !108
  %mode_count.2 = phi i32 [ %mode_count.074, %if.then21 ], [ %spec.select71, %if.else ], !dbg !108
  %current.1 = phi i32 [ %current.075, %if.then21 ], [ %5, %if.else ], !dbg !108
  %current_count.1 = phi i32 [ %inc22, %if.then21 ], [ 1, %if.else ], !dbg !162
  call void @llvm.dbg.value(metadata i32 %current_count.1, metadata !105, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %current.1, metadata !104, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %mode_count.2, metadata !103, metadata !DIExpression()), !dbg !108
  call void @llvm.dbg.value(metadata i32 %mode.2, metadata !102, metadata !DIExpression()), !dbg !108
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !163
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !106, metadata !DIExpression()), !dbg !127
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !128
  br i1 %exitcond, label %for.cond.cleanup15, label %for.body16, !dbg !130, !llvm.loop !164

return:                                           ; preds = %for.cond.cleanup15, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup15 ], [ 1, %if.end ], !dbg !108
  ret i32 %retval.1, !dbg !166
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #3

; Function Attrs: nofree nounwind readonly
declare !dbg !8 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 18, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/mode.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 20, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !25, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !27)
!25 = !DISubroutineType(types: !26)
!26 = !{null, !6, !6}
!27 = !{!28, !29, !30}
!28 = !DILocalVariable(name: "a", arg: 1, scope: !24, file: !9, line: 24, type: !6)
!29 = !DILocalVariable(name: "b", arg: 2, scope: !24, file: !9, line: 24, type: !6)
!30 = !DILocalVariable(name: "tmp", scope: !24, file: !9, line: 25, type: !7)
!31 = !DILocation(line: 0, scope: !24)
!32 = !DILocation(line: 25, column: 15, scope: !24)
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C/C++ TBAA"}
!37 = !DILocation(line: 26, column: 10, scope: !24)
!38 = !DILocation(line: 26, column: 8, scope: !24)
!39 = !DILocation(line: 27, column: 8, scope: !24)
!40 = !DILocation(line: 28, column: 1, scope: !24)
!41 = distinct !DISubprogram(name: "quicksort", scope: !9, file: !9, line: 31, type: !42, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !44)
!42 = !DISubroutineType(types: !43)
!43 = !{null, !6, !7, !7}
!44 = !{!45, !46, !47, !48, !49, !50}
!45 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !9, line: 31, type: !6)
!46 = !DILocalVariable(name: "left", arg: 2, scope: !41, file: !9, line: 31, type: !7)
!47 = !DILocalVariable(name: "right", arg: 3, scope: !41, file: !9, line: 31, type: !7)
!48 = !DILocalVariable(name: "pivot", scope: !41, file: !9, line: 33, type: !7)
!49 = !DILocalVariable(name: "i", scope: !41, file: !9, line: 34, type: !7)
!50 = !DILocalVariable(name: "j", scope: !41, file: !9, line: 35, type: !7)
!51 = !DILocation(line: 0, scope: !41)
!52 = !DILocation(line: 32, column: 14, scope: !53)
!53 = distinct !DILexicalBlock(scope: !41, file: !9, line: 32, column: 9)
!54 = !DILocation(line: 32, column: 9, scope: !41)
!55 = !DILocation(line: 33, column: 27, scope: !41)
!56 = !DILocation(line: 33, column: 36, scope: !41)
!57 = !DILocation(line: 33, column: 17, scope: !41)
!58 = !DILocation(line: 36, column: 5, scope: !41)
!59 = !DILocation(line: 37, column: 9, scope: !60)
!60 = distinct !DILexicalBlock(scope: !41, file: !9, line: 36, column: 20)
!61 = !DILocation(line: 37, column: 16, scope: !60)
!62 = !DILocation(line: 37, column: 23, scope: !60)
!63 = !DILocation(line: 37, column: 33, scope: !60)
!64 = distinct !{!64, !59, !63}
!65 = !DILocation(line: 38, column: 9, scope: !60)
!66 = !DILocation(line: 38, column: 16, scope: !60)
!67 = !DILocation(line: 38, column: 23, scope: !60)
!68 = !DILocation(line: 38, column: 33, scope: !60)
!69 = distinct !{!69, !65, !68}
!70 = !DILocation(line: 39, column: 15, scope: !71)
!71 = distinct !DILexicalBlock(scope: !60, file: !9, line: 39, column: 13)
!72 = !DILocation(line: 39, column: 13, scope: !60)
!73 = !DILocation(line: 40, column: 13, scope: !74)
!74 = distinct !DILexicalBlock(scope: !71, file: !9, line: 39, column: 21)
!75 = !DILocation(line: 41, column: 14, scope: !74)
!76 = !DILocation(line: 42, column: 14, scope: !74)
!77 = !DILocation(line: 43, column: 9, scope: !74)
!78 = !DILocation(line: 36, column: 14, scope: !41)
!79 = distinct !{!79, !58, !80}
!80 = !DILocation(line: 44, column: 5, scope: !41)
!81 = !DILocation(line: 45, column: 14, scope: !82)
!82 = distinct !DILexicalBlock(scope: !41, file: !9, line: 45, column: 9)
!83 = !DILocation(line: 45, column: 9, scope: !41)
!84 = !DILocation(line: 45, column: 19, scope: !82)
!85 = !DILocation(line: 46, column: 11, scope: !86)
!86 = distinct !DILexicalBlock(scope: !41, file: !9, line: 46, column: 9)
!87 = !DILocation(line: 46, column: 9, scope: !41)
!88 = !DILocation(line: 46, column: 20, scope: !86)
!89 = !DILocation(line: 47, column: 1, scope: !41)
!90 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 49, type: !91, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !95)
!91 = !DISubroutineType(types: !92)
!92 = !{!7, !7, !93}
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 64)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!95 = !{!96, !97, !98, !99, !100, !102, !103, !104, !105, !106}
!96 = !DILocalVariable(name: "argc", arg: 1, scope: !90, file: !9, line: 49, type: !7)
!97 = !DILocalVariable(name: "argv", arg: 2, scope: !90, file: !9, line: 49, type: !93)
!98 = !DILocalVariable(name: "n", scope: !90, file: !9, line: 54, type: !7)
!99 = !DILocalVariable(name: "arr", scope: !90, file: !9, line: 55, type: !6)
!100 = !DILocalVariable(name: "i", scope: !101, file: !9, line: 60, type: !7)
!101 = distinct !DILexicalBlock(scope: !90, file: !9, line: 60, column: 5)
!102 = !DILocalVariable(name: "mode", scope: !90, file: !9, line: 67, type: !7)
!103 = !DILocalVariable(name: "mode_count", scope: !90, file: !9, line: 68, type: !7)
!104 = !DILocalVariable(name: "current", scope: !90, file: !9, line: 69, type: !7)
!105 = !DILocalVariable(name: "current_count", scope: !90, file: !9, line: 70, type: !7)
!106 = !DILocalVariable(name: "i", scope: !107, file: !9, line: 72, type: !7)
!107 = distinct !DILexicalBlock(scope: !90, file: !9, line: 72, column: 5)
!108 = !DILocation(line: 0, scope: !90)
!109 = !DILocation(line: 50, column: 14, scope: !110)
!110 = distinct !DILexicalBlock(scope: !90, file: !9, line: 50, column: 9)
!111 = !DILocation(line: 50, column: 9, scope: !90)
!112 = !DILocation(line: 54, column: 18, scope: !90)
!113 = !DILocation(line: 55, column: 30, scope: !90)
!114 = !DILocation(line: 55, column: 32, scope: !90)
!115 = !DILocation(line: 55, column: 23, scope: !90)
!116 = !DILocation(line: 55, column: 16, scope: !90)
!117 = !DILocation(line: 56, column: 10, scope: !118)
!118 = distinct !DILexicalBlock(scope: !90, file: !9, line: 56, column: 9)
!119 = !DILocation(line: 56, column: 9, scope: !90)
!120 = !DILocation(line: 0, scope: !101)
!121 = !DILocation(line: 60, column: 23, scope: !122)
!122 = distinct !DILexicalBlock(scope: !101, file: !9, line: 60, column: 5)
!123 = !DILocation(line: 60, column: 5, scope: !101)
!124 = !DILocation(line: 65, column: 25, scope: !90)
!125 = !DILocation(line: 65, column: 5, scope: !90)
!126 = !DILocation(line: 67, column: 16, scope: !90)
!127 = !DILocation(line: 0, scope: !107)
!128 = !DILocation(line: 72, column: 23, scope: !129)
!129 = distinct !DILexicalBlock(scope: !107, file: !9, line: 72, column: 5)
!130 = !DILocation(line: 72, column: 5, scope: !107)
!131 = !DILocation(line: 61, column: 30, scope: !132)
!132 = distinct !DILexicalBlock(scope: !122, file: !9, line: 60, column: 33)
!133 = !DILocation(line: 61, column: 23, scope: !132)
!134 = !{!135, !135, i64 0}
!135 = !{!"any pointer", !35, i64 0}
!136 = !DILocation(line: 61, column: 18, scope: !132)
!137 = !DILocation(line: 61, column: 9, scope: !132)
!138 = !DILocation(line: 61, column: 16, scope: !132)
!139 = distinct !{!139, !123, !140}
!140 = !DILocation(line: 62, column: 5, scope: !101)
!141 = !DILocation(line: 67, column: 9, scope: !90)
!142 = !DILocation(line: 68, column: 9, scope: !90)
!143 = !DILocation(line: 69, column: 9, scope: !90)
!144 = !DILocation(line: 86, column: 23, scope: !145)
!145 = distinct !DILexicalBlock(scope: !90, file: !9, line: 86, column: 9)
!146 = !DILocation(line: 86, column: 9, scope: !90)
!147 = !DILocation(line: 91, column: 12, scope: !90)
!148 = !DILocation(line: 93, column: 5, scope: !90)
!149 = !DILocation(line: 95, column: 5, scope: !90)
!150 = !DILocation(line: 73, column: 13, scope: !151)
!151 = distinct !DILexicalBlock(scope: !152, file: !9, line: 73, column: 13)
!152 = distinct !DILexicalBlock(scope: !129, file: !9, line: 72, column: 33)
!153 = !DILocation(line: 73, column: 20, scope: !151)
!154 = !DILocation(line: 73, column: 13, scope: !152)
!155 = !DILocation(line: 74, column: 26, scope: !156)
!156 = distinct !DILexicalBlock(scope: !151, file: !9, line: 73, column: 32)
!157 = !DILocation(line: 75, column: 9, scope: !156)
!158 = !DILocation(line: 76, column: 31, scope: !159)
!159 = distinct !DILexicalBlock(scope: !160, file: !9, line: 76, column: 17)
!160 = distinct !DILexicalBlock(scope: !151, file: !9, line: 75, column: 16)
!161 = !DILocation(line: 76, column: 17, scope: !160)
!162 = !DILocation(line: 0, scope: !151)
!163 = !DILocation(line: 72, column: 28, scope: !129)
!164 = distinct !{!164, !130, !165}
!165 = !DILocation(line: 83, column: 5, scope: !107)
!166 = !DILocation(line: 98, column: 1, scope: !90)

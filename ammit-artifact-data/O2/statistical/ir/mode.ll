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
  br label %tailrecurse, !dbg !51

tailrecurse:                                      ; preds = %if.end25, %entry
  %left.tr = phi i32 [ %left, %entry ], [ %i.2, %if.end25 ]
  call void @llvm.dbg.value(metadata i32* %arr, metadata !45, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %left.tr, metadata !46, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %right, metadata !47, metadata !DIExpression()), !dbg !53
  %cmp = icmp slt i32 %left.tr, %right, !dbg !54
  br i1 %cmp, label %if.end, label %return, !dbg !56

if.end:                                           ; preds = %tailrecurse
  %add = add nsw i32 %left.tr, %right, !dbg !57
  %div = sdiv i32 %add, 2, !dbg !58
  %idxprom = sext i32 %div to i64, !dbg !59
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !59
  %0 = load i32, i32* %arrayidx, align 4, !dbg !59, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %0, metadata !48, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %left.tr, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %right, metadata !50, metadata !DIExpression()), !dbg !53
  br label %while.cond2.preheader, !dbg !60

while.cond2.preheader:                            ; preds = %if.end, %if.end21
  %j.064 = phi i32 [ %right, %if.end ], [ %j.2, %if.end21 ]
  %i.063 = phi i32 [ %left.tr, %if.end ], [ %i.2, %if.end21 ]
  call void @llvm.dbg.value(metadata i32 %j.064, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.063, metadata !49, metadata !DIExpression()), !dbg !53
  %1 = sext i32 %i.063 to i64, !dbg !61
  br label %while.cond2, !dbg !61

while.cond2:                                      ; preds = %while.cond2, %while.cond2.preheader
  %indvars.iv = phi i64 [ %indvars.iv.next, %while.cond2 ], [ %1, %while.cond2.preheader ], !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  %arrayidx4 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !63
  %2 = load i32, i32* %arrayidx4, align 4, !dbg !63, !tbaa !33
  %cmp5 = icmp slt i32 %2, %0, !dbg !64
  %indvars.iv.next = add i64 %indvars.iv, 1, !dbg !65
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !49, metadata !DIExpression()), !dbg !53
  br i1 %cmp5, label %while.cond2, label %while.cond7.preheader, !dbg !61, !llvm.loop !66

while.cond7.preheader:                            ; preds = %while.cond2
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  %arrayidx4.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !63
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  %3 = trunc i64 %indvars.iv to i32, !dbg !53
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !53
  %4 = sext i32 %j.064 to i64, !dbg !67
  br label %while.cond7, !dbg !67

while.cond7:                                      ; preds = %while.cond7, %while.cond7.preheader
  %indvars.iv67 = phi i64 [ %indvars.iv.next68, %while.cond7 ], [ %4, %while.cond7.preheader ], !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv67, !dbg !68
  %5 = load i32, i32* %arrayidx9, align 4, !dbg !68, !tbaa !33
  %cmp10 = icmp sgt i32 %5, %0, !dbg !69
  %indvars.iv.next68 = add i64 %indvars.iv67, -1, !dbg !70
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next68, metadata !50, metadata !DIExpression()), !dbg !53
  br i1 %cmp10, label %while.cond7, label %while.end12, !dbg !67, !llvm.loop !71

while.end12:                                      ; preds = %while.cond7
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  %6 = trunc i64 %indvars.iv67 to i32, !dbg !53
  call void @llvm.dbg.value(metadata i32 %6, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %6, metadata !50, metadata !DIExpression()), !dbg !53
  %cmp13 = icmp sgt i32 %3, %6, !dbg !72
  br i1 %cmp13, label %if.end21, label %if.then14, !dbg !74

if.then14:                                        ; preds = %while.end12
  %arrayidx9.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv67, !dbg !68
  call void @llvm.dbg.value(metadata i32* %arrayidx4.le, metadata !28, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32* %arrayidx9.le, metadata !29, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %2, metadata !30, metadata !DIExpression()), !dbg !75
  store i32 %5, i32* %arrayidx4.le, align 4, !dbg !78, !tbaa !33
  store i32 %2, i32* %arrayidx9.le, align 4, !dbg !79, !tbaa !33
  %inc19 = add nsw i32 %3, 1, !dbg !80
  call void @llvm.dbg.value(metadata i32 %inc19, metadata !49, metadata !DIExpression()), !dbg !53
  %dec20 = add nsw i32 %6, -1, !dbg !81
  call void @llvm.dbg.value(metadata i32 %dec20, metadata !50, metadata !DIExpression()), !dbg !53
  br label %if.end21, !dbg !82

if.end21:                                         ; preds = %while.end12, %if.then14
  %i.2 = phi i32 [ %inc19, %if.then14 ], [ %3, %while.end12 ], !dbg !53
  %j.2 = phi i32 [ %dec20, %if.then14 ], [ %6, %while.end12 ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  %cmp1 = icmp sgt i32 %i.2, %j.2, !dbg !83
  br i1 %cmp1, label %while.end22, label %while.cond2.preheader, !dbg !60, !llvm.loop !84

while.end22:                                      ; preds = %if.end21
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  %cmp23 = icmp sgt i32 %j.2, %left.tr, !dbg !86
  br i1 %cmp23, label %if.then24, label %if.end25, !dbg !88

if.then24:                                        ; preds = %while.end22
  tail call void @quicksort(i32* nonnull %arr, i32 %left.tr, i32 %j.2), !dbg !89
  br label %if.end25, !dbg !89

if.end25:                                         ; preds = %if.then24, %while.end22
  %cmp26 = icmp slt i32 %i.2, %right, !dbg !90
  br i1 %cmp26, label %tailrecurse, label %return, !dbg !91

return:                                           ; preds = %if.end25, %tailrecurse
  ret void, !dbg !92
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !93 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !99, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i8** %argv, metadata !100, metadata !DIExpression()), !dbg !111
  %cmp = icmp slt i32 %argc, 2, !dbg !112
  br i1 %cmp, label %return, label %if.end, !dbg !114

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !115
  call void @llvm.dbg.value(metadata i32 %sub, metadata !101, metadata !DIExpression()), !dbg !111
  %conv = sext i32 %sub to i64, !dbg !116
  %mul = shl nuw nsw i64 %conv, 2, !dbg !117
  %call = tail call i8* @malloc(i64 %mul), !dbg !118
  %0 = bitcast i8* %call to i32*, !dbg !119
  call void @llvm.dbg.value(metadata i32* %0, metadata !102, metadata !DIExpression()), !dbg !111
  %tobool = icmp eq i8* %call, null, !dbg !120
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !122

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !103, metadata !DIExpression()), !dbg !123
  %wide.trip.count85 = zext i32 %sub to i64, !dbg !124
  br label %for.body, !dbg !126

for.cond.cleanup:                                 ; preds = %for.body
  %sub8 = add nsw i32 %argc, -2, !dbg !127
  tail call void @quicksort(i32* nonnull %0, i32 0, i32 %sub8), !dbg !128
  %1 = load i32, i32* %0, align 4, !dbg !129, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %1, metadata !105, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 1, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %1, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 1, metadata !108, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 1, metadata !109, metadata !DIExpression()), !dbg !130
  %cmp1372 = icmp sgt i32 %argc, 2, !dbg !131
  br i1 %cmp1372, label %for.body16.preheader, label %for.cond.cleanup15, !dbg !133

for.body16.preheader:                             ; preds = %for.cond.cleanup
  %wide.trip.count = zext i32 %sub to i64, !dbg !131
  %2 = add nsw i64 %wide.trip.count, -1, !dbg !133
  %xtraiter = and i64 %2, 1, !dbg !133
  %3 = icmp eq i32 %sub, 2, !dbg !133
  br i1 %3, label %for.cond.cleanup15.loopexit.unr-lcssa, label %for.body16.preheader.new, !dbg !133

for.body16.preheader.new:                         ; preds = %for.body16.preheader
  %unroll_iter = sub nsw i64 %2, %xtraiter, !dbg !133
  br label %for.body16, !dbg !133

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv83 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next84, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv83, metadata !103, metadata !DIExpression()), !dbg !123
  %indvars.iv.next84 = add nuw nsw i64 %indvars.iv83, 1, !dbg !134
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next84, !dbg !136
  %4 = load i8*, i8** %arrayidx, align 8, !dbg !136, !tbaa !137
  %call5 = tail call i32 @atoi(i8* %4), !dbg !139
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv83, !dbg !140
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !141, !tbaa !33
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next84, metadata !103, metadata !DIExpression()), !dbg !123
  %exitcond86 = icmp eq i64 %indvars.iv.next84, %wide.trip.count85, !dbg !124
  br i1 %exitcond86, label %for.cond.cleanup, label %for.body, !dbg !126, !llvm.loop !142

for.cond.cleanup15.loopexit.unr-lcssa:            ; preds = %for.inc30.1, %for.body16.preheader
  %mode.2.lcssa.ph = phi i32 [ undef, %for.body16.preheader ], [ %mode.2.1, %for.inc30.1 ]
  %mode_count.2.lcssa.ph = phi i32 [ undef, %for.body16.preheader ], [ %mode_count.2.1, %for.inc30.1 ]
  %current.1.lcssa.ph = phi i32 [ undef, %for.body16.preheader ], [ %current.1.1, %for.inc30.1 ]
  %current_count.1.lcssa.ph = phi i32 [ undef, %for.body16.preheader ], [ %current_count.1.1, %for.inc30.1 ]
  %indvars.iv.unr = phi i64 [ 1, %for.body16.preheader ], [ %indvars.iv.next.1, %for.inc30.1 ]
  %current_count.076.unr = phi i32 [ 1, %for.body16.preheader ], [ %current_count.1.1, %for.inc30.1 ]
  %current.075.unr = phi i32 [ %1, %for.body16.preheader ], [ %current.1.1, %for.inc30.1 ]
  %mode_count.074.unr = phi i32 [ 1, %for.body16.preheader ], [ %mode_count.2.1, %for.inc30.1 ]
  %mode.073.unr = phi i32 [ %1, %for.body16.preheader ], [ %mode.2.1, %for.inc30.1 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !144
  br i1 %lcmp.mod, label %for.cond.cleanup15, label %for.body16.epil, !dbg !144

for.body16.epil:                                  ; preds = %for.cond.cleanup15.loopexit.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv.unr, metadata !109, metadata !DIExpression()), !dbg !130
  call void @llvm.dbg.value(metadata i32 %current_count.076.unr, metadata !108, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %current.075.unr, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode_count.074.unr, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode.073.unr, metadata !105, metadata !DIExpression()), !dbg !111
  %arrayidx18.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.unr, !dbg !146
  %5 = load i32, i32* %arrayidx18.epil, align 4, !dbg !146, !tbaa !33
  %cmp19.epil = icmp eq i32 %5, %current.075.unr, !dbg !148
  br i1 %cmp19.epil, label %if.then21.epil, label %if.else.epil, !dbg !144

if.else.epil:                                     ; preds = %for.body16.epil
  %cmp23.epil = icmp sgt i32 %current_count.076.unr, %mode_count.074.unr, !dbg !149
  %spec.select70.epil = select i1 %cmp23.epil, i32 %current.075.unr, i32 %mode.073.unr, !dbg !152
  %spec.select71.epil = select i1 %cmp23.epil, i32 %current_count.076.unr, i32 %mode_count.074.unr, !dbg !152
  call void @llvm.dbg.value(metadata i32 %spec.select71.epil, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %spec.select70.epil, metadata !105, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %5, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 1, metadata !108, metadata !DIExpression()), !dbg !111
  br label %for.cond.cleanup15

if.then21.epil:                                   ; preds = %for.body16.epil
  %inc22.epil = add nsw i32 %current_count.076.unr, 1, !dbg !153
  call void @llvm.dbg.value(metadata i32 %inc22.epil, metadata !108, metadata !DIExpression()), !dbg !111
  br label %for.cond.cleanup15, !dbg !155

for.cond.cleanup15:                               ; preds = %for.cond.cleanup15.loopexit.unr-lcssa, %if.else.epil, %if.then21.epil, %for.cond.cleanup
  %mode.0.lcssa = phi i32 [ %1, %for.cond.cleanup ], [ %mode.2.lcssa.ph, %for.cond.cleanup15.loopexit.unr-lcssa ], [ %mode.073.unr, %if.then21.epil ], [ %spec.select70.epil, %if.else.epil ], !dbg !156
  %mode_count.0.lcssa = phi i32 [ 1, %for.cond.cleanup ], [ %mode_count.2.lcssa.ph, %for.cond.cleanup15.loopexit.unr-lcssa ], [ %mode_count.074.unr, %if.then21.epil ], [ %spec.select71.epil, %if.else.epil ], !dbg !157
  %current.0.lcssa = phi i32 [ %1, %for.cond.cleanup ], [ %current.1.lcssa.ph, %for.cond.cleanup15.loopexit.unr-lcssa ], [ %current.075.unr, %if.then21.epil ], [ %5, %if.else.epil ], !dbg !158
  %current_count.0.lcssa = phi i32 [ 1, %for.cond.cleanup ], [ %current_count.1.lcssa.ph, %for.cond.cleanup15.loopexit.unr-lcssa ], [ %inc22.epil, %if.then21.epil ], [ 1, %if.else.epil ], !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode.0.lcssa, metadata !105, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode_count.0.lcssa, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %current.0.lcssa, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %current_count.0.lcssa, metadata !108, metadata !DIExpression()), !dbg !111
  %cmp33 = icmp sgt i32 %current_count.0.lcssa, %mode_count.0.lcssa, !dbg !159
  %spec.select = select i1 %cmp33, i32 %current.0.lcssa, i32 %mode.0.lcssa, !dbg !161
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !105, metadata !DIExpression()), !dbg !111
  store i32 %spec.select, i32* @result, align 4, !dbg !162, !tbaa !33
  tail call void @free(i8* nonnull %call), !dbg !163
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !164
  br label %return

for.body16:                                       ; preds = %for.inc30.1, %for.body16.preheader.new
  %indvars.iv = phi i64 [ 1, %for.body16.preheader.new ], [ %indvars.iv.next.1, %for.inc30.1 ]
  %current_count.076 = phi i32 [ 1, %for.body16.preheader.new ], [ %current_count.1.1, %for.inc30.1 ]
  %current.075 = phi i32 [ %1, %for.body16.preheader.new ], [ %current.1.1, %for.inc30.1 ]
  %mode_count.074 = phi i32 [ 1, %for.body16.preheader.new ], [ %mode_count.2.1, %for.inc30.1 ]
  %mode.073 = phi i32 [ %1, %for.body16.preheader.new ], [ %mode.2.1, %for.inc30.1 ]
  %niter = phi i64 [ %unroll_iter, %for.body16.preheader.new ], [ %niter.nsub.1, %for.inc30.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !109, metadata !DIExpression()), !dbg !130
  call void @llvm.dbg.value(metadata i32 %current_count.076, metadata !108, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %current.075, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode_count.074, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode.073, metadata !105, metadata !DIExpression()), !dbg !111
  %arrayidx18 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !146
  %6 = load i32, i32* %arrayidx18, align 4, !dbg !146, !tbaa !33
  %cmp19 = icmp eq i32 %6, %current.075, !dbg !148
  br i1 %cmp19, label %if.then21, label %if.else, !dbg !144

if.then21:                                        ; preds = %for.body16
  %inc22 = add nsw i32 %current_count.076, 1, !dbg !153
  call void @llvm.dbg.value(metadata i32 %inc22, metadata !108, metadata !DIExpression()), !dbg !111
  br label %for.inc30, !dbg !155

if.else:                                          ; preds = %for.body16
  %cmp23 = icmp sgt i32 %current_count.076, %mode_count.074, !dbg !149
  %spec.select70 = select i1 %cmp23, i32 %current.075, i32 %mode.073, !dbg !152
  %spec.select71 = select i1 %cmp23, i32 %current_count.076, i32 %mode_count.074, !dbg !152
  call void @llvm.dbg.value(metadata i32 %spec.select71, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %spec.select70, metadata !105, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %6, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 1, metadata !108, metadata !DIExpression()), !dbg !111
  br label %for.inc30

for.inc30:                                        ; preds = %if.then21, %if.else
  %mode.2 = phi i32 [ %mode.073, %if.then21 ], [ %spec.select70, %if.else ], !dbg !111
  %mode_count.2 = phi i32 [ %mode_count.074, %if.then21 ], [ %spec.select71, %if.else ], !dbg !111
  %current.1 = phi i32 [ %current.075, %if.then21 ], [ %6, %if.else ], !dbg !111
  %current_count.1 = phi i32 [ %inc22, %if.then21 ], [ 1, %if.else ], !dbg !165
  call void @llvm.dbg.value(metadata i32 %current_count.1, metadata !108, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %current.1, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode_count.2, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode.2, metadata !105, metadata !DIExpression()), !dbg !111
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !166
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !109, metadata !DIExpression()), !dbg !130
  %arrayidx18.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next, !dbg !146
  %7 = load i32, i32* %arrayidx18.1, align 4, !dbg !146, !tbaa !33
  %cmp19.1 = icmp eq i32 %7, %current.1, !dbg !148
  br i1 %cmp19.1, label %if.then21.1, label %if.else.1, !dbg !144

return:                                           ; preds = %for.cond.cleanup15, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup15 ], [ 1, %if.end ], !dbg !111
  ret i32 %retval.1, !dbg !167

if.else.1:                                        ; preds = %for.inc30
  %cmp23.1 = icmp sgt i32 %current_count.1, %mode_count.2, !dbg !149
  %spec.select70.1 = select i1 %cmp23.1, i32 %current.1, i32 %mode.2, !dbg !152
  %spec.select71.1 = select i1 %cmp23.1, i32 %current_count.1, i32 %mode_count.2, !dbg !152
  call void @llvm.dbg.value(metadata i32 %spec.select71.1, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %spec.select70.1, metadata !105, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %7, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 1, metadata !108, metadata !DIExpression()), !dbg !111
  br label %for.inc30.1

if.then21.1:                                      ; preds = %for.inc30
  %inc22.1 = add nsw i32 %current_count.1, 1, !dbg !153
  call void @llvm.dbg.value(metadata i32 %inc22.1, metadata !108, metadata !DIExpression()), !dbg !111
  br label %for.inc30.1, !dbg !155

for.inc30.1:                                      ; preds = %if.then21.1, %if.else.1
  %mode.2.1 = phi i32 [ %mode.2, %if.then21.1 ], [ %spec.select70.1, %if.else.1 ], !dbg !111
  %mode_count.2.1 = phi i32 [ %mode_count.2, %if.then21.1 ], [ %spec.select71.1, %if.else.1 ], !dbg !111
  %current.1.1 = phi i32 [ %current.1, %if.then21.1 ], [ %7, %if.else.1 ], !dbg !111
  %current_count.1.1 = phi i32 [ %inc22.1, %if.then21.1 ], [ 1, %if.else.1 ], !dbg !165
  call void @llvm.dbg.value(metadata i32 %current_count.1.1, metadata !108, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %current.1.1, metadata !107, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode_count.2.1, metadata !106, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %mode.2.1, metadata !105, metadata !DIExpression()), !dbg !111
  %indvars.iv.next.1 = add nuw nsw i64 %indvars.iv, 2, !dbg !166
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.1, metadata !109, metadata !DIExpression()), !dbg !130
  %niter.nsub.1 = add i64 %niter, -2, !dbg !133
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !133
  br i1 %niter.ncmp.1, label %for.cond.cleanup15.loopexit.unr-lcssa, label %for.body16, !dbg !133, !llvm.loop !168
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
!51 = !DILocation(line: 46, column: 20, scope: !52)
!52 = distinct !DILexicalBlock(scope: !41, file: !9, line: 46, column: 9)
!53 = !DILocation(line: 0, scope: !41)
!54 = !DILocation(line: 32, column: 14, scope: !55)
!55 = distinct !DILexicalBlock(scope: !41, file: !9, line: 32, column: 9)
!56 = !DILocation(line: 32, column: 9, scope: !41)
!57 = !DILocation(line: 33, column: 27, scope: !41)
!58 = !DILocation(line: 33, column: 36, scope: !41)
!59 = !DILocation(line: 33, column: 17, scope: !41)
!60 = !DILocation(line: 36, column: 5, scope: !41)
!61 = !DILocation(line: 37, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !41, file: !9, line: 36, column: 20)
!63 = !DILocation(line: 37, column: 16, scope: !62)
!64 = !DILocation(line: 37, column: 23, scope: !62)
!65 = !DILocation(line: 37, column: 33, scope: !62)
!66 = distinct !{!66, !61, !65}
!67 = !DILocation(line: 38, column: 9, scope: !62)
!68 = !DILocation(line: 38, column: 16, scope: !62)
!69 = !DILocation(line: 38, column: 23, scope: !62)
!70 = !DILocation(line: 38, column: 33, scope: !62)
!71 = distinct !{!71, !67, !70}
!72 = !DILocation(line: 39, column: 15, scope: !73)
!73 = distinct !DILexicalBlock(scope: !62, file: !9, line: 39, column: 13)
!74 = !DILocation(line: 39, column: 13, scope: !62)
!75 = !DILocation(line: 0, scope: !24, inlinedAt: !76)
!76 = distinct !DILocation(line: 40, column: 13, scope: !77)
!77 = distinct !DILexicalBlock(scope: !73, file: !9, line: 39, column: 21)
!78 = !DILocation(line: 26, column: 8, scope: !24, inlinedAt: !76)
!79 = !DILocation(line: 27, column: 8, scope: !24, inlinedAt: !76)
!80 = !DILocation(line: 41, column: 14, scope: !77)
!81 = !DILocation(line: 42, column: 14, scope: !77)
!82 = !DILocation(line: 43, column: 9, scope: !77)
!83 = !DILocation(line: 36, column: 14, scope: !41)
!84 = distinct !{!84, !60, !85}
!85 = !DILocation(line: 44, column: 5, scope: !41)
!86 = !DILocation(line: 45, column: 14, scope: !87)
!87 = distinct !DILexicalBlock(scope: !41, file: !9, line: 45, column: 9)
!88 = !DILocation(line: 45, column: 9, scope: !41)
!89 = !DILocation(line: 45, column: 19, scope: !87)
!90 = !DILocation(line: 46, column: 11, scope: !52)
!91 = !DILocation(line: 46, column: 9, scope: !41)
!92 = !DILocation(line: 47, column: 1, scope: !41)
!93 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 49, type: !94, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !98)
!94 = !DISubroutineType(types: !95)
!95 = !{!7, !7, !96}
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 64)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!98 = !{!99, !100, !101, !102, !103, !105, !106, !107, !108, !109}
!99 = !DILocalVariable(name: "argc", arg: 1, scope: !93, file: !9, line: 49, type: !7)
!100 = !DILocalVariable(name: "argv", arg: 2, scope: !93, file: !9, line: 49, type: !96)
!101 = !DILocalVariable(name: "n", scope: !93, file: !9, line: 54, type: !7)
!102 = !DILocalVariable(name: "arr", scope: !93, file: !9, line: 55, type: !6)
!103 = !DILocalVariable(name: "i", scope: !104, file: !9, line: 60, type: !7)
!104 = distinct !DILexicalBlock(scope: !93, file: !9, line: 60, column: 5)
!105 = !DILocalVariable(name: "mode", scope: !93, file: !9, line: 67, type: !7)
!106 = !DILocalVariable(name: "mode_count", scope: !93, file: !9, line: 68, type: !7)
!107 = !DILocalVariable(name: "current", scope: !93, file: !9, line: 69, type: !7)
!108 = !DILocalVariable(name: "current_count", scope: !93, file: !9, line: 70, type: !7)
!109 = !DILocalVariable(name: "i", scope: !110, file: !9, line: 72, type: !7)
!110 = distinct !DILexicalBlock(scope: !93, file: !9, line: 72, column: 5)
!111 = !DILocation(line: 0, scope: !93)
!112 = !DILocation(line: 50, column: 14, scope: !113)
!113 = distinct !DILexicalBlock(scope: !93, file: !9, line: 50, column: 9)
!114 = !DILocation(line: 50, column: 9, scope: !93)
!115 = !DILocation(line: 54, column: 18, scope: !93)
!116 = !DILocation(line: 55, column: 30, scope: !93)
!117 = !DILocation(line: 55, column: 32, scope: !93)
!118 = !DILocation(line: 55, column: 23, scope: !93)
!119 = !DILocation(line: 55, column: 16, scope: !93)
!120 = !DILocation(line: 56, column: 10, scope: !121)
!121 = distinct !DILexicalBlock(scope: !93, file: !9, line: 56, column: 9)
!122 = !DILocation(line: 56, column: 9, scope: !93)
!123 = !DILocation(line: 0, scope: !104)
!124 = !DILocation(line: 60, column: 23, scope: !125)
!125 = distinct !DILexicalBlock(scope: !104, file: !9, line: 60, column: 5)
!126 = !DILocation(line: 60, column: 5, scope: !104)
!127 = !DILocation(line: 65, column: 25, scope: !93)
!128 = !DILocation(line: 65, column: 5, scope: !93)
!129 = !DILocation(line: 67, column: 16, scope: !93)
!130 = !DILocation(line: 0, scope: !110)
!131 = !DILocation(line: 72, column: 23, scope: !132)
!132 = distinct !DILexicalBlock(scope: !110, file: !9, line: 72, column: 5)
!133 = !DILocation(line: 72, column: 5, scope: !110)
!134 = !DILocation(line: 61, column: 30, scope: !135)
!135 = distinct !DILexicalBlock(scope: !125, file: !9, line: 60, column: 33)
!136 = !DILocation(line: 61, column: 23, scope: !135)
!137 = !{!138, !138, i64 0}
!138 = !{!"any pointer", !35, i64 0}
!139 = !DILocation(line: 61, column: 18, scope: !135)
!140 = !DILocation(line: 61, column: 9, scope: !135)
!141 = !DILocation(line: 61, column: 16, scope: !135)
!142 = distinct !{!142, !126, !143}
!143 = !DILocation(line: 62, column: 5, scope: !104)
!144 = !DILocation(line: 73, column: 13, scope: !145)
!145 = distinct !DILexicalBlock(scope: !132, file: !9, line: 72, column: 33)
!146 = !DILocation(line: 73, column: 13, scope: !147)
!147 = distinct !DILexicalBlock(scope: !145, file: !9, line: 73, column: 13)
!148 = !DILocation(line: 73, column: 20, scope: !147)
!149 = !DILocation(line: 76, column: 31, scope: !150)
!150 = distinct !DILexicalBlock(scope: !151, file: !9, line: 76, column: 17)
!151 = distinct !DILexicalBlock(scope: !147, file: !9, line: 75, column: 16)
!152 = !DILocation(line: 76, column: 17, scope: !151)
!153 = !DILocation(line: 74, column: 26, scope: !154)
!154 = distinct !DILexicalBlock(scope: !147, file: !9, line: 73, column: 32)
!155 = !DILocation(line: 75, column: 9, scope: !154)
!156 = !DILocation(line: 67, column: 9, scope: !93)
!157 = !DILocation(line: 68, column: 9, scope: !93)
!158 = !DILocation(line: 69, column: 9, scope: !93)
!159 = !DILocation(line: 86, column: 23, scope: !160)
!160 = distinct !DILexicalBlock(scope: !93, file: !9, line: 86, column: 9)
!161 = !DILocation(line: 86, column: 9, scope: !93)
!162 = !DILocation(line: 91, column: 12, scope: !93)
!163 = !DILocation(line: 93, column: 5, scope: !93)
!164 = !DILocation(line: 95, column: 5, scope: !93)
!165 = !DILocation(line: 0, scope: !147)
!166 = !DILocation(line: 72, column: 28, scope: !132)
!167 = !DILocation(line: 98, column: 1, scope: !93)
!168 = distinct !{!168, !133, !169}
!169 = !DILocation(line: 83, column: 5, scope: !110)

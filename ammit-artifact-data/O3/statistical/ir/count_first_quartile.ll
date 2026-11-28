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
  call void @llvm.dbg.value(metadata i32* %arrayidx, metadata !28, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32* %arrayidx4, metadata !29, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %0, metadata !30, metadata !DIExpression()), !dbg !56
  %1 = load i32, i32* %arrayidx4, align 4, !dbg !58, !tbaa !33
  store i32 %1, i32* %arrayidx, align 4, !dbg !59, !tbaa !33
  store i32 %0, i32* %arrayidx4, align 4, !dbg !60, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %left, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %left, metadata !51, metadata !DIExpression()), !dbg !61
  %cmp37 = icmp slt i32 %left, %right, !dbg !62
  br i1 %cmp37, label %for.body.preheader, label %for.cond.cleanup, !dbg !64

for.body.preheader:                               ; preds = %entry
  %2 = sext i32 %left to i64, !dbg !64
  %3 = sub nsw i64 %idxprom3, %2, !dbg !64
  %4 = xor i64 %2, -1, !dbg !64
  %xtraiter = and i64 %3, 1, !dbg !64
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !64
  br i1 %lcmp.mod, label %for.body.prol.loopexit, label %for.body.prol, !dbg !64

for.body.prol:                                    ; preds = %for.body.preheader
  call void @llvm.dbg.value(metadata i64 %2, metadata !51, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 %left, metadata !50, metadata !DIExpression()), !dbg !53
  %arrayidx6.prol = getelementptr inbounds i32, i32* %arr, i64 %2, !dbg !65
  %5 = load i32, i32* %arrayidx6.prol, align 4, !dbg !65, !tbaa !33
  %cmp7.prol = icmp slt i32 %5, %0, !dbg !68
  br i1 %cmp7.prol, label %if.then.prol, label %for.inc.prol, !dbg !69

if.then.prol:                                     ; preds = %for.body.prol
  %idxprom8.prol = sext i32 %left to i64, !dbg !70
  %arrayidx9.prol = getelementptr inbounds i32, i32* %arr, i64 %idxprom8.prol, !dbg !70
  call void @llvm.dbg.value(metadata i32* %arrayidx9.prol, metadata !28, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32* %arrayidx6.prol, metadata !29, metadata !DIExpression()), !dbg !72
  %6 = load i32, i32* %arrayidx9.prol, align 4, !dbg !74, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %6, metadata !30, metadata !DIExpression()), !dbg !72
  store i32 %5, i32* %arrayidx9.prol, align 4, !dbg !75, !tbaa !33
  store i32 %6, i32* %arrayidx6.prol, align 4, !dbg !76, !tbaa !33
  %inc.prol = add nsw i32 %left, 1, !dbg !77
  call void @llvm.dbg.value(metadata i32 %inc.prol, metadata !50, metadata !DIExpression()), !dbg !53
  br label %for.inc.prol, !dbg !78

for.inc.prol:                                     ; preds = %if.then.prol, %for.body.prol
  %store_index.1.prol = phi i32 [ %inc.prol, %if.then.prol ], [ %left, %for.body.prol ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.1.prol, metadata !50, metadata !DIExpression()), !dbg !53
  %indvars.iv.next.prol = add nsw i64 %2, 1, !dbg !79
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.prol, metadata !51, metadata !DIExpression()), !dbg !61
  br label %for.body.prol.loopexit, !dbg !64

for.body.prol.loopexit:                           ; preds = %for.body.preheader, %for.inc.prol
  %store_index.1.lcssa.unr = phi i32 [ undef, %for.body.preheader ], [ %store_index.1.prol, %for.inc.prol ]
  %indvars.iv.unr = phi i64 [ %2, %for.body.preheader ], [ %indvars.iv.next.prol, %for.inc.prol ]
  %store_index.038.unr = phi i32 [ %left, %for.body.preheader ], [ %store_index.1.prol, %for.inc.prol ]
  %7 = sub nsw i64 0, %idxprom3, !dbg !64
  %8 = icmp eq i64 %4, %7, !dbg !64
  br i1 %8, label %for.cond.cleanup.loopexit, label %for.body, !dbg !64

for.cond.cleanup.loopexit:                        ; preds = %for.inc.1, %for.body.prol.loopexit
  %store_index.1.lcssa = phi i32 [ %store_index.1.lcssa.unr, %for.body.prol.loopexit ], [ %store_index.1.1, %for.inc.1 ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.1.lcssa, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.1.lcssa, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.1.lcssa, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.1.lcssa, metadata !50, metadata !DIExpression()), !dbg !53
  %.pre = load i32, i32* %arrayidx4, align 4, !dbg !80, !tbaa !33
  br label %for.cond.cleanup, !dbg !82

for.cond.cleanup:                                 ; preds = %for.cond.cleanup.loopexit, %entry
  %9 = phi i32 [ %0, %entry ], [ %.pre, %for.cond.cleanup.loopexit ], !dbg !80
  %store_index.0.lcssa = phi i32 [ %left, %entry ], [ %store_index.1.lcssa, %for.cond.cleanup.loopexit ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.0.lcssa, metadata !50, metadata !DIExpression()), !dbg !53
  %idxprom15 = sext i32 %store_index.0.lcssa to i64, !dbg !82
  %arrayidx16 = getelementptr inbounds i32, i32* %arr, i64 %idxprom15, !dbg !82
  call void @llvm.dbg.value(metadata i32* %arrayidx4, metadata !28, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.value(metadata i32* %arrayidx16, metadata !29, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.value(metadata i32 %9, metadata !30, metadata !DIExpression()), !dbg !83
  %10 = load i32, i32* %arrayidx16, align 4, !dbg !84, !tbaa !33
  store i32 %10, i32* %arrayidx4, align 4, !dbg !85, !tbaa !33
  store i32 %9, i32* %arrayidx16, align 4, !dbg !86, !tbaa !33
  ret i32 %store_index.0.lcssa, !dbg !87

for.body:                                         ; preds = %for.body.prol.loopexit, %for.inc.1
  %indvars.iv = phi i64 [ %indvars.iv.next.1, %for.inc.1 ], [ %indvars.iv.unr, %for.body.prol.loopexit ]
  %store_index.038 = phi i32 [ %store_index.1.1, %for.inc.1 ], [ %store_index.038.unr, %for.body.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !51, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 %store_index.038, metadata !50, metadata !DIExpression()), !dbg !53
  %arrayidx6 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !65
  %11 = load i32, i32* %arrayidx6, align 4, !dbg !65, !tbaa !33
  %cmp7 = icmp slt i32 %11, %0, !dbg !68
  br i1 %cmp7, label %if.then, label %for.inc, !dbg !69

if.then:                                          ; preds = %for.body
  %idxprom8 = sext i32 %store_index.038 to i64, !dbg !70
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %idxprom8, !dbg !70
  call void @llvm.dbg.value(metadata i32* %arrayidx9, metadata !28, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32* %arrayidx6, metadata !29, metadata !DIExpression()), !dbg !72
  %12 = load i32, i32* %arrayidx9, align 4, !dbg !74, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %12, metadata !30, metadata !DIExpression()), !dbg !72
  store i32 %11, i32* %arrayidx9, align 4, !dbg !75, !tbaa !33
  store i32 %12, i32* %arrayidx6, align 4, !dbg !76, !tbaa !33
  %inc = add nsw i32 %store_index.038, 1, !dbg !77
  call void @llvm.dbg.value(metadata i32 %inc, metadata !50, metadata !DIExpression()), !dbg !53
  br label %for.inc, !dbg !78

for.inc:                                          ; preds = %for.body, %if.then
  %store_index.1 = phi i32 [ %inc, %if.then ], [ %store_index.038, %for.body ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.1, metadata !50, metadata !DIExpression()), !dbg !53
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !79
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !51, metadata !DIExpression()), !dbg !61
  %arrayidx6.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next, !dbg !65
  %13 = load i32, i32* %arrayidx6.1, align 4, !dbg !65, !tbaa !33
  %cmp7.1 = icmp slt i32 %13, %0, !dbg !68
  br i1 %cmp7.1, label %if.then.1, label %for.inc.1, !dbg !69

if.then.1:                                        ; preds = %for.inc
  %idxprom8.1 = sext i32 %store_index.1 to i64, !dbg !70
  %arrayidx9.1 = getelementptr inbounds i32, i32* %arr, i64 %idxprom8.1, !dbg !70
  call void @llvm.dbg.value(metadata i32* %arrayidx9.1, metadata !28, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.value(metadata i32* %arrayidx6.1, metadata !29, metadata !DIExpression()), !dbg !72
  %14 = load i32, i32* %arrayidx9.1, align 4, !dbg !74, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %14, metadata !30, metadata !DIExpression()), !dbg !72
  store i32 %13, i32* %arrayidx9.1, align 4, !dbg !75, !tbaa !33
  store i32 %14, i32* %arrayidx6.1, align 4, !dbg !76, !tbaa !33
  %inc.1 = add nsw i32 %store_index.1, 1, !dbg !77
  call void @llvm.dbg.value(metadata i32 %inc.1, metadata !50, metadata !DIExpression()), !dbg !53
  br label %for.inc.1, !dbg !78

for.inc.1:                                        ; preds = %if.then.1, %for.inc
  %store_index.1.1 = phi i32 [ %inc.1, %if.then.1 ], [ %store_index.1, %for.inc ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %store_index.1.1, metadata !50, metadata !DIExpression()), !dbg !53
  %indvars.iv.next.1 = add nsw i64 %indvars.iv, 2, !dbg !79
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.1, metadata !51, metadata !DIExpression()), !dbg !61
  %exitcond.1 = icmp eq i64 %indvars.iv.next.1, %idxprom3, !dbg !62
  br i1 %exitcond.1, label %for.cond.cleanup.loopexit, label %for.body, !dbg !64, !llvm.loop !88
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local i32 @quickselect(i32* nocapture %arr, i32 %left, i32 %right, i32 %k) local_unnamed_addr #0 !dbg !90 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !92, metadata !DIExpression()), !dbg !99
  call void @llvm.dbg.value(metadata i32 %left, metadata !93, metadata !DIExpression()), !dbg !99
  call void @llvm.dbg.value(metadata i32 %right, metadata !94, metadata !DIExpression()), !dbg !99
  call void @llvm.dbg.value(metadata i32 %k, metadata !95, metadata !DIExpression()), !dbg !99
  %cmp30 = icmp slt i32 %right, %left, !dbg !100
  br i1 %cmp30, label %return, label %while.body, !dbg !101

while.body:                                       ; preds = %entry, %cleanup
  %left.addr.032 = phi i32 [ %left.addr.1, %cleanup ], [ %left, %entry ]
  %right.addr.031 = phi i32 [ %right.addr.1, %cleanup ], [ %right, %entry ]
  call void @llvm.dbg.value(metadata i32 %left.addr.032, metadata !93, metadata !DIExpression()), !dbg !99
  call void @llvm.dbg.value(metadata i32 %right.addr.031, metadata !94, metadata !DIExpression()), !dbg !99
  %sub = sub nsw i32 %right.addr.031, %left.addr.032, !dbg !102
  %div = sdiv i32 %sub, 2, !dbg !103
  %add = add nsw i32 %div, %left.addr.032, !dbg !104
  call void @llvm.dbg.value(metadata i32 %add, metadata !96, metadata !DIExpression()), !dbg !105
  call void @llvm.dbg.value(metadata i32* %arr, metadata !45, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %left.addr.032, metadata !46, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %right.addr.031, metadata !47, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %add, metadata !48, metadata !DIExpression()), !dbg !106
  %idxprom.i = sext i32 %add to i64, !dbg !108
  %arrayidx.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom.i, !dbg !108
  %0 = load i32, i32* %arrayidx.i, align 4, !dbg !108, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %0, metadata !49, metadata !DIExpression()), !dbg !106
  %idxprom3.i = sext i32 %right.addr.031 to i64, !dbg !109
  %arrayidx4.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom3.i, !dbg !109
  call void @llvm.dbg.value(metadata i32* %arrayidx.i, metadata !28, metadata !DIExpression()), !dbg !110
  call void @llvm.dbg.value(metadata i32* %arrayidx4.i, metadata !29, metadata !DIExpression()), !dbg !110
  call void @llvm.dbg.value(metadata i32 %0, metadata !30, metadata !DIExpression()), !dbg !110
  %1 = load i32, i32* %arrayidx4.i, align 4, !dbg !112, !tbaa !33
  store i32 %1, i32* %arrayidx.i, align 4, !dbg !113, !tbaa !33
  store i32 %0, i32* %arrayidx4.i, align 4, !dbg !114, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %left.addr.032, metadata !50, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %left.addr.032, metadata !51, metadata !DIExpression()), !dbg !115
  %cmp37.i = icmp sgt i32 %right.addr.031, %left.addr.032, !dbg !116
  br i1 %cmp37.i, label %for.body.preheader.i, label %partition.exit, !dbg !117

for.body.preheader.i:                             ; preds = %while.body
  %2 = sext i32 %left.addr.032 to i64, !dbg !117
  %3 = sub nsw i64 %idxprom3.i, %2, !dbg !117
  %4 = xor i64 %2, -1, !dbg !117
  %xtraiter = and i64 %3, 1, !dbg !117
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !117
  br i1 %lcmp.mod, label %for.body.i.prol.loopexit, label %for.body.i.prol, !dbg !117

for.body.i.prol:                                  ; preds = %for.body.preheader.i
  call void @llvm.dbg.value(metadata i64 %2, metadata !51, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %left.addr.032, metadata !50, metadata !DIExpression()), !dbg !106
  %arrayidx6.i.prol = getelementptr inbounds i32, i32* %arr, i64 %2, !dbg !118
  %5 = load i32, i32* %arrayidx6.i.prol, align 4, !dbg !118, !tbaa !33
  %cmp7.i.prol = icmp slt i32 %5, %0, !dbg !119
  br i1 %cmp7.i.prol, label %if.then.i.prol, label %for.inc.i.prol, !dbg !120

if.then.i.prol:                                   ; preds = %for.body.i.prol
  %idxprom8.i.prol = sext i32 %left.addr.032 to i64, !dbg !121
  %arrayidx9.i.prol = getelementptr inbounds i32, i32* %arr, i64 %idxprom8.i.prol, !dbg !121
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i.prol, metadata !28, metadata !DIExpression()), !dbg !122
  call void @llvm.dbg.value(metadata i32* %arrayidx6.i.prol, metadata !29, metadata !DIExpression()), !dbg !122
  %6 = load i32, i32* %arrayidx9.i.prol, align 4, !dbg !124, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %6, metadata !30, metadata !DIExpression()), !dbg !122
  store i32 %5, i32* %arrayidx9.i.prol, align 4, !dbg !125, !tbaa !33
  store i32 %6, i32* %arrayidx6.i.prol, align 4, !dbg !126, !tbaa !33
  %inc.i.prol = add nsw i32 %left.addr.032, 1, !dbg !127
  call void @llvm.dbg.value(metadata i32 %inc.i.prol, metadata !50, metadata !DIExpression()), !dbg !106
  br label %for.inc.i.prol, !dbg !128

for.inc.i.prol:                                   ; preds = %if.then.i.prol, %for.body.i.prol
  %store_index.1.i.prol = phi i32 [ %inc.i.prol, %if.then.i.prol ], [ %left.addr.032, %for.body.i.prol ], !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.prol, metadata !50, metadata !DIExpression()), !dbg !106
  %indvars.iv.next.i.prol = add nsw i64 %2, 1, !dbg !129
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.prol, metadata !51, metadata !DIExpression()), !dbg !115
  br label %for.body.i.prol.loopexit, !dbg !117

for.body.i.prol.loopexit:                         ; preds = %for.inc.i.prol, %for.body.preheader.i
  %store_index.1.i.lcssa.unr.ph = phi i32 [ %store_index.1.i.prol, %for.inc.i.prol ], [ undef, %for.body.preheader.i ]
  %indvars.iv.i.unr.ph = phi i64 [ %indvars.iv.next.i.prol, %for.inc.i.prol ], [ %2, %for.body.preheader.i ]
  %store_index.038.i.unr.ph = phi i32 [ %store_index.1.i.prol, %for.inc.i.prol ], [ %left.addr.032, %for.body.preheader.i ]
  %7 = sub nsw i64 0, %idxprom3.i, !dbg !117
  %8 = icmp eq i64 %4, %7, !dbg !117
  br i1 %8, label %for.cond.cleanup.loopexit.i, label %for.body.i, !dbg !117

for.cond.cleanup.loopexit.i:                      ; preds = %for.inc.i.1, %for.body.i.prol.loopexit
  %store_index.1.i.lcssa = phi i32 [ %store_index.1.i.lcssa.unr.ph, %for.body.i.prol.loopexit ], [ %store_index.1.i.1, %for.inc.i.1 ], !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !106
  %.pre.i = load i32, i32* %arrayidx4.i, align 4, !dbg !130, !tbaa !33
  br label %partition.exit, !dbg !132

for.body.i:                                       ; preds = %for.body.i.prol.loopexit, %for.inc.i.1
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i.1, %for.inc.i.1 ], [ %indvars.iv.i.unr.ph, %for.body.i.prol.loopexit ]
  %store_index.038.i = phi i32 [ %store_index.1.i.1, %for.inc.i.1 ], [ %store_index.038.i.unr.ph, %for.body.i.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !51, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %store_index.038.i, metadata !50, metadata !DIExpression()), !dbg !106
  %arrayidx6.i = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.i, !dbg !118
  %9 = load i32, i32* %arrayidx6.i, align 4, !dbg !118, !tbaa !33
  %cmp7.i = icmp slt i32 %9, %0, !dbg !119
  br i1 %cmp7.i, label %if.then.i, label %for.inc.i, !dbg !120

if.then.i:                                        ; preds = %for.body.i
  %idxprom8.i = sext i32 %store_index.038.i to i64, !dbg !121
  %arrayidx9.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom8.i, !dbg !121
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i, metadata !28, metadata !DIExpression()), !dbg !122
  call void @llvm.dbg.value(metadata i32* %arrayidx6.i, metadata !29, metadata !DIExpression()), !dbg !122
  %10 = load i32, i32* %arrayidx9.i, align 4, !dbg !124, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %10, metadata !30, metadata !DIExpression()), !dbg !122
  store i32 %9, i32* %arrayidx9.i, align 4, !dbg !125, !tbaa !33
  store i32 %10, i32* %arrayidx6.i, align 4, !dbg !126, !tbaa !33
  %inc.i = add nsw i32 %store_index.038.i, 1, !dbg !127
  call void @llvm.dbg.value(metadata i32 %inc.i, metadata !50, metadata !DIExpression()), !dbg !106
  br label %for.inc.i, !dbg !128

for.inc.i:                                        ; preds = %if.then.i, %for.body.i
  %store_index.1.i = phi i32 [ %inc.i, %if.then.i ], [ %store_index.038.i, %for.body.i ], !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i, metadata !50, metadata !DIExpression()), !dbg !106
  %indvars.iv.next.i = add nsw i64 %indvars.iv.i, 1, !dbg !129
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i, metadata !51, metadata !DIExpression()), !dbg !115
  %arrayidx6.i.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next.i, !dbg !118
  %11 = load i32, i32* %arrayidx6.i.1, align 4, !dbg !118, !tbaa !33
  %cmp7.i.1 = icmp slt i32 %11, %0, !dbg !119
  br i1 %cmp7.i.1, label %if.then.i.1, label %for.inc.i.1, !dbg !120

partition.exit:                                   ; preds = %while.body, %for.cond.cleanup.loopexit.i
  %12 = phi i32 [ %0, %while.body ], [ %.pre.i, %for.cond.cleanup.loopexit.i ], !dbg !130
  %store_index.0.lcssa.i = phi i32 [ %left.addr.032, %while.body ], [ %store_index.1.i.lcssa, %for.cond.cleanup.loopexit.i ], !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.0.lcssa.i, metadata !50, metadata !DIExpression()), !dbg !106
  %idxprom15.i = sext i32 %store_index.0.lcssa.i to i64, !dbg !132
  %arrayidx16.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom15.i, !dbg !132
  call void @llvm.dbg.value(metadata i32* %arrayidx4.i, metadata !28, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32* %arrayidx16.i, metadata !29, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.value(metadata i32 %12, metadata !30, metadata !DIExpression()), !dbg !133
  %13 = load i32, i32* %arrayidx16.i, align 4, !dbg !134, !tbaa !33
  store i32 %13, i32* %arrayidx4.i, align 4, !dbg !135, !tbaa !33
  store i32 %12, i32* %arrayidx16.i, align 4, !dbg !136, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %store_index.0.lcssa.i, metadata !98, metadata !DIExpression()), !dbg !105
  %cmp1 = icmp eq i32 %store_index.0.lcssa.i, %k, !dbg !137
  br i1 %cmp1, label %return, label %cleanup, !dbg !139

cleanup:                                          ; preds = %partition.exit
  %cmp2 = icmp slt i32 %store_index.0.lcssa.i, %k, !dbg !140
  %add4 = add nsw i32 %store_index.0.lcssa.i, 1, !dbg !142
  %sub6 = add nsw i32 %store_index.0.lcssa.i, -1, !dbg !142
  %right.addr.1 = select i1 %cmp2, i32 %right.addr.031, i32 %sub6, !dbg !142
  %left.addr.1 = select i1 %cmp2, i32 %add4, i32 %left.addr.032, !dbg !142
  call void @llvm.dbg.value(metadata i32 %left.addr.1, metadata !93, metadata !DIExpression()), !dbg !99
  call void @llvm.dbg.value(metadata i32 %right.addr.1, metadata !94, metadata !DIExpression()), !dbg !99
  %cmp = icmp slt i32 %right.addr.1, %left.addr.1, !dbg !100
  br i1 %cmp, label %return, label %while.body, !dbg !101

return:                                           ; preds = %partition.exit, %cleanup, %entry
  %idxprom9.pn.in = phi i32 [ %left, %entry ], [ %left.addr.1, %cleanup ], [ %k, %partition.exit ]
  %idxprom9.pn = sext i32 %idxprom9.pn.in to i64, !dbg !99
  %retval.2.in = getelementptr inbounds i32, i32* %arr, i64 %idxprom9.pn, !dbg !99
  %retval.2 = load i32, i32* %retval.2.in, align 4, !dbg !99, !tbaa !33
  ret i32 %retval.2, !dbg !143

if.then.i.1:                                      ; preds = %for.inc.i
  %idxprom8.i.1 = sext i32 %store_index.1.i to i64, !dbg !121
  %arrayidx9.i.1 = getelementptr inbounds i32, i32* %arr, i64 %idxprom8.i.1, !dbg !121
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i.1, metadata !28, metadata !DIExpression()), !dbg !122
  call void @llvm.dbg.value(metadata i32* %arrayidx6.i.1, metadata !29, metadata !DIExpression()), !dbg !122
  %14 = load i32, i32* %arrayidx9.i.1, align 4, !dbg !124, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %14, metadata !30, metadata !DIExpression()), !dbg !122
  store i32 %11, i32* %arrayidx9.i.1, align 4, !dbg !125, !tbaa !33
  store i32 %14, i32* %arrayidx6.i.1, align 4, !dbg !126, !tbaa !33
  %inc.i.1 = add nsw i32 %store_index.1.i, 1, !dbg !127
  call void @llvm.dbg.value(metadata i32 %inc.i.1, metadata !50, metadata !DIExpression()), !dbg !106
  br label %for.inc.i.1, !dbg !128

for.inc.i.1:                                      ; preds = %if.then.i.1, %for.inc.i
  %store_index.1.i.1 = phi i32 [ %inc.i.1, %if.then.i.1 ], [ %store_index.1.i, %for.inc.i ], !dbg !106
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.1, metadata !50, metadata !DIExpression()), !dbg !106
  %indvars.iv.next.i.1 = add nsw i64 %indvars.iv.i, 2, !dbg !129
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.1, metadata !51, metadata !DIExpression()), !dbg !115
  %exitcond.i.1 = icmp eq i64 %indvars.iv.next.i.1, %idxprom3.i, !dbg !116
  br i1 %exitcond.i.1, label %for.cond.cleanup.loopexit.i, label %for.body.i, !dbg !117, !llvm.loop !144
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !146 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !152, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.value(metadata i8** %argv, metadata !153, metadata !DIExpression()), !dbg !163
  %cmp = icmp slt i32 %argc, 2, !dbg !164
  br i1 %cmp, label %return, label %if.end, !dbg !166

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !167
  call void @llvm.dbg.value(metadata i32 %sub, metadata !154, metadata !DIExpression()), !dbg !163
  %conv = sext i32 %sub to i64, !dbg !168
  %mul = shl nuw nsw i64 %conv, 2, !dbg !169
  %call = tail call i8* @malloc(i64 %mul), !dbg !170
  %0 = bitcast i8* %call to i32*, !dbg !171
  call void @llvm.dbg.value(metadata i32* %0, metadata !155, metadata !DIExpression()), !dbg !163
  %tobool = icmp eq i8* %call, null, !dbg !172
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !174

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !156, metadata !DIExpression()), !dbg !175
  %wide.trip.count58 = zext i32 %sub to i64, !dbg !176
  br label %for.body, !dbg !178

while.body.i.preheader:                           ; preds = %for.body
  %sub8 = add nsw i32 %argc, -2, !dbg !179
  %div = sdiv i32 %sub8, 4, !dbg !180
  call void @llvm.dbg.value(metadata i32 %div, metadata !158, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.value(metadata i32* %0, metadata !92, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata i32 0, metadata !93, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata i32 %sub8, metadata !94, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata i32 %div, metadata !95, metadata !DIExpression()), !dbg !181
  br label %while.body.i, !dbg !183

while.body.i:                                     ; preds = %while.body.i.preheader, %cleanup.i
  %left.addr.032.i = phi i32 [ %left.addr.1.i, %cleanup.i ], [ 0, %while.body.i.preheader ]
  %right.addr.031.i = phi i32 [ %right.addr.1.i, %cleanup.i ], [ %sub8, %while.body.i.preheader ]
  call void @llvm.dbg.value(metadata i32 %left.addr.032.i, metadata !93, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata i32 %right.addr.031.i, metadata !94, metadata !DIExpression()), !dbg !181
  %sub.i = sub nsw i32 %right.addr.031.i, %left.addr.032.i, !dbg !185
  %div.i = sdiv i32 %sub.i, 2, !dbg !186
  %add.i = add nsw i32 %div.i, %left.addr.032.i, !dbg !187
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !96, metadata !DIExpression()), !dbg !188
  call void @llvm.dbg.value(metadata i32* %0, metadata !45, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %left.addr.032.i, metadata !46, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %right.addr.031.i, metadata !47, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !48, metadata !DIExpression()), !dbg !189
  %idxprom.i.i = sext i32 %add.i to i64, !dbg !190
  %arrayidx.i.i = getelementptr inbounds i32, i32* %0, i64 %idxprom.i.i, !dbg !190
  %1 = load i32, i32* %arrayidx.i.i, align 4, !dbg !190, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %1, metadata !49, metadata !DIExpression()), !dbg !189
  %idxprom3.i.i = sext i32 %right.addr.031.i to i64, !dbg !191
  %arrayidx4.i.i = getelementptr inbounds i32, i32* %0, i64 %idxprom3.i.i, !dbg !191
  call void @llvm.dbg.value(metadata i32* %arrayidx.i.i, metadata !28, metadata !DIExpression()), !dbg !192
  call void @llvm.dbg.value(metadata i32* %arrayidx4.i.i, metadata !29, metadata !DIExpression()), !dbg !192
  call void @llvm.dbg.value(metadata i32 %1, metadata !30, metadata !DIExpression()), !dbg !192
  %2 = load i32, i32* %arrayidx4.i.i, align 4, !dbg !194, !tbaa !33
  store i32 %2, i32* %arrayidx.i.i, align 4, !dbg !195, !tbaa !33
  store i32 %1, i32* %arrayidx4.i.i, align 4, !dbg !196, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %left.addr.032.i, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %left.addr.032.i, metadata !51, metadata !DIExpression()), !dbg !197
  %cmp37.i.i = icmp sgt i32 %right.addr.031.i, %left.addr.032.i, !dbg !198
  br i1 %cmp37.i.i, label %for.body.preheader.i.i, label %partition.exit.i, !dbg !183

for.body.preheader.i.i:                           ; preds = %while.body.i
  %3 = sext i32 %left.addr.032.i to i64, !dbg !183
  %4 = sub nsw i64 %idxprom3.i.i, %3, !dbg !183
  %5 = xor i64 %3, -1, !dbg !183
  %xtraiter73 = and i64 %4, 1, !dbg !183
  %lcmp.mod74 = icmp eq i64 %xtraiter73, 0, !dbg !183
  br i1 %lcmp.mod74, label %for.body.i.i.prol.loopexit, label %for.body.i.i.prol, !dbg !183

for.body.i.i.prol:                                ; preds = %for.body.preheader.i.i
  call void @llvm.dbg.value(metadata i64 %3, metadata !51, metadata !DIExpression()), !dbg !197
  call void @llvm.dbg.value(metadata i32 %left.addr.032.i, metadata !50, metadata !DIExpression()), !dbg !189
  %arrayidx6.i.i.prol = getelementptr inbounds i32, i32* %0, i64 %3, !dbg !199
  %6 = load i32, i32* %arrayidx6.i.i.prol, align 4, !dbg !199, !tbaa !33
  %cmp7.i.i.prol = icmp slt i32 %6, %1, !dbg !200
  br i1 %cmp7.i.i.prol, label %if.then.i.i.prol, label %for.inc.i.i.prol, !dbg !201

if.then.i.i.prol:                                 ; preds = %for.body.i.i.prol
  %idxprom8.i.i.prol = sext i32 %left.addr.032.i to i64, !dbg !202
  %arrayidx9.i.i.prol = getelementptr inbounds i32, i32* %0, i64 %idxprom8.i.i.prol, !dbg !202
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i.i.prol, metadata !28, metadata !DIExpression()), !dbg !203
  call void @llvm.dbg.value(metadata i32* %arrayidx6.i.i.prol, metadata !29, metadata !DIExpression()), !dbg !203
  %7 = load i32, i32* %arrayidx9.i.i.prol, align 4, !dbg !205, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %7, metadata !30, metadata !DIExpression()), !dbg !203
  store i32 %6, i32* %arrayidx9.i.i.prol, align 4, !dbg !206, !tbaa !33
  store i32 %7, i32* %arrayidx6.i.i.prol, align 4, !dbg !207, !tbaa !33
  %inc.i.i.prol = add nsw i32 %left.addr.032.i, 1, !dbg !208
  call void @llvm.dbg.value(metadata i32 %inc.i.i.prol, metadata !50, metadata !DIExpression()), !dbg !189
  br label %for.inc.i.i.prol, !dbg !209

for.inc.i.i.prol:                                 ; preds = %if.then.i.i.prol, %for.body.i.i.prol
  %store_index.1.i.i.prol = phi i32 [ %inc.i.i.prol, %if.then.i.i.prol ], [ %left.addr.032.i, %for.body.i.i.prol ], !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.prol, metadata !50, metadata !DIExpression()), !dbg !189
  %indvars.iv.next.i.i.prol = add nsw i64 %3, 1, !dbg !210
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.i.prol, metadata !51, metadata !DIExpression()), !dbg !197
  br label %for.body.i.i.prol.loopexit, !dbg !183

for.body.i.i.prol.loopexit:                       ; preds = %for.inc.i.i.prol, %for.body.preheader.i.i
  %store_index.1.i.i.lcssa.unr.ph = phi i32 [ %store_index.1.i.i.prol, %for.inc.i.i.prol ], [ undef, %for.body.preheader.i.i ]
  %indvars.iv.i.i.unr.ph = phi i64 [ %indvars.iv.next.i.i.prol, %for.inc.i.i.prol ], [ %3, %for.body.preheader.i.i ]
  %store_index.038.i.i.unr.ph = phi i32 [ %store_index.1.i.i.prol, %for.inc.i.i.prol ], [ %left.addr.032.i, %for.body.preheader.i.i ]
  %8 = sub nsw i64 0, %idxprom3.i.i, !dbg !183
  %9 = icmp eq i64 %5, %8, !dbg !183
  br i1 %9, label %for.cond.cleanup.loopexit.i.i, label %for.body.i.i, !dbg !183

for.cond.cleanup.loopexit.i.i:                    ; preds = %for.inc.i.i.1, %for.body.i.i.prol.loopexit
  %store_index.1.i.i.lcssa = phi i32 [ %store_index.1.i.i.lcssa.unr.ph, %for.body.i.i.prol.loopexit ], [ %store_index.1.i.i.1, %for.inc.i.i.1 ], !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !189
  %.pre.i.i = load i32, i32* %arrayidx4.i.i, align 4, !dbg !211, !tbaa !33
  br label %partition.exit.i, !dbg !213

for.body.i.i:                                     ; preds = %for.body.i.i.prol.loopexit, %for.inc.i.i.1
  %indvars.iv.i.i = phi i64 [ %indvars.iv.next.i.i.1, %for.inc.i.i.1 ], [ %indvars.iv.i.i.unr.ph, %for.body.i.i.prol.loopexit ]
  %store_index.038.i.i = phi i32 [ %store_index.1.i.i.1, %for.inc.i.i.1 ], [ %store_index.038.i.i.unr.ph, %for.body.i.i.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i.i, metadata !51, metadata !DIExpression()), !dbg !197
  call void @llvm.dbg.value(metadata i32 %store_index.038.i.i, metadata !50, metadata !DIExpression()), !dbg !189
  %arrayidx6.i.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i.i, !dbg !199
  %10 = load i32, i32* %arrayidx6.i.i, align 4, !dbg !199, !tbaa !33
  %cmp7.i.i = icmp slt i32 %10, %1, !dbg !200
  br i1 %cmp7.i.i, label %if.then.i.i, label %for.inc.i.i, !dbg !201

if.then.i.i:                                      ; preds = %for.body.i.i
  %idxprom8.i.i = sext i32 %store_index.038.i.i to i64, !dbg !202
  %arrayidx9.i.i = getelementptr inbounds i32, i32* %0, i64 %idxprom8.i.i, !dbg !202
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i.i, metadata !28, metadata !DIExpression()), !dbg !203
  call void @llvm.dbg.value(metadata i32* %arrayidx6.i.i, metadata !29, metadata !DIExpression()), !dbg !203
  %11 = load i32, i32* %arrayidx9.i.i, align 4, !dbg !205, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %11, metadata !30, metadata !DIExpression()), !dbg !203
  store i32 %10, i32* %arrayidx9.i.i, align 4, !dbg !206, !tbaa !33
  store i32 %11, i32* %arrayidx6.i.i, align 4, !dbg !207, !tbaa !33
  %inc.i.i = add nsw i32 %store_index.038.i.i, 1, !dbg !208
  call void @llvm.dbg.value(metadata i32 %inc.i.i, metadata !50, metadata !DIExpression()), !dbg !189
  br label %for.inc.i.i, !dbg !209

for.inc.i.i:                                      ; preds = %if.then.i.i, %for.body.i.i
  %store_index.1.i.i = phi i32 [ %inc.i.i, %if.then.i.i ], [ %store_index.038.i.i, %for.body.i.i ], !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i, metadata !50, metadata !DIExpression()), !dbg !189
  %indvars.iv.next.i.i = add nsw i64 %indvars.iv.i.i, 1, !dbg !210
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.i, metadata !51, metadata !DIExpression()), !dbg !197
  %arrayidx6.i.i.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i.i, !dbg !199
  %12 = load i32, i32* %arrayidx6.i.i.1, align 4, !dbg !199, !tbaa !33
  %cmp7.i.i.1 = icmp slt i32 %12, %1, !dbg !200
  br i1 %cmp7.i.i.1, label %if.then.i.i.1, label %for.inc.i.i.1, !dbg !201

partition.exit.i:                                 ; preds = %for.cond.cleanup.loopexit.i.i, %while.body.i
  %13 = phi i32 [ %1, %while.body.i ], [ %.pre.i.i, %for.cond.cleanup.loopexit.i.i ], !dbg !211
  %store_index.0.lcssa.i.i = phi i32 [ %left.addr.032.i, %while.body.i ], [ %store_index.1.i.i.lcssa, %for.cond.cleanup.loopexit.i.i ], !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.0.lcssa.i.i, metadata !50, metadata !DIExpression()), !dbg !189
  %idxprom15.i.i = sext i32 %store_index.0.lcssa.i.i to i64, !dbg !213
  %arrayidx16.i.i = getelementptr inbounds i32, i32* %0, i64 %idxprom15.i.i, !dbg !213
  call void @llvm.dbg.value(metadata i32* %arrayidx4.i.i, metadata !28, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.value(metadata i32* %arrayidx16.i.i, metadata !29, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.value(metadata i32 %13, metadata !30, metadata !DIExpression()), !dbg !214
  %14 = load i32, i32* %arrayidx16.i.i, align 4, !dbg !215, !tbaa !33
  store i32 %14, i32* %arrayidx4.i.i, align 4, !dbg !216, !tbaa !33
  store i32 %13, i32* %arrayidx16.i.i, align 4, !dbg !217, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %store_index.0.lcssa.i.i, metadata !98, metadata !DIExpression()), !dbg !188
  %cmp1.i = icmp eq i32 %store_index.0.lcssa.i.i, %div, !dbg !218
  br i1 %cmp1.i, label %for.body16.preheader, label %cleanup.i, !dbg !219

cleanup.i:                                        ; preds = %partition.exit.i
  %cmp2.i = icmp slt i32 %store_index.0.lcssa.i.i, %div, !dbg !220
  %add4.i = add nsw i32 %store_index.0.lcssa.i.i, 1, !dbg !221
  %sub6.i = add nsw i32 %store_index.0.lcssa.i.i, -1, !dbg !221
  %right.addr.1.i = select i1 %cmp2.i, i32 %right.addr.031.i, i32 %sub6.i, !dbg !221
  %left.addr.1.i = select i1 %cmp2.i, i32 %add4.i, i32 %left.addr.032.i, !dbg !221
  call void @llvm.dbg.value(metadata i32 %left.addr.1.i, metadata !93, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.value(metadata i32 %right.addr.1.i, metadata !94, metadata !DIExpression()), !dbg !181
  %cmp.i = icmp slt i32 %right.addr.1.i, %left.addr.1.i, !dbg !222
  br i1 %cmp.i, label %for.body16.preheader, label %while.body.i, !dbg !223

for.body16.preheader:                             ; preds = %cleanup.i, %partition.exit.i
  %idxprom9.pn.in.i.ph = phi i32 [ %left.addr.1.i, %cleanup.i ], [ %div, %partition.exit.i ]
  %idxprom9.pn.i = sext i32 %idxprom9.pn.in.i.ph to i64, !dbg !181
  %retval.2.in.i = getelementptr inbounds i32, i32* %0, i64 %idxprom9.pn.i, !dbg !181
  %retval.2.i = load i32, i32* %retval.2.in.i, align 4, !dbg !181, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %retval.2.i, metadata !159, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.value(metadata i32 0, metadata !160, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.value(metadata i32 0, metadata !161, metadata !DIExpression()), !dbg !224
  %wide.trip.count = zext i32 %sub to i64, !dbg !225
  %min.iters.check = icmp ult i32 %sub, 8, !dbg !227
  br i1 %min.iters.check, label %for.body16.preheader70, label %vector.ph, !dbg !227

for.body16.preheader70:                           ; preds = %middle.block, %for.body16.preheader
  %indvars.iv.ph = phi i64 [ 0, %for.body16.preheader ], [ %n.vec, %middle.block ]
  %count_q1.052.ph = phi i32 [ 0, %for.body16.preheader ], [ %49, %middle.block ]
  br label %for.body16, !dbg !227

vector.ph:                                        ; preds = %for.body16.preheader
  %n.vec = and i64 %wide.trip.count, 4294967288, !dbg !227
  %broadcast.splatinsert63 = insertelement <4 x i32> undef, i32 %retval.2.i, i32 0, !dbg !227
  %broadcast.splat64 = shufflevector <4 x i32> %broadcast.splatinsert63, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !227
  %broadcast.splatinsert65 = insertelement <4 x i32> undef, i32 %retval.2.i, i32 0, !dbg !227
  %broadcast.splat66 = shufflevector <4 x i32> %broadcast.splatinsert65, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !227
  %15 = add nsw i64 %n.vec, -8, !dbg !227
  %16 = lshr exact i64 %15, 3, !dbg !227
  %17 = add nuw nsw i64 %16, 1, !dbg !227
  %xtraiter = and i64 %17, 1, !dbg !227
  %18 = icmp eq i64 %15, 0, !dbg !227
  br i1 %18, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !227

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = sub nuw nsw i64 %17, %xtraiter, !dbg !227
  br label %vector.body, !dbg !227

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ], !dbg !228
  %vec.phi = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %37, %vector.body ]
  %vec.phi61 = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %38, %vector.body ]
  %niter = phi i64 [ %unroll_iter, %vector.ph.new ], [ %niter.nsub.1, %vector.body ]
  %19 = getelementptr inbounds i32, i32* %0, i64 %index, !dbg !229
  %20 = bitcast i32* %19 to <4 x i32>*, !dbg !229
  %wide.load = load <4 x i32>, <4 x i32>* %20, align 4, !dbg !229, !tbaa !33
  %21 = getelementptr inbounds i32, i32* %19, i64 4, !dbg !229
  %22 = bitcast i32* %21 to <4 x i32>*, !dbg !229
  %wide.load62 = load <4 x i32>, <4 x i32>* %22, align 4, !dbg !229, !tbaa !33
  %23 = icmp sle <4 x i32> %wide.load, %broadcast.splat64, !dbg !232
  %24 = icmp sle <4 x i32> %wide.load62, %broadcast.splat66, !dbg !232
  %25 = zext <4 x i1> %23 to <4 x i32>, !dbg !233
  %26 = zext <4 x i1> %24 to <4 x i32>, !dbg !233
  %27 = add <4 x i32> %vec.phi, %25, !dbg !233
  %28 = add <4 x i32> %vec.phi61, %26, !dbg !233
  %index.next = or i64 %index, 8, !dbg !228
  %29 = getelementptr inbounds i32, i32* %0, i64 %index.next, !dbg !229
  %30 = bitcast i32* %29 to <4 x i32>*, !dbg !229
  %wide.load.1 = load <4 x i32>, <4 x i32>* %30, align 4, !dbg !229, !tbaa !33
  %31 = getelementptr inbounds i32, i32* %29, i64 4, !dbg !229
  %32 = bitcast i32* %31 to <4 x i32>*, !dbg !229
  %wide.load62.1 = load <4 x i32>, <4 x i32>* %32, align 4, !dbg !229, !tbaa !33
  %33 = icmp sle <4 x i32> %wide.load.1, %broadcast.splat64, !dbg !232
  %34 = icmp sle <4 x i32> %wide.load62.1, %broadcast.splat66, !dbg !232
  %35 = zext <4 x i1> %33 to <4 x i32>, !dbg !233
  %36 = zext <4 x i1> %34 to <4 x i32>, !dbg !233
  %37 = add <4 x i32> %27, %35, !dbg !233
  %38 = add <4 x i32> %28, %36, !dbg !233
  %index.next.1 = add i64 %index, 16, !dbg !228
  %niter.nsub.1 = add i64 %niter, -2, !dbg !228
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !228
  br i1 %niter.ncmp.1, label %middle.block.unr-lcssa, label %vector.body, !dbg !228, !llvm.loop !234

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %.lcssa72.ph = phi <4 x i32> [ undef, %vector.ph ], [ %37, %vector.body ]
  %.lcssa.ph = phi <4 x i32> [ undef, %vector.ph ], [ %38, %vector.body ]
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %vec.phi.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %37, %vector.body ]
  %vec.phi61.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %38, %vector.body ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !228
  br i1 %lcmp.mod, label %middle.block, label %vector.body.epil, !dbg !228

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %39 = getelementptr inbounds i32, i32* %0, i64 %index.unr, !dbg !229
  %40 = getelementptr inbounds i32, i32* %39, i64 4, !dbg !229
  %41 = bitcast i32* %40 to <4 x i32>*, !dbg !229
  %wide.load62.epil = load <4 x i32>, <4 x i32>* %41, align 4, !dbg !229, !tbaa !33
  %42 = icmp sle <4 x i32> %wide.load62.epil, %broadcast.splat66, !dbg !232
  %43 = zext <4 x i1> %42 to <4 x i32>, !dbg !233
  %44 = add <4 x i32> %vec.phi61.unr, %43, !dbg !233
  %45 = bitcast i32* %39 to <4 x i32>*, !dbg !229
  %wide.load.epil = load <4 x i32>, <4 x i32>* %45, align 4, !dbg !229, !tbaa !33
  %46 = icmp sle <4 x i32> %wide.load.epil, %broadcast.splat64, !dbg !232
  %47 = zext <4 x i1> %46 to <4 x i32>, !dbg !233
  %48 = add <4 x i32> %vec.phi.unr, %47, !dbg !233
  br label %middle.block, !dbg !227

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %.lcssa72 = phi <4 x i32> [ %.lcssa72.ph, %middle.block.unr-lcssa ], [ %48, %vector.body.epil ], !dbg !233
  %.lcssa = phi <4 x i32> [ %.lcssa.ph, %middle.block.unr-lcssa ], [ %44, %vector.body.epil ], !dbg !233
  %bin.rdx = add <4 x i32> %.lcssa, %.lcssa72, !dbg !227
  %rdx.shuf = shufflevector <4 x i32> %bin.rdx, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !227
  %bin.rdx67 = add <4 x i32> %bin.rdx, %rdx.shuf, !dbg !227
  %rdx.shuf68 = shufflevector <4 x i32> %bin.rdx67, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !227
  %bin.rdx69 = add <4 x i32> %bin.rdx67, %rdx.shuf68, !dbg !227
  %49 = extractelement <4 x i32> %bin.rdx69, i32 0, !dbg !227
  %cmp.n = icmp eq i64 %n.vec, %wide.trip.count, !dbg !227
  br i1 %cmp.n, label %for.cond.cleanup15, label %for.body16.preheader70, !dbg !227

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv56 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next57, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv56, metadata !156, metadata !DIExpression()), !dbg !175
  %indvars.iv.next57 = add nuw nsw i64 %indvars.iv56, 1, !dbg !237
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next57, !dbg !239
  %50 = load i8*, i8** %arrayidx, align 8, !dbg !239, !tbaa !240
  %call5 = tail call i32 @atoi(i8* %50), !dbg !242
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv56, !dbg !243
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !244, !tbaa !33
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next57, metadata !156, metadata !DIExpression()), !dbg !175
  %exitcond59 = icmp eq i64 %indvars.iv.next57, %wide.trip.count58, !dbg !176
  br i1 %exitcond59, label %while.body.i.preheader, label %for.body, !dbg !178, !llvm.loop !245

for.cond.cleanup15:                               ; preds = %for.body16, %middle.block
  %spec.select.lcssa = phi i32 [ %49, %middle.block ], [ %spec.select, %for.body16 ], !dbg !233
  call void @llvm.dbg.value(metadata i32 %spec.select.lcssa, metadata !160, metadata !DIExpression()), !dbg !163
  store i32 %spec.select.lcssa, i32* @result, align 4, !dbg !247, !tbaa !33
  tail call void @free(i8* nonnull %call), !dbg !248
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !249
  br label %return

for.body16:                                       ; preds = %for.body16.preheader70, %for.body16
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body16 ], [ %indvars.iv.ph, %for.body16.preheader70 ]
  %count_q1.052 = phi i32 [ %spec.select, %for.body16 ], [ %count_q1.052.ph, %for.body16.preheader70 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !161, metadata !DIExpression()), !dbg !224
  call void @llvm.dbg.value(metadata i32 %count_q1.052, metadata !160, metadata !DIExpression()), !dbg !163
  %arrayidx18 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !229
  %51 = load i32, i32* %arrayidx18, align 4, !dbg !229, !tbaa !33
  %cmp19 = icmp sle i32 %51, %retval.2.i, !dbg !232
  %inc22 = zext i1 %cmp19 to i32, !dbg !233
  %spec.select = add nuw nsw i32 %count_q1.052, %inc22, !dbg !233
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !160, metadata !DIExpression()), !dbg !163
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !228
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !161, metadata !DIExpression()), !dbg !224
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !225
  br i1 %exitcond, label %for.cond.cleanup15, label %for.body16, !dbg !227, !llvm.loop !250

return:                                           ; preds = %for.cond.cleanup15, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup15 ], [ 1, %if.end ], !dbg !163
  ret i32 %retval.1, !dbg !252

if.then.i.i.1:                                    ; preds = %for.inc.i.i
  %idxprom8.i.i.1 = sext i32 %store_index.1.i.i to i64, !dbg !202
  %arrayidx9.i.i.1 = getelementptr inbounds i32, i32* %0, i64 %idxprom8.i.i.1, !dbg !202
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i.i.1, metadata !28, metadata !DIExpression()), !dbg !203
  call void @llvm.dbg.value(metadata i32* %arrayidx6.i.i.1, metadata !29, metadata !DIExpression()), !dbg !203
  %52 = load i32, i32* %arrayidx9.i.i.1, align 4, !dbg !205, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %52, metadata !30, metadata !DIExpression()), !dbg !203
  store i32 %12, i32* %arrayidx9.i.i.1, align 4, !dbg !206, !tbaa !33
  store i32 %52, i32* %arrayidx6.i.i.1, align 4, !dbg !207, !tbaa !33
  %inc.i.i.1 = add nsw i32 %store_index.1.i.i, 1, !dbg !208
  call void @llvm.dbg.value(metadata i32 %inc.i.i.1, metadata !50, metadata !DIExpression()), !dbg !189
  br label %for.inc.i.i.1, !dbg !209

for.inc.i.i.1:                                    ; preds = %if.then.i.i.1, %for.inc.i.i
  %store_index.1.i.i.1 = phi i32 [ %inc.i.i.1, %if.then.i.i.1 ], [ %store_index.1.i.i, %for.inc.i.i ], !dbg !189
  call void @llvm.dbg.value(metadata i32 %store_index.1.i.i.1, metadata !50, metadata !DIExpression()), !dbg !189
  %indvars.iv.next.i.i.1 = add nsw i64 %indvars.iv.i.i, 2, !dbg !210
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.i.1, metadata !51, metadata !DIExpression()), !dbg !197
  %exitcond.i.i.1 = icmp eq i64 %indvars.iv.next.i.i.1, %idxprom3.i.i, !dbg !198
  br i1 %exitcond.i.i.1, label %for.cond.cleanup.loopexit.i.i, label %for.body.i.i, !dbg !183, !llvm.loop !253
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
!56 = !DILocation(line: 0, scope: !24, inlinedAt: !57)
!57 = distinct !DILocation(line: 31, column: 5, scope: !41)
!58 = !DILocation(line: 26, column: 22, scope: !24, inlinedAt: !57)
!59 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !57)
!60 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !57)
!61 = !DILocation(line: 0, scope: !52)
!62 = !DILocation(line: 33, column: 26, scope: !63)
!63 = distinct !DILexicalBlock(scope: !52, file: !9, line: 33, column: 5)
!64 = !DILocation(line: 33, column: 5, scope: !52)
!65 = !DILocation(line: 34, column: 13, scope: !66)
!66 = distinct !DILexicalBlock(scope: !67, file: !9, line: 34, column: 13)
!67 = distinct !DILexicalBlock(scope: !63, file: !9, line: 33, column: 40)
!68 = !DILocation(line: 34, column: 20, scope: !66)
!69 = !DILocation(line: 34, column: 13, scope: !67)
!70 = !DILocation(line: 35, column: 19, scope: !71)
!71 = distinct !DILexicalBlock(scope: !66, file: !9, line: 34, column: 35)
!72 = !DILocation(line: 0, scope: !24, inlinedAt: !73)
!73 = distinct !DILocation(line: 35, column: 13, scope: !71)
!74 = !DILocation(line: 26, column: 13, scope: !24, inlinedAt: !73)
!75 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !73)
!76 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !73)
!77 = !DILocation(line: 36, column: 24, scope: !71)
!78 = !DILocation(line: 37, column: 9, scope: !71)
!79 = !DILocation(line: 33, column: 35, scope: !63)
!80 = !DILocation(line: 26, column: 13, scope: !24, inlinedAt: !81)
!81 = distinct !DILocation(line: 39, column: 5, scope: !41)
!82 = !DILocation(line: 39, column: 24, scope: !41)
!83 = !DILocation(line: 0, scope: !24, inlinedAt: !81)
!84 = !DILocation(line: 26, column: 22, scope: !24, inlinedAt: !81)
!85 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !81)
!86 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !81)
!87 = !DILocation(line: 40, column: 5, scope: !41)
!88 = distinct !{!88, !64, !89}
!89 = !DILocation(line: 38, column: 5, scope: !52)
!90 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !42, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96, !98}
!92 = !DILocalVariable(name: "arr", arg: 1, scope: !90, file: !9, line: 43, type: !6)
!93 = !DILocalVariable(name: "left", arg: 2, scope: !90, file: !9, line: 43, type: !7)
!94 = !DILocalVariable(name: "right", arg: 3, scope: !90, file: !9, line: 43, type: !7)
!95 = !DILocalVariable(name: "k", arg: 4, scope: !90, file: !9, line: 43, type: !7)
!96 = !DILocalVariable(name: "pivot_index", scope: !97, file: !9, line: 45, type: !7)
!97 = distinct !DILexicalBlock(scope: !90, file: !9, line: 44, column: 27)
!98 = !DILocalVariable(name: "pivot_new_index", scope: !97, file: !9, line: 46, type: !7)
!99 = !DILocation(line: 0, scope: !90)
!100 = !DILocation(line: 44, column: 17, scope: !90)
!101 = !DILocation(line: 44, column: 5, scope: !90)
!102 = !DILocation(line: 45, column: 41, scope: !97)
!103 = !DILocation(line: 45, column: 49, scope: !97)
!104 = !DILocation(line: 45, column: 32, scope: !97)
!105 = !DILocation(line: 0, scope: !97)
!106 = !DILocation(line: 0, scope: !41, inlinedAt: !107)
!107 = distinct !DILocation(line: 46, column: 31, scope: !97)
!108 = !DILocation(line: 30, column: 23, scope: !41, inlinedAt: !107)
!109 = !DILocation(line: 31, column: 30, scope: !41, inlinedAt: !107)
!110 = !DILocation(line: 0, scope: !24, inlinedAt: !111)
!111 = distinct !DILocation(line: 31, column: 5, scope: !41, inlinedAt: !107)
!112 = !DILocation(line: 26, column: 22, scope: !24, inlinedAt: !111)
!113 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !111)
!114 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !111)
!115 = !DILocation(line: 0, scope: !52, inlinedAt: !107)
!116 = !DILocation(line: 33, column: 26, scope: !63, inlinedAt: !107)
!117 = !DILocation(line: 33, column: 5, scope: !52, inlinedAt: !107)
!118 = !DILocation(line: 34, column: 13, scope: !66, inlinedAt: !107)
!119 = !DILocation(line: 34, column: 20, scope: !66, inlinedAt: !107)
!120 = !DILocation(line: 34, column: 13, scope: !67, inlinedAt: !107)
!121 = !DILocation(line: 35, column: 19, scope: !71, inlinedAt: !107)
!122 = !DILocation(line: 0, scope: !24, inlinedAt: !123)
!123 = distinct !DILocation(line: 35, column: 13, scope: !71, inlinedAt: !107)
!124 = !DILocation(line: 26, column: 13, scope: !24, inlinedAt: !123)
!125 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !123)
!126 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !123)
!127 = !DILocation(line: 36, column: 24, scope: !71, inlinedAt: !107)
!128 = !DILocation(line: 37, column: 9, scope: !71, inlinedAt: !107)
!129 = !DILocation(line: 33, column: 35, scope: !63, inlinedAt: !107)
!130 = !DILocation(line: 26, column: 13, scope: !24, inlinedAt: !131)
!131 = distinct !DILocation(line: 39, column: 5, scope: !41, inlinedAt: !107)
!132 = !DILocation(line: 39, column: 24, scope: !41, inlinedAt: !107)
!133 = !DILocation(line: 0, scope: !24, inlinedAt: !131)
!134 = !DILocation(line: 26, column: 22, scope: !24, inlinedAt: !131)
!135 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !131)
!136 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !131)
!137 = !DILocation(line: 47, column: 29, scope: !138)
!138 = distinct !DILexicalBlock(scope: !97, file: !9, line: 47, column: 13)
!139 = !DILocation(line: 47, column: 13, scope: !97)
!140 = !DILocation(line: 49, column: 36, scope: !141)
!141 = distinct !DILexicalBlock(scope: !138, file: !9, line: 49, column: 20)
!142 = !DILocation(line: 49, column: 20, scope: !138)
!143 = !DILocation(line: 56, column: 1, scope: !90)
!144 = distinct !{!144, !117, !145}
!145 = !DILocation(line: 38, column: 5, scope: !52, inlinedAt: !107)
!146 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !147, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !151)
!147 = !DISubroutineType(types: !148)
!148 = !{!7, !7, !149}
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!150 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!151 = !{!152, !153, !154, !155, !156, !158, !159, !160, !161}
!152 = !DILocalVariable(name: "argc", arg: 1, scope: !146, file: !9, line: 58, type: !7)
!153 = !DILocalVariable(name: "argv", arg: 2, scope: !146, file: !9, line: 58, type: !149)
!154 = !DILocalVariable(name: "n", scope: !146, file: !9, line: 63, type: !7)
!155 = !DILocalVariable(name: "values", scope: !146, file: !9, line: 64, type: !6)
!156 = !DILocalVariable(name: "i", scope: !157, file: !9, line: 69, type: !7)
!157 = distinct !DILexicalBlock(scope: !146, file: !9, line: 69, column: 5)
!158 = !DILocalVariable(name: "q1_index", scope: !146, file: !9, line: 73, type: !7)
!159 = !DILocalVariable(name: "q1_value", scope: !146, file: !9, line: 74, type: !7)
!160 = !DILocalVariable(name: "count_q1", scope: !146, file: !9, line: 76, type: !7)
!161 = !DILocalVariable(name: "i", scope: !162, file: !9, line: 77, type: !7)
!162 = distinct !DILexicalBlock(scope: !146, file: !9, line: 77, column: 5)
!163 = !DILocation(line: 0, scope: !146)
!164 = !DILocation(line: 59, column: 14, scope: !165)
!165 = distinct !DILexicalBlock(scope: !146, file: !9, line: 59, column: 9)
!166 = !DILocation(line: 59, column: 9, scope: !146)
!167 = !DILocation(line: 63, column: 18, scope: !146)
!168 = !DILocation(line: 64, column: 33, scope: !146)
!169 = !DILocation(line: 64, column: 35, scope: !146)
!170 = !DILocation(line: 64, column: 26, scope: !146)
!171 = !DILocation(line: 64, column: 19, scope: !146)
!172 = !DILocation(line: 65, column: 10, scope: !173)
!173 = distinct !DILexicalBlock(scope: !146, file: !9, line: 65, column: 9)
!174 = !DILocation(line: 65, column: 9, scope: !146)
!175 = !DILocation(line: 0, scope: !157)
!176 = !DILocation(line: 69, column: 23, scope: !177)
!177 = distinct !DILexicalBlock(scope: !157, file: !9, line: 69, column: 5)
!178 = !DILocation(line: 69, column: 5, scope: !157)
!179 = !DILocation(line: 73, column: 23, scope: !146)
!180 = !DILocation(line: 73, column: 28, scope: !146)
!181 = !DILocation(line: 0, scope: !90, inlinedAt: !182)
!182 = distinct !DILocation(line: 74, column: 20, scope: !146)
!183 = !DILocation(line: 33, column: 5, scope: !52, inlinedAt: !184)
!184 = distinct !DILocation(line: 46, column: 31, scope: !97, inlinedAt: !182)
!185 = !DILocation(line: 45, column: 41, scope: !97, inlinedAt: !182)
!186 = !DILocation(line: 45, column: 49, scope: !97, inlinedAt: !182)
!187 = !DILocation(line: 45, column: 32, scope: !97, inlinedAt: !182)
!188 = !DILocation(line: 0, scope: !97, inlinedAt: !182)
!189 = !DILocation(line: 0, scope: !41, inlinedAt: !184)
!190 = !DILocation(line: 30, column: 23, scope: !41, inlinedAt: !184)
!191 = !DILocation(line: 31, column: 30, scope: !41, inlinedAt: !184)
!192 = !DILocation(line: 0, scope: !24, inlinedAt: !193)
!193 = distinct !DILocation(line: 31, column: 5, scope: !41, inlinedAt: !184)
!194 = !DILocation(line: 26, column: 22, scope: !24, inlinedAt: !193)
!195 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !193)
!196 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !193)
!197 = !DILocation(line: 0, scope: !52, inlinedAt: !184)
!198 = !DILocation(line: 33, column: 26, scope: !63, inlinedAt: !184)
!199 = !DILocation(line: 34, column: 13, scope: !66, inlinedAt: !184)
!200 = !DILocation(line: 34, column: 20, scope: !66, inlinedAt: !184)
!201 = !DILocation(line: 34, column: 13, scope: !67, inlinedAt: !184)
!202 = !DILocation(line: 35, column: 19, scope: !71, inlinedAt: !184)
!203 = !DILocation(line: 0, scope: !24, inlinedAt: !204)
!204 = distinct !DILocation(line: 35, column: 13, scope: !71, inlinedAt: !184)
!205 = !DILocation(line: 26, column: 13, scope: !24, inlinedAt: !204)
!206 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !204)
!207 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !204)
!208 = !DILocation(line: 36, column: 24, scope: !71, inlinedAt: !184)
!209 = !DILocation(line: 37, column: 9, scope: !71, inlinedAt: !184)
!210 = !DILocation(line: 33, column: 35, scope: !63, inlinedAt: !184)
!211 = !DILocation(line: 26, column: 13, scope: !24, inlinedAt: !212)
!212 = distinct !DILocation(line: 39, column: 5, scope: !41, inlinedAt: !184)
!213 = !DILocation(line: 39, column: 24, scope: !41, inlinedAt: !184)
!214 = !DILocation(line: 0, scope: !24, inlinedAt: !212)
!215 = !DILocation(line: 26, column: 22, scope: !24, inlinedAt: !212)
!216 = !DILocation(line: 26, column: 20, scope: !24, inlinedAt: !212)
!217 = !DILocation(line: 26, column: 29, scope: !24, inlinedAt: !212)
!218 = !DILocation(line: 47, column: 29, scope: !138, inlinedAt: !182)
!219 = !DILocation(line: 47, column: 13, scope: !97, inlinedAt: !182)
!220 = !DILocation(line: 49, column: 36, scope: !141, inlinedAt: !182)
!221 = !DILocation(line: 49, column: 20, scope: !138, inlinedAt: !182)
!222 = !DILocation(line: 44, column: 17, scope: !90, inlinedAt: !182)
!223 = !DILocation(line: 44, column: 5, scope: !90, inlinedAt: !182)
!224 = !DILocation(line: 0, scope: !162)
!225 = !DILocation(line: 77, column: 23, scope: !226)
!226 = distinct !DILexicalBlock(scope: !162, file: !9, line: 77, column: 5)
!227 = !DILocation(line: 77, column: 5, scope: !162)
!228 = !DILocation(line: 77, column: 28, scope: !226)
!229 = !DILocation(line: 78, column: 13, scope: !230)
!230 = distinct !DILexicalBlock(scope: !231, file: !9, line: 78, column: 13)
!231 = distinct !DILexicalBlock(scope: !226, file: !9, line: 77, column: 33)
!232 = !DILocation(line: 78, column: 23, scope: !230)
!233 = !DILocation(line: 78, column: 13, scope: !231)
!234 = distinct !{!234, !227, !235, !236}
!235 = !DILocation(line: 81, column: 5, scope: !162)
!236 = !{!"llvm.loop.isvectorized", i32 1}
!237 = !DILocation(line: 70, column: 33, scope: !238)
!238 = distinct !DILexicalBlock(scope: !177, file: !9, line: 69, column: 33)
!239 = !DILocation(line: 70, column: 26, scope: !238)
!240 = !{!241, !241, i64 0}
!241 = !{!"any pointer", !35, i64 0}
!242 = !DILocation(line: 70, column: 21, scope: !238)
!243 = !DILocation(line: 70, column: 9, scope: !238)
!244 = !DILocation(line: 70, column: 19, scope: !238)
!245 = distinct !{!245, !178, !246}
!246 = !DILocation(line: 71, column: 5, scope: !157)
!247 = !DILocation(line: 83, column: 12, scope: !146)
!248 = !DILocation(line: 85, column: 5, scope: !146)
!249 = !DILocation(line: 87, column: 5, scope: !146)
!250 = distinct !{!250, !227, !235, !251, !236}
!251 = !{!"llvm.loop.unroll.runtime.disable"}
!252 = !DILocation(line: 90, column: 1, scope: !146)
!253 = distinct !{!253, !183, !254}
!254 = !DILocation(line: 38, column: 5, scope: !52, inlinedAt: !184)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @merge(i32* nocapture %data, i32* nocapture %temp, i32 %left, i32 %mid, i32 %right) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32* %data, metadata !29, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32* %temp, metadata !30, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %left, metadata !31, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %mid, metadata !32, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %right, metadata !33, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %left, metadata !34, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %mid, metadata !35, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %left, metadata !36, metadata !DIExpression()), !dbg !39
  %cmp84 = icmp slt i32 %left, %mid, !dbg !40
  %cmp185 = icmp slt i32 %mid, %right, !dbg !41
  %0 = and i1 %cmp84, %cmp185, !dbg !41
  br i1 %0, label %while.body.preheader, label %while.cond16.preheader, !dbg !42

while.body.preheader:                             ; preds = %entry
  %1 = sext i32 %left to i64, !dbg !42
  br label %while.body, !dbg !42

while.cond16.preheader.loopexit:                  ; preds = %while.body
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !39
  %2 = trunc i64 %indvars.iv.next108 to i32, !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !39
  br label %while.cond16.preheader, !dbg !43

while.cond16.preheader:                           ; preds = %while.cond16.preheader.loopexit, %entry
  %i.0.lcssa = phi i32 [ %left, %entry ], [ %i.1, %while.cond16.preheader.loopexit ], !dbg !39
  %j.0.lcssa = phi i32 [ %mid, %entry ], [ %j.1, %while.cond16.preheader.loopexit ], !dbg !44
  %k.0.lcssa = phi i32 [ %left, %entry ], [ %2, %while.cond16.preheader.loopexit ], !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.0.lcssa, metadata !34, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa, metadata !35, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %k.0.lcssa, metadata !36, metadata !DIExpression()), !dbg !39
  %cmp1781 = icmp slt i32 %i.0.lcssa, %mid, !dbg !43
  br i1 %cmp1781, label %while.body18.preheader, label %while.cond26.preheader, !dbg !45

while.body18.preheader:                           ; preds = %while.cond16.preheader
  %3 = sext i32 %k.0.lcssa to i64, !dbg !45
  %4 = sext i32 %i.0.lcssa to i64, !dbg !45
  %wide.trip.count104 = sext i32 %mid to i64, !dbg !43
  %5 = sub nsw i64 %wide.trip.count104, %4, !dbg !45
  %min.iters.check = icmp ult i64 %5, 8, !dbg !45
  br i1 %min.iters.check, label %while.body18.preheader200, label %vector.memcheck, !dbg !45

while.body18.preheader200:                        ; preds = %middle.block, %vector.memcheck, %while.body18.preheader
  %indvars.iv102.ph = phi i64 [ %4, %vector.memcheck ], [ %4, %while.body18.preheader ], [ %ind.end, %middle.block ]
  %indvars.iv100.ph = phi i64 [ %3, %vector.memcheck ], [ %3, %while.body18.preheader ], [ %ind.end117, %middle.block ]
  %6 = sub nsw i64 %wide.trip.count104, %indvars.iv102.ph, !dbg !45
  %7 = xor i64 %indvars.iv102.ph, -1, !dbg !45
  %8 = add nsw i64 %7, %wide.trip.count104, !dbg !45
  %xtraiter211 = and i64 %6, 3, !dbg !45
  %lcmp.mod212 = icmp eq i64 %xtraiter211, 0, !dbg !45
  br i1 %lcmp.mod212, label %while.body18.prol.loopexit, label %while.body18.prol, !dbg !45

while.body18.prol:                                ; preds = %while.body18.preheader200, %while.body18.prol
  %indvars.iv102.prol = phi i64 [ %indvars.iv.next103.prol, %while.body18.prol ], [ %indvars.iv102.ph, %while.body18.preheader200 ]
  %indvars.iv100.prol = phi i64 [ %indvars.iv.next101.prol, %while.body18.prol ], [ %indvars.iv100.ph, %while.body18.preheader200 ]
  %prol.iter213 = phi i64 [ %prol.iter213.sub, %while.body18.prol ], [ %xtraiter211, %while.body18.preheader200 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv100.prol, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i64 %indvars.iv102.prol, metadata !34, metadata !DIExpression()), !dbg !39
  %indvars.iv.next103.prol = add nsw i64 %indvars.iv102.prol, 1, !dbg !46
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.prol, metadata !34, metadata !DIExpression()), !dbg !39
  %arrayidx21.prol = getelementptr inbounds i32, i32* %data, i64 %indvars.iv102.prol, !dbg !48
  %9 = load i32, i32* %arrayidx21.prol, align 4, !dbg !48, !tbaa !49
  %indvars.iv.next101.prol = add nsw i64 %indvars.iv100.prol, 1, !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.prol, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx24.prol = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv100.prol, !dbg !54
  store i32 %9, i32* %arrayidx24.prol, align 4, !dbg !55, !tbaa !49
  %prol.iter213.sub = add i64 %prol.iter213, -1, !dbg !45
  %prol.iter213.cmp = icmp eq i64 %prol.iter213.sub, 0, !dbg !45
  br i1 %prol.iter213.cmp, label %while.body18.prol.loopexit, label %while.body18.prol, !dbg !45, !llvm.loop !56

while.body18.prol.loopexit:                       ; preds = %while.body18.prol, %while.body18.preheader200
  %indvars.iv.next101.lcssa201.unr = phi i64 [ undef, %while.body18.preheader200 ], [ %indvars.iv.next101.prol, %while.body18.prol ]
  %indvars.iv102.unr = phi i64 [ %indvars.iv102.ph, %while.body18.preheader200 ], [ %indvars.iv.next103.prol, %while.body18.prol ]
  %indvars.iv100.unr = phi i64 [ %indvars.iv100.ph, %while.body18.preheader200 ], [ %indvars.iv.next101.prol, %while.body18.prol ]
  %10 = icmp ult i64 %8, 3, !dbg !45
  br i1 %10, label %while.cond26.preheader.loopexit, label %while.body18, !dbg !45

vector.memcheck:                                  ; preds = %while.body18.preheader
  %scevgep = getelementptr i32, i32* %temp, i64 %3, !dbg !45
  %11 = add nsw i64 %3, %wide.trip.count104, !dbg !45
  %12 = sub nsw i64 %11, %4, !dbg !45
  %scevgep110 = getelementptr i32, i32* %temp, i64 %12, !dbg !45
  %scevgep112 = getelementptr i32, i32* %data, i64 %4, !dbg !45
  %scevgep114 = getelementptr i32, i32* %data, i64 %wide.trip.count104, !dbg !45
  %bound0 = icmp ult i32* %scevgep, %scevgep114, !dbg !45
  %bound1 = icmp ult i32* %scevgep112, %scevgep110, !dbg !45
  %found.conflict = and i1 %bound0, %bound1, !dbg !45
  br i1 %found.conflict, label %while.body18.preheader200, label %vector.ph, !dbg !45

vector.ph:                                        ; preds = %vector.memcheck
  %n.vec = and i64 %5, -8, !dbg !45
  %ind.end = add nsw i64 %n.vec, %4, !dbg !45
  %ind.end117 = add nsw i64 %n.vec, %3, !dbg !45
  %13 = add nsw i64 %n.vec, -8, !dbg !45
  %14 = lshr exact i64 %13, 3, !dbg !45
  %15 = add nuw nsw i64 %14, 1, !dbg !45
  %xtraiter214 = and i64 %15, 1, !dbg !45
  %16 = icmp eq i64 %13, 0, !dbg !45
  br i1 %16, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !45

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter216 = sub nuw nsw i64 %15, %xtraiter214, !dbg !45
  br label %vector.body, !dbg !45

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ]
  %niter217 = phi i64 [ %unroll_iter216, %vector.ph.new ], [ %niter217.nsub.1, %vector.body ]
  %offset.idx = add i64 %index, %4
  %offset.idx119 = add i64 %index, %3
  %17 = getelementptr inbounds i32, i32* %data, i64 %offset.idx, !dbg !48
  %18 = bitcast i32* %17 to <4 x i32>*, !dbg !48
  %wide.load = load <4 x i32>, <4 x i32>* %18, align 4, !dbg !48, !tbaa !49, !alias.scope !58
  %19 = getelementptr inbounds i32, i32* %17, i64 4, !dbg !48
  %20 = bitcast i32* %19 to <4 x i32>*, !dbg !48
  %wide.load124 = load <4 x i32>, <4 x i32>* %20, align 4, !dbg !48, !tbaa !49, !alias.scope !58
  %21 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx119, !dbg !54
  %22 = bitcast i32* %21 to <4 x i32>*, !dbg !55
  store <4 x i32> %wide.load, <4 x i32>* %22, align 4, !dbg !55, !tbaa !49, !alias.scope !61, !noalias !58
  %23 = getelementptr inbounds i32, i32* %21, i64 4, !dbg !55
  %24 = bitcast i32* %23 to <4 x i32>*, !dbg !55
  store <4 x i32> %wide.load124, <4 x i32>* %24, align 4, !dbg !55, !tbaa !49, !alias.scope !61, !noalias !58
  %index.next = or i64 %index, 8
  %offset.idx.1 = add i64 %index.next, %4
  %offset.idx119.1 = add i64 %index.next, %3
  %25 = getelementptr inbounds i32, i32* %data, i64 %offset.idx.1, !dbg !48
  %26 = bitcast i32* %25 to <4 x i32>*, !dbg !48
  %wide.load.1 = load <4 x i32>, <4 x i32>* %26, align 4, !dbg !48, !tbaa !49, !alias.scope !58
  %27 = getelementptr inbounds i32, i32* %25, i64 4, !dbg !48
  %28 = bitcast i32* %27 to <4 x i32>*, !dbg !48
  %wide.load124.1 = load <4 x i32>, <4 x i32>* %28, align 4, !dbg !48, !tbaa !49, !alias.scope !58
  %29 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx119.1, !dbg !54
  %30 = bitcast i32* %29 to <4 x i32>*, !dbg !55
  store <4 x i32> %wide.load.1, <4 x i32>* %30, align 4, !dbg !55, !tbaa !49, !alias.scope !61, !noalias !58
  %31 = getelementptr inbounds i32, i32* %29, i64 4, !dbg !55
  %32 = bitcast i32* %31 to <4 x i32>*, !dbg !55
  store <4 x i32> %wide.load124.1, <4 x i32>* %32, align 4, !dbg !55, !tbaa !49, !alias.scope !61, !noalias !58
  %index.next.1 = add i64 %index, 16
  %niter217.nsub.1 = add i64 %niter217, -2
  %niter217.ncmp.1 = icmp eq i64 %niter217.nsub.1, 0
  br i1 %niter217.ncmp.1, label %middle.block.unr-lcssa, label %vector.body, !llvm.loop !63

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %lcmp.mod215 = icmp eq i64 %xtraiter214, 0
  br i1 %lcmp.mod215, label %middle.block, label %vector.body.epil

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %offset.idx.epil = add i64 %index.unr, %4
  %offset.idx119.epil = add i64 %index.unr, %3
  %33 = getelementptr inbounds i32, i32* %data, i64 %offset.idx.epil, !dbg !48
  %34 = bitcast i32* %33 to <4 x i32>*, !dbg !48
  %wide.load.epil = load <4 x i32>, <4 x i32>* %34, align 4, !dbg !48, !tbaa !49, !alias.scope !58
  %35 = getelementptr inbounds i32, i32* %33, i64 4, !dbg !48
  %36 = bitcast i32* %35 to <4 x i32>*, !dbg !48
  %wide.load124.epil = load <4 x i32>, <4 x i32>* %36, align 4, !dbg !48, !tbaa !49, !alias.scope !58
  %37 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx119.epil, !dbg !54
  %38 = bitcast i32* %37 to <4 x i32>*, !dbg !55
  store <4 x i32> %wide.load.epil, <4 x i32>* %38, align 4, !dbg !55, !tbaa !49, !alias.scope !61, !noalias !58
  %39 = getelementptr inbounds i32, i32* %37, i64 4, !dbg !55
  %40 = bitcast i32* %39 to <4 x i32>*, !dbg !55
  store <4 x i32> %wide.load124.epil, <4 x i32>* %40, align 4, !dbg !55, !tbaa !49, !alias.scope !61, !noalias !58
  br label %middle.block, !dbg !45

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %cmp.n = icmp eq i64 %5, %n.vec, !dbg !45
  br i1 %cmp.n, label %while.cond26.preheader.loopexit, label %while.body18.preheader200, !dbg !45

while.body:                                       ; preds = %while.body.preheader, %while.body
  %indvars.iv107 = phi i64 [ %1, %while.body.preheader ], [ %indvars.iv.next108, %while.body ]
  %j.087 = phi i32 [ %mid, %while.body.preheader ], [ %j.1, %while.body ]
  %i.086 = phi i32 [ %left, %while.body.preheader ], [ %i.1, %while.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv107, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.087, metadata !35, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.086, metadata !34, metadata !DIExpression()), !dbg !39
  %idxprom = sext i32 %i.086 to i64, !dbg !66
  %arrayidx = getelementptr inbounds i32, i32* %data, i64 %idxprom, !dbg !66
  %41 = load i32, i32* %arrayidx, align 4, !dbg !66, !tbaa !49
  %idxprom2 = sext i32 %j.087 to i64, !dbg !69
  %arrayidx3 = getelementptr inbounds i32, i32* %data, i64 %idxprom2, !dbg !69
  %42 = load i32, i32* %arrayidx3, align 4, !dbg !69, !tbaa !49
  %cmp4 = icmp sgt i32 %41, %42, !dbg !70
  %.sink = select i1 %cmp4, i32 %42, i32 %41, !dbg !71
  %not.cmp4 = xor i1 %cmp4, true, !dbg !71
  %inc = zext i1 %not.cmp4 to i32, !dbg !71
  %i.1 = add nsw i32 %i.086, %inc, !dbg !71
  %inc10 = zext i1 %cmp4 to i32, !dbg !71
  %j.1 = add nsw i32 %j.087, %inc10, !dbg !71
  %43 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv107, !dbg !72
  store i32 %.sink, i32* %43, align 4, !dbg !74
  %indvars.iv.next108 = add i64 %indvars.iv107, 1, !dbg !75
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next108, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !39
  %cmp = icmp slt i32 %i.1, %mid, !dbg !40
  %cmp1 = icmp slt i32 %j.1, %right, !dbg !41
  %44 = and i1 %cmp, %cmp1, !dbg !41
  br i1 %44, label %while.body, label %while.cond16.preheader.loopexit, !dbg !42, !llvm.loop !76

while.cond26.preheader.loopexit:                  ; preds = %while.body18.prol.loopexit, %while.body18, %middle.block
  %indvars.iv.next101.lcssa = phi i64 [ %ind.end117, %middle.block ], [ %indvars.iv.next101.lcssa201.unr, %while.body18.prol.loopexit ], [ %indvars.iv.next101.3, %while.body18 ], !dbg !53
  %45 = trunc i64 %indvars.iv.next101.lcssa to i32, !dbg !78
  br label %while.cond26.preheader, !dbg !78

while.cond26.preheader:                           ; preds = %while.cond26.preheader.loopexit, %while.cond16.preheader
  %k.2.lcssa = phi i32 [ %k.0.lcssa, %while.cond16.preheader ], [ %45, %while.cond26.preheader.loopexit ], !dbg !39
  call void @llvm.dbg.value(metadata i32 %k.2.lcssa, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa, metadata !35, metadata !DIExpression()), !dbg !39
  %cmp2778 = icmp slt i32 %j.0.lcssa, %right, !dbg !78
  br i1 %cmp2778, label %while.body28.preheader, label %for.cond.preheader, !dbg !79

while.body28.preheader:                           ; preds = %while.cond26.preheader
  %46 = sext i32 %k.2.lcssa to i64, !dbg !79
  %47 = sext i32 %j.0.lcssa to i64, !dbg !79
  %wide.trip.count97 = sext i32 %right to i64, !dbg !78
  %48 = sub nsw i64 %wide.trip.count97, %47, !dbg !79
  %min.iters.check128 = icmp ult i64 %48, 8, !dbg !79
  br i1 %min.iters.check128, label %while.body28.preheader199, label %vector.memcheck142, !dbg !79

while.body28.preheader199:                        ; preds = %middle.block125, %vector.memcheck142, %while.body28.preheader
  %indvars.iv95.ph = phi i64 [ %47, %vector.memcheck142 ], [ %47, %while.body28.preheader ], [ %ind.end149, %middle.block125 ]
  %indvars.iv93.ph = phi i64 [ %46, %vector.memcheck142 ], [ %46, %while.body28.preheader ], [ %ind.end151, %middle.block125 ]
  %49 = sub nsw i64 %wide.trip.count97, %indvars.iv95.ph, !dbg !79
  %50 = xor i64 %indvars.iv95.ph, -1, !dbg !79
  %51 = add nsw i64 %50, %wide.trip.count97, !dbg !79
  %xtraiter204 = and i64 %49, 3, !dbg !79
  %lcmp.mod205 = icmp eq i64 %xtraiter204, 0, !dbg !79
  br i1 %lcmp.mod205, label %while.body28.prol.loopexit, label %while.body28.prol, !dbg !79

while.body28.prol:                                ; preds = %while.body28.preheader199, %while.body28.prol
  %indvars.iv95.prol = phi i64 [ %indvars.iv.next96.prol, %while.body28.prol ], [ %indvars.iv95.ph, %while.body28.preheader199 ]
  %indvars.iv93.prol = phi i64 [ %indvars.iv.next94.prol, %while.body28.prol ], [ %indvars.iv93.ph, %while.body28.preheader199 ]
  %prol.iter206 = phi i64 [ %prol.iter206.sub, %while.body28.prol ], [ %xtraiter204, %while.body28.preheader199 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv93.prol, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i64 %indvars.iv95.prol, metadata !35, metadata !DIExpression()), !dbg !39
  %indvars.iv.next96.prol = add nsw i64 %indvars.iv95.prol, 1, !dbg !80
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.prol, metadata !35, metadata !DIExpression()), !dbg !39
  %arrayidx31.prol = getelementptr inbounds i32, i32* %data, i64 %indvars.iv95.prol, !dbg !82
  %52 = load i32, i32* %arrayidx31.prol, align 4, !dbg !82, !tbaa !49
  %indvars.iv.next94.prol = add nsw i64 %indvars.iv93.prol, 1, !dbg !83
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.prol, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx34.prol = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv93.prol, !dbg !84
  store i32 %52, i32* %arrayidx34.prol, align 4, !dbg !85, !tbaa !49
  %prol.iter206.sub = add i64 %prol.iter206, -1, !dbg !79
  %prol.iter206.cmp = icmp eq i64 %prol.iter206.sub, 0, !dbg !79
  br i1 %prol.iter206.cmp, label %while.body28.prol.loopexit, label %while.body28.prol, !dbg !79, !llvm.loop !86

while.body28.prol.loopexit:                       ; preds = %while.body28.prol, %while.body28.preheader199
  %indvars.iv95.unr = phi i64 [ %indvars.iv95.ph, %while.body28.preheader199 ], [ %indvars.iv.next96.prol, %while.body28.prol ]
  %indvars.iv93.unr = phi i64 [ %indvars.iv93.ph, %while.body28.preheader199 ], [ %indvars.iv.next94.prol, %while.body28.prol ]
  %53 = icmp ult i64 %51, 3, !dbg !79
  br i1 %53, label %for.cond.preheader, label %while.body28, !dbg !79

vector.memcheck142:                               ; preds = %while.body28.preheader
  %scevgep130 = getelementptr i32, i32* %temp, i64 %46, !dbg !79
  %54 = add nsw i64 %46, %wide.trip.count97, !dbg !79
  %55 = sub nsw i64 %54, %47, !dbg !79
  %scevgep132 = getelementptr i32, i32* %temp, i64 %55, !dbg !79
  %scevgep134 = getelementptr i32, i32* %data, i64 %47, !dbg !79
  %scevgep136 = getelementptr i32, i32* %data, i64 %wide.trip.count97, !dbg !79
  %bound0138 = icmp ult i32* %scevgep130, %scevgep136, !dbg !79
  %bound1139 = icmp ult i32* %scevgep134, %scevgep132, !dbg !79
  %found.conflict140 = and i1 %bound0138, %bound1139, !dbg !79
  br i1 %found.conflict140, label %while.body28.preheader199, label %vector.ph143, !dbg !79

vector.ph143:                                     ; preds = %vector.memcheck142
  %n.vec145 = and i64 %48, -8, !dbg !79
  %ind.end149 = add nsw i64 %n.vec145, %47, !dbg !79
  %ind.end151 = add nsw i64 %n.vec145, %46, !dbg !79
  %56 = add nsw i64 %n.vec145, -8, !dbg !79
  %57 = lshr exact i64 %56, 3, !dbg !79
  %58 = add nuw nsw i64 %57, 1, !dbg !79
  %xtraiter207 = and i64 %58, 1, !dbg !79
  %59 = icmp eq i64 %56, 0, !dbg !79
  br i1 %59, label %middle.block125.unr-lcssa, label %vector.ph143.new, !dbg !79

vector.ph143.new:                                 ; preds = %vector.ph143
  %unroll_iter209 = sub nuw nsw i64 %58, %xtraiter207, !dbg !79
  br label %vector.body127, !dbg !79

vector.body127:                                   ; preds = %vector.body127, %vector.ph143.new
  %index146 = phi i64 [ 0, %vector.ph143.new ], [ %index.next147.1, %vector.body127 ]
  %niter210 = phi i64 [ %unroll_iter209, %vector.ph143.new ], [ %niter210.nsub.1, %vector.body127 ]
  %offset.idx153 = add i64 %index146, %47
  %offset.idx158 = add i64 %index146, %46
  %60 = getelementptr inbounds i32, i32* %data, i64 %offset.idx153, !dbg !82
  %61 = bitcast i32* %60 to <4 x i32>*, !dbg !82
  %wide.load163 = load <4 x i32>, <4 x i32>* %61, align 4, !dbg !82, !tbaa !49, !alias.scope !87
  %62 = getelementptr inbounds i32, i32* %60, i64 4, !dbg !82
  %63 = bitcast i32* %62 to <4 x i32>*, !dbg !82
  %wide.load164 = load <4 x i32>, <4 x i32>* %63, align 4, !dbg !82, !tbaa !49, !alias.scope !87
  %64 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx158, !dbg !84
  %65 = bitcast i32* %64 to <4 x i32>*, !dbg !85
  store <4 x i32> %wide.load163, <4 x i32>* %65, align 4, !dbg !85, !tbaa !49, !alias.scope !90, !noalias !87
  %66 = getelementptr inbounds i32, i32* %64, i64 4, !dbg !85
  %67 = bitcast i32* %66 to <4 x i32>*, !dbg !85
  store <4 x i32> %wide.load164, <4 x i32>* %67, align 4, !dbg !85, !tbaa !49, !alias.scope !90, !noalias !87
  %index.next147 = or i64 %index146, 8
  %offset.idx153.1 = add i64 %index.next147, %47
  %offset.idx158.1 = add i64 %index.next147, %46
  %68 = getelementptr inbounds i32, i32* %data, i64 %offset.idx153.1, !dbg !82
  %69 = bitcast i32* %68 to <4 x i32>*, !dbg !82
  %wide.load163.1 = load <4 x i32>, <4 x i32>* %69, align 4, !dbg !82, !tbaa !49, !alias.scope !87
  %70 = getelementptr inbounds i32, i32* %68, i64 4, !dbg !82
  %71 = bitcast i32* %70 to <4 x i32>*, !dbg !82
  %wide.load164.1 = load <4 x i32>, <4 x i32>* %71, align 4, !dbg !82, !tbaa !49, !alias.scope !87
  %72 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx158.1, !dbg !84
  %73 = bitcast i32* %72 to <4 x i32>*, !dbg !85
  store <4 x i32> %wide.load163.1, <4 x i32>* %73, align 4, !dbg !85, !tbaa !49, !alias.scope !90, !noalias !87
  %74 = getelementptr inbounds i32, i32* %72, i64 4, !dbg !85
  %75 = bitcast i32* %74 to <4 x i32>*, !dbg !85
  store <4 x i32> %wide.load164.1, <4 x i32>* %75, align 4, !dbg !85, !tbaa !49, !alias.scope !90, !noalias !87
  %index.next147.1 = add i64 %index146, 16
  %niter210.nsub.1 = add i64 %niter210, -2
  %niter210.ncmp.1 = icmp eq i64 %niter210.nsub.1, 0
  br i1 %niter210.ncmp.1, label %middle.block125.unr-lcssa, label %vector.body127, !llvm.loop !92

middle.block125.unr-lcssa:                        ; preds = %vector.body127, %vector.ph143
  %index146.unr = phi i64 [ 0, %vector.ph143 ], [ %index.next147.1, %vector.body127 ]
  %lcmp.mod208 = icmp eq i64 %xtraiter207, 0
  br i1 %lcmp.mod208, label %middle.block125, label %vector.body127.epil

vector.body127.epil:                              ; preds = %middle.block125.unr-lcssa
  %offset.idx153.epil = add i64 %index146.unr, %47
  %offset.idx158.epil = add i64 %index146.unr, %46
  %76 = getelementptr inbounds i32, i32* %data, i64 %offset.idx153.epil, !dbg !82
  %77 = bitcast i32* %76 to <4 x i32>*, !dbg !82
  %wide.load163.epil = load <4 x i32>, <4 x i32>* %77, align 4, !dbg !82, !tbaa !49, !alias.scope !87
  %78 = getelementptr inbounds i32, i32* %76, i64 4, !dbg !82
  %79 = bitcast i32* %78 to <4 x i32>*, !dbg !82
  %wide.load164.epil = load <4 x i32>, <4 x i32>* %79, align 4, !dbg !82, !tbaa !49, !alias.scope !87
  %80 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx158.epil, !dbg !84
  %81 = bitcast i32* %80 to <4 x i32>*, !dbg !85
  store <4 x i32> %wide.load163.epil, <4 x i32>* %81, align 4, !dbg !85, !tbaa !49, !alias.scope !90, !noalias !87
  %82 = getelementptr inbounds i32, i32* %80, i64 4, !dbg !85
  %83 = bitcast i32* %82 to <4 x i32>*, !dbg !85
  store <4 x i32> %wide.load164.epil, <4 x i32>* %83, align 4, !dbg !85, !tbaa !49, !alias.scope !90, !noalias !87
  br label %middle.block125, !dbg !79

middle.block125:                                  ; preds = %middle.block125.unr-lcssa, %vector.body127.epil
  %cmp.n152 = icmp eq i64 %48, %n.vec145, !dbg !79
  br i1 %cmp.n152, label %for.cond.preheader, label %while.body28.preheader199, !dbg !79

while.body18:                                     ; preds = %while.body18.prol.loopexit, %while.body18
  %indvars.iv102 = phi i64 [ %indvars.iv.next103.3, %while.body18 ], [ %indvars.iv102.unr, %while.body18.prol.loopexit ]
  %indvars.iv100 = phi i64 [ %indvars.iv.next101.3, %while.body18 ], [ %indvars.iv100.unr, %while.body18.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv100, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i64 %indvars.iv102, metadata !34, metadata !DIExpression()), !dbg !39
  %indvars.iv.next103 = add nsw i64 %indvars.iv102, 1, !dbg !46
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103, metadata !34, metadata !DIExpression()), !dbg !39
  %arrayidx21 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv102, !dbg !48
  %84 = load i32, i32* %arrayidx21, align 4, !dbg !48, !tbaa !49
  %indvars.iv.next101 = add nsw i64 %indvars.iv100, 1, !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx24 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv100, !dbg !54
  store i32 %84, i32* %arrayidx24, align 4, !dbg !55, !tbaa !49
  %indvars.iv.next103.1 = add nsw i64 %indvars.iv102, 2, !dbg !46
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.1, metadata !34, metadata !DIExpression()), !dbg !39
  %arrayidx21.1 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next103, !dbg !48
  %85 = load i32, i32* %arrayidx21.1, align 4, !dbg !48, !tbaa !49
  %indvars.iv.next101.1 = add nsw i64 %indvars.iv100, 2, !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.1, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx24.1 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next101, !dbg !54
  store i32 %85, i32* %arrayidx24.1, align 4, !dbg !55, !tbaa !49
  %indvars.iv.next103.2 = add nsw i64 %indvars.iv102, 3, !dbg !46
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.2, metadata !34, metadata !DIExpression()), !dbg !39
  %arrayidx21.2 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next103.1, !dbg !48
  %86 = load i32, i32* %arrayidx21.2, align 4, !dbg !48, !tbaa !49
  %indvars.iv.next101.2 = add nsw i64 %indvars.iv100, 3, !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.2, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx24.2 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next101.1, !dbg !54
  store i32 %86, i32* %arrayidx24.2, align 4, !dbg !55, !tbaa !49
  %indvars.iv.next103.3 = add nsw i64 %indvars.iv102, 4, !dbg !46
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.3, metadata !34, metadata !DIExpression()), !dbg !39
  %arrayidx21.3 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next103.2, !dbg !48
  %87 = load i32, i32* %arrayidx21.3, align 4, !dbg !48, !tbaa !49
  %indvars.iv.next101.3 = add nsw i64 %indvars.iv100, 4, !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.3, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx24.3 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next101.2, !dbg !54
  store i32 %87, i32* %arrayidx24.3, align 4, !dbg !55, !tbaa !49
  %exitcond105.3 = icmp eq i64 %indvars.iv.next103.3, %wide.trip.count104, !dbg !43
  br i1 %exitcond105.3, label %while.cond26.preheader.loopexit, label %while.body18, !dbg !45, !llvm.loop !94

for.cond.preheader:                               ; preds = %while.body28.prol.loopexit, %while.body28, %middle.block125, %while.cond26.preheader
  call void @llvm.dbg.value(metadata i32 %left, metadata !37, metadata !DIExpression()), !dbg !95
  %cmp3676 = icmp slt i32 %left, %right, !dbg !96
  br i1 %cmp3676, label %for.body.preheader, label %for.cond.cleanup, !dbg !98

for.body.preheader:                               ; preds = %for.cond.preheader
  %88 = sext i32 %left to i64, !dbg !98
  %wide.trip.count = sext i32 %right to i64, !dbg !96
  %89 = sub nsw i64 %wide.trip.count, %88, !dbg !98
  %min.iters.check168 = icmp ult i64 %89, 8, !dbg !98
  br i1 %min.iters.check168, label %for.body.preheader198, label %vector.memcheck182, !dbg !98

for.body.preheader198:                            ; preds = %middle.block165, %vector.memcheck182, %for.body.preheader
  %indvars.iv.ph = phi i64 [ %88, %vector.memcheck182 ], [ %88, %for.body.preheader ], [ %ind.end189, %middle.block165 ]
  %90 = sub nsw i64 %wide.trip.count, %indvars.iv.ph, !dbg !98
  %91 = xor i64 %indvars.iv.ph, -1, !dbg !98
  %92 = add nsw i64 %91, %wide.trip.count, !dbg !98
  %xtraiter = and i64 %90, 3, !dbg !98
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !98
  br i1 %lcmp.mod, label %for.body.prol.loopexit, label %for.body.prol, !dbg !98

for.body.prol:                                    ; preds = %for.body.preheader198, %for.body.prol
  %indvars.iv.prol = phi i64 [ %indvars.iv.next.prol, %for.body.prol ], [ %indvars.iv.ph, %for.body.preheader198 ]
  %prol.iter = phi i64 [ %prol.iter.sub, %for.body.prol ], [ %xtraiter, %for.body.preheader198 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.prol, metadata !37, metadata !DIExpression()), !dbg !95
  %arrayidx38.prol = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.prol, !dbg !99
  %93 = load i32, i32* %arrayidx38.prol, align 4, !dbg !99, !tbaa !49
  %arrayidx40.prol = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.prol, !dbg !101
  store i32 %93, i32* %arrayidx40.prol, align 4, !dbg !102, !tbaa !49
  %indvars.iv.next.prol = add nsw i64 %indvars.iv.prol, 1, !dbg !103
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.prol, metadata !37, metadata !DIExpression()), !dbg !95
  %prol.iter.sub = add i64 %prol.iter, -1, !dbg !98
  %prol.iter.cmp = icmp eq i64 %prol.iter.sub, 0, !dbg !98
  br i1 %prol.iter.cmp, label %for.body.prol.loopexit, label %for.body.prol, !dbg !98, !llvm.loop !104

for.body.prol.loopexit:                           ; preds = %for.body.prol, %for.body.preheader198
  %indvars.iv.unr = phi i64 [ %indvars.iv.ph, %for.body.preheader198 ], [ %indvars.iv.next.prol, %for.body.prol ]
  %94 = icmp ult i64 %92, 3, !dbg !98
  br i1 %94, label %for.cond.cleanup, label %for.body, !dbg !98

vector.memcheck182:                               ; preds = %for.body.preheader
  %scevgep170 = getelementptr i32, i32* %data, i64 %88, !dbg !98
  %scevgep172 = getelementptr i32, i32* %data, i64 %wide.trip.count, !dbg !98
  %scevgep174 = getelementptr i32, i32* %temp, i64 %88, !dbg !98
  %scevgep176 = getelementptr i32, i32* %temp, i64 %wide.trip.count, !dbg !98
  %bound0178 = icmp ult i32* %scevgep170, %scevgep176, !dbg !98
  %bound1179 = icmp ult i32* %scevgep174, %scevgep172, !dbg !98
  %found.conflict180 = and i1 %bound0178, %bound1179, !dbg !98
  br i1 %found.conflict180, label %for.body.preheader198, label %vector.ph183, !dbg !98

vector.ph183:                                     ; preds = %vector.memcheck182
  %n.vec185 = and i64 %89, -8, !dbg !98
  %ind.end189 = add nsw i64 %n.vec185, %88, !dbg !98
  %95 = add nsw i64 %n.vec185, -8, !dbg !98
  %96 = lshr exact i64 %95, 3, !dbg !98
  %97 = add nuw nsw i64 %96, 1, !dbg !98
  %xtraiter202 = and i64 %97, 3, !dbg !98
  %98 = icmp ult i64 %95, 24, !dbg !98
  br i1 %98, label %middle.block165.unr-lcssa, label %vector.ph183.new, !dbg !98

vector.ph183.new:                                 ; preds = %vector.ph183
  %unroll_iter = sub nsw i64 %97, %xtraiter202, !dbg !98
  br label %vector.body167, !dbg !98

vector.body167:                                   ; preds = %vector.body167, %vector.ph183.new
  %index186 = phi i64 [ 0, %vector.ph183.new ], [ %index.next187.3, %vector.body167 ]
  %niter = phi i64 [ %unroll_iter, %vector.ph183.new ], [ %niter.nsub.3, %vector.body167 ]
  %offset.idx191 = add i64 %index186, %88
  %99 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx191, !dbg !99
  %100 = bitcast i32* %99 to <4 x i32>*, !dbg !99
  %wide.load196 = load <4 x i32>, <4 x i32>* %100, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %101 = getelementptr inbounds i32, i32* %99, i64 4, !dbg !99
  %102 = bitcast i32* %101 to <4 x i32>*, !dbg !99
  %wide.load197 = load <4 x i32>, <4 x i32>* %102, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %103 = getelementptr inbounds i32, i32* %data, i64 %offset.idx191, !dbg !101
  %104 = bitcast i32* %103 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load196, <4 x i32>* %104, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %105 = getelementptr inbounds i32, i32* %103, i64 4, !dbg !102
  %106 = bitcast i32* %105 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load197, <4 x i32>* %106, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %index.next187 = or i64 %index186, 8
  %offset.idx191.1 = add i64 %index.next187, %88
  %107 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx191.1, !dbg !99
  %108 = bitcast i32* %107 to <4 x i32>*, !dbg !99
  %wide.load196.1 = load <4 x i32>, <4 x i32>* %108, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %109 = getelementptr inbounds i32, i32* %107, i64 4, !dbg !99
  %110 = bitcast i32* %109 to <4 x i32>*, !dbg !99
  %wide.load197.1 = load <4 x i32>, <4 x i32>* %110, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %111 = getelementptr inbounds i32, i32* %data, i64 %offset.idx191.1, !dbg !101
  %112 = bitcast i32* %111 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load196.1, <4 x i32>* %112, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %113 = getelementptr inbounds i32, i32* %111, i64 4, !dbg !102
  %114 = bitcast i32* %113 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load197.1, <4 x i32>* %114, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %index.next187.1 = or i64 %index186, 16
  %offset.idx191.2 = add i64 %index.next187.1, %88
  %115 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx191.2, !dbg !99
  %116 = bitcast i32* %115 to <4 x i32>*, !dbg !99
  %wide.load196.2 = load <4 x i32>, <4 x i32>* %116, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %117 = getelementptr inbounds i32, i32* %115, i64 4, !dbg !99
  %118 = bitcast i32* %117 to <4 x i32>*, !dbg !99
  %wide.load197.2 = load <4 x i32>, <4 x i32>* %118, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %119 = getelementptr inbounds i32, i32* %data, i64 %offset.idx191.2, !dbg !101
  %120 = bitcast i32* %119 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load196.2, <4 x i32>* %120, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %121 = getelementptr inbounds i32, i32* %119, i64 4, !dbg !102
  %122 = bitcast i32* %121 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load197.2, <4 x i32>* %122, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %index.next187.2 = or i64 %index186, 24
  %offset.idx191.3 = add i64 %index.next187.2, %88
  %123 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx191.3, !dbg !99
  %124 = bitcast i32* %123 to <4 x i32>*, !dbg !99
  %wide.load196.3 = load <4 x i32>, <4 x i32>* %124, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %125 = getelementptr inbounds i32, i32* %123, i64 4, !dbg !99
  %126 = bitcast i32* %125 to <4 x i32>*, !dbg !99
  %wide.load197.3 = load <4 x i32>, <4 x i32>* %126, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %127 = getelementptr inbounds i32, i32* %data, i64 %offset.idx191.3, !dbg !101
  %128 = bitcast i32* %127 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load196.3, <4 x i32>* %128, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %129 = getelementptr inbounds i32, i32* %127, i64 4, !dbg !102
  %130 = bitcast i32* %129 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load197.3, <4 x i32>* %130, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %index.next187.3 = add i64 %index186, 32
  %niter.nsub.3 = add i64 %niter, -4
  %niter.ncmp.3 = icmp eq i64 %niter.nsub.3, 0
  br i1 %niter.ncmp.3, label %middle.block165.unr-lcssa, label %vector.body167, !llvm.loop !110

middle.block165.unr-lcssa:                        ; preds = %vector.body167, %vector.ph183
  %index186.unr = phi i64 [ 0, %vector.ph183 ], [ %index.next187.3, %vector.body167 ]
  %lcmp.mod203 = icmp eq i64 %xtraiter202, 0
  br i1 %lcmp.mod203, label %middle.block165, label %vector.body167.epil

vector.body167.epil:                              ; preds = %middle.block165.unr-lcssa, %vector.body167.epil
  %index186.epil = phi i64 [ %index.next187.epil, %vector.body167.epil ], [ %index186.unr, %middle.block165.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.sub, %vector.body167.epil ], [ %xtraiter202, %middle.block165.unr-lcssa ]
  %offset.idx191.epil = add i64 %index186.epil, %88
  %131 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx191.epil, !dbg !99
  %132 = bitcast i32* %131 to <4 x i32>*, !dbg !99
  %wide.load196.epil = load <4 x i32>, <4 x i32>* %132, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %133 = getelementptr inbounds i32, i32* %131, i64 4, !dbg !99
  %134 = bitcast i32* %133 to <4 x i32>*, !dbg !99
  %wide.load197.epil = load <4 x i32>, <4 x i32>* %134, align 4, !dbg !99, !tbaa !49, !alias.scope !105
  %135 = getelementptr inbounds i32, i32* %data, i64 %offset.idx191.epil, !dbg !101
  %136 = bitcast i32* %135 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load196.epil, <4 x i32>* %136, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %137 = getelementptr inbounds i32, i32* %135, i64 4, !dbg !102
  %138 = bitcast i32* %137 to <4 x i32>*, !dbg !102
  store <4 x i32> %wide.load197.epil, <4 x i32>* %138, align 4, !dbg !102, !tbaa !49, !alias.scope !108, !noalias !105
  %index.next187.epil = add i64 %index186.epil, 8
  %epil.iter.sub = add i64 %epil.iter, -1
  %epil.iter.cmp = icmp eq i64 %epil.iter.sub, 0
  br i1 %epil.iter.cmp, label %middle.block165, label %vector.body167.epil, !llvm.loop !112

middle.block165:                                  ; preds = %vector.body167.epil, %middle.block165.unr-lcssa
  %cmp.n190 = icmp eq i64 %89, %n.vec185, !dbg !98
  br i1 %cmp.n190, label %for.cond.cleanup, label %for.body.preheader198, !dbg !98

while.body28:                                     ; preds = %while.body28.prol.loopexit, %while.body28
  %indvars.iv95 = phi i64 [ %indvars.iv.next96.3, %while.body28 ], [ %indvars.iv95.unr, %while.body28.prol.loopexit ]
  %indvars.iv93 = phi i64 [ %indvars.iv.next94.3, %while.body28 ], [ %indvars.iv93.unr, %while.body28.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv93, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !35, metadata !DIExpression()), !dbg !39
  %indvars.iv.next96 = add nsw i64 %indvars.iv95, 1, !dbg !80
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96, metadata !35, metadata !DIExpression()), !dbg !39
  %arrayidx31 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv95, !dbg !82
  %139 = load i32, i32* %arrayidx31, align 4, !dbg !82, !tbaa !49
  %indvars.iv.next94 = add nsw i64 %indvars.iv93, 1, !dbg !83
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx34 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv93, !dbg !84
  store i32 %139, i32* %arrayidx34, align 4, !dbg !85, !tbaa !49
  %indvars.iv.next96.1 = add nsw i64 %indvars.iv95, 2, !dbg !80
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.1, metadata !35, metadata !DIExpression()), !dbg !39
  %arrayidx31.1 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next96, !dbg !82
  %140 = load i32, i32* %arrayidx31.1, align 4, !dbg !82, !tbaa !49
  %indvars.iv.next94.1 = add nsw i64 %indvars.iv93, 2, !dbg !83
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.1, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx34.1 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next94, !dbg !84
  store i32 %140, i32* %arrayidx34.1, align 4, !dbg !85, !tbaa !49
  %indvars.iv.next96.2 = add nsw i64 %indvars.iv95, 3, !dbg !80
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.2, metadata !35, metadata !DIExpression()), !dbg !39
  %arrayidx31.2 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next96.1, !dbg !82
  %141 = load i32, i32* %arrayidx31.2, align 4, !dbg !82, !tbaa !49
  %indvars.iv.next94.2 = add nsw i64 %indvars.iv93, 3, !dbg !83
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.2, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx34.2 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next94.1, !dbg !84
  store i32 %141, i32* %arrayidx34.2, align 4, !dbg !85, !tbaa !49
  %indvars.iv.next96.3 = add nsw i64 %indvars.iv95, 4, !dbg !80
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.3, metadata !35, metadata !DIExpression()), !dbg !39
  %arrayidx31.3 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next96.2, !dbg !82
  %142 = load i32, i32* %arrayidx31.3, align 4, !dbg !82, !tbaa !49
  %indvars.iv.next94.3 = add nsw i64 %indvars.iv93, 4, !dbg !83
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.3, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx34.3 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next94.2, !dbg !84
  store i32 %142, i32* %arrayidx34.3, align 4, !dbg !85, !tbaa !49
  %exitcond98.3 = icmp eq i64 %indvars.iv.next96.3, %wide.trip.count97, !dbg !78
  br i1 %exitcond98.3, label %for.cond.preheader, label %while.body28, !dbg !79, !llvm.loop !113

for.cond.cleanup:                                 ; preds = %for.body.prol.loopexit, %for.body, %middle.block165, %for.cond.preheader
  ret void, !dbg !114

for.body:                                         ; preds = %for.body.prol.loopexit, %for.body
  %indvars.iv = phi i64 [ %indvars.iv.next.3, %for.body ], [ %indvars.iv.unr, %for.body.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !37, metadata !DIExpression()), !dbg !95
  %arrayidx38 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv, !dbg !99
  %143 = load i32, i32* %arrayidx38, align 4, !dbg !99, !tbaa !49
  %arrayidx40 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv, !dbg !101
  store i32 %143, i32* %arrayidx40, align 4, !dbg !102, !tbaa !49
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !103
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !37, metadata !DIExpression()), !dbg !95
  %arrayidx38.1 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next, !dbg !99
  %144 = load i32, i32* %arrayidx38.1, align 4, !dbg !99, !tbaa !49
  %arrayidx40.1 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next, !dbg !101
  store i32 %144, i32* %arrayidx40.1, align 4, !dbg !102, !tbaa !49
  %indvars.iv.next.1 = add nsw i64 %indvars.iv, 2, !dbg !103
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.1, metadata !37, metadata !DIExpression()), !dbg !95
  %arrayidx38.2 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next.1, !dbg !99
  %145 = load i32, i32* %arrayidx38.2, align 4, !dbg !99, !tbaa !49
  %arrayidx40.2 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next.1, !dbg !101
  store i32 %145, i32* %arrayidx40.2, align 4, !dbg !102, !tbaa !49
  %indvars.iv.next.2 = add nsw i64 %indvars.iv, 3, !dbg !103
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.2, metadata !37, metadata !DIExpression()), !dbg !95
  %arrayidx38.3 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next.2, !dbg !99
  %146 = load i32, i32* %arrayidx38.3, align 4, !dbg !99, !tbaa !49
  %arrayidx40.3 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next.2, !dbg !101
  store i32 %146, i32* %arrayidx40.3, align 4, !dbg !102, !tbaa !49
  %indvars.iv.next.3 = add nsw i64 %indvars.iv, 4, !dbg !103
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.3, metadata !37, metadata !DIExpression()), !dbg !95
  %exitcond.3 = icmp eq i64 %indvars.iv.next.3, %wide.trip.count, !dbg !96
  br i1 %exitcond.3, label %for.cond.cleanup, label %for.body, !dbg !98, !llvm.loop !115
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @merge_sort(i32* %data, i32* %temp, i32 %left, i32 %right) local_unnamed_addr #1 !dbg !116 {
entry:
  call void @llvm.dbg.value(metadata i32* %data, metadata !120, metadata !DIExpression()), !dbg !125
  call void @llvm.dbg.value(metadata i32* %temp, metadata !121, metadata !DIExpression()), !dbg !125
  call void @llvm.dbg.value(metadata i32 %left, metadata !122, metadata !DIExpression()), !dbg !125
  call void @llvm.dbg.value(metadata i32 %right, metadata !123, metadata !DIExpression()), !dbg !125
  %sub = sub nsw i32 %right, %left, !dbg !126
  %cmp = icmp slt i32 %sub, 2, !dbg !128
  br i1 %cmp, label %return, label %if.end, !dbg !129

if.end:                                           ; preds = %entry
  %add = add nsw i32 %right, %left, !dbg !130
  %div = sdiv i32 %add, 2, !dbg !131
  call void @llvm.dbg.value(metadata i32 %div, metadata !124, metadata !DIExpression()), !dbg !125
  tail call void @merge_sort(i32* %data, i32* %temp, i32 %left, i32 %div), !dbg !132
  tail call void @merge_sort(i32* %data, i32* %temp, i32 %div, i32 %right), !dbg !133
  call void @llvm.dbg.value(metadata i32* %data, metadata !29, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32* %temp, metadata !30, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %left, metadata !31, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %div, metadata !32, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %right, metadata !33, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %left, metadata !34, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %div, metadata !35, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %left, metadata !36, metadata !DIExpression()), !dbg !134
  %cmp84.i = icmp sgt i32 %div, %left, !dbg !136
  %cmp185.i = icmp slt i32 %div, %right, !dbg !137
  %0 = and i1 %cmp84.i, %cmp185.i, !dbg !137
  br i1 %0, label %while.body.preheader.i, label %while.cond16.preheader.i, !dbg !138

while.body.preheader.i:                           ; preds = %if.end
  %1 = sext i32 %left to i64, !dbg !138
  br label %while.body.i, !dbg !138

while.cond16.preheader.loopexit.i:                ; preds = %while.body.i
  call void @llvm.dbg.value(metadata i32 %i.1.i, metadata !34, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %j.1.i, metadata !35, metadata !DIExpression()), !dbg !134
  %2 = trunc i64 %indvars.iv.next108.i to i32, !dbg !134
  call void @llvm.dbg.value(metadata i32 %i.1.i, metadata !34, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %j.1.i, metadata !35, metadata !DIExpression()), !dbg !134
  br label %while.cond16.preheader.i, !dbg !139

while.cond16.preheader.i:                         ; preds = %while.cond16.preheader.loopexit.i, %if.end
  %i.0.lcssa.i = phi i32 [ %left, %if.end ], [ %i.1.i, %while.cond16.preheader.loopexit.i ], !dbg !134
  %j.0.lcssa.i = phi i32 [ %div, %if.end ], [ %j.1.i, %while.cond16.preheader.loopexit.i ], !dbg !140
  %k.0.lcssa.i = phi i32 [ %left, %if.end ], [ %2, %while.cond16.preheader.loopexit.i ], !dbg !134
  call void @llvm.dbg.value(metadata i32 %i.0.lcssa.i, metadata !34, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa.i, metadata !35, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %k.0.lcssa.i, metadata !36, metadata !DIExpression()), !dbg !134
  %cmp1781.i = icmp slt i32 %i.0.lcssa.i, %div, !dbg !139
  br i1 %cmp1781.i, label %while.body18.preheader.i, label %while.cond26.preheader.i, !dbg !141

while.body18.preheader.i:                         ; preds = %while.cond16.preheader.i
  %3 = sext i32 %k.0.lcssa.i to i64, !dbg !141
  %4 = sext i32 %i.0.lcssa.i to i64, !dbg !141
  %wide.trip.count104.i = sext i32 %div to i64, !dbg !139
  %5 = sub nsw i64 %wide.trip.count104.i, %4, !dbg !141
  %min.iters.check = icmp ult i64 %5, 8, !dbg !141
  br i1 %min.iters.check, label %while.body18.i.preheader, label %vector.memcheck, !dbg !141

while.body18.i.preheader:                         ; preds = %middle.block, %vector.memcheck, %while.body18.preheader.i
  %indvars.iv102.i.ph = phi i64 [ %4, %vector.memcheck ], [ %4, %while.body18.preheader.i ], [ %ind.end, %middle.block ]
  %indvars.iv100.i.ph = phi i64 [ %3, %vector.memcheck ], [ %3, %while.body18.preheader.i ], [ %ind.end25, %middle.block ]
  %6 = sub nsw i64 %wide.trip.count104.i, %indvars.iv102.i.ph, !dbg !141
  %7 = xor i64 %indvars.iv102.i.ph, -1, !dbg !141
  %8 = add nsw i64 %7, %wide.trip.count104.i, !dbg !141
  %xtraiter116 = and i64 %6, 3, !dbg !141
  %lcmp.mod117 = icmp eq i64 %xtraiter116, 0, !dbg !141
  br i1 %lcmp.mod117, label %while.body18.i.prol.loopexit, label %while.body18.i.prol, !dbg !141

while.body18.i.prol:                              ; preds = %while.body18.i.preheader, %while.body18.i.prol
  %indvars.iv102.i.prol = phi i64 [ %indvars.iv.next103.i.prol, %while.body18.i.prol ], [ %indvars.iv102.i.ph, %while.body18.i.preheader ]
  %indvars.iv100.i.prol = phi i64 [ %indvars.iv.next101.i.prol, %while.body18.i.prol ], [ %indvars.iv100.i.ph, %while.body18.i.preheader ]
  %prol.iter118 = phi i64 [ %prol.iter118.sub, %while.body18.i.prol ], [ %xtraiter116, %while.body18.i.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv100.i.prol, metadata !36, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i64 %indvars.iv102.i.prol, metadata !34, metadata !DIExpression()), !dbg !134
  %indvars.iv.next103.i.prol = add nsw i64 %indvars.iv102.i.prol, 1, !dbg !142
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.i.prol, metadata !34, metadata !DIExpression()), !dbg !134
  %arrayidx21.i.prol = getelementptr inbounds i32, i32* %data, i64 %indvars.iv102.i.prol, !dbg !143
  %9 = load i32, i32* %arrayidx21.i.prol, align 4, !dbg !143, !tbaa !49
  %indvars.iv.next101.i.prol = add nsw i64 %indvars.iv100.i.prol, 1, !dbg !144
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.i.prol, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx24.i.prol = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv100.i.prol, !dbg !145
  store i32 %9, i32* %arrayidx24.i.prol, align 4, !dbg !146, !tbaa !49
  %prol.iter118.sub = add i64 %prol.iter118, -1, !dbg !141
  %prol.iter118.cmp = icmp eq i64 %prol.iter118.sub, 0, !dbg !141
  br i1 %prol.iter118.cmp, label %while.body18.i.prol.loopexit, label %while.body18.i.prol, !dbg !141, !llvm.loop !147

while.body18.i.prol.loopexit:                     ; preds = %while.body18.i.prol, %while.body18.i.preheader
  %indvars.iv.next101.i.lcssa106.unr = phi i64 [ undef, %while.body18.i.preheader ], [ %indvars.iv.next101.i.prol, %while.body18.i.prol ]
  %indvars.iv102.i.unr = phi i64 [ %indvars.iv102.i.ph, %while.body18.i.preheader ], [ %indvars.iv.next103.i.prol, %while.body18.i.prol ]
  %indvars.iv100.i.unr = phi i64 [ %indvars.iv100.i.ph, %while.body18.i.preheader ], [ %indvars.iv.next101.i.prol, %while.body18.i.prol ]
  %10 = icmp ult i64 %8, 3, !dbg !141
  br i1 %10, label %while.cond26.preheader.loopexit.i, label %while.body18.i, !dbg !141

vector.memcheck:                                  ; preds = %while.body18.preheader.i
  %scevgep = getelementptr i32, i32* %temp, i64 %3, !dbg !141
  %11 = add nsw i64 %3, %wide.trip.count104.i, !dbg !141
  %12 = sub nsw i64 %11, %4, !dbg !141
  %scevgep18 = getelementptr i32, i32* %temp, i64 %12, !dbg !141
  %scevgep20 = getelementptr i32, i32* %data, i64 %4, !dbg !141
  %scevgep22 = getelementptr i32, i32* %data, i64 %wide.trip.count104.i, !dbg !141
  %bound0 = icmp ult i32* %scevgep, %scevgep22, !dbg !141
  %bound1 = icmp ult i32* %scevgep20, %scevgep18, !dbg !141
  %found.conflict = and i1 %bound0, %bound1, !dbg !141
  br i1 %found.conflict, label %while.body18.i.preheader, label %vector.ph, !dbg !141

vector.ph:                                        ; preds = %vector.memcheck
  %n.vec = and i64 %5, -8, !dbg !141
  %ind.end = add nsw i64 %n.vec, %4, !dbg !141
  %ind.end25 = add nsw i64 %n.vec, %3, !dbg !141
  %13 = add nsw i64 %n.vec, -8, !dbg !141
  %14 = lshr exact i64 %13, 3, !dbg !141
  %15 = add nuw nsw i64 %14, 1, !dbg !141
  %xtraiter119 = and i64 %15, 1, !dbg !141
  %16 = icmp eq i64 %13, 0, !dbg !141
  br i1 %16, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !141

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter121 = sub nuw nsw i64 %15, %xtraiter119, !dbg !141
  br label %vector.body, !dbg !141

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ]
  %niter122 = phi i64 [ %unroll_iter121, %vector.ph.new ], [ %niter122.nsub.1, %vector.body ]
  %offset.idx = add i64 %index, %4
  %offset.idx27 = add i64 %index, %3
  %17 = getelementptr inbounds i32, i32* %data, i64 %offset.idx, !dbg !143
  %18 = bitcast i32* %17 to <4 x i32>*, !dbg !143
  %wide.load = load <4 x i32>, <4 x i32>* %18, align 4, !dbg !143, !tbaa !49, !alias.scope !148
  %19 = getelementptr inbounds i32, i32* %17, i64 4, !dbg !143
  %20 = bitcast i32* %19 to <4 x i32>*, !dbg !143
  %wide.load32 = load <4 x i32>, <4 x i32>* %20, align 4, !dbg !143, !tbaa !49, !alias.scope !148
  %21 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx27, !dbg !145
  %22 = bitcast i32* %21 to <4 x i32>*, !dbg !146
  store <4 x i32> %wide.load, <4 x i32>* %22, align 4, !dbg !146, !tbaa !49, !alias.scope !151, !noalias !148
  %23 = getelementptr inbounds i32, i32* %21, i64 4, !dbg !146
  %24 = bitcast i32* %23 to <4 x i32>*, !dbg !146
  store <4 x i32> %wide.load32, <4 x i32>* %24, align 4, !dbg !146, !tbaa !49, !alias.scope !151, !noalias !148
  %index.next = or i64 %index, 8
  %offset.idx.1 = add i64 %index.next, %4
  %offset.idx27.1 = add i64 %index.next, %3
  %25 = getelementptr inbounds i32, i32* %data, i64 %offset.idx.1, !dbg !143
  %26 = bitcast i32* %25 to <4 x i32>*, !dbg !143
  %wide.load.1 = load <4 x i32>, <4 x i32>* %26, align 4, !dbg !143, !tbaa !49, !alias.scope !148
  %27 = getelementptr inbounds i32, i32* %25, i64 4, !dbg !143
  %28 = bitcast i32* %27 to <4 x i32>*, !dbg !143
  %wide.load32.1 = load <4 x i32>, <4 x i32>* %28, align 4, !dbg !143, !tbaa !49, !alias.scope !148
  %29 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx27.1, !dbg !145
  %30 = bitcast i32* %29 to <4 x i32>*, !dbg !146
  store <4 x i32> %wide.load.1, <4 x i32>* %30, align 4, !dbg !146, !tbaa !49, !alias.scope !151, !noalias !148
  %31 = getelementptr inbounds i32, i32* %29, i64 4, !dbg !146
  %32 = bitcast i32* %31 to <4 x i32>*, !dbg !146
  store <4 x i32> %wide.load32.1, <4 x i32>* %32, align 4, !dbg !146, !tbaa !49, !alias.scope !151, !noalias !148
  %index.next.1 = add i64 %index, 16
  %niter122.nsub.1 = add i64 %niter122, -2
  %niter122.ncmp.1 = icmp eq i64 %niter122.nsub.1, 0
  br i1 %niter122.ncmp.1, label %middle.block.unr-lcssa, label %vector.body, !llvm.loop !153

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %lcmp.mod120 = icmp eq i64 %xtraiter119, 0
  br i1 %lcmp.mod120, label %middle.block, label %vector.body.epil

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %offset.idx.epil = add i64 %index.unr, %4
  %offset.idx27.epil = add i64 %index.unr, %3
  %33 = getelementptr inbounds i32, i32* %data, i64 %offset.idx.epil, !dbg !143
  %34 = bitcast i32* %33 to <4 x i32>*, !dbg !143
  %wide.load.epil = load <4 x i32>, <4 x i32>* %34, align 4, !dbg !143, !tbaa !49, !alias.scope !148
  %35 = getelementptr inbounds i32, i32* %33, i64 4, !dbg !143
  %36 = bitcast i32* %35 to <4 x i32>*, !dbg !143
  %wide.load32.epil = load <4 x i32>, <4 x i32>* %36, align 4, !dbg !143, !tbaa !49, !alias.scope !148
  %37 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx27.epil, !dbg !145
  %38 = bitcast i32* %37 to <4 x i32>*, !dbg !146
  store <4 x i32> %wide.load.epil, <4 x i32>* %38, align 4, !dbg !146, !tbaa !49, !alias.scope !151, !noalias !148
  %39 = getelementptr inbounds i32, i32* %37, i64 4, !dbg !146
  %40 = bitcast i32* %39 to <4 x i32>*, !dbg !146
  store <4 x i32> %wide.load32.epil, <4 x i32>* %40, align 4, !dbg !146, !tbaa !49, !alias.scope !151, !noalias !148
  br label %middle.block, !dbg !141

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %cmp.n = icmp eq i64 %5, %n.vec, !dbg !141
  br i1 %cmp.n, label %while.cond26.preheader.loopexit.i, label %while.body18.i.preheader, !dbg !141

while.body.i:                                     ; preds = %while.body.i, %while.body.preheader.i
  %indvars.iv107.i = phi i64 [ %1, %while.body.preheader.i ], [ %indvars.iv.next108.i, %while.body.i ]
  %j.087.i = phi i32 [ %div, %while.body.preheader.i ], [ %j.1.i, %while.body.i ]
  %i.086.i = phi i32 [ %left, %while.body.preheader.i ], [ %i.1.i, %while.body.i ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv107.i, metadata !36, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %j.087.i, metadata !35, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %i.086.i, metadata !34, metadata !DIExpression()), !dbg !134
  %idxprom.i = sext i32 %i.086.i to i64, !dbg !155
  %arrayidx.i = getelementptr inbounds i32, i32* %data, i64 %idxprom.i, !dbg !155
  %41 = load i32, i32* %arrayidx.i, align 4, !dbg !155, !tbaa !49
  %idxprom2.i = sext i32 %j.087.i to i64, !dbg !156
  %arrayidx3.i = getelementptr inbounds i32, i32* %data, i64 %idxprom2.i, !dbg !156
  %42 = load i32, i32* %arrayidx3.i, align 4, !dbg !156, !tbaa !49
  %cmp4.i = icmp sgt i32 %41, %42, !dbg !157
  %.sink.i = select i1 %cmp4.i, i32 %42, i32 %41, !dbg !158
  %not.cmp4.i = xor i1 %cmp4.i, true, !dbg !158
  %inc.i = zext i1 %not.cmp4.i to i32, !dbg !158
  %i.1.i = add nsw i32 %i.086.i, %inc.i, !dbg !158
  %inc10.i = zext i1 %cmp4.i to i32, !dbg !158
  %j.1.i = add nsw i32 %j.087.i, %inc10.i, !dbg !158
  %43 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv107.i, !dbg !159
  store i32 %.sink.i, i32* %43, align 4, !dbg !160
  %indvars.iv.next108.i = add i64 %indvars.iv107.i, 1, !dbg !161
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next108.i, metadata !36, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %j.1.i, metadata !35, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %i.1.i, metadata !34, metadata !DIExpression()), !dbg !134
  %cmp.i = icmp slt i32 %i.1.i, %div, !dbg !136
  %cmp1.i = icmp slt i32 %j.1.i, %right, !dbg !137
  %44 = and i1 %cmp.i, %cmp1.i, !dbg !137
  br i1 %44, label %while.body.i, label %while.cond16.preheader.loopexit.i, !dbg !138, !llvm.loop !162

while.cond26.preheader.loopexit.i:                ; preds = %while.body18.i.prol.loopexit, %while.body18.i, %middle.block
  %indvars.iv.next101.i.lcssa = phi i64 [ %ind.end25, %middle.block ], [ %indvars.iv.next101.i.lcssa106.unr, %while.body18.i.prol.loopexit ], [ %indvars.iv.next101.i.3, %while.body18.i ], !dbg !144
  %45 = trunc i64 %indvars.iv.next101.i.lcssa to i32, !dbg !164
  br label %while.cond26.preheader.i, !dbg !164

while.cond26.preheader.i:                         ; preds = %while.cond26.preheader.loopexit.i, %while.cond16.preheader.i
  %k.2.lcssa.i = phi i32 [ %k.0.lcssa.i, %while.cond16.preheader.i ], [ %45, %while.cond26.preheader.loopexit.i ], !dbg !134
  call void @llvm.dbg.value(metadata i32 %k.2.lcssa.i, metadata !36, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa.i, metadata !35, metadata !DIExpression()), !dbg !134
  %cmp2778.i = icmp slt i32 %j.0.lcssa.i, %right, !dbg !164
  br i1 %cmp2778.i, label %while.body28.preheader.i, label %for.cond.preheader.i, !dbg !165

while.body28.preheader.i:                         ; preds = %while.cond26.preheader.i
  %46 = sext i32 %k.2.lcssa.i to i64, !dbg !165
  %47 = sext i32 %j.0.lcssa.i to i64, !dbg !165
  %wide.trip.count97.i = sext i32 %right to i64, !dbg !164
  %48 = sub nsw i64 %wide.trip.count97.i, %47, !dbg !165
  %min.iters.check36 = icmp ult i64 %48, 8, !dbg !165
  br i1 %min.iters.check36, label %while.body28.i.preheader, label %vector.memcheck50, !dbg !165

while.body28.i.preheader:                         ; preds = %middle.block33, %vector.memcheck50, %while.body28.preheader.i
  %indvars.iv95.i.ph = phi i64 [ %47, %vector.memcheck50 ], [ %47, %while.body28.preheader.i ], [ %ind.end57, %middle.block33 ]
  %indvars.iv93.i.ph = phi i64 [ %46, %vector.memcheck50 ], [ %46, %while.body28.preheader.i ], [ %ind.end59, %middle.block33 ]
  %49 = sub nsw i64 %wide.trip.count97.i, %indvars.iv95.i.ph, !dbg !165
  %50 = xor i64 %indvars.iv95.i.ph, -1, !dbg !165
  %51 = add nsw i64 %50, %wide.trip.count97.i, !dbg !165
  %xtraiter109 = and i64 %49, 3, !dbg !165
  %lcmp.mod110 = icmp eq i64 %xtraiter109, 0, !dbg !165
  br i1 %lcmp.mod110, label %while.body28.i.prol.loopexit, label %while.body28.i.prol, !dbg !165

while.body28.i.prol:                              ; preds = %while.body28.i.preheader, %while.body28.i.prol
  %indvars.iv95.i.prol = phi i64 [ %indvars.iv.next96.i.prol, %while.body28.i.prol ], [ %indvars.iv95.i.ph, %while.body28.i.preheader ]
  %indvars.iv93.i.prol = phi i64 [ %indvars.iv.next94.i.prol, %while.body28.i.prol ], [ %indvars.iv93.i.ph, %while.body28.i.preheader ]
  %prol.iter111 = phi i64 [ %prol.iter111.sub, %while.body28.i.prol ], [ %xtraiter109, %while.body28.i.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv93.i.prol, metadata !36, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i64 %indvars.iv95.i.prol, metadata !35, metadata !DIExpression()), !dbg !134
  %indvars.iv.next96.i.prol = add nsw i64 %indvars.iv95.i.prol, 1, !dbg !166
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.i.prol, metadata !35, metadata !DIExpression()), !dbg !134
  %arrayidx31.i.prol = getelementptr inbounds i32, i32* %data, i64 %indvars.iv95.i.prol, !dbg !167
  %52 = load i32, i32* %arrayidx31.i.prol, align 4, !dbg !167, !tbaa !49
  %indvars.iv.next94.i.prol = add nsw i64 %indvars.iv93.i.prol, 1, !dbg !168
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.i.prol, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx34.i.prol = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv93.i.prol, !dbg !169
  store i32 %52, i32* %arrayidx34.i.prol, align 4, !dbg !170, !tbaa !49
  %prol.iter111.sub = add i64 %prol.iter111, -1, !dbg !165
  %prol.iter111.cmp = icmp eq i64 %prol.iter111.sub, 0, !dbg !165
  br i1 %prol.iter111.cmp, label %while.body28.i.prol.loopexit, label %while.body28.i.prol, !dbg !165, !llvm.loop !171

while.body28.i.prol.loopexit:                     ; preds = %while.body28.i.prol, %while.body28.i.preheader
  %indvars.iv95.i.unr = phi i64 [ %indvars.iv95.i.ph, %while.body28.i.preheader ], [ %indvars.iv.next96.i.prol, %while.body28.i.prol ]
  %indvars.iv93.i.unr = phi i64 [ %indvars.iv93.i.ph, %while.body28.i.preheader ], [ %indvars.iv.next94.i.prol, %while.body28.i.prol ]
  %53 = icmp ult i64 %51, 3, !dbg !165
  br i1 %53, label %for.cond.preheader.i, label %while.body28.i, !dbg !165

vector.memcheck50:                                ; preds = %while.body28.preheader.i
  %scevgep38 = getelementptr i32, i32* %temp, i64 %46, !dbg !165
  %54 = add nsw i64 %46, %wide.trip.count97.i, !dbg !165
  %55 = sub nsw i64 %54, %47, !dbg !165
  %scevgep40 = getelementptr i32, i32* %temp, i64 %55, !dbg !165
  %scevgep42 = getelementptr i32, i32* %data, i64 %47, !dbg !165
  %scevgep44 = getelementptr i32, i32* %data, i64 %wide.trip.count97.i, !dbg !165
  %bound046 = icmp ult i32* %scevgep38, %scevgep44, !dbg !165
  %bound147 = icmp ult i32* %scevgep42, %scevgep40, !dbg !165
  %found.conflict48 = and i1 %bound046, %bound147, !dbg !165
  br i1 %found.conflict48, label %while.body28.i.preheader, label %vector.ph51, !dbg !165

vector.ph51:                                      ; preds = %vector.memcheck50
  %n.vec53 = and i64 %48, -8, !dbg !165
  %ind.end57 = add nsw i64 %n.vec53, %47, !dbg !165
  %ind.end59 = add nsw i64 %n.vec53, %46, !dbg !165
  %56 = add nsw i64 %n.vec53, -8, !dbg !165
  %57 = lshr exact i64 %56, 3, !dbg !165
  %58 = add nuw nsw i64 %57, 1, !dbg !165
  %xtraiter112 = and i64 %58, 1, !dbg !165
  %59 = icmp eq i64 %56, 0, !dbg !165
  br i1 %59, label %middle.block33.unr-lcssa, label %vector.ph51.new, !dbg !165

vector.ph51.new:                                  ; preds = %vector.ph51
  %unroll_iter114 = sub nuw nsw i64 %58, %xtraiter112, !dbg !165
  br label %vector.body35, !dbg !165

vector.body35:                                    ; preds = %vector.body35, %vector.ph51.new
  %index54 = phi i64 [ 0, %vector.ph51.new ], [ %index.next55.1, %vector.body35 ]
  %niter115 = phi i64 [ %unroll_iter114, %vector.ph51.new ], [ %niter115.nsub.1, %vector.body35 ]
  %offset.idx61 = add i64 %index54, %47
  %offset.idx66 = add i64 %index54, %46
  %60 = getelementptr inbounds i32, i32* %data, i64 %offset.idx61, !dbg !167
  %61 = bitcast i32* %60 to <4 x i32>*, !dbg !167
  %wide.load71 = load <4 x i32>, <4 x i32>* %61, align 4, !dbg !167, !tbaa !49, !alias.scope !172
  %62 = getelementptr inbounds i32, i32* %60, i64 4, !dbg !167
  %63 = bitcast i32* %62 to <4 x i32>*, !dbg !167
  %wide.load72 = load <4 x i32>, <4 x i32>* %63, align 4, !dbg !167, !tbaa !49, !alias.scope !172
  %64 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx66, !dbg !169
  %65 = bitcast i32* %64 to <4 x i32>*, !dbg !170
  store <4 x i32> %wide.load71, <4 x i32>* %65, align 4, !dbg !170, !tbaa !49, !alias.scope !175, !noalias !172
  %66 = getelementptr inbounds i32, i32* %64, i64 4, !dbg !170
  %67 = bitcast i32* %66 to <4 x i32>*, !dbg !170
  store <4 x i32> %wide.load72, <4 x i32>* %67, align 4, !dbg !170, !tbaa !49, !alias.scope !175, !noalias !172
  %index.next55 = or i64 %index54, 8
  %offset.idx61.1 = add i64 %index.next55, %47
  %offset.idx66.1 = add i64 %index.next55, %46
  %68 = getelementptr inbounds i32, i32* %data, i64 %offset.idx61.1, !dbg !167
  %69 = bitcast i32* %68 to <4 x i32>*, !dbg !167
  %wide.load71.1 = load <4 x i32>, <4 x i32>* %69, align 4, !dbg !167, !tbaa !49, !alias.scope !172
  %70 = getelementptr inbounds i32, i32* %68, i64 4, !dbg !167
  %71 = bitcast i32* %70 to <4 x i32>*, !dbg !167
  %wide.load72.1 = load <4 x i32>, <4 x i32>* %71, align 4, !dbg !167, !tbaa !49, !alias.scope !172
  %72 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx66.1, !dbg !169
  %73 = bitcast i32* %72 to <4 x i32>*, !dbg !170
  store <4 x i32> %wide.load71.1, <4 x i32>* %73, align 4, !dbg !170, !tbaa !49, !alias.scope !175, !noalias !172
  %74 = getelementptr inbounds i32, i32* %72, i64 4, !dbg !170
  %75 = bitcast i32* %74 to <4 x i32>*, !dbg !170
  store <4 x i32> %wide.load72.1, <4 x i32>* %75, align 4, !dbg !170, !tbaa !49, !alias.scope !175, !noalias !172
  %index.next55.1 = add i64 %index54, 16
  %niter115.nsub.1 = add i64 %niter115, -2
  %niter115.ncmp.1 = icmp eq i64 %niter115.nsub.1, 0
  br i1 %niter115.ncmp.1, label %middle.block33.unr-lcssa, label %vector.body35, !llvm.loop !177

middle.block33.unr-lcssa:                         ; preds = %vector.body35, %vector.ph51
  %index54.unr = phi i64 [ 0, %vector.ph51 ], [ %index.next55.1, %vector.body35 ]
  %lcmp.mod113 = icmp eq i64 %xtraiter112, 0
  br i1 %lcmp.mod113, label %middle.block33, label %vector.body35.epil

vector.body35.epil:                               ; preds = %middle.block33.unr-lcssa
  %offset.idx61.epil = add i64 %index54.unr, %47
  %offset.idx66.epil = add i64 %index54.unr, %46
  %76 = getelementptr inbounds i32, i32* %data, i64 %offset.idx61.epil, !dbg !167
  %77 = bitcast i32* %76 to <4 x i32>*, !dbg !167
  %wide.load71.epil = load <4 x i32>, <4 x i32>* %77, align 4, !dbg !167, !tbaa !49, !alias.scope !172
  %78 = getelementptr inbounds i32, i32* %76, i64 4, !dbg !167
  %79 = bitcast i32* %78 to <4 x i32>*, !dbg !167
  %wide.load72.epil = load <4 x i32>, <4 x i32>* %79, align 4, !dbg !167, !tbaa !49, !alias.scope !172
  %80 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx66.epil, !dbg !169
  %81 = bitcast i32* %80 to <4 x i32>*, !dbg !170
  store <4 x i32> %wide.load71.epil, <4 x i32>* %81, align 4, !dbg !170, !tbaa !49, !alias.scope !175, !noalias !172
  %82 = getelementptr inbounds i32, i32* %80, i64 4, !dbg !170
  %83 = bitcast i32* %82 to <4 x i32>*, !dbg !170
  store <4 x i32> %wide.load72.epil, <4 x i32>* %83, align 4, !dbg !170, !tbaa !49, !alias.scope !175, !noalias !172
  br label %middle.block33, !dbg !165

middle.block33:                                   ; preds = %middle.block33.unr-lcssa, %vector.body35.epil
  %cmp.n60 = icmp eq i64 %48, %n.vec53, !dbg !165
  br i1 %cmp.n60, label %for.cond.preheader.i, label %while.body28.i.preheader, !dbg !165

while.body18.i:                                   ; preds = %while.body18.i.prol.loopexit, %while.body18.i
  %indvars.iv102.i = phi i64 [ %indvars.iv.next103.i.3, %while.body18.i ], [ %indvars.iv102.i.unr, %while.body18.i.prol.loopexit ]
  %indvars.iv100.i = phi i64 [ %indvars.iv.next101.i.3, %while.body18.i ], [ %indvars.iv100.i.unr, %while.body18.i.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv100.i, metadata !36, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i64 %indvars.iv102.i, metadata !34, metadata !DIExpression()), !dbg !134
  %indvars.iv.next103.i = add nsw i64 %indvars.iv102.i, 1, !dbg !142
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.i, metadata !34, metadata !DIExpression()), !dbg !134
  %arrayidx21.i = getelementptr inbounds i32, i32* %data, i64 %indvars.iv102.i, !dbg !143
  %84 = load i32, i32* %arrayidx21.i, align 4, !dbg !143, !tbaa !49
  %indvars.iv.next101.i = add nsw i64 %indvars.iv100.i, 1, !dbg !144
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.i, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx24.i = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv100.i, !dbg !145
  store i32 %84, i32* %arrayidx24.i, align 4, !dbg !146, !tbaa !49
  %indvars.iv.next103.i.1 = add nsw i64 %indvars.iv102.i, 2, !dbg !142
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.i.1, metadata !34, metadata !DIExpression()), !dbg !134
  %arrayidx21.i.1 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next103.i, !dbg !143
  %85 = load i32, i32* %arrayidx21.i.1, align 4, !dbg !143, !tbaa !49
  %indvars.iv.next101.i.1 = add nsw i64 %indvars.iv100.i, 2, !dbg !144
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.i.1, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx24.i.1 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next101.i, !dbg !145
  store i32 %85, i32* %arrayidx24.i.1, align 4, !dbg !146, !tbaa !49
  %indvars.iv.next103.i.2 = add nsw i64 %indvars.iv102.i, 3, !dbg !142
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.i.2, metadata !34, metadata !DIExpression()), !dbg !134
  %arrayidx21.i.2 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next103.i.1, !dbg !143
  %86 = load i32, i32* %arrayidx21.i.2, align 4, !dbg !143, !tbaa !49
  %indvars.iv.next101.i.2 = add nsw i64 %indvars.iv100.i, 3, !dbg !144
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.i.2, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx24.i.2 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next101.i.1, !dbg !145
  store i32 %86, i32* %arrayidx24.i.2, align 4, !dbg !146, !tbaa !49
  %indvars.iv.next103.i.3 = add nsw i64 %indvars.iv102.i, 4, !dbg !142
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103.i.3, metadata !34, metadata !DIExpression()), !dbg !134
  %arrayidx21.i.3 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next103.i.2, !dbg !143
  %87 = load i32, i32* %arrayidx21.i.3, align 4, !dbg !143, !tbaa !49
  %indvars.iv.next101.i.3 = add nsw i64 %indvars.iv100.i, 4, !dbg !144
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101.i.3, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx24.i.3 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next101.i.2, !dbg !145
  store i32 %87, i32* %arrayidx24.i.3, align 4, !dbg !146, !tbaa !49
  %exitcond105.i.3 = icmp eq i64 %indvars.iv.next103.i.3, %wide.trip.count104.i, !dbg !139
  br i1 %exitcond105.i.3, label %while.cond26.preheader.loopexit.i, label %while.body18.i, !dbg !141, !llvm.loop !179

for.cond.preheader.i:                             ; preds = %while.body28.i.prol.loopexit, %while.body28.i, %middle.block33, %while.cond26.preheader.i
  call void @llvm.dbg.value(metadata i32 %left, metadata !37, metadata !DIExpression()), !dbg !180
  %cmp3676.i = icmp sgt i32 %right, %left, !dbg !181
  br i1 %cmp3676.i, label %for.body.preheader.i, label %return, !dbg !182

for.body.preheader.i:                             ; preds = %for.cond.preheader.i
  %88 = sext i32 %left to i64, !dbg !182
  %wide.trip.count.i = sext i32 %right to i64, !dbg !181
  %89 = sub nsw i64 %wide.trip.count.i, %88, !dbg !182
  %min.iters.check76 = icmp ult i64 %89, 8, !dbg !182
  br i1 %min.iters.check76, label %for.body.i.preheader, label %vector.memcheck90, !dbg !182

for.body.i.preheader:                             ; preds = %middle.block73, %vector.memcheck90, %for.body.preheader.i
  %indvars.iv.i.ph = phi i64 [ %88, %vector.memcheck90 ], [ %88, %for.body.preheader.i ], [ %ind.end97, %middle.block73 ]
  %90 = sub nsw i64 %wide.trip.count.i, %indvars.iv.i.ph, !dbg !182
  %91 = xor i64 %indvars.iv.i.ph, -1, !dbg !182
  %92 = add nsw i64 %91, %wide.trip.count.i, !dbg !182
  %xtraiter = and i64 %90, 3, !dbg !182
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !182
  br i1 %lcmp.mod, label %for.body.i.prol.loopexit, label %for.body.i.prol, !dbg !182

for.body.i.prol:                                  ; preds = %for.body.i.preheader, %for.body.i.prol
  %indvars.iv.i.prol = phi i64 [ %indvars.iv.next.i.prol, %for.body.i.prol ], [ %indvars.iv.i.ph, %for.body.i.preheader ]
  %prol.iter = phi i64 [ %prol.iter.sub, %for.body.i.prol ], [ %xtraiter, %for.body.i.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i.prol, metadata !37, metadata !DIExpression()), !dbg !180
  %arrayidx38.i.prol = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.i.prol, !dbg !183
  %93 = load i32, i32* %arrayidx38.i.prol, align 4, !dbg !183, !tbaa !49
  %arrayidx40.i.prol = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.i.prol, !dbg !184
  store i32 %93, i32* %arrayidx40.i.prol, align 4, !dbg !185, !tbaa !49
  %indvars.iv.next.i.prol = add nsw i64 %indvars.iv.i.prol, 1, !dbg !186
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.prol, metadata !37, metadata !DIExpression()), !dbg !180
  %prol.iter.sub = add i64 %prol.iter, -1, !dbg !182
  %prol.iter.cmp = icmp eq i64 %prol.iter.sub, 0, !dbg !182
  br i1 %prol.iter.cmp, label %for.body.i.prol.loopexit, label %for.body.i.prol, !dbg !182, !llvm.loop !187

for.body.i.prol.loopexit:                         ; preds = %for.body.i.prol, %for.body.i.preheader
  %indvars.iv.i.unr = phi i64 [ %indvars.iv.i.ph, %for.body.i.preheader ], [ %indvars.iv.next.i.prol, %for.body.i.prol ]
  %94 = icmp ult i64 %92, 3, !dbg !182
  br i1 %94, label %return, label %for.body.i, !dbg !182

vector.memcheck90:                                ; preds = %for.body.preheader.i
  %scevgep78 = getelementptr i32, i32* %data, i64 %88, !dbg !182
  %scevgep80 = getelementptr i32, i32* %data, i64 %wide.trip.count.i, !dbg !182
  %scevgep82 = getelementptr i32, i32* %temp, i64 %88, !dbg !182
  %scevgep84 = getelementptr i32, i32* %temp, i64 %wide.trip.count.i, !dbg !182
  %bound086 = icmp ult i32* %scevgep78, %scevgep84, !dbg !182
  %bound187 = icmp ult i32* %scevgep82, %scevgep80, !dbg !182
  %found.conflict88 = and i1 %bound086, %bound187, !dbg !182
  br i1 %found.conflict88, label %for.body.i.preheader, label %vector.ph91, !dbg !182

vector.ph91:                                      ; preds = %vector.memcheck90
  %n.vec93 = and i64 %89, -8, !dbg !182
  %ind.end97 = add nsw i64 %n.vec93, %88, !dbg !182
  %95 = add nsw i64 %n.vec93, -8, !dbg !182
  %96 = lshr exact i64 %95, 3, !dbg !182
  %97 = add nuw nsw i64 %96, 1, !dbg !182
  %xtraiter107 = and i64 %97, 3, !dbg !182
  %98 = icmp ult i64 %95, 24, !dbg !182
  br i1 %98, label %middle.block73.unr-lcssa, label %vector.ph91.new, !dbg !182

vector.ph91.new:                                  ; preds = %vector.ph91
  %unroll_iter = sub nsw i64 %97, %xtraiter107, !dbg !182
  br label %vector.body75, !dbg !182

vector.body75:                                    ; preds = %vector.body75, %vector.ph91.new
  %index94 = phi i64 [ 0, %vector.ph91.new ], [ %index.next95.3, %vector.body75 ]
  %niter = phi i64 [ %unroll_iter, %vector.ph91.new ], [ %niter.nsub.3, %vector.body75 ]
  %offset.idx99 = add i64 %index94, %88
  %99 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx99, !dbg !183
  %100 = bitcast i32* %99 to <4 x i32>*, !dbg !183
  %wide.load104 = load <4 x i32>, <4 x i32>* %100, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %101 = getelementptr inbounds i32, i32* %99, i64 4, !dbg !183
  %102 = bitcast i32* %101 to <4 x i32>*, !dbg !183
  %wide.load105 = load <4 x i32>, <4 x i32>* %102, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %103 = getelementptr inbounds i32, i32* %data, i64 %offset.idx99, !dbg !184
  %104 = bitcast i32* %103 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load104, <4 x i32>* %104, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %105 = getelementptr inbounds i32, i32* %103, i64 4, !dbg !185
  %106 = bitcast i32* %105 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load105, <4 x i32>* %106, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %index.next95 = or i64 %index94, 8
  %offset.idx99.1 = add i64 %index.next95, %88
  %107 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx99.1, !dbg !183
  %108 = bitcast i32* %107 to <4 x i32>*, !dbg !183
  %wide.load104.1 = load <4 x i32>, <4 x i32>* %108, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %109 = getelementptr inbounds i32, i32* %107, i64 4, !dbg !183
  %110 = bitcast i32* %109 to <4 x i32>*, !dbg !183
  %wide.load105.1 = load <4 x i32>, <4 x i32>* %110, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %111 = getelementptr inbounds i32, i32* %data, i64 %offset.idx99.1, !dbg !184
  %112 = bitcast i32* %111 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load104.1, <4 x i32>* %112, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %113 = getelementptr inbounds i32, i32* %111, i64 4, !dbg !185
  %114 = bitcast i32* %113 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load105.1, <4 x i32>* %114, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %index.next95.1 = or i64 %index94, 16
  %offset.idx99.2 = add i64 %index.next95.1, %88
  %115 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx99.2, !dbg !183
  %116 = bitcast i32* %115 to <4 x i32>*, !dbg !183
  %wide.load104.2 = load <4 x i32>, <4 x i32>* %116, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %117 = getelementptr inbounds i32, i32* %115, i64 4, !dbg !183
  %118 = bitcast i32* %117 to <4 x i32>*, !dbg !183
  %wide.load105.2 = load <4 x i32>, <4 x i32>* %118, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %119 = getelementptr inbounds i32, i32* %data, i64 %offset.idx99.2, !dbg !184
  %120 = bitcast i32* %119 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load104.2, <4 x i32>* %120, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %121 = getelementptr inbounds i32, i32* %119, i64 4, !dbg !185
  %122 = bitcast i32* %121 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load105.2, <4 x i32>* %122, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %index.next95.2 = or i64 %index94, 24
  %offset.idx99.3 = add i64 %index.next95.2, %88
  %123 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx99.3, !dbg !183
  %124 = bitcast i32* %123 to <4 x i32>*, !dbg !183
  %wide.load104.3 = load <4 x i32>, <4 x i32>* %124, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %125 = getelementptr inbounds i32, i32* %123, i64 4, !dbg !183
  %126 = bitcast i32* %125 to <4 x i32>*, !dbg !183
  %wide.load105.3 = load <4 x i32>, <4 x i32>* %126, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %127 = getelementptr inbounds i32, i32* %data, i64 %offset.idx99.3, !dbg !184
  %128 = bitcast i32* %127 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load104.3, <4 x i32>* %128, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %129 = getelementptr inbounds i32, i32* %127, i64 4, !dbg !185
  %130 = bitcast i32* %129 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load105.3, <4 x i32>* %130, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %index.next95.3 = add i64 %index94, 32
  %niter.nsub.3 = add i64 %niter, -4
  %niter.ncmp.3 = icmp eq i64 %niter.nsub.3, 0
  br i1 %niter.ncmp.3, label %middle.block73.unr-lcssa, label %vector.body75, !llvm.loop !193

middle.block73.unr-lcssa:                         ; preds = %vector.body75, %vector.ph91
  %index94.unr = phi i64 [ 0, %vector.ph91 ], [ %index.next95.3, %vector.body75 ]
  %lcmp.mod108 = icmp eq i64 %xtraiter107, 0
  br i1 %lcmp.mod108, label %middle.block73, label %vector.body75.epil

vector.body75.epil:                               ; preds = %middle.block73.unr-lcssa, %vector.body75.epil
  %index94.epil = phi i64 [ %index.next95.epil, %vector.body75.epil ], [ %index94.unr, %middle.block73.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.sub, %vector.body75.epil ], [ %xtraiter107, %middle.block73.unr-lcssa ]
  %offset.idx99.epil = add i64 %index94.epil, %88
  %131 = getelementptr inbounds i32, i32* %temp, i64 %offset.idx99.epil, !dbg !183
  %132 = bitcast i32* %131 to <4 x i32>*, !dbg !183
  %wide.load104.epil = load <4 x i32>, <4 x i32>* %132, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %133 = getelementptr inbounds i32, i32* %131, i64 4, !dbg !183
  %134 = bitcast i32* %133 to <4 x i32>*, !dbg !183
  %wide.load105.epil = load <4 x i32>, <4 x i32>* %134, align 4, !dbg !183, !tbaa !49, !alias.scope !188
  %135 = getelementptr inbounds i32, i32* %data, i64 %offset.idx99.epil, !dbg !184
  %136 = bitcast i32* %135 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load104.epil, <4 x i32>* %136, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %137 = getelementptr inbounds i32, i32* %135, i64 4, !dbg !185
  %138 = bitcast i32* %137 to <4 x i32>*, !dbg !185
  store <4 x i32> %wide.load105.epil, <4 x i32>* %138, align 4, !dbg !185, !tbaa !49, !alias.scope !191, !noalias !188
  %index.next95.epil = add i64 %index94.epil, 8
  %epil.iter.sub = add i64 %epil.iter, -1
  %epil.iter.cmp = icmp eq i64 %epil.iter.sub, 0
  br i1 %epil.iter.cmp, label %middle.block73, label %vector.body75.epil, !llvm.loop !195

middle.block73:                                   ; preds = %vector.body75.epil, %middle.block73.unr-lcssa
  %cmp.n98 = icmp eq i64 %89, %n.vec93, !dbg !182
  br i1 %cmp.n98, label %return, label %for.body.i.preheader, !dbg !182

while.body28.i:                                   ; preds = %while.body28.i.prol.loopexit, %while.body28.i
  %indvars.iv95.i = phi i64 [ %indvars.iv.next96.i.3, %while.body28.i ], [ %indvars.iv95.i.unr, %while.body28.i.prol.loopexit ]
  %indvars.iv93.i = phi i64 [ %indvars.iv.next94.i.3, %while.body28.i ], [ %indvars.iv93.i.unr, %while.body28.i.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv93.i, metadata !36, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.value(metadata i64 %indvars.iv95.i, metadata !35, metadata !DIExpression()), !dbg !134
  %indvars.iv.next96.i = add nsw i64 %indvars.iv95.i, 1, !dbg !166
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.i, metadata !35, metadata !DIExpression()), !dbg !134
  %arrayidx31.i = getelementptr inbounds i32, i32* %data, i64 %indvars.iv95.i, !dbg !167
  %139 = load i32, i32* %arrayidx31.i, align 4, !dbg !167, !tbaa !49
  %indvars.iv.next94.i = add nsw i64 %indvars.iv93.i, 1, !dbg !168
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.i, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx34.i = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv93.i, !dbg !169
  store i32 %139, i32* %arrayidx34.i, align 4, !dbg !170, !tbaa !49
  %indvars.iv.next96.i.1 = add nsw i64 %indvars.iv95.i, 2, !dbg !166
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.i.1, metadata !35, metadata !DIExpression()), !dbg !134
  %arrayidx31.i.1 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next96.i, !dbg !167
  %140 = load i32, i32* %arrayidx31.i.1, align 4, !dbg !167, !tbaa !49
  %indvars.iv.next94.i.1 = add nsw i64 %indvars.iv93.i, 2, !dbg !168
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.i.1, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx34.i.1 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next94.i, !dbg !169
  store i32 %140, i32* %arrayidx34.i.1, align 4, !dbg !170, !tbaa !49
  %indvars.iv.next96.i.2 = add nsw i64 %indvars.iv95.i, 3, !dbg !166
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.i.2, metadata !35, metadata !DIExpression()), !dbg !134
  %arrayidx31.i.2 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next96.i.1, !dbg !167
  %141 = load i32, i32* %arrayidx31.i.2, align 4, !dbg !167, !tbaa !49
  %indvars.iv.next94.i.2 = add nsw i64 %indvars.iv93.i, 3, !dbg !168
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.i.2, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx34.i.2 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next94.i.1, !dbg !169
  store i32 %141, i32* %arrayidx34.i.2, align 4, !dbg !170, !tbaa !49
  %indvars.iv.next96.i.3 = add nsw i64 %indvars.iv95.i, 4, !dbg !166
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96.i.3, metadata !35, metadata !DIExpression()), !dbg !134
  %arrayidx31.i.3 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next96.i.2, !dbg !167
  %142 = load i32, i32* %arrayidx31.i.3, align 4, !dbg !167, !tbaa !49
  %indvars.iv.next94.i.3 = add nsw i64 %indvars.iv93.i, 4, !dbg !168
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94.i.3, metadata !36, metadata !DIExpression()), !dbg !134
  %arrayidx34.i.3 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next94.i.2, !dbg !169
  store i32 %142, i32* %arrayidx34.i.3, align 4, !dbg !170, !tbaa !49
  %exitcond98.i.3 = icmp eq i64 %indvars.iv.next96.i.3, %wide.trip.count97.i, !dbg !164
  br i1 %exitcond98.i.3, label %for.cond.preheader.i, label %while.body28.i, !dbg !165, !llvm.loop !196

for.body.i:                                       ; preds = %for.body.i.prol.loopexit, %for.body.i
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i.3, %for.body.i ], [ %indvars.iv.i.unr, %for.body.i.prol.loopexit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !37, metadata !DIExpression()), !dbg !180
  %arrayidx38.i = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.i, !dbg !183
  %143 = load i32, i32* %arrayidx38.i, align 4, !dbg !183, !tbaa !49
  %arrayidx40.i = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.i, !dbg !184
  store i32 %143, i32* %arrayidx40.i, align 4, !dbg !185, !tbaa !49
  %indvars.iv.next.i = add nsw i64 %indvars.iv.i, 1, !dbg !186
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i, metadata !37, metadata !DIExpression()), !dbg !180
  %arrayidx38.i.1 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next.i, !dbg !183
  %144 = load i32, i32* %arrayidx38.i.1, align 4, !dbg !183, !tbaa !49
  %arrayidx40.i.1 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next.i, !dbg !184
  store i32 %144, i32* %arrayidx40.i.1, align 4, !dbg !185, !tbaa !49
  %indvars.iv.next.i.1 = add nsw i64 %indvars.iv.i, 2, !dbg !186
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.1, metadata !37, metadata !DIExpression()), !dbg !180
  %arrayidx38.i.2 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next.i.1, !dbg !183
  %145 = load i32, i32* %arrayidx38.i.2, align 4, !dbg !183, !tbaa !49
  %arrayidx40.i.2 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next.i.1, !dbg !184
  store i32 %145, i32* %arrayidx40.i.2, align 4, !dbg !185, !tbaa !49
  %indvars.iv.next.i.2 = add nsw i64 %indvars.iv.i, 3, !dbg !186
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.2, metadata !37, metadata !DIExpression()), !dbg !180
  %arrayidx38.i.3 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv.next.i.2, !dbg !183
  %146 = load i32, i32* %arrayidx38.i.3, align 4, !dbg !183, !tbaa !49
  %arrayidx40.i.3 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv.next.i.2, !dbg !184
  store i32 %146, i32* %arrayidx40.i.3, align 4, !dbg !185, !tbaa !49
  %indvars.iv.next.i.3 = add nsw i64 %indvars.iv.i, 4, !dbg !186
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.3, metadata !37, metadata !DIExpression()), !dbg !180
  %exitcond.i.3 = icmp eq i64 %indvars.iv.next.i.3, %wide.trip.count.i, !dbg !181
  br i1 %exitcond.i.3, label %return, label %for.body.i, !dbg !182, !llvm.loop !197

return:                                           ; preds = %for.body.i.prol.loopexit, %for.body.i, %middle.block73, %for.cond.preheader.i, %entry
  ret void, !dbg !198
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !199 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !205, metadata !DIExpression()), !dbg !212
  call void @llvm.dbg.value(metadata i8** %argv, metadata !206, metadata !DIExpression()), !dbg !212
  %cmp = icmp slt i32 %argc, 2, !dbg !213
  br i1 %cmp, label %return, label %if.end, !dbg !215

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !216
  call void @llvm.dbg.value(metadata i32 %sub, metadata !207, metadata !DIExpression()), !dbg !212
  %conv = sext i32 %sub to i64, !dbg !217
  %mul = shl nuw nsw i64 %conv, 2, !dbg !218
  %call = tail call i8* @malloc(i64 %mul), !dbg !219
  %0 = bitcast i8* %call to i32*, !dbg !220
  call void @llvm.dbg.value(metadata i32* %0, metadata !208, metadata !DIExpression()), !dbg !212
  %tobool = icmp eq i8* %call, null, !dbg !221
  br i1 %tobool, label %return, label %if.end2, !dbg !223

if.end2:                                          ; preds = %if.end
  %call5 = tail call i8* @malloc(i64 %mul), !dbg !224
  %1 = bitcast i8* %call5 to i32*, !dbg !225
  call void @llvm.dbg.value(metadata i32* %1, metadata !209, metadata !DIExpression()), !dbg !212
  %tobool6 = icmp eq i8* %call5, null, !dbg !226
  br i1 %tobool6, label %if.then7, label %for.body.preheader, !dbg !228

for.body.preheader:                               ; preds = %if.end2
  call void @llvm.dbg.value(metadata i32 0, metadata !210, metadata !DIExpression()), !dbg !229
  %wide.trip.count = zext i32 %sub to i64, !dbg !230
  br label %for.body, !dbg !232

if.then7:                                         ; preds = %if.end2
  tail call void @free(i8* nonnull %call), !dbg !233
  br label %return, !dbg !235

for.cond.cleanup:                                 ; preds = %for.body
  tail call void @merge_sort(i32* nonnull %0, i32* nonnull %1, i32 0, i32 %sub), !dbg !236
  %2 = load i32, i32* %0, align 4, !dbg !237, !tbaa !49
  store i32 %2, i32* @result, align 4, !dbg !238, !tbaa !49
  tail call void @free(i8* %call5), !dbg !239
  tail call void @free(i8* nonnull %call), !dbg !240
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !241
  br label %return, !dbg !242

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !210, metadata !DIExpression()), !dbg !229
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !243
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !245
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !245, !tbaa !246
  %call11 = tail call i32 @atoi(i8* %3), !dbg !248
  %arrayidx13 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !249
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !250, !tbaa !49
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !210, metadata !DIExpression()), !dbg !229
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !230
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !232, !llvm.loop !251

return:                                           ; preds = %if.end, %for.cond.cleanup, %if.then7, %entry
  %retval.2 = phi i32 [ 1, %entry ], [ 1, %if.end ], [ 0, %for.cond.cleanup ], [ 1, %if.then7 ], !dbg !212
  ret i32 %retval.2, !dbg !253
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !9 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nofree nounwind readonly
declare !dbg !14 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !14}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "free", scope: !10, file: !10, line: 19, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{null, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!14 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !15, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "merge", scope: !10, file: !10, line: 21, type: !26, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !6, !7, !7, !7}
!28 = !{!29, !30, !31, !32, !33, !34, !35, !36, !37}
!29 = !DILocalVariable(name: "data", arg: 1, scope: !25, file: !10, line: 21, type: !6)
!30 = !DILocalVariable(name: "temp", arg: 2, scope: !25, file: !10, line: 21, type: !6)
!31 = !DILocalVariable(name: "left", arg: 3, scope: !25, file: !10, line: 21, type: !7)
!32 = !DILocalVariable(name: "mid", arg: 4, scope: !25, file: !10, line: 21, type: !7)
!33 = !DILocalVariable(name: "right", arg: 5, scope: !25, file: !10, line: 21, type: !7)
!34 = !DILocalVariable(name: "i", scope: !25, file: !10, line: 22, type: !7)
!35 = !DILocalVariable(name: "j", scope: !25, file: !10, line: 23, type: !7)
!36 = !DILocalVariable(name: "k", scope: !25, file: !10, line: 24, type: !7)
!37 = !DILocalVariable(name: "l", scope: !38, file: !10, line: 42, type: !7)
!38 = distinct !DILexicalBlock(scope: !25, file: !10, line: 42, column: 5)
!39 = !DILocation(line: 0, scope: !25)
!40 = !DILocation(line: 26, column: 14, scope: !25)
!41 = !DILocation(line: 26, column: 20, scope: !25)
!42 = !DILocation(line: 26, column: 5, scope: !25)
!43 = !DILocation(line: 34, column: 14, scope: !25)
!44 = !DILocation(line: 23, column: 9, scope: !25)
!45 = !DILocation(line: 34, column: 5, scope: !25)
!46 = !DILocation(line: 35, column: 27, scope: !47)
!47 = distinct !DILexicalBlock(scope: !25, file: !10, line: 34, column: 21)
!48 = !DILocation(line: 35, column: 21, scope: !47)
!49 = !{!50, !50, i64 0}
!50 = !{!"int", !51, i64 0}
!51 = !{!"omnipotent char", !52, i64 0}
!52 = !{!"Simple C/C++ TBAA"}
!53 = !DILocation(line: 35, column: 15, scope: !47)
!54 = !DILocation(line: 35, column: 9, scope: !47)
!55 = !DILocation(line: 35, column: 19, scope: !47)
!56 = distinct !{!56, !57}
!57 = !{!"llvm.loop.unroll.disable"}
!58 = !{!59}
!59 = distinct !{!59, !60}
!60 = distinct !{!60, !"LVerDomain"}
!61 = !{!62}
!62 = distinct !{!62, !60}
!63 = distinct !{!63, !45, !64, !65}
!64 = !DILocation(line: 36, column: 5, scope: !25)
!65 = !{!"llvm.loop.isvectorized", i32 1}
!66 = !DILocation(line: 27, column: 13, scope: !67)
!67 = distinct !DILexicalBlock(scope: !68, file: !10, line: 27, column: 13)
!68 = distinct !DILexicalBlock(scope: !25, file: !10, line: 26, column: 34)
!69 = !DILocation(line: 27, column: 24, scope: !67)
!70 = !DILocation(line: 27, column: 21, scope: !67)
!71 = !DILocation(line: 27, column: 13, scope: !68)
!72 = !DILocation(line: 30, column: 13, scope: !73)
!73 = distinct !DILexicalBlock(scope: !67, file: !10, line: 29, column: 16)
!74 = !DILocation(line: 30, column: 23, scope: !73)
!75 = !DILocation(line: 0, scope: !67)
!76 = distinct !{!76, !42, !77}
!77 = !DILocation(line: 32, column: 5, scope: !25)
!78 = !DILocation(line: 38, column: 14, scope: !25)
!79 = !DILocation(line: 38, column: 5, scope: !25)
!80 = !DILocation(line: 39, column: 27, scope: !81)
!81 = distinct !DILexicalBlock(scope: !25, file: !10, line: 38, column: 23)
!82 = !DILocation(line: 39, column: 21, scope: !81)
!83 = !DILocation(line: 39, column: 15, scope: !81)
!84 = !DILocation(line: 39, column: 9, scope: !81)
!85 = !DILocation(line: 39, column: 19, scope: !81)
!86 = distinct !{!86, !57}
!87 = !{!88}
!88 = distinct !{!88, !89}
!89 = distinct !{!89, !"LVerDomain"}
!90 = !{!91}
!91 = distinct !{!91, !89}
!92 = distinct !{!92, !79, !93, !65}
!93 = !DILocation(line: 40, column: 5, scope: !25)
!94 = distinct !{!94, !45, !64, !65}
!95 = !DILocation(line: 0, scope: !38)
!96 = !DILocation(line: 42, column: 26, scope: !97)
!97 = distinct !DILexicalBlock(scope: !38, file: !10, line: 42, column: 5)
!98 = !DILocation(line: 42, column: 5, scope: !38)
!99 = !DILocation(line: 43, column: 19, scope: !100)
!100 = distinct !DILexicalBlock(scope: !97, file: !10, line: 42, column: 40)
!101 = !DILocation(line: 43, column: 9, scope: !100)
!102 = !DILocation(line: 43, column: 17, scope: !100)
!103 = !DILocation(line: 42, column: 35, scope: !97)
!104 = distinct !{!104, !57}
!105 = !{!106}
!106 = distinct !{!106, !107}
!107 = distinct !{!107, !"LVerDomain"}
!108 = !{!109}
!109 = distinct !{!109, !107}
!110 = distinct !{!110, !98, !111, !65}
!111 = !DILocation(line: 44, column: 5, scope: !38)
!112 = distinct !{!112, !57}
!113 = distinct !{!113, !79, !93, !65}
!114 = !DILocation(line: 45, column: 1, scope: !25)
!115 = distinct !{!115, !98, !111, !65}
!116 = distinct !DISubprogram(name: "merge_sort", scope: !10, file: !10, line: 47, type: !117, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !119)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !6, !6, !7, !7}
!119 = !{!120, !121, !122, !123, !124}
!120 = !DILocalVariable(name: "data", arg: 1, scope: !116, file: !10, line: 47, type: !6)
!121 = !DILocalVariable(name: "temp", arg: 2, scope: !116, file: !10, line: 47, type: !6)
!122 = !DILocalVariable(name: "left", arg: 3, scope: !116, file: !10, line: 47, type: !7)
!123 = !DILocalVariable(name: "right", arg: 4, scope: !116, file: !10, line: 47, type: !7)
!124 = !DILocalVariable(name: "mid", scope: !116, file: !10, line: 50, type: !7)
!125 = !DILocation(line: 0, scope: !116)
!126 = !DILocation(line: 48, column: 15, scope: !127)
!127 = distinct !DILexicalBlock(scope: !116, file: !10, line: 48, column: 9)
!128 = !DILocation(line: 48, column: 22, scope: !127)
!129 = !DILocation(line: 48, column: 9, scope: !116)
!130 = !DILocation(line: 50, column: 21, scope: !116)
!131 = !DILocation(line: 50, column: 30, scope: !116)
!132 = !DILocation(line: 51, column: 5, scope: !116)
!133 = !DILocation(line: 52, column: 5, scope: !116)
!134 = !DILocation(line: 0, scope: !25, inlinedAt: !135)
!135 = distinct !DILocation(line: 53, column: 5, scope: !116)
!136 = !DILocation(line: 26, column: 14, scope: !25, inlinedAt: !135)
!137 = !DILocation(line: 26, column: 20, scope: !25, inlinedAt: !135)
!138 = !DILocation(line: 26, column: 5, scope: !25, inlinedAt: !135)
!139 = !DILocation(line: 34, column: 14, scope: !25, inlinedAt: !135)
!140 = !DILocation(line: 23, column: 9, scope: !25, inlinedAt: !135)
!141 = !DILocation(line: 34, column: 5, scope: !25, inlinedAt: !135)
!142 = !DILocation(line: 35, column: 27, scope: !47, inlinedAt: !135)
!143 = !DILocation(line: 35, column: 21, scope: !47, inlinedAt: !135)
!144 = !DILocation(line: 35, column: 15, scope: !47, inlinedAt: !135)
!145 = !DILocation(line: 35, column: 9, scope: !47, inlinedAt: !135)
!146 = !DILocation(line: 35, column: 19, scope: !47, inlinedAt: !135)
!147 = distinct !{!147, !57}
!148 = !{!149}
!149 = distinct !{!149, !150}
!150 = distinct !{!150, !"LVerDomain"}
!151 = !{!152}
!152 = distinct !{!152, !150}
!153 = distinct !{!153, !141, !154, !65}
!154 = !DILocation(line: 36, column: 5, scope: !25, inlinedAt: !135)
!155 = !DILocation(line: 27, column: 13, scope: !67, inlinedAt: !135)
!156 = !DILocation(line: 27, column: 24, scope: !67, inlinedAt: !135)
!157 = !DILocation(line: 27, column: 21, scope: !67, inlinedAt: !135)
!158 = !DILocation(line: 27, column: 13, scope: !68, inlinedAt: !135)
!159 = !DILocation(line: 30, column: 13, scope: !73, inlinedAt: !135)
!160 = !DILocation(line: 30, column: 23, scope: !73, inlinedAt: !135)
!161 = !DILocation(line: 0, scope: !67, inlinedAt: !135)
!162 = distinct !{!162, !138, !163}
!163 = !DILocation(line: 32, column: 5, scope: !25, inlinedAt: !135)
!164 = !DILocation(line: 38, column: 14, scope: !25, inlinedAt: !135)
!165 = !DILocation(line: 38, column: 5, scope: !25, inlinedAt: !135)
!166 = !DILocation(line: 39, column: 27, scope: !81, inlinedAt: !135)
!167 = !DILocation(line: 39, column: 21, scope: !81, inlinedAt: !135)
!168 = !DILocation(line: 39, column: 15, scope: !81, inlinedAt: !135)
!169 = !DILocation(line: 39, column: 9, scope: !81, inlinedAt: !135)
!170 = !DILocation(line: 39, column: 19, scope: !81, inlinedAt: !135)
!171 = distinct !{!171, !57}
!172 = !{!173}
!173 = distinct !{!173, !174}
!174 = distinct !{!174, !"LVerDomain"}
!175 = !{!176}
!176 = distinct !{!176, !174}
!177 = distinct !{!177, !165, !178, !65}
!178 = !DILocation(line: 40, column: 5, scope: !25, inlinedAt: !135)
!179 = distinct !{!179, !141, !154, !65}
!180 = !DILocation(line: 0, scope: !38, inlinedAt: !135)
!181 = !DILocation(line: 42, column: 26, scope: !97, inlinedAt: !135)
!182 = !DILocation(line: 42, column: 5, scope: !38, inlinedAt: !135)
!183 = !DILocation(line: 43, column: 19, scope: !100, inlinedAt: !135)
!184 = !DILocation(line: 43, column: 9, scope: !100, inlinedAt: !135)
!185 = !DILocation(line: 43, column: 17, scope: !100, inlinedAt: !135)
!186 = !DILocation(line: 42, column: 35, scope: !97, inlinedAt: !135)
!187 = distinct !{!187, !57}
!188 = !{!189}
!189 = distinct !{!189, !190}
!190 = distinct !{!190, !"LVerDomain"}
!191 = !{!192}
!192 = distinct !{!192, !190}
!193 = distinct !{!193, !182, !194, !65}
!194 = !DILocation(line: 44, column: 5, scope: !38, inlinedAt: !135)
!195 = distinct !{!195, !57}
!196 = distinct !{!196, !165, !178, !65}
!197 = distinct !{!197, !182, !194, !65}
!198 = !DILocation(line: 54, column: 1, scope: !116)
!199 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 56, type: !200, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !204)
!200 = !DISubroutineType(types: !201)
!201 = !{!7, !7, !202}
!202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !203, size: 64)
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!204 = !{!205, !206, !207, !208, !209, !210}
!205 = !DILocalVariable(name: "argc", arg: 1, scope: !199, file: !10, line: 56, type: !7)
!206 = !DILocalVariable(name: "argv", arg: 2, scope: !199, file: !10, line: 56, type: !202)
!207 = !DILocalVariable(name: "n", scope: !199, file: !10, line: 61, type: !7)
!208 = !DILocalVariable(name: "data", scope: !199, file: !10, line: 63, type: !6)
!209 = !DILocalVariable(name: "temp", scope: !199, file: !10, line: 66, type: !6)
!210 = !DILocalVariable(name: "i", scope: !211, file: !10, line: 72, type: !7)
!211 = distinct !DILexicalBlock(scope: !199, file: !10, line: 72, column: 5)
!212 = !DILocation(line: 0, scope: !199)
!213 = !DILocation(line: 57, column: 14, scope: !214)
!214 = distinct !DILexicalBlock(scope: !199, file: !10, line: 57, column: 9)
!215 = !DILocation(line: 57, column: 9, scope: !199)
!216 = !DILocation(line: 61, column: 18, scope: !199)
!217 = !DILocation(line: 63, column: 31, scope: !199)
!218 = !DILocation(line: 63, column: 48, scope: !199)
!219 = !DILocation(line: 63, column: 24, scope: !199)
!220 = !DILocation(line: 63, column: 17, scope: !199)
!221 = !DILocation(line: 64, column: 10, scope: !222)
!222 = distinct !DILexicalBlock(scope: !199, file: !10, line: 64, column: 9)
!223 = !DILocation(line: 64, column: 9, scope: !199)
!224 = !DILocation(line: 66, column: 24, scope: !199)
!225 = !DILocation(line: 66, column: 17, scope: !199)
!226 = !DILocation(line: 67, column: 10, scope: !227)
!227 = distinct !DILexicalBlock(scope: !199, file: !10, line: 67, column: 9)
!228 = !DILocation(line: 67, column: 9, scope: !199)
!229 = !DILocation(line: 0, scope: !211)
!230 = !DILocation(line: 72, column: 23, scope: !231)
!231 = distinct !DILexicalBlock(scope: !211, file: !10, line: 72, column: 5)
!232 = !DILocation(line: 72, column: 5, scope: !211)
!233 = !DILocation(line: 68, column: 9, scope: !234)
!234 = distinct !DILexicalBlock(scope: !227, file: !10, line: 67, column: 16)
!235 = !DILocation(line: 69, column: 9, scope: !234)
!236 = !DILocation(line: 76, column: 5, scope: !199)
!237 = !DILocation(line: 78, column: 14, scope: !199)
!238 = !DILocation(line: 78, column: 12, scope: !199)
!239 = !DILocation(line: 80, column: 5, scope: !199)
!240 = !DILocation(line: 81, column: 5, scope: !199)
!241 = !DILocation(line: 83, column: 5, scope: !199)
!242 = !DILocation(line: 84, column: 5, scope: !199)
!243 = !DILocation(line: 73, column: 31, scope: !244)
!244 = distinct !DILexicalBlock(scope: !231, file: !10, line: 72, column: 33)
!245 = !DILocation(line: 73, column: 24, scope: !244)
!246 = !{!247, !247, i64 0}
!247 = !{!"any pointer", !51, i64 0}
!248 = !DILocation(line: 73, column: 19, scope: !244)
!249 = !DILocation(line: 73, column: 9, scope: !244)
!250 = !DILocation(line: 73, column: 17, scope: !244)
!251 = distinct !{!251, !232, !252}
!252 = !DILocation(line: 74, column: 5, scope: !211)
!253 = !DILocation(line: 85, column: 1, scope: !199)

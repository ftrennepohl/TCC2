; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/counting_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/counting_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !49
  %cmp = icmp slt i32 %argc, 2, !dbg !50
  br i1 %cmp, label %return, label %if.end, !dbg !52

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !53
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !49
  %conv = sext i32 %sub to i64, !dbg !54
  %mul = shl nuw nsw i64 %conv, 2, !dbg !55
  %call = tail call i8* @malloc(i64 %mul), !dbg !56
  %0 = bitcast i8* %call to i32*, !dbg !57
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !49
  %tobool = icmp eq i8* %call, null, !dbg !58
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !60

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !36, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !49
  %wide.trip.count155 = zext i32 %sub to i64, !dbg !62
  br label %for.body, !dbg !63

for.body:                                         ; preds = %cleanup, %for.body.preheader
  %indvars.iv153 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next154, %cleanup ]
  %max.0140 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %cleanup ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv153, metadata !36, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 %max.0140, metadata !35, metadata !DIExpression()), !dbg !49
  %indvars.iv.next154 = add nuw nsw i64 %indvars.iv153, 1, !dbg !64
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next154, !dbg !65
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !65, !tbaa !66
  %call5 = tail call i32 @atoi(i8* %1), !dbg !70
  call void @llvm.dbg.value(metadata i32 %call5, metadata !38, metadata !DIExpression()), !dbg !71
  %cmp6 = icmp slt i32 %call5, 0, !dbg !72
  br i1 %cmp6, label %cleanup16, label %cleanup, !dbg !63

cleanup:                                          ; preds = %for.body
  %arrayidx11 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv153, !dbg !74
  store i32 %call5, i32* %arrayidx11, align 4, !dbg !75, !tbaa !76
  %cmp12 = icmp sgt i32 %call5, %max.0140, !dbg !78
  %spec.select = select i1 %cmp12, i32 %call5, i32 %max.0140, !dbg !80
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next154, metadata !36, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !35, metadata !DIExpression()), !dbg !49
  %exitcond156 = icmp eq i64 %indvars.iv.next154, %wide.trip.count155, !dbg !62
  br i1 %exitcond156, label %for.end, label %for.body, !dbg !81

cleanup16:                                        ; preds = %for.body
  tail call void @free(i8* nonnull %call), !dbg !82
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !35, metadata !DIExpression()), !dbg !49
  br label %return

for.end:                                          ; preds = %cleanup
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !35, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !35, metadata !DIExpression()), !dbg !49
  %add18 = add i32 %spec.select, 1, !dbg !84
  %conv19 = sext i32 %add18 to i64, !dbg !85
  %mul20 = shl nsw i64 %conv19, 2, !dbg !86
  %call21 = tail call i8* @malloc(i64 %mul20), !dbg !87
  %2 = bitcast i8* %call21 to i32*, !dbg !88
  call void @llvm.dbg.value(metadata i32* %2, metadata !41, metadata !DIExpression()), !dbg !49
  %tobool22 = icmp eq i8* %call21, null, !dbg !89
  br i1 %tobool22, label %if.then23, label %for.cond26.preheader, !dbg !91

for.cond26.preheader:                             ; preds = %for.end
  call void @llvm.dbg.value(metadata i32 0, metadata !42, metadata !DIExpression()), !dbg !92
  %cmp27137 = icmp slt i32 %spec.select, 0, !dbg !93
  br i1 %cmp27137, label %for.body42.preheader, label %for.body30.preheader, !dbg !95

for.body30.preheader:                             ; preds = %for.cond26.preheader
  %3 = zext i32 %spec.select to i64, !dbg !95
  %4 = shl nuw nsw i64 %3, 2, !dbg !95
  %5 = add nuw nsw i64 %4, 4, !dbg !95
  call void @llvm.memset.p0i8.i64(i8* nonnull align 4 %call21, i8 0, i64 %5, i1 false), !dbg !96
  call void @llvm.dbg.value(metadata i32 undef, metadata !42, metadata !DIExpression()), !dbg !92
  br label %for.body42.preheader, !dbg !97

if.then23:                                        ; preds = %for.end
  tail call void @free(i8* nonnull %call), !dbg !99
  br label %return, !dbg !101

for.body42.preheader:                             ; preds = %for.cond26.preheader, %for.body30.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !44, metadata !DIExpression()), !dbg !102
  %6 = add nsw i64 %wide.trip.count155, -1, !dbg !103
  %xtraiter172 = and i64 %wide.trip.count155, 3, !dbg !103
  %7 = icmp ult i64 %6, 3, !dbg !103
  br i1 %7, label %for.cond53.preheader.unr-lcssa, label %for.body42.preheader.new, !dbg !103

for.body42.preheader.new:                         ; preds = %for.body42.preheader
  %unroll_iter175 = sub nsw i64 %wide.trip.count155, %xtraiter172, !dbg !103
  br label %for.body42, !dbg !103

for.cond53.preheader.unr-lcssa:                   ; preds = %for.body42, %for.body42.preheader
  %indvars.iv145.unr = phi i64 [ 0, %for.body42.preheader ], [ %indvars.iv.next146.3, %for.body42 ]
  %lcmp.mod174 = icmp eq i64 %xtraiter172, 0, !dbg !103
  br i1 %lcmp.mod174, label %for.cond53.preheader, label %for.body42.epil, !dbg !103

for.body42.epil:                                  ; preds = %for.cond53.preheader.unr-lcssa, %for.body42.epil
  %indvars.iv145.epil = phi i64 [ %indvars.iv.next146.epil, %for.body42.epil ], [ %indvars.iv145.unr, %for.cond53.preheader.unr-lcssa ]
  %epil.iter173 = phi i64 [ %epil.iter173.sub, %for.body42.epil ], [ %xtraiter172, %for.cond53.preheader.unr-lcssa ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv145.epil, metadata !44, metadata !DIExpression()), !dbg !102
  %arrayidx44.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv145.epil, !dbg !104
  %8 = load i32, i32* %arrayidx44.epil, align 4, !dbg !104, !tbaa !76
  %idxprom45.epil = sext i32 %8 to i64, !dbg !105
  %arrayidx46.epil = getelementptr inbounds i32, i32* %2, i64 %idxprom45.epil, !dbg !105
  %9 = load i32, i32* %arrayidx46.epil, align 4, !dbg !106, !tbaa !76
  %inc47.epil = add nsw i32 %9, 1, !dbg !106
  store i32 %inc47.epil, i32* %arrayidx46.epil, align 4, !dbg !106, !tbaa !76
  %indvars.iv.next146.epil = add nuw nsw i64 %indvars.iv145.epil, 1, !dbg !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next146.epil, metadata !44, metadata !DIExpression()), !dbg !102
  %epil.iter173.sub = add i64 %epil.iter173, -1, !dbg !103
  %epil.iter173.cmp = icmp eq i64 %epil.iter173.sub, 0, !dbg !103
  br i1 %epil.iter173.cmp, label %for.cond53.preheader, label %for.body42.epil, !dbg !103, !llvm.loop !108

for.cond53.preheader:                             ; preds = %for.body42.epil, %for.cond53.preheader.unr-lcssa
  call void @llvm.dbg.value(metadata i32 0, metadata !47, metadata !DIExpression()), !dbg !110
  call void @llvm.dbg.value(metadata i32 0, metadata !46, metadata !DIExpression()), !dbg !49
  br i1 %cmp27137, label %for.cond.cleanup56, label %while.cond.preheader.preheader, !dbg !111

while.cond.preheader.preheader:                   ; preds = %for.cond53.preheader
  %wide.trip.count = zext i32 %add18 to i64, !dbg !112
  br label %while.cond.preheader, !dbg !111

for.body42:                                       ; preds = %for.body42, %for.body42.preheader.new
  %indvars.iv145 = phi i64 [ 0, %for.body42.preheader.new ], [ %indvars.iv.next146.3, %for.body42 ]
  %niter176 = phi i64 [ %unroll_iter175, %for.body42.preheader.new ], [ %niter176.nsub.3, %for.body42 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv145, metadata !44, metadata !DIExpression()), !dbg !102
  %arrayidx44 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv145, !dbg !104
  %10 = load i32, i32* %arrayidx44, align 4, !dbg !104, !tbaa !76
  %idxprom45 = sext i32 %10 to i64, !dbg !105
  %arrayidx46 = getelementptr inbounds i32, i32* %2, i64 %idxprom45, !dbg !105
  %11 = load i32, i32* %arrayidx46, align 4, !dbg !106, !tbaa !76
  %inc47 = add nsw i32 %11, 1, !dbg !106
  store i32 %inc47, i32* %arrayidx46, align 4, !dbg !106, !tbaa !76
  %indvars.iv.next146 = or i64 %indvars.iv145, 1, !dbg !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next146, metadata !44, metadata !DIExpression()), !dbg !102
  %arrayidx44.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next146, !dbg !104
  %12 = load i32, i32* %arrayidx44.1, align 4, !dbg !104, !tbaa !76
  %idxprom45.1 = sext i32 %12 to i64, !dbg !105
  %arrayidx46.1 = getelementptr inbounds i32, i32* %2, i64 %idxprom45.1, !dbg !105
  %13 = load i32, i32* %arrayidx46.1, align 4, !dbg !106, !tbaa !76
  %inc47.1 = add nsw i32 %13, 1, !dbg !106
  store i32 %inc47.1, i32* %arrayidx46.1, align 4, !dbg !106, !tbaa !76
  %indvars.iv.next146.1 = or i64 %indvars.iv145, 2, !dbg !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next146.1, metadata !44, metadata !DIExpression()), !dbg !102
  %arrayidx44.2 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next146.1, !dbg !104
  %14 = load i32, i32* %arrayidx44.2, align 4, !dbg !104, !tbaa !76
  %idxprom45.2 = sext i32 %14 to i64, !dbg !105
  %arrayidx46.2 = getelementptr inbounds i32, i32* %2, i64 %idxprom45.2, !dbg !105
  %15 = load i32, i32* %arrayidx46.2, align 4, !dbg !106, !tbaa !76
  %inc47.2 = add nsw i32 %15, 1, !dbg !106
  store i32 %inc47.2, i32* %arrayidx46.2, align 4, !dbg !106, !tbaa !76
  %indvars.iv.next146.2 = or i64 %indvars.iv145, 3, !dbg !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next146.2, metadata !44, metadata !DIExpression()), !dbg !102
  %arrayidx44.3 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next146.2, !dbg !104
  %16 = load i32, i32* %arrayidx44.3, align 4, !dbg !104, !tbaa !76
  %idxprom45.3 = sext i32 %16 to i64, !dbg !105
  %arrayidx46.3 = getelementptr inbounds i32, i32* %2, i64 %idxprom45.3, !dbg !105
  %17 = load i32, i32* %arrayidx46.3, align 4, !dbg !106, !tbaa !76
  %inc47.3 = add nsw i32 %17, 1, !dbg !106
  store i32 %inc47.3, i32* %arrayidx46.3, align 4, !dbg !106, !tbaa !76
  %indvars.iv.next146.3 = add nuw nsw i64 %indvars.iv145, 4, !dbg !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next146.3, metadata !44, metadata !DIExpression()), !dbg !102
  %niter176.nsub.3 = add i64 %niter176, -4, !dbg !103
  %niter176.ncmp.3 = icmp eq i64 %niter176.nsub.3, 0, !dbg !103
  br i1 %niter176.ncmp.3, label %for.cond53.preheader.unr-lcssa, label %for.body42, !dbg !103, !llvm.loop !114

while.cond.preheader:                             ; preds = %for.inc67, %while.cond.preheader.preheader
  %indvars.iv143 = phi i64 [ 0, %while.cond.preheader.preheader ], [ %indvars.iv.next144, %for.inc67 ]
  %idx.0133 = phi i32 [ 0, %while.cond.preheader.preheader ], [ %idx.1.lcssa, %for.inc67 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv143, metadata !47, metadata !DIExpression()), !dbg !110
  call void @llvm.dbg.value(metadata i32 %idx.0133, metadata !46, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 %idx.0133, metadata !46, metadata !DIExpression()), !dbg !49
  %arrayidx59 = getelementptr inbounds i32, i32* %2, i64 %indvars.iv143, !dbg !116
  %18 = load i32, i32* %arrayidx59, align 4, !dbg !116, !tbaa !76
  %cmp60130 = icmp sgt i32 %18, 0, !dbg !118
  br i1 %cmp60130, label %while.body.preheader, label %for.inc67, !dbg !119

while.body.preheader:                             ; preds = %while.cond.preheader
  %19 = sext i32 %idx.0133 to i64, !dbg !119
  %20 = trunc i64 %indvars.iv143 to i32, !dbg !120
  %21 = add i32 %18, -1, !dbg !119
  %22 = zext i32 %21 to i64, !dbg !119
  %23 = add nuw nsw i64 %22, 1, !dbg !119
  %min.iters.check = icmp ult i32 %21, 7, !dbg !119
  br i1 %min.iters.check, label %while.body.preheader169, label %vector.ph, !dbg !119

while.body.preheader169:                          ; preds = %middle.block, %while.body.preheader
  %indvars.iv.ph = phi i64 [ %19, %while.body.preheader ], [ %ind.end, %middle.block ]
  %.ph = phi i32 [ %18, %while.body.preheader ], [ %ind.end158, %middle.block ]
  br label %while.body, !dbg !119

vector.ph:                                        ; preds = %while.body.preheader
  %n.vec = and i64 %23, 8589934584, !dbg !119
  %ind.end = add nsw i64 %n.vec, %19, !dbg !119
  %cast.crd = trunc i64 %n.vec to i32, !dbg !119
  %ind.end158 = sub i32 %18, %cast.crd, !dbg !119
  %broadcast.splatinsert165 = insertelement <4 x i32> undef, i32 %20, i32 0, !dbg !119
  %broadcast.splat166 = shufflevector <4 x i32> %broadcast.splatinsert165, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !119
  %broadcast.splatinsert167 = insertelement <4 x i32> undef, i32 %20, i32 0, !dbg !119
  %broadcast.splat168 = shufflevector <4 x i32> %broadcast.splatinsert167, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !119
  %24 = add nsw i64 %n.vec, -8, !dbg !119
  %25 = lshr exact i64 %24, 3, !dbg !119
  %26 = add nuw nsw i64 %25, 1, !dbg !119
  %xtraiter = and i64 %26, 3, !dbg !119
  %27 = icmp ult i64 %24, 24, !dbg !119
  br i1 %27, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !119

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = sub nsw i64 %26, %xtraiter, !dbg !119
  br label %vector.body, !dbg !119

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.3, %vector.body ]
  %niter = phi i64 [ %unroll_iter, %vector.ph.new ], [ %niter.nsub.3, %vector.body ]
  %offset.idx = add i64 %index, %19
  %28 = getelementptr inbounds i32, i32* %0, i64 %offset.idx, !dbg !122
  %29 = bitcast i32* %28 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat166, <4 x i32>* %29, align 4, !dbg !123, !tbaa !76
  %30 = getelementptr inbounds i32, i32* %28, i64 4, !dbg !123
  %31 = bitcast i32* %30 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat168, <4 x i32>* %31, align 4, !dbg !123, !tbaa !76
  %index.next = or i64 %index, 8
  %offset.idx.1 = add i64 %index.next, %19
  %32 = getelementptr inbounds i32, i32* %0, i64 %offset.idx.1, !dbg !122
  %33 = bitcast i32* %32 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat166, <4 x i32>* %33, align 4, !dbg !123, !tbaa !76
  %34 = getelementptr inbounds i32, i32* %32, i64 4, !dbg !123
  %35 = bitcast i32* %34 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat168, <4 x i32>* %35, align 4, !dbg !123, !tbaa !76
  %index.next.1 = or i64 %index, 16
  %offset.idx.2 = add i64 %index.next.1, %19
  %36 = getelementptr inbounds i32, i32* %0, i64 %offset.idx.2, !dbg !122
  %37 = bitcast i32* %36 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat166, <4 x i32>* %37, align 4, !dbg !123, !tbaa !76
  %38 = getelementptr inbounds i32, i32* %36, i64 4, !dbg !123
  %39 = bitcast i32* %38 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat168, <4 x i32>* %39, align 4, !dbg !123, !tbaa !76
  %index.next.2 = or i64 %index, 24
  %offset.idx.3 = add i64 %index.next.2, %19
  %40 = getelementptr inbounds i32, i32* %0, i64 %offset.idx.3, !dbg !122
  %41 = bitcast i32* %40 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat166, <4 x i32>* %41, align 4, !dbg !123, !tbaa !76
  %42 = getelementptr inbounds i32, i32* %40, i64 4, !dbg !123
  %43 = bitcast i32* %42 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat168, <4 x i32>* %43, align 4, !dbg !123, !tbaa !76
  %index.next.3 = add i64 %index, 32
  %niter.nsub.3 = add i64 %niter, -4
  %niter.ncmp.3 = icmp eq i64 %niter.nsub.3, 0
  br i1 %niter.ncmp.3, label %middle.block.unr-lcssa, label %vector.body, !llvm.loop !124

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.3, %vector.body ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod, label %middle.block, label %vector.body.epil

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %index.epil = phi i64 [ %index.next.epil, %vector.body.epil ], [ %index.unr, %middle.block.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.sub, %vector.body.epil ], [ %xtraiter, %middle.block.unr-lcssa ]
  %offset.idx.epil = add i64 %index.epil, %19
  %44 = getelementptr inbounds i32, i32* %0, i64 %offset.idx.epil, !dbg !122
  %45 = bitcast i32* %44 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat166, <4 x i32>* %45, align 4, !dbg !123, !tbaa !76
  %46 = getelementptr inbounds i32, i32* %44, i64 4, !dbg !123
  %47 = bitcast i32* %46 to <4 x i32>*, !dbg !123
  store <4 x i32> %broadcast.splat168, <4 x i32>* %47, align 4, !dbg !123, !tbaa !76
  %index.next.epil = add i64 %index.epil, 8
  %epil.iter.sub = add i64 %epil.iter, -1
  %epil.iter.cmp = icmp eq i64 %epil.iter.sub, 0
  br i1 %epil.iter.cmp, label %middle.block, label %vector.body.epil, !llvm.loop !127

middle.block:                                     ; preds = %vector.body.epil, %middle.block.unr-lcssa
  %cmp.n = icmp eq i64 %23, %n.vec, !dbg !119
  br i1 %cmp.n, label %while.cond.for.inc67_crit_edge, label %while.body.preheader169, !dbg !119

for.cond.cleanup56:                               ; preds = %for.inc67, %for.cond53.preheader
  %48 = load i32, i32* %0, align 4, !dbg !128, !tbaa !76
  store i32 %48, i32* @result, align 4, !dbg !129, !tbaa !76
  tail call void @free(i8* nonnull %call21), !dbg !130
  tail call void @free(i8* %call), !dbg !131
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !132
  br label %return

while.body:                                       ; preds = %while.body.preheader169, %while.body
  %indvars.iv = phi i64 [ %indvars.iv.next, %while.body ], [ %indvars.iv.ph, %while.body.preheader169 ]
  %49 = phi i32 [ %dec, %while.body ], [ %.ph, %while.body.preheader169 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !133
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !46, metadata !DIExpression()), !dbg !49
  %arrayidx64 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !122
  store i32 %20, i32* %arrayidx64, align 4, !dbg !123, !tbaa !76
  %dec = add nsw i32 %49, -1, !dbg !134
  %cmp60 = icmp sgt i32 %49, 1, !dbg !118
  br i1 %cmp60, label %while.body, label %while.cond.for.inc67_crit_edge, !dbg !119, !llvm.loop !135

while.cond.for.inc67_crit_edge:                   ; preds = %while.body, %middle.block
  %indvars.iv.next.lcssa = phi i64 [ %ind.end, %middle.block ], [ %indvars.iv.next, %while.body ], !dbg !133
  %dec.lcssa = phi i32 [ %ind.end158, %middle.block ], [ %dec, %while.body ], !dbg !134
  %50 = trunc i64 %indvars.iv.next.lcssa to i32, !dbg !134
  store i32 %dec.lcssa, i32* %arrayidx59, align 4, !dbg !134, !tbaa !76
  br label %for.inc67, !dbg !119

for.inc67:                                        ; preds = %while.cond.for.inc67_crit_edge, %while.cond.preheader
  %idx.1.lcssa = phi i32 [ %50, %while.cond.for.inc67_crit_edge ], [ %idx.0133, %while.cond.preheader ], !dbg !49
  call void @llvm.dbg.value(metadata i32 %idx.1.lcssa, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next144 = add nuw nsw i64 %indvars.iv143, 1, !dbg !137
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next144, metadata !47, metadata !DIExpression()), !dbg !110
  %exitcond = icmp eq i64 %indvars.iv.next144, %wide.trip.count, !dbg !112
  br i1 %exitcond, label %for.cond.cleanup56, label %while.cond.preheader, !dbg !111, !llvm.loop !138

return:                                           ; preds = %cleanup16, %if.end, %if.then23, %for.cond.cleanup56, %entry
  %retval.6 = phi i32 [ 1, %entry ], [ 1, %if.end ], [ 1, %cleanup16 ], [ 0, %for.cond.cleanup56 ], [ 1, %if.then23 ], !dbg !49
  ret i32 %retval.6, !dbg !140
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

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #6

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind readnone speculatable willreturn }
attributes #5 = { nofree nounwind }
attributes #6 = { argmemonly nounwind willreturn }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 15, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/counting_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 18, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/counting_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 20, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 22, type: !26, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35, !36, !38, !41, !42, !44, !46, !47}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 22, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 22, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 27, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 29, type: !6)
!35 = !DILocalVariable(name: "max", scope: !25, file: !10, line: 32, type: !7)
!36 = !DILocalVariable(name: "i", scope: !37, file: !10, line: 34, type: !7)
!37 = distinct !DILexicalBlock(scope: !25, file: !10, line: 34, column: 5)
!38 = !DILocalVariable(name: "value", scope: !39, file: !10, line: 35, type: !7)
!39 = distinct !DILexicalBlock(scope: !40, file: !10, line: 34, column: 33)
!40 = distinct !DILexicalBlock(scope: !37, file: !10, line: 34, column: 5)
!41 = !DILocalVariable(name: "count", scope: !25, file: !10, line: 44, type: !6)
!42 = !DILocalVariable(name: "i", scope: !43, file: !10, line: 50, type: !7)
!43 = distinct !DILexicalBlock(scope: !25, file: !10, line: 50, column: 5)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 51, type: !7)
!45 = distinct !DILexicalBlock(scope: !25, file: !10, line: 51, column: 5)
!46 = !DILocalVariable(name: "idx", scope: !25, file: !10, line: 53, type: !7)
!47 = !DILocalVariable(name: "i", scope: !48, file: !10, line: 54, type: !7)
!48 = distinct !DILexicalBlock(scope: !25, file: !10, line: 54, column: 5)
!49 = !DILocation(line: 0, scope: !25)
!50 = !DILocation(line: 23, column: 14, scope: !51)
!51 = distinct !DILexicalBlock(scope: !25, file: !10, line: 23, column: 9)
!52 = !DILocation(line: 23, column: 9, scope: !25)
!53 = !DILocation(line: 27, column: 18, scope: !25)
!54 = !DILocation(line: 29, column: 31, scope: !25)
!55 = !DILocation(line: 29, column: 48, scope: !25)
!56 = !DILocation(line: 29, column: 24, scope: !25)
!57 = !DILocation(line: 29, column: 17, scope: !25)
!58 = !DILocation(line: 30, column: 10, scope: !59)
!59 = distinct !DILexicalBlock(scope: !25, file: !10, line: 30, column: 9)
!60 = !DILocation(line: 30, column: 9, scope: !25)
!61 = !DILocation(line: 0, scope: !37)
!62 = !DILocation(line: 34, column: 23, scope: !40)
!63 = !DILocation(line: 36, column: 13, scope: !39)
!64 = !DILocation(line: 35, column: 33, scope: !39)
!65 = !DILocation(line: 35, column: 26, scope: !39)
!66 = !{!67, !67, i64 0}
!67 = !{!"any pointer", !68, i64 0}
!68 = !{!"omnipotent char", !69, i64 0}
!69 = !{!"Simple C/C++ TBAA"}
!70 = !DILocation(line: 35, column: 21, scope: !39)
!71 = !DILocation(line: 0, scope: !39)
!72 = !DILocation(line: 36, column: 19, scope: !73)
!73 = distinct !DILexicalBlock(scope: !39, file: !10, line: 36, column: 13)
!74 = !DILocation(line: 40, column: 9, scope: !39)
!75 = !DILocation(line: 40, column: 17, scope: !39)
!76 = !{!77, !77, i64 0}
!77 = !{!"int", !68, i64 0}
!78 = !DILocation(line: 41, column: 19, scope: !79)
!79 = distinct !DILexicalBlock(scope: !39, file: !10, line: 41, column: 13)
!80 = !DILocation(line: 41, column: 13, scope: !39)
!81 = !DILocation(line: 34, column: 5, scope: !37)
!82 = !DILocation(line: 37, column: 13, scope: !83)
!83 = distinct !DILexicalBlock(scope: !73, file: !10, line: 36, column: 24)
!84 = !DILocation(line: 44, column: 52, scope: !25)
!85 = !DILocation(line: 44, column: 32, scope: !25)
!86 = !DILocation(line: 44, column: 57, scope: !25)
!87 = !DILocation(line: 44, column: 25, scope: !25)
!88 = !DILocation(line: 44, column: 18, scope: !25)
!89 = !DILocation(line: 45, column: 10, scope: !90)
!90 = distinct !DILexicalBlock(scope: !25, file: !10, line: 45, column: 9)
!91 = !DILocation(line: 45, column: 9, scope: !25)
!92 = !DILocation(line: 0, scope: !43)
!93 = !DILocation(line: 50, column: 23, scope: !94)
!94 = distinct !DILexicalBlock(scope: !43, file: !10, line: 50, column: 5)
!95 = !DILocation(line: 50, column: 5, scope: !43)
!96 = !DILocation(line: 50, column: 45, scope: !94)
!97 = !DILocation(line: 51, column: 23, scope: !98)
!98 = distinct !DILexicalBlock(scope: !45, file: !10, line: 51, column: 5)
!99 = !DILocation(line: 46, column: 9, scope: !100)
!100 = distinct !DILexicalBlock(scope: !90, file: !10, line: 45, column: 17)
!101 = !DILocation(line: 47, column: 9, scope: !100)
!102 = !DILocation(line: 0, scope: !45)
!103 = !DILocation(line: 51, column: 5, scope: !45)
!104 = !DILocation(line: 51, column: 39, scope: !98)
!105 = !DILocation(line: 51, column: 33, scope: !98)
!106 = !DILocation(line: 51, column: 47, scope: !98)
!107 = !DILocation(line: 51, column: 28, scope: !98)
!108 = distinct !{!108, !109}
!109 = !{!"llvm.loop.unroll.disable"}
!110 = !DILocation(line: 0, scope: !48)
!111 = !DILocation(line: 54, column: 5, scope: !48)
!112 = !DILocation(line: 54, column: 23, scope: !113)
!113 = distinct !DILexicalBlock(scope: !48, file: !10, line: 54, column: 5)
!114 = distinct !{!114, !103, !115}
!115 = !DILocation(line: 51, column: 47, scope: !45)
!116 = !DILocation(line: 55, column: 16, scope: !117)
!117 = distinct !DILexicalBlock(scope: !113, file: !10, line: 54, column: 36)
!118 = !DILocation(line: 55, column: 25, scope: !117)
!119 = !DILocation(line: 55, column: 9, scope: !117)
!120 = !DILocation(line: 0, scope: !121)
!121 = distinct !DILexicalBlock(scope: !117, file: !10, line: 55, column: 30)
!122 = !DILocation(line: 56, column: 13, scope: !121)
!123 = !DILocation(line: 56, column: 25, scope: !121)
!124 = distinct !{!124, !119, !125, !126}
!125 = !DILocation(line: 58, column: 9, scope: !117)
!126 = !{!"llvm.loop.isvectorized", i32 1}
!127 = distinct !{!127, !109}
!128 = !DILocation(line: 61, column: 14, scope: !25)
!129 = !DILocation(line: 61, column: 12, scope: !25)
!130 = !DILocation(line: 63, column: 5, scope: !25)
!131 = !DILocation(line: 64, column: 5, scope: !25)
!132 = !DILocation(line: 66, column: 5, scope: !25)
!133 = !DILocation(line: 56, column: 21, scope: !121)
!134 = !DILocation(line: 57, column: 21, scope: !121)
!135 = distinct !{!135, !119, !125, !136, !126}
!136 = !{!"llvm.loop.unroll.runtime.disable"}
!137 = !DILocation(line: 54, column: 31, scope: !113)
!138 = distinct !{!138, !111, !139}
!139 = !DILocation(line: 59, column: 5, scope: !48)
!140 = !DILocation(line: 68, column: 1, scope: !25)

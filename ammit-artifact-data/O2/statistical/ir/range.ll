; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !41
  %cmp = icmp slt i32 %argc, 2, !dbg !42
  br i1 %cmp, label %return, label %if.end, !dbg !44

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !45
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !41
  %conv = sext i32 %sub to i64, !dbg !46
  %mul = shl nuw nsw i64 %conv, 2, !dbg !47
  %call = tail call i8* @malloc(i64 %mul), !dbg !48
  %0 = bitcast i8* %call to i32*, !dbg !49
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !41
  %tobool = icmp eq i8* %call, null, !dbg !50
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !52

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()), !dbg !53
  %wide.trip.count77 = zext i32 %sub to i64, !dbg !54
  br label %for.body, !dbg !56

for.cond.cleanup:                                 ; preds = %for.body
  %.pre = load i32, i32* %0, align 4, !dbg !57, !tbaa !58
  call void @llvm.dbg.value(metadata i32 %.pre, metadata !36, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i32 %.pre, metadata !37, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i32 1, metadata !38, metadata !DIExpression()), !dbg !62
  %cmp1268 = icmp sgt i32 %argc, 2, !dbg !63
  br i1 %cmp1268, label %for.body15.preheader, label %for.cond.cleanup14, !dbg !65

for.body15.preheader:                             ; preds = %for.cond.cleanup
  %wide.trip.count = zext i32 %sub to i64, !dbg !63
  %1 = add nsw i64 %wide.trip.count, -1, !dbg !65
  %min.iters.check = icmp ult i64 %1, 8, !dbg !65
  br i1 %min.iters.check, label %for.body15.preheader100, label %vector.ph, !dbg !65

for.body15.preheader100:                          ; preds = %middle.block, %for.body15.preheader
  %indvars.iv.ph = phi i64 [ 1, %for.body15.preheader ], [ %ind.end, %middle.block ]
  %max.070.ph = phi i32 [ %.pre, %for.body15.preheader ], [ %43, %middle.block ]
  %min.069.ph = phi i32 [ %.pre, %for.body15.preheader ], [ %42, %middle.block ]
  br label %for.body15, !dbg !65

vector.ph:                                        ; preds = %for.body15.preheader
  %n.vec = and i64 %1, -8, !dbg !65
  %ind.end = or i64 %n.vec, 1, !dbg !65
  %minmax.ident.splatinsert = insertelement <4 x i32> undef, i32 %.pre, i32 0, !dbg !65
  %minmax.ident.splat = shufflevector <4 x i32> %minmax.ident.splatinsert, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !65
  %minmax.ident.splatinsert89 = insertelement <4 x i32> undef, i32 %.pre, i32 0, !dbg !65
  %minmax.ident.splat90 = shufflevector <4 x i32> %minmax.ident.splatinsert89, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !65
  %2 = add nsw i64 %n.vec, -8, !dbg !65
  %3 = lshr exact i64 %2, 3, !dbg !65
  %4 = add nuw nsw i64 %3, 1, !dbg !65
  %xtraiter = and i64 %4, 1, !dbg !65
  %5 = icmp eq i64 %2, 0, !dbg !65
  br i1 %5, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !65

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = sub nuw nsw i64 %4, %xtraiter, !dbg !65
  br label %vector.body, !dbg !65

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ]
  %vec.phi = phi <4 x i32> [ %minmax.ident.splat, %vector.ph.new ], [ %28, %vector.body ]
  %vec.phi80 = phi <4 x i32> [ %minmax.ident.splat, %vector.ph.new ], [ %29, %vector.body ]
  %vec.phi81 = phi <4 x i32> [ %minmax.ident.splat90, %vector.ph.new ], [ %24, %vector.body ]
  %vec.phi82 = phi <4 x i32> [ %minmax.ident.splat90, %vector.ph.new ], [ %25, %vector.body ]
  %niter = phi i64 [ %unroll_iter, %vector.ph.new ], [ %niter.nsub.1, %vector.body ]
  %offset.idx = or i64 %index, 1
  %6 = getelementptr inbounds i32, i32* %0, i64 %offset.idx, !dbg !66
  %7 = bitcast i32* %6 to <4 x i32>*, !dbg !66
  %wide.load = load <4 x i32>, <4 x i32>* %7, align 4, !dbg !66, !tbaa !58
  %8 = getelementptr inbounds i32, i32* %6, i64 4, !dbg !66
  %9 = bitcast i32* %8 to <4 x i32>*, !dbg !66
  %wide.load83 = load <4 x i32>, <4 x i32>* %9, align 4, !dbg !66, !tbaa !58
  %10 = icmp slt <4 x i32> %wide.load, %vec.phi81, !dbg !69
  %11 = icmp slt <4 x i32> %wide.load83, %vec.phi82, !dbg !69
  %12 = select <4 x i1> %10, <4 x i32> %wide.load, <4 x i32> %vec.phi81, !dbg !70
  %13 = select <4 x i1> %11, <4 x i32> %wide.load83, <4 x i32> %vec.phi82, !dbg !70
  %14 = icmp sgt <4 x i32> %wide.load, %vec.phi, !dbg !71
  %15 = icmp sgt <4 x i32> %wide.load83, %vec.phi80, !dbg !71
  %16 = select <4 x i1> %14, <4 x i32> %wide.load, <4 x i32> %vec.phi, !dbg !73
  %17 = select <4 x i1> %15, <4 x i32> %wide.load83, <4 x i32> %vec.phi80, !dbg !73
  %offset.idx.1 = or i64 %index, 9
  %18 = getelementptr inbounds i32, i32* %0, i64 %offset.idx.1, !dbg !66
  %19 = bitcast i32* %18 to <4 x i32>*, !dbg !66
  %wide.load.1 = load <4 x i32>, <4 x i32>* %19, align 4, !dbg !66, !tbaa !58
  %20 = getelementptr inbounds i32, i32* %18, i64 4, !dbg !66
  %21 = bitcast i32* %20 to <4 x i32>*, !dbg !66
  %wide.load83.1 = load <4 x i32>, <4 x i32>* %21, align 4, !dbg !66, !tbaa !58
  %22 = icmp slt <4 x i32> %wide.load.1, %12, !dbg !69
  %23 = icmp slt <4 x i32> %wide.load83.1, %13, !dbg !69
  %24 = select <4 x i1> %22, <4 x i32> %wide.load.1, <4 x i32> %12, !dbg !70
  %25 = select <4 x i1> %23, <4 x i32> %wide.load83.1, <4 x i32> %13, !dbg !70
  %26 = icmp sgt <4 x i32> %wide.load.1, %16, !dbg !71
  %27 = icmp sgt <4 x i32> %wide.load83.1, %17, !dbg !71
  %28 = select <4 x i1> %26, <4 x i32> %wide.load.1, <4 x i32> %16, !dbg !73
  %29 = select <4 x i1> %27, <4 x i32> %wide.load83.1, <4 x i32> %17, !dbg !73
  %index.next.1 = add i64 %index, 16
  %niter.nsub.1 = add i64 %niter, -2
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0
  br i1 %niter.ncmp.1, label %middle.block.unr-lcssa.loopexit, label %vector.body, !llvm.loop !74

middle.block.unr-lcssa.loopexit:                  ; preds = %vector.body
  %phitmp = or i64 %index.next.1, 1
  br label %middle.block.unr-lcssa

middle.block.unr-lcssa:                           ; preds = %middle.block.unr-lcssa.loopexit, %vector.ph
  %.lcssa103.ph = phi <4 x i32> [ undef, %vector.ph ], [ %24, %middle.block.unr-lcssa.loopexit ]
  %.lcssa102.ph = phi <4 x i32> [ undef, %vector.ph ], [ %25, %middle.block.unr-lcssa.loopexit ]
  %.lcssa101.ph = phi <4 x i32> [ undef, %vector.ph ], [ %28, %middle.block.unr-lcssa.loopexit ]
  %.lcssa.ph = phi <4 x i32> [ undef, %vector.ph ], [ %29, %middle.block.unr-lcssa.loopexit ]
  %index.unr = phi i64 [ 1, %vector.ph ], [ %phitmp, %middle.block.unr-lcssa.loopexit ]
  %vec.phi.unr = phi <4 x i32> [ %minmax.ident.splat, %vector.ph ], [ %28, %middle.block.unr-lcssa.loopexit ]
  %vec.phi80.unr = phi <4 x i32> [ %minmax.ident.splat, %vector.ph ], [ %29, %middle.block.unr-lcssa.loopexit ]
  %vec.phi81.unr = phi <4 x i32> [ %minmax.ident.splat90, %vector.ph ], [ %24, %middle.block.unr-lcssa.loopexit ]
  %vec.phi82.unr = phi <4 x i32> [ %minmax.ident.splat90, %vector.ph ], [ %25, %middle.block.unr-lcssa.loopexit ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod, label %middle.block, label %vector.body.epil

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %30 = getelementptr inbounds i32, i32* %0, i64 %index.unr, !dbg !66
  %31 = bitcast i32* %30 to <4 x i32>*, !dbg !66
  %wide.load.epil = load <4 x i32>, <4 x i32>* %31, align 4, !dbg !66, !tbaa !58
  %32 = getelementptr inbounds i32, i32* %30, i64 4, !dbg !66
  %33 = bitcast i32* %32 to <4 x i32>*, !dbg !66
  %wide.load83.epil = load <4 x i32>, <4 x i32>* %33, align 4, !dbg !66, !tbaa !58
  %34 = icmp sgt <4 x i32> %wide.load83.epil, %vec.phi80.unr, !dbg !71
  %35 = select <4 x i1> %34, <4 x i32> %wide.load83.epil, <4 x i32> %vec.phi80.unr, !dbg !73
  %36 = icmp sgt <4 x i32> %wide.load.epil, %vec.phi.unr, !dbg !71
  %37 = select <4 x i1> %36, <4 x i32> %wide.load.epil, <4 x i32> %vec.phi.unr, !dbg !73
  %38 = icmp slt <4 x i32> %wide.load83.epil, %vec.phi82.unr, !dbg !69
  %39 = select <4 x i1> %38, <4 x i32> %wide.load83.epil, <4 x i32> %vec.phi82.unr, !dbg !70
  %40 = icmp slt <4 x i32> %wide.load.epil, %vec.phi81.unr, !dbg !69
  %41 = select <4 x i1> %40, <4 x i32> %wide.load.epil, <4 x i32> %vec.phi81.unr, !dbg !70
  br label %middle.block, !dbg !65

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %.lcssa103 = phi <4 x i32> [ %.lcssa103.ph, %middle.block.unr-lcssa ], [ %41, %vector.body.epil ], !dbg !70
  %.lcssa102 = phi <4 x i32> [ %.lcssa102.ph, %middle.block.unr-lcssa ], [ %39, %vector.body.epil ], !dbg !70
  %.lcssa101 = phi <4 x i32> [ %.lcssa101.ph, %middle.block.unr-lcssa ], [ %37, %vector.body.epil ], !dbg !73
  %.lcssa = phi <4 x i32> [ %.lcssa.ph, %middle.block.unr-lcssa ], [ %35, %vector.body.epil ], !dbg !73
  %rdx.minmax.cmp91 = icmp slt <4 x i32> %.lcssa103, %.lcssa102, !dbg !65
  %rdx.minmax.select92 = select <4 x i1> %rdx.minmax.cmp91, <4 x i32> %.lcssa103, <4 x i32> %.lcssa102, !dbg !65
  %rdx.shuf93 = shufflevector <4 x i32> %rdx.minmax.select92, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !65
  %rdx.minmax.cmp94 = icmp slt <4 x i32> %rdx.minmax.select92, %rdx.shuf93, !dbg !65
  %rdx.minmax.select95 = select <4 x i1> %rdx.minmax.cmp94, <4 x i32> %rdx.minmax.select92, <4 x i32> %rdx.shuf93, !dbg !65
  %rdx.shuf96 = shufflevector <4 x i32> %rdx.minmax.select95, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !65
  %rdx.minmax.cmp97 = icmp slt <4 x i32> %rdx.minmax.select95, %rdx.shuf96, !dbg !65
  %rdx.minmax.select98 = select <4 x i1> %rdx.minmax.cmp97, <4 x i32> %rdx.minmax.select95, <4 x i32> %rdx.shuf96, !dbg !65
  %42 = extractelement <4 x i32> %rdx.minmax.select98, i32 0, !dbg !65
  %rdx.minmax.cmp = icmp sgt <4 x i32> %.lcssa101, %.lcssa, !dbg !65
  %rdx.minmax.select = select <4 x i1> %rdx.minmax.cmp, <4 x i32> %.lcssa101, <4 x i32> %.lcssa, !dbg !65
  %rdx.shuf = shufflevector <4 x i32> %rdx.minmax.select, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !65
  %rdx.minmax.cmp84 = icmp sgt <4 x i32> %rdx.minmax.select, %rdx.shuf, !dbg !65
  %rdx.minmax.select85 = select <4 x i1> %rdx.minmax.cmp84, <4 x i32> %rdx.minmax.select, <4 x i32> %rdx.shuf, !dbg !65
  %rdx.shuf86 = shufflevector <4 x i32> %rdx.minmax.select85, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !65
  %rdx.minmax.cmp87 = icmp sgt <4 x i32> %rdx.minmax.select85, %rdx.shuf86, !dbg !65
  %rdx.minmax.select88 = select <4 x i1> %rdx.minmax.cmp87, <4 x i32> %rdx.minmax.select85, <4 x i32> %rdx.shuf86, !dbg !65
  %43 = extractelement <4 x i32> %rdx.minmax.select88, i32 0, !dbg !65
  %cmp.n = icmp eq i64 %1, %n.vec, !dbg !65
  br i1 %cmp.n, label %for.cond.cleanup14, label %for.body15.preheader100, !dbg !65

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv75 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next76, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv75, metadata !34, metadata !DIExpression()), !dbg !53
  %indvars.iv.next76 = add nuw nsw i64 %indvars.iv75, 1, !dbg !77
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next76, !dbg !79
  %44 = load i8*, i8** %arrayidx, align 8, !dbg !79, !tbaa !80
  %call5 = tail call i32 @atoi(i8* %44), !dbg !82
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv75, !dbg !83
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !84, !tbaa !58
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next76, metadata !34, metadata !DIExpression()), !dbg !53
  %exitcond78 = icmp eq i64 %indvars.iv.next76, %wide.trip.count77, !dbg !54
  br i1 %exitcond78, label %for.cond.cleanup, label %for.body, !dbg !56, !llvm.loop !85

for.cond.cleanup14:                               ; preds = %for.body15, %middle.block, %for.cond.cleanup
  %min.0.lcssa = phi i32 [ %.pre, %for.cond.cleanup ], [ %42, %middle.block ], [ %spec.select, %for.body15 ], !dbg !41
  %max.0.lcssa = phi i32 [ %.pre, %for.cond.cleanup ], [ %43, %middle.block ], [ %max.1, %for.body15 ], !dbg !41
  call void @llvm.dbg.value(metadata i32 %min.0.lcssa, metadata !36, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i32 %max.0.lcssa, metadata !37, metadata !DIExpression()), !dbg !41
  %sub35 = sub nsw i32 %max.0.lcssa, %min.0.lcssa, !dbg !87
  call void @llvm.dbg.value(metadata i32 %sub35, metadata !40, metadata !DIExpression()), !dbg !41
  store i32 %sub35, i32* @result, align 4, !dbg !88, !tbaa !58
  tail call void @free(i8* nonnull %call), !dbg !89
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !90
  br label %return

for.body15:                                       ; preds = %for.body15.preheader100, %for.body15
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body15 ], [ %indvars.iv.ph, %for.body15.preheader100 ]
  %max.070 = phi i32 [ %max.1, %for.body15 ], [ %max.070.ph, %for.body15.preheader100 ]
  %min.069 = phi i32 [ %spec.select, %for.body15 ], [ %min.069.ph, %for.body15.preheader100 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !38, metadata !DIExpression()), !dbg !62
  call void @llvm.dbg.value(metadata i32 %max.070, metadata !37, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.value(metadata i32 %min.069, metadata !36, metadata !DIExpression()), !dbg !41
  %arrayidx17 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !66
  %45 = load i32, i32* %arrayidx17, align 4, !dbg !66, !tbaa !58
  %cmp18 = icmp slt i32 %45, %min.069, !dbg !69
  %spec.select = select i1 %cmp18, i32 %45, i32 %min.069, !dbg !70
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !36, metadata !DIExpression()), !dbg !41
  %cmp26 = icmp sgt i32 %45, %max.070, !dbg !71
  %max.1 = select i1 %cmp26, i32 %45, i32 %max.070, !dbg !73
  call void @llvm.dbg.value(metadata i32 %max.1, metadata !37, metadata !DIExpression()), !dbg !41
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !91
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !38, metadata !DIExpression()), !dbg !62
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !63
  br i1 %exitcond, label %for.cond.cleanup14, label %for.body15, !dbg !65, !llvm.loop !92

return:                                           ; preds = %for.cond.cleanup14, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup14 ], [ 1, %if.end ], !dbg !41
  ret i32 %retval.1, !dbg !94
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !8 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #3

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
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 18, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact")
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
!24 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !25, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !29)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!29 = !{!30, !31, !32, !33, !34, !36, !37, !38, !40}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 24, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 24, type: !27)
!32 = !DILocalVariable(name: "n", scope: !24, file: !9, line: 29, type: !7)
!33 = !DILocalVariable(name: "arr", scope: !24, file: !9, line: 30, type: !6)
!34 = !DILocalVariable(name: "i", scope: !35, file: !9, line: 35, type: !7)
!35 = distinct !DILexicalBlock(scope: !24, file: !9, line: 35, column: 5)
!36 = !DILocalVariable(name: "min", scope: !24, file: !9, line: 39, type: !7)
!37 = !DILocalVariable(name: "max", scope: !24, file: !9, line: 40, type: !7)
!38 = !DILocalVariable(name: "i", scope: !39, file: !9, line: 42, type: !7)
!39 = distinct !DILexicalBlock(scope: !24, file: !9, line: 42, column: 5)
!40 = !DILocalVariable(name: "range", scope: !24, file: !9, line: 51, type: !7)
!41 = !DILocation(line: 0, scope: !24)
!42 = !DILocation(line: 25, column: 14, scope: !43)
!43 = distinct !DILexicalBlock(scope: !24, file: !9, line: 25, column: 9)
!44 = !DILocation(line: 25, column: 9, scope: !24)
!45 = !DILocation(line: 29, column: 18, scope: !24)
!46 = !DILocation(line: 30, column: 30, scope: !24)
!47 = !DILocation(line: 30, column: 32, scope: !24)
!48 = !DILocation(line: 30, column: 23, scope: !24)
!49 = !DILocation(line: 30, column: 16, scope: !24)
!50 = !DILocation(line: 31, column: 10, scope: !51)
!51 = distinct !DILexicalBlock(scope: !24, file: !9, line: 31, column: 9)
!52 = !DILocation(line: 31, column: 9, scope: !24)
!53 = !DILocation(line: 0, scope: !35)
!54 = !DILocation(line: 35, column: 23, scope: !55)
!55 = distinct !DILexicalBlock(scope: !35, file: !9, line: 35, column: 5)
!56 = !DILocation(line: 35, column: 5, scope: !35)
!57 = !DILocation(line: 39, column: 15, scope: !24)
!58 = !{!59, !59, i64 0}
!59 = !{!"int", !60, i64 0}
!60 = !{!"omnipotent char", !61, i64 0}
!61 = !{!"Simple C/C++ TBAA"}
!62 = !DILocation(line: 0, scope: !39)
!63 = !DILocation(line: 42, column: 23, scope: !64)
!64 = distinct !DILexicalBlock(scope: !39, file: !9, line: 42, column: 5)
!65 = !DILocation(line: 42, column: 5, scope: !39)
!66 = !DILocation(line: 43, column: 13, scope: !67)
!67 = distinct !DILexicalBlock(scope: !68, file: !9, line: 43, column: 13)
!68 = distinct !DILexicalBlock(scope: !64, file: !9, line: 42, column: 33)
!69 = !DILocation(line: 43, column: 20, scope: !67)
!70 = !DILocation(line: 43, column: 13, scope: !68)
!71 = !DILocation(line: 46, column: 20, scope: !72)
!72 = distinct !DILexicalBlock(scope: !68, file: !9, line: 46, column: 13)
!73 = !DILocation(line: 46, column: 13, scope: !68)
!74 = distinct !{!74, !65, !75, !76}
!75 = !DILocation(line: 49, column: 5, scope: !39)
!76 = !{!"llvm.loop.isvectorized", i32 1}
!77 = !DILocation(line: 36, column: 30, scope: !78)
!78 = distinct !DILexicalBlock(scope: !55, file: !9, line: 35, column: 33)
!79 = !DILocation(line: 36, column: 23, scope: !78)
!80 = !{!81, !81, i64 0}
!81 = !{!"any pointer", !60, i64 0}
!82 = !DILocation(line: 36, column: 18, scope: !78)
!83 = !DILocation(line: 36, column: 9, scope: !78)
!84 = !DILocation(line: 36, column: 16, scope: !78)
!85 = distinct !{!85, !56, !86}
!86 = !DILocation(line: 37, column: 5, scope: !35)
!87 = !DILocation(line: 51, column: 21, scope: !24)
!88 = !DILocation(line: 52, column: 12, scope: !24)
!89 = !DILocation(line: 54, column: 5, scope: !24)
!90 = !DILocation(line: 56, column: 5, scope: !24)
!91 = !DILocation(line: 42, column: 28, scope: !64)
!92 = distinct !{!92, !65, !75, !93, !76}
!93 = !{!"llvm.loop.unroll.runtime.disable"}
!94 = !DILocation(line: 59, column: 1, scope: !24)

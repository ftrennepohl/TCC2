; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !30, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i8** %argv, metadata !31, metadata !DIExpression()), !dbg !46
  %cmp = icmp slt i32 %argc, 2, !dbg !47
  br i1 %cmp, label %return, label %if.end, !dbg !49

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !50
  call void @llvm.dbg.value(metadata i32 %sub, metadata !32, metadata !DIExpression()), !dbg !46
  %conv = sext i32 %sub to i64, !dbg !51
  %mul = shl nuw nsw i64 %conv, 2, !dbg !52
  %call = tail call i8* @malloc(i64 %mul), !dbg !53
  %0 = bitcast i8* %call to i32*, !dbg !54
  call void @llvm.dbg.value(metadata i32* %0, metadata !33, metadata !DIExpression()), !dbg !46
  %call3 = tail call i8* @malloc(i64 %mul), !dbg !55
  %1 = bitcast i8* %call3 to i32*, !dbg !56
  call void @llvm.dbg.value(metadata i32* %1, metadata !34, metadata !DIExpression()), !dbg !46
  %tobool = icmp ne i8* %call, null, !dbg !57
  %tobool4 = icmp ne i8* %call3, null, !dbg !59
  %or.cond = and i1 %tobool, %tobool4, !dbg !60
  br i1 %or.cond, label %for.body.preheader, label %return, !dbg !60

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !61
  %wide.trip.count133 = zext i32 %sub to i64, !dbg !62
  br label %for.body, !dbg !64

for.cond15.preheader:                             ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 1, metadata !37, metadata !DIExpression()), !dbg !65
  %cmp16119 = icmp sgt i32 %argc, 2, !dbg !66
  br i1 %cmp16119, label %for.cond20.preheader.preheader, label %for.body56.preheader, !dbg !67

for.cond20.preheader.preheader:                   ; preds = %for.cond15.preheader
  %wide.trip.count129 = zext i32 %sub to i64, !dbg !66
  br label %for.cond20.preheader, !dbg !67

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv131 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next132, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv131, metadata !35, metadata !DIExpression()), !dbg !61
  %indvars.iv.next132 = add nuw nsw i64 %indvars.iv131, 1, !dbg !68
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next132, !dbg !70
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !70, !tbaa !71
  %call9 = tail call i32 @atoi(i8* %2), !dbg !75
  %arrayidx11 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv131, !dbg !76
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !77, !tbaa !78
  %arrayidx13 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv131, !dbg !80
  store i32 1, i32* %arrayidx13, align 4, !dbg !81, !tbaa !78
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next132, metadata !35, metadata !DIExpression()), !dbg !61
  %exitcond134 = icmp eq i64 %indvars.iv.next132, %wide.trip.count133, !dbg !62
  br i1 %exitcond134, label %for.cond15.preheader, label %for.body, !dbg !64, !llvm.loop !82

for.cond20.preheader:                             ; preds = %for.cond.cleanup23, %for.cond20.preheader.preheader
  %indvar = phi i64 [ %indvar.next, %for.cond.cleanup23 ], [ 0, %for.cond20.preheader.preheader ]
  %indvars.iv127 = phi i64 [ %indvars.iv.next128, %for.cond.cleanup23 ], [ 1, %for.cond20.preheader.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv127, metadata !37, metadata !DIExpression()), !dbg !65
  call void @llvm.dbg.value(metadata i32 0, metadata !39, metadata !DIExpression()), !dbg !84
  %3 = add i64 %indvar, 1, !dbg !85
  %arrayidx26 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv127, !dbg !85
  %4 = load i32, i32* %arrayidx26, align 4, !dbg !85, !tbaa !78
  %arrayidx32 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv127, !dbg !85
  %xtraiter146 = and i64 %3, 1, !dbg !89
  %5 = icmp eq i64 %indvar, 0, !dbg !89
  br i1 %5, label %for.cond.cleanup23.unr-lcssa, label %for.cond20.preheader.new, !dbg !89

for.cond20.preheader.new:                         ; preds = %for.cond20.preheader
  %unroll_iter148 = sub i64 %3, %xtraiter146, !dbg !89
  br label %for.body24, !dbg !89

for.body56.preheader:                             ; preds = %for.cond.cleanup23, %for.cond15.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !44, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.value(metadata i32 0, metadata !43, metadata !DIExpression()), !dbg !46
  %wide.trip.count = zext i32 %sub to i64, !dbg !91
  %min.iters.check = icmp ult i32 %sub, 8, !dbg !93
  br i1 %min.iters.check, label %for.body56.preheader143, label %vector.ph, !dbg !93

for.body56.preheader143:                          ; preds = %middle.block, %for.body56.preheader
  %indvars.iv.ph = phi i64 [ 0, %for.body56.preheader ], [ %n.vec, %middle.block ]
  %max_len.0116.ph = phi i32 [ 0, %for.body56.preheader ], [ %34, %middle.block ]
  br label %for.body56, !dbg !93

vector.ph:                                        ; preds = %for.body56.preheader
  %n.vec = and i64 %wide.trip.count133, 4294967288, !dbg !93
  %6 = add nsw i64 %n.vec, -8, !dbg !93
  %7 = lshr exact i64 %6, 3, !dbg !93
  %8 = add nuw nsw i64 %7, 1, !dbg !93
  %xtraiter = and i64 %8, 1, !dbg !93
  %9 = icmp eq i64 %6, 0, !dbg !93
  br i1 %9, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !93

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = sub nuw nsw i64 %8, %xtraiter, !dbg !93
  br label %vector.body, !dbg !93

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ], !dbg !94
  %vec.phi = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %24, %vector.body ]
  %vec.phi136 = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %25, %vector.body ]
  %niter = phi i64 [ %unroll_iter, %vector.ph.new ], [ %niter.nsub.1, %vector.body ]
  %10 = getelementptr inbounds i32, i32* %1, i64 %index, !dbg !95
  %11 = bitcast i32* %10 to <4 x i32>*, !dbg !95
  %wide.load = load <4 x i32>, <4 x i32>* %11, align 4, !dbg !95, !tbaa !78
  %12 = getelementptr inbounds i32, i32* %10, i64 4, !dbg !95
  %13 = bitcast i32* %12 to <4 x i32>*, !dbg !95
  %wide.load137 = load <4 x i32>, <4 x i32>* %13, align 4, !dbg !95, !tbaa !78
  %14 = icmp sgt <4 x i32> %wide.load, %vec.phi, !dbg !98
  %15 = icmp sgt <4 x i32> %wide.load137, %vec.phi136, !dbg !98
  %16 = select <4 x i1> %14, <4 x i32> %wide.load, <4 x i32> %vec.phi, !dbg !99
  %17 = select <4 x i1> %15, <4 x i32> %wide.load137, <4 x i32> %vec.phi136, !dbg !99
  %index.next = or i64 %index, 8, !dbg !94
  %18 = getelementptr inbounds i32, i32* %1, i64 %index.next, !dbg !95
  %19 = bitcast i32* %18 to <4 x i32>*, !dbg !95
  %wide.load.1 = load <4 x i32>, <4 x i32>* %19, align 4, !dbg !95, !tbaa !78
  %20 = getelementptr inbounds i32, i32* %18, i64 4, !dbg !95
  %21 = bitcast i32* %20 to <4 x i32>*, !dbg !95
  %wide.load137.1 = load <4 x i32>, <4 x i32>* %21, align 4, !dbg !95, !tbaa !78
  %22 = icmp sgt <4 x i32> %wide.load.1, %16, !dbg !98
  %23 = icmp sgt <4 x i32> %wide.load137.1, %17, !dbg !98
  %24 = select <4 x i1> %22, <4 x i32> %wide.load.1, <4 x i32> %16, !dbg !99
  %25 = select <4 x i1> %23, <4 x i32> %wide.load137.1, <4 x i32> %17, !dbg !99
  %index.next.1 = add i64 %index, 16, !dbg !94
  %niter.nsub.1 = add i64 %niter, -2, !dbg !94
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !94
  br i1 %niter.ncmp.1, label %middle.block.unr-lcssa, label %vector.body, !dbg !94, !llvm.loop !100

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %.lcssa145.ph = phi <4 x i32> [ undef, %vector.ph ], [ %24, %vector.body ]
  %.lcssa.ph = phi <4 x i32> [ undef, %vector.ph ], [ %25, %vector.body ]
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %vec.phi.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %24, %vector.body ]
  %vec.phi136.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %25, %vector.body ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !94
  br i1 %lcmp.mod, label %middle.block, label %vector.body.epil, !dbg !94

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %26 = getelementptr inbounds i32, i32* %1, i64 %index.unr, !dbg !95
  %27 = bitcast i32* %26 to <4 x i32>*, !dbg !95
  %wide.load.epil = load <4 x i32>, <4 x i32>* %27, align 4, !dbg !95, !tbaa !78
  %28 = getelementptr inbounds i32, i32* %26, i64 4, !dbg !95
  %29 = bitcast i32* %28 to <4 x i32>*, !dbg !95
  %wide.load137.epil = load <4 x i32>, <4 x i32>* %29, align 4, !dbg !95, !tbaa !78
  %30 = icmp sgt <4 x i32> %wide.load137.epil, %vec.phi136.unr, !dbg !98
  %31 = select <4 x i1> %30, <4 x i32> %wide.load137.epil, <4 x i32> %vec.phi136.unr, !dbg !99
  %32 = icmp sgt <4 x i32> %wide.load.epil, %vec.phi.unr, !dbg !98
  %33 = select <4 x i1> %32, <4 x i32> %wide.load.epil, <4 x i32> %vec.phi.unr, !dbg !99
  br label %middle.block, !dbg !93

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %.lcssa145 = phi <4 x i32> [ %.lcssa145.ph, %middle.block.unr-lcssa ], [ %33, %vector.body.epil ], !dbg !99
  %.lcssa = phi <4 x i32> [ %.lcssa.ph, %middle.block.unr-lcssa ], [ %31, %vector.body.epil ], !dbg !99
  %rdx.minmax.cmp = icmp sgt <4 x i32> %.lcssa145, %.lcssa, !dbg !93
  %rdx.minmax.select = select <4 x i1> %rdx.minmax.cmp, <4 x i32> %.lcssa145, <4 x i32> %.lcssa, !dbg !93
  %rdx.shuf = shufflevector <4 x i32> %rdx.minmax.select, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !93
  %rdx.minmax.cmp138 = icmp sgt <4 x i32> %rdx.minmax.select, %rdx.shuf, !dbg !93
  %rdx.minmax.select139 = select <4 x i1> %rdx.minmax.cmp138, <4 x i32> %rdx.minmax.select, <4 x i32> %rdx.shuf, !dbg !93
  %rdx.shuf140 = shufflevector <4 x i32> %rdx.minmax.select139, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !93
  %rdx.minmax.cmp141 = icmp sgt <4 x i32> %rdx.minmax.select139, %rdx.shuf140, !dbg !93
  %rdx.minmax.select142 = select <4 x i1> %rdx.minmax.cmp141, <4 x i32> %rdx.minmax.select139, <4 x i32> %rdx.shuf140, !dbg !93
  %34 = extractelement <4 x i32> %rdx.minmax.select142, i32 0, !dbg !93
  %cmp.n = icmp eq i64 %n.vec, %wide.trip.count133, !dbg !93
  br i1 %cmp.n, label %for.cond.cleanup55, label %for.body56.preheader143, !dbg !93

for.cond.cleanup23.unr-lcssa:                     ; preds = %for.inc45.1, %for.cond20.preheader
  %indvars.iv123.unr = phi i64 [ 0, %for.cond20.preheader ], [ %indvars.iv.next124.1, %for.inc45.1 ]
  %lcmp.mod147 = icmp eq i64 %xtraiter146, 0, !dbg !103
  br i1 %lcmp.mod147, label %for.cond.cleanup23, label %for.body24.epil, !dbg !103

for.body24.epil:                                  ; preds = %for.cond.cleanup23.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv123.unr, metadata !39, metadata !DIExpression()), !dbg !84
  %arrayidx28.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv123.unr, !dbg !104
  %35 = load i32, i32* %arrayidx28.epil, align 4, !dbg !104, !tbaa !78
  %cmp29.epil = icmp slt i32 %4, %35, !dbg !105
  br i1 %cmp29.epil, label %land.lhs.true.epil, label %for.cond.cleanup23, !dbg !103

land.lhs.true.epil:                               ; preds = %for.body24.epil
  %36 = load i32, i32* %arrayidx32, align 4, !dbg !106, !tbaa !78
  %arrayidx34.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv123.unr, !dbg !107
  %37 = load i32, i32* %arrayidx34.epil, align 4, !dbg !107, !tbaa !78
  %cmp36.epil = icmp sgt i32 %36, %37, !dbg !108
  br i1 %cmp36.epil, label %for.cond.cleanup23, label %if.then38.epil, !dbg !109

if.then38.epil:                                   ; preds = %land.lhs.true.epil
  %add35.epil = add nsw i32 %37, 1, !dbg !110
  store i32 %add35.epil, i32* %arrayidx32, align 4, !dbg !111, !tbaa !78
  br label %for.cond.cleanup23, !dbg !113

for.cond.cleanup23:                               ; preds = %if.then38.epil, %land.lhs.true.epil, %for.body24.epil, %for.cond.cleanup23.unr-lcssa
  %indvars.iv.next128 = add nuw nsw i64 %indvars.iv127, 1, !dbg !114
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next128, metadata !37, metadata !DIExpression()), !dbg !65
  %exitcond130 = icmp eq i64 %indvars.iv.next128, %wide.trip.count129, !dbg !66
  %indvar.next = add i64 %indvar, 1, !dbg !67
  br i1 %exitcond130, label %for.body56.preheader, label %for.cond20.preheader, !dbg !67, !llvm.loop !115

for.body24:                                       ; preds = %for.inc45.1, %for.cond20.preheader.new
  %indvars.iv123 = phi i64 [ 0, %for.cond20.preheader.new ], [ %indvars.iv.next124.1, %for.inc45.1 ]
  %niter149 = phi i64 [ %unroll_iter148, %for.cond20.preheader.new ], [ %niter149.nsub.1, %for.inc45.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv123, metadata !39, metadata !DIExpression()), !dbg !84
  %arrayidx28 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv123, !dbg !104
  %38 = load i32, i32* %arrayidx28, align 4, !dbg !104, !tbaa !78
  %cmp29 = icmp slt i32 %4, %38, !dbg !105
  br i1 %cmp29, label %land.lhs.true, label %for.inc45, !dbg !103

land.lhs.true:                                    ; preds = %for.body24
  %39 = load i32, i32* %arrayidx32, align 4, !dbg !106, !tbaa !78
  %arrayidx34 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv123, !dbg !107
  %40 = load i32, i32* %arrayidx34, align 4, !dbg !107, !tbaa !78
  %cmp36 = icmp sgt i32 %39, %40, !dbg !108
  br i1 %cmp36, label %for.inc45, label %if.then38, !dbg !109

if.then38:                                        ; preds = %land.lhs.true
  %add35 = add nsw i32 %40, 1, !dbg !110
  store i32 %add35, i32* %arrayidx32, align 4, !dbg !111, !tbaa !78
  br label %for.inc45, !dbg !113

for.inc45:                                        ; preds = %land.lhs.true, %for.body24, %if.then38
  %indvars.iv.next124 = or i64 %indvars.iv123, 1, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next124, metadata !39, metadata !DIExpression()), !dbg !84
  %arrayidx28.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next124, !dbg !104
  %41 = load i32, i32* %arrayidx28.1, align 4, !dbg !104, !tbaa !78
  %cmp29.1 = icmp slt i32 %4, %41, !dbg !105
  br i1 %cmp29.1, label %land.lhs.true.1, label %for.inc45.1, !dbg !103

for.cond.cleanup55:                               ; preds = %for.body56, %middle.block
  %spec.select.lcssa = phi i32 [ %34, %middle.block ], [ %spec.select, %for.body56 ], !dbg !99
  call void @llvm.dbg.value(metadata i32 %spec.select.lcssa, metadata !43, metadata !DIExpression()), !dbg !46
  store i32 %spec.select.lcssa, i32* @result, align 4, !dbg !118, !tbaa !78
  tail call void @free(i8* %call), !dbg !119
  tail call void @free(i8* nonnull %call3), !dbg !120
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !121
  br label %return

for.body56:                                       ; preds = %for.body56.preheader143, %for.body56
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body56 ], [ %indvars.iv.ph, %for.body56.preheader143 ]
  %max_len.0116 = phi i32 [ %spec.select, %for.body56 ], [ %max_len.0116.ph, %for.body56.preheader143 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !44, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.value(metadata i32 %max_len.0116, metadata !43, metadata !DIExpression()), !dbg !46
  %arrayidx58 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv, !dbg !95
  %42 = load i32, i32* %arrayidx58, align 4, !dbg !95, !tbaa !78
  %cmp59 = icmp sgt i32 %42, %max_len.0116, !dbg !98
  %spec.select = select i1 %cmp59, i32 %42, i32 %max_len.0116, !dbg !99
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !43, metadata !DIExpression()), !dbg !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !94
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !44, metadata !DIExpression()), !dbg !90
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !91
  br i1 %exitcond, label %for.cond.cleanup55, label %for.body56, !dbg !93, !llvm.loop !122

return:                                           ; preds = %for.cond.cleanup55, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup55 ], [ 1, %if.end ], !dbg !46
  ret i32 %retval.1, !dbg !124

land.lhs.true.1:                                  ; preds = %for.inc45
  %43 = load i32, i32* %arrayidx32, align 4, !dbg !106, !tbaa !78
  %arrayidx34.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next124, !dbg !107
  %44 = load i32, i32* %arrayidx34.1, align 4, !dbg !107, !tbaa !78
  %cmp36.1 = icmp sgt i32 %43, %44, !dbg !108
  br i1 %cmp36.1, label %for.inc45.1, label %if.then38.1, !dbg !109

if.then38.1:                                      ; preds = %land.lhs.true.1
  %add35.1 = add nsw i32 %44, 1, !dbg !110
  store i32 %add35.1, i32* %arrayidx32, align 4, !dbg !111, !tbaa !78
  br label %for.inc45.1, !dbg !113

for.inc45.1:                                      ; preds = %if.then38.1, %land.lhs.true.1, %for.inc45
  %indvars.iv.next124.1 = add nuw nsw i64 %indvars.iv123, 2, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next124.1, metadata !39, metadata !DIExpression()), !dbg !84
  %niter149.nsub.1 = add i64 %niter149, -2, !dbg !89
  %niter149.ncmp.1 = icmp eq i64 %niter149.nsub.1, 0, !dbg !89
  br i1 %niter149.ncmp.1, label %for.cond.cleanup23.unr-lcssa, label %for.body24, !dbg !89, !llvm.loop !125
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 21, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/lds.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 23, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !25, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !29)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!29 = !{!30, !31, !32, !33, !34, !35, !37, !39, !43, !44}
!30 = !DILocalVariable(name: "argc", arg: 1, scope: !24, file: !9, line: 25, type: !7)
!31 = !DILocalVariable(name: "argv", arg: 2, scope: !24, file: !9, line: 25, type: !27)
!32 = !DILocalVariable(name: "n", scope: !24, file: !9, line: 30, type: !7)
!33 = !DILocalVariable(name: "arr", scope: !24, file: !9, line: 31, type: !6)
!34 = !DILocalVariable(name: "lds", scope: !24, file: !9, line: 32, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !9, line: 37, type: !7)
!36 = distinct !DILexicalBlock(scope: !24, file: !9, line: 37, column: 5)
!37 = !DILocalVariable(name: "i", scope: !38, file: !9, line: 42, type: !7)
!38 = distinct !DILexicalBlock(scope: !24, file: !9, line: 42, column: 5)
!39 = !DILocalVariable(name: "j", scope: !40, file: !9, line: 43, type: !7)
!40 = distinct !DILexicalBlock(scope: !41, file: !9, line: 43, column: 9)
!41 = distinct !DILexicalBlock(scope: !42, file: !9, line: 42, column: 33)
!42 = distinct !DILexicalBlock(scope: !38, file: !9, line: 42, column: 5)
!43 = !DILocalVariable(name: "max_len", scope: !24, file: !9, line: 50, type: !7)
!44 = !DILocalVariable(name: "i", scope: !45, file: !9, line: 51, type: !7)
!45 = distinct !DILexicalBlock(scope: !24, file: !9, line: 51, column: 5)
!46 = !DILocation(line: 0, scope: !24)
!47 = !DILocation(line: 26, column: 14, scope: !48)
!48 = distinct !DILexicalBlock(scope: !24, file: !9, line: 26, column: 9)
!49 = !DILocation(line: 26, column: 9, scope: !24)
!50 = !DILocation(line: 30, column: 18, scope: !24)
!51 = !DILocation(line: 31, column: 30, scope: !24)
!52 = !DILocation(line: 31, column: 32, scope: !24)
!53 = !DILocation(line: 31, column: 23, scope: !24)
!54 = !DILocation(line: 31, column: 16, scope: !24)
!55 = !DILocation(line: 32, column: 23, scope: !24)
!56 = !DILocation(line: 32, column: 16, scope: !24)
!57 = !DILocation(line: 33, column: 10, scope: !58)
!58 = distinct !DILexicalBlock(scope: !24, file: !9, line: 33, column: 9)
!59 = !DILocation(line: 33, column: 18, scope: !58)
!60 = !DILocation(line: 33, column: 14, scope: !58)
!61 = !DILocation(line: 0, scope: !36)
!62 = !DILocation(line: 37, column: 23, scope: !63)
!63 = distinct !DILexicalBlock(scope: !36, file: !9, line: 37, column: 5)
!64 = !DILocation(line: 37, column: 5, scope: !36)
!65 = !DILocation(line: 0, scope: !38)
!66 = !DILocation(line: 42, column: 23, scope: !42)
!67 = !DILocation(line: 42, column: 5, scope: !38)
!68 = !DILocation(line: 38, column: 30, scope: !69)
!69 = distinct !DILexicalBlock(scope: !63, file: !9, line: 37, column: 33)
!70 = !DILocation(line: 38, column: 23, scope: !69)
!71 = !{!72, !72, i64 0}
!72 = !{!"any pointer", !73, i64 0}
!73 = !{!"omnipotent char", !74, i64 0}
!74 = !{!"Simple C/C++ TBAA"}
!75 = !DILocation(line: 38, column: 18, scope: !69)
!76 = !DILocation(line: 38, column: 9, scope: !69)
!77 = !DILocation(line: 38, column: 16, scope: !69)
!78 = !{!79, !79, i64 0}
!79 = !{!"int", !73, i64 0}
!80 = !DILocation(line: 39, column: 9, scope: !69)
!81 = !DILocation(line: 39, column: 16, scope: !69)
!82 = distinct !{!82, !64, !83}
!83 = !DILocation(line: 40, column: 5, scope: !36)
!84 = !DILocation(line: 0, scope: !40)
!85 = !DILocation(line: 0, scope: !86)
!86 = distinct !DILexicalBlock(scope: !87, file: !9, line: 44, column: 17)
!87 = distinct !DILexicalBlock(scope: !88, file: !9, line: 43, column: 37)
!88 = distinct !DILexicalBlock(scope: !40, file: !9, line: 43, column: 9)
!89 = !DILocation(line: 43, column: 9, scope: !40)
!90 = !DILocation(line: 0, scope: !45)
!91 = !DILocation(line: 51, column: 23, scope: !92)
!92 = distinct !DILexicalBlock(scope: !45, file: !9, line: 51, column: 5)
!93 = !DILocation(line: 51, column: 5, scope: !45)
!94 = !DILocation(line: 51, column: 28, scope: !92)
!95 = !DILocation(line: 52, column: 13, scope: !96)
!96 = distinct !DILexicalBlock(scope: !97, file: !9, line: 52, column: 13)
!97 = distinct !DILexicalBlock(scope: !92, file: !9, line: 51, column: 33)
!98 = !DILocation(line: 52, column: 20, scope: !96)
!99 = !DILocation(line: 52, column: 13, scope: !97)
!100 = distinct !{!100, !93, !101, !102}
!101 = !DILocation(line: 55, column: 5, scope: !45)
!102 = !{!"llvm.loop.isvectorized", i32 1}
!103 = !DILocation(line: 44, column: 33, scope: !86)
!104 = !DILocation(line: 44, column: 26, scope: !86)
!105 = !DILocation(line: 44, column: 24, scope: !86)
!106 = !DILocation(line: 44, column: 36, scope: !86)
!107 = !DILocation(line: 44, column: 45, scope: !86)
!108 = !DILocation(line: 44, column: 43, scope: !86)
!109 = !DILocation(line: 44, column: 17, scope: !87)
!110 = !DILocation(line: 44, column: 52, scope: !86)
!111 = !DILocation(line: 45, column: 24, scope: !112)
!112 = distinct !DILexicalBlock(scope: !86, file: !9, line: 44, column: 57)
!113 = !DILocation(line: 46, column: 13, scope: !112)
!114 = !DILocation(line: 42, column: 28, scope: !42)
!115 = distinct !{!115, !67, !116}
!116 = !DILocation(line: 48, column: 5, scope: !38)
!117 = !DILocation(line: 43, column: 32, scope: !88)
!118 = !DILocation(line: 57, column: 12, scope: !24)
!119 = !DILocation(line: 59, column: 5, scope: !24)
!120 = !DILocation(line: 60, column: 5, scope: !24)
!121 = !DILocation(line: 62, column: 5, scope: !24)
!122 = distinct !{!122, !93, !101, !123, !102}
!123 = !{!"llvm.loop.unroll.runtime.disable"}
!124 = !DILocation(line: 64, column: 1, scope: !24)
!125 = distinct !{!125, !89, !126}
!126 = !DILocation(line: 47, column: 9, scope: !40)

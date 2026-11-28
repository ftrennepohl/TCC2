; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @max(i32 %a, i32 %b) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %a, metadata !28, metadata !DIExpression()), !dbg !30
  call void @llvm.dbg.value(metadata i32 %b, metadata !29, metadata !DIExpression()), !dbg !30
  %cmp = icmp sgt i32 %a, %b, !dbg !31
  %cond = select i1 %cmp, i32 %a, i32 %b, !dbg !32
  ret i32 %cond, !dbg !33
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !34 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !40, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i8** %argv, metadata !41, metadata !DIExpression()), !dbg !56
  %cmp = icmp slt i32 %argc, 2, !dbg !57
  br i1 %cmp, label %return, label %if.end, !dbg !59

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !60
  call void @llvm.dbg.value(metadata i32 %sub, metadata !42, metadata !DIExpression()), !dbg !56
  %conv = sext i32 %sub to i64, !dbg !61
  %mul = shl nuw nsw i64 %conv, 2, !dbg !62
  %call = tail call i8* @malloc(i64 %mul), !dbg !63
  %0 = bitcast i8* %call to i32*, !dbg !64
  call void @llvm.dbg.value(metadata i32* %0, metadata !43, metadata !DIExpression()), !dbg !56
  %call3 = tail call i8* @malloc(i64 %mul), !dbg !65
  %1 = bitcast i8* %call3 to i32*, !dbg !66
  call void @llvm.dbg.value(metadata i32* %1, metadata !44, metadata !DIExpression()), !dbg !56
  %tobool = icmp ne i8* %call, null, !dbg !67
  %tobool4 = icmp ne i8* %call3, null, !dbg !69
  %or.cond = and i1 %tobool, %tobool4, !dbg !70
  br i1 %or.cond, label %for.body.preheader, label %return, !dbg !70

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !45, metadata !DIExpression()), !dbg !71
  %wide.trip.count133 = zext i32 %sub to i64, !dbg !72
  br label %for.body, !dbg !74

for.cond15.preheader:                             ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 1, metadata !47, metadata !DIExpression()), !dbg !75
  %cmp16119 = icmp sgt i32 %argc, 2, !dbg !76
  br i1 %cmp16119, label %for.cond20.preheader.preheader, label %for.body56.preheader, !dbg !77

for.cond20.preheader.preheader:                   ; preds = %for.cond15.preheader
  %wide.trip.count129 = zext i32 %sub to i64, !dbg !76
  br label %for.cond20.preheader, !dbg !77

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv131 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next132, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv131, metadata !45, metadata !DIExpression()), !dbg !71
  %indvars.iv.next132 = add nuw nsw i64 %indvars.iv131, 1, !dbg !78
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next132, !dbg !80
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !80, !tbaa !81
  %call9 = tail call i32 @atoi(i8* %2), !dbg !85
  %arrayidx11 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv131, !dbg !86
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !87, !tbaa !88
  %arrayidx13 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv131, !dbg !90
  store i32 1, i32* %arrayidx13, align 4, !dbg !91, !tbaa !88
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next132, metadata !45, metadata !DIExpression()), !dbg !71
  %exitcond134 = icmp eq i64 %indvars.iv.next132, %wide.trip.count133, !dbg !72
  br i1 %exitcond134, label %for.cond15.preheader, label %for.body, !dbg !74, !llvm.loop !92

for.cond20.preheader:                             ; preds = %for.cond.cleanup23, %for.cond20.preheader.preheader
  %indvar = phi i64 [ %indvar.next, %for.cond.cleanup23 ], [ 0, %for.cond20.preheader.preheader ]
  %indvars.iv127 = phi i64 [ %indvars.iv.next128, %for.cond.cleanup23 ], [ 1, %for.cond20.preheader.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv127, metadata !47, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !94
  %3 = add i64 %indvar, 1, !dbg !95
  %arrayidx26 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv127, !dbg !95
  %4 = load i32, i32* %arrayidx26, align 4, !dbg !95, !tbaa !88
  %arrayidx32 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv127, !dbg !95
  %xtraiter146 = and i64 %3, 1, !dbg !99
  %5 = icmp eq i64 %indvar, 0, !dbg !99
  br i1 %5, label %for.cond.cleanup23.unr-lcssa, label %for.cond20.preheader.new, !dbg !99

for.cond20.preheader.new:                         ; preds = %for.cond20.preheader
  %unroll_iter148 = sub i64 %3, %xtraiter146, !dbg !99
  br label %for.body24, !dbg !99

for.body56.preheader:                             ; preds = %for.cond.cleanup23, %for.cond15.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !54, metadata !DIExpression()), !dbg !100
  call void @llvm.dbg.value(metadata i32 0, metadata !53, metadata !DIExpression()), !dbg !56
  %wide.trip.count = zext i32 %sub to i64, !dbg !101
  %min.iters.check = icmp ult i32 %sub, 8, !dbg !103
  br i1 %min.iters.check, label %for.body56.preheader143, label %vector.ph, !dbg !103

for.body56.preheader143:                          ; preds = %middle.block, %for.body56.preheader
  %indvars.iv.ph = phi i64 [ 0, %for.body56.preheader ], [ %n.vec, %middle.block ]
  %max_len.0116.ph = phi i32 [ 0, %for.body56.preheader ], [ %34, %middle.block ]
  br label %for.body56, !dbg !103

vector.ph:                                        ; preds = %for.body56.preheader
  %n.vec = and i64 %wide.trip.count133, 4294967288, !dbg !103
  %6 = add nsw i64 %n.vec, -8, !dbg !103
  %7 = lshr exact i64 %6, 3, !dbg !103
  %8 = add nuw nsw i64 %7, 1, !dbg !103
  %xtraiter = and i64 %8, 1, !dbg !103
  %9 = icmp eq i64 %6, 0, !dbg !103
  br i1 %9, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !103

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = sub nuw nsw i64 %8, %xtraiter, !dbg !103
  br label %vector.body, !dbg !103

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ], !dbg !104
  %vec.phi = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %24, %vector.body ]
  %vec.phi136 = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %25, %vector.body ]
  %niter = phi i64 [ %unroll_iter, %vector.ph.new ], [ %niter.nsub.1, %vector.body ]
  %10 = getelementptr inbounds i32, i32* %1, i64 %index, !dbg !105
  %11 = bitcast i32* %10 to <4 x i32>*, !dbg !105
  %wide.load = load <4 x i32>, <4 x i32>* %11, align 4, !dbg !105, !tbaa !88
  %12 = getelementptr inbounds i32, i32* %10, i64 4, !dbg !105
  %13 = bitcast i32* %12 to <4 x i32>*, !dbg !105
  %wide.load137 = load <4 x i32>, <4 x i32>* %13, align 4, !dbg !105, !tbaa !88
  %14 = icmp sgt <4 x i32> %wide.load, %vec.phi, !dbg !108
  %15 = icmp sgt <4 x i32> %wide.load137, %vec.phi136, !dbg !108
  %16 = select <4 x i1> %14, <4 x i32> %wide.load, <4 x i32> %vec.phi, !dbg !109
  %17 = select <4 x i1> %15, <4 x i32> %wide.load137, <4 x i32> %vec.phi136, !dbg !109
  %index.next = or i64 %index, 8, !dbg !104
  %18 = getelementptr inbounds i32, i32* %1, i64 %index.next, !dbg !105
  %19 = bitcast i32* %18 to <4 x i32>*, !dbg !105
  %wide.load.1 = load <4 x i32>, <4 x i32>* %19, align 4, !dbg !105, !tbaa !88
  %20 = getelementptr inbounds i32, i32* %18, i64 4, !dbg !105
  %21 = bitcast i32* %20 to <4 x i32>*, !dbg !105
  %wide.load137.1 = load <4 x i32>, <4 x i32>* %21, align 4, !dbg !105, !tbaa !88
  %22 = icmp sgt <4 x i32> %wide.load.1, %16, !dbg !108
  %23 = icmp sgt <4 x i32> %wide.load137.1, %17, !dbg !108
  %24 = select <4 x i1> %22, <4 x i32> %wide.load.1, <4 x i32> %16, !dbg !109
  %25 = select <4 x i1> %23, <4 x i32> %wide.load137.1, <4 x i32> %17, !dbg !109
  %index.next.1 = add i64 %index, 16, !dbg !104
  %niter.nsub.1 = add i64 %niter, -2, !dbg !104
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !104
  br i1 %niter.ncmp.1, label %middle.block.unr-lcssa, label %vector.body, !dbg !104, !llvm.loop !110

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %.lcssa145.ph = phi <4 x i32> [ undef, %vector.ph ], [ %24, %vector.body ]
  %.lcssa.ph = phi <4 x i32> [ undef, %vector.ph ], [ %25, %vector.body ]
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %vec.phi.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %24, %vector.body ]
  %vec.phi136.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %25, %vector.body ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !104
  br i1 %lcmp.mod, label %middle.block, label %vector.body.epil, !dbg !104

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %26 = getelementptr inbounds i32, i32* %1, i64 %index.unr, !dbg !105
  %27 = bitcast i32* %26 to <4 x i32>*, !dbg !105
  %wide.load.epil = load <4 x i32>, <4 x i32>* %27, align 4, !dbg !105, !tbaa !88
  %28 = getelementptr inbounds i32, i32* %26, i64 4, !dbg !105
  %29 = bitcast i32* %28 to <4 x i32>*, !dbg !105
  %wide.load137.epil = load <4 x i32>, <4 x i32>* %29, align 4, !dbg !105, !tbaa !88
  %30 = icmp sgt <4 x i32> %wide.load137.epil, %vec.phi136.unr, !dbg !108
  %31 = select <4 x i1> %30, <4 x i32> %wide.load137.epil, <4 x i32> %vec.phi136.unr, !dbg !109
  %32 = icmp sgt <4 x i32> %wide.load.epil, %vec.phi.unr, !dbg !108
  %33 = select <4 x i1> %32, <4 x i32> %wide.load.epil, <4 x i32> %vec.phi.unr, !dbg !109
  br label %middle.block, !dbg !103

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %.lcssa145 = phi <4 x i32> [ %.lcssa145.ph, %middle.block.unr-lcssa ], [ %33, %vector.body.epil ], !dbg !109
  %.lcssa = phi <4 x i32> [ %.lcssa.ph, %middle.block.unr-lcssa ], [ %31, %vector.body.epil ], !dbg !109
  %rdx.minmax.cmp = icmp sgt <4 x i32> %.lcssa145, %.lcssa, !dbg !103
  %rdx.minmax.select = select <4 x i1> %rdx.minmax.cmp, <4 x i32> %.lcssa145, <4 x i32> %.lcssa, !dbg !103
  %rdx.shuf = shufflevector <4 x i32> %rdx.minmax.select, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !103
  %rdx.minmax.cmp138 = icmp sgt <4 x i32> %rdx.minmax.select, %rdx.shuf, !dbg !103
  %rdx.minmax.select139 = select <4 x i1> %rdx.minmax.cmp138, <4 x i32> %rdx.minmax.select, <4 x i32> %rdx.shuf, !dbg !103
  %rdx.shuf140 = shufflevector <4 x i32> %rdx.minmax.select139, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !103
  %rdx.minmax.cmp141 = icmp sgt <4 x i32> %rdx.minmax.select139, %rdx.shuf140, !dbg !103
  %rdx.minmax.select142 = select <4 x i1> %rdx.minmax.cmp141, <4 x i32> %rdx.minmax.select139, <4 x i32> %rdx.shuf140, !dbg !103
  %34 = extractelement <4 x i32> %rdx.minmax.select142, i32 0, !dbg !103
  %cmp.n = icmp eq i64 %n.vec, %wide.trip.count133, !dbg !103
  br i1 %cmp.n, label %for.cond.cleanup55, label %for.body56.preheader143, !dbg !103

for.cond.cleanup23.unr-lcssa:                     ; preds = %for.inc45.1, %for.cond20.preheader
  %indvars.iv123.unr = phi i64 [ 0, %for.cond20.preheader ], [ %indvars.iv.next124.1, %for.inc45.1 ]
  %lcmp.mod147 = icmp eq i64 %xtraiter146, 0, !dbg !113
  br i1 %lcmp.mod147, label %for.cond.cleanup23, label %for.body24.epil, !dbg !113

for.body24.epil:                                  ; preds = %for.cond.cleanup23.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv123.unr, metadata !49, metadata !DIExpression()), !dbg !94
  %arrayidx28.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv123.unr, !dbg !114
  %35 = load i32, i32* %arrayidx28.epil, align 4, !dbg !114, !tbaa !88
  %cmp29.epil = icmp sgt i32 %4, %35, !dbg !115
  br i1 %cmp29.epil, label %land.lhs.true.epil, label %for.cond.cleanup23, !dbg !113

land.lhs.true.epil:                               ; preds = %for.body24.epil
  %36 = load i32, i32* %arrayidx32, align 4, !dbg !116, !tbaa !88
  %arrayidx34.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv123.unr, !dbg !117
  %37 = load i32, i32* %arrayidx34.epil, align 4, !dbg !117, !tbaa !88
  %cmp36.epil = icmp sgt i32 %36, %37, !dbg !118
  br i1 %cmp36.epil, label %for.cond.cleanup23, label %if.then38.epil, !dbg !119

if.then38.epil:                                   ; preds = %land.lhs.true.epil
  %add35.epil = add nsw i32 %37, 1, !dbg !120
  store i32 %add35.epil, i32* %arrayidx32, align 4, !dbg !121, !tbaa !88
  br label %for.cond.cleanup23, !dbg !123

for.cond.cleanup23:                               ; preds = %if.then38.epil, %land.lhs.true.epil, %for.body24.epil, %for.cond.cleanup23.unr-lcssa
  %indvars.iv.next128 = add nuw nsw i64 %indvars.iv127, 1, !dbg !124
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next128, metadata !47, metadata !DIExpression()), !dbg !75
  %exitcond130 = icmp eq i64 %indvars.iv.next128, %wide.trip.count129, !dbg !76
  %indvar.next = add i64 %indvar, 1, !dbg !77
  br i1 %exitcond130, label %for.body56.preheader, label %for.cond20.preheader, !dbg !77, !llvm.loop !125

for.body24:                                       ; preds = %for.inc45.1, %for.cond20.preheader.new
  %indvars.iv123 = phi i64 [ 0, %for.cond20.preheader.new ], [ %indvars.iv.next124.1, %for.inc45.1 ]
  %niter149 = phi i64 [ %unroll_iter148, %for.cond20.preheader.new ], [ %niter149.nsub.1, %for.inc45.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv123, metadata !49, metadata !DIExpression()), !dbg !94
  %arrayidx28 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv123, !dbg !114
  %38 = load i32, i32* %arrayidx28, align 4, !dbg !114, !tbaa !88
  %cmp29 = icmp sgt i32 %4, %38, !dbg !115
  br i1 %cmp29, label %land.lhs.true, label %for.inc45, !dbg !113

land.lhs.true:                                    ; preds = %for.body24
  %39 = load i32, i32* %arrayidx32, align 4, !dbg !116, !tbaa !88
  %arrayidx34 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv123, !dbg !117
  %40 = load i32, i32* %arrayidx34, align 4, !dbg !117, !tbaa !88
  %cmp36 = icmp sgt i32 %39, %40, !dbg !118
  br i1 %cmp36, label %for.inc45, label %if.then38, !dbg !119

if.then38:                                        ; preds = %land.lhs.true
  %add35 = add nsw i32 %40, 1, !dbg !120
  store i32 %add35, i32* %arrayidx32, align 4, !dbg !121, !tbaa !88
  br label %for.inc45, !dbg !123

for.inc45:                                        ; preds = %land.lhs.true, %for.body24, %if.then38
  %indvars.iv.next124 = or i64 %indvars.iv123, 1, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next124, metadata !49, metadata !DIExpression()), !dbg !94
  %arrayidx28.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next124, !dbg !114
  %41 = load i32, i32* %arrayidx28.1, align 4, !dbg !114, !tbaa !88
  %cmp29.1 = icmp sgt i32 %4, %41, !dbg !115
  br i1 %cmp29.1, label %land.lhs.true.1, label %for.inc45.1, !dbg !113

for.cond.cleanup55:                               ; preds = %for.body56, %middle.block
  %spec.select.lcssa = phi i32 [ %34, %middle.block ], [ %spec.select, %for.body56 ], !dbg !109
  call void @llvm.dbg.value(metadata i32 %spec.select.lcssa, metadata !53, metadata !DIExpression()), !dbg !56
  store i32 %spec.select.lcssa, i32* @result, align 4, !dbg !128, !tbaa !88
  tail call void @free(i8* %call), !dbg !129
  tail call void @free(i8* nonnull %call3), !dbg !130
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !131
  br label %return

for.body56:                                       ; preds = %for.body56.preheader143, %for.body56
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body56 ], [ %indvars.iv.ph, %for.body56.preheader143 ]
  %max_len.0116 = phi i32 [ %spec.select, %for.body56 ], [ %max_len.0116.ph, %for.body56.preheader143 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !54, metadata !DIExpression()), !dbg !100
  call void @llvm.dbg.value(metadata i32 %max_len.0116, metadata !53, metadata !DIExpression()), !dbg !56
  %arrayidx58 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv, !dbg !105
  %42 = load i32, i32* %arrayidx58, align 4, !dbg !105, !tbaa !88
  %cmp59 = icmp sgt i32 %42, %max_len.0116, !dbg !108
  %spec.select = select i1 %cmp59, i32 %42, i32 %max_len.0116, !dbg !109
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !53, metadata !DIExpression()), !dbg !56
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !104
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !54, metadata !DIExpression()), !dbg !100
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !101
  br i1 %exitcond, label %for.cond.cleanup55, label %for.body56, !dbg !103, !llvm.loop !132

return:                                           ; preds = %for.cond.cleanup55, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup55 ], [ 1, %if.end ], !dbg !56
  ret i32 %retval.1, !dbg !134

land.lhs.true.1:                                  ; preds = %for.inc45
  %43 = load i32, i32* %arrayidx32, align 4, !dbg !116, !tbaa !88
  %arrayidx34.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next124, !dbg !117
  %44 = load i32, i32* %arrayidx34.1, align 4, !dbg !117, !tbaa !88
  %cmp36.1 = icmp sgt i32 %43, %44, !dbg !118
  br i1 %cmp36.1, label %for.inc45.1, label %if.then38.1, !dbg !119

if.then38.1:                                      ; preds = %land.lhs.true.1
  %add35.1 = add nsw i32 %44, 1, !dbg !120
  store i32 %add35.1, i32* %arrayidx32, align 4, !dbg !121, !tbaa !88
  br label %for.inc45.1, !dbg !123

for.inc45.1:                                      ; preds = %if.then38.1, %land.lhs.true.1, %for.inc45
  %indvars.iv.next124.1 = add nuw nsw i64 %indvars.iv123, 2, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next124.1, metadata !49, metadata !DIExpression()), !dbg !94
  %niter149.nsub.1 = add i64 %niter149, -2, !dbg !99
  %niter149.ncmp.1 = icmp eq i64 %niter149.nsub.1, 0, !dbg !99
  br i1 %niter149.ncmp.1, label %for.cond.cleanup23.unr-lcssa, label %for.body24, !dbg !99, !llvm.loop !135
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

attributes #0 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 21, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/lis.c", directory: "/CC-Artifact")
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
!24 = distinct !DISubprogram(name: "max", scope: !9, file: !9, line: 25, type: !25, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !27)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7, !7}
!27 = !{!28, !29}
!28 = !DILocalVariable(name: "a", arg: 1, scope: !24, file: !9, line: 25, type: !7)
!29 = !DILocalVariable(name: "b", arg: 2, scope: !24, file: !9, line: 25, type: !7)
!30 = !DILocation(line: 0, scope: !24)
!31 = !DILocation(line: 26, column: 15, scope: !24)
!32 = !DILocation(line: 26, column: 12, scope: !24)
!33 = !DILocation(line: 26, column: 5, scope: !24)
!34 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 29, type: !35, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !39)
!35 = !DISubroutineType(types: !36)
!36 = !{!7, !7, !37}
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!39 = !{!40, !41, !42, !43, !44, !45, !47, !49, !53, !54}
!40 = !DILocalVariable(name: "argc", arg: 1, scope: !34, file: !9, line: 29, type: !7)
!41 = !DILocalVariable(name: "argv", arg: 2, scope: !34, file: !9, line: 29, type: !37)
!42 = !DILocalVariable(name: "n", scope: !34, file: !9, line: 34, type: !7)
!43 = !DILocalVariable(name: "arr", scope: !34, file: !9, line: 35, type: !6)
!44 = !DILocalVariable(name: "lis", scope: !34, file: !9, line: 36, type: !6)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 41, type: !7)
!46 = distinct !DILexicalBlock(scope: !34, file: !9, line: 41, column: 5)
!47 = !DILocalVariable(name: "i", scope: !48, file: !9, line: 46, type: !7)
!48 = distinct !DILexicalBlock(scope: !34, file: !9, line: 46, column: 5)
!49 = !DILocalVariable(name: "j", scope: !50, file: !9, line: 47, type: !7)
!50 = distinct !DILexicalBlock(scope: !51, file: !9, line: 47, column: 9)
!51 = distinct !DILexicalBlock(scope: !52, file: !9, line: 46, column: 33)
!52 = distinct !DILexicalBlock(scope: !48, file: !9, line: 46, column: 5)
!53 = !DILocalVariable(name: "max_len", scope: !34, file: !9, line: 54, type: !7)
!54 = !DILocalVariable(name: "i", scope: !55, file: !9, line: 55, type: !7)
!55 = distinct !DILexicalBlock(scope: !34, file: !9, line: 55, column: 5)
!56 = !DILocation(line: 0, scope: !34)
!57 = !DILocation(line: 30, column: 14, scope: !58)
!58 = distinct !DILexicalBlock(scope: !34, file: !9, line: 30, column: 9)
!59 = !DILocation(line: 30, column: 9, scope: !34)
!60 = !DILocation(line: 34, column: 18, scope: !34)
!61 = !DILocation(line: 35, column: 30, scope: !34)
!62 = !DILocation(line: 35, column: 32, scope: !34)
!63 = !DILocation(line: 35, column: 23, scope: !34)
!64 = !DILocation(line: 35, column: 16, scope: !34)
!65 = !DILocation(line: 36, column: 23, scope: !34)
!66 = !DILocation(line: 36, column: 16, scope: !34)
!67 = !DILocation(line: 37, column: 10, scope: !68)
!68 = distinct !DILexicalBlock(scope: !34, file: !9, line: 37, column: 9)
!69 = !DILocation(line: 37, column: 18, scope: !68)
!70 = !DILocation(line: 37, column: 14, scope: !68)
!71 = !DILocation(line: 0, scope: !46)
!72 = !DILocation(line: 41, column: 23, scope: !73)
!73 = distinct !DILexicalBlock(scope: !46, file: !9, line: 41, column: 5)
!74 = !DILocation(line: 41, column: 5, scope: !46)
!75 = !DILocation(line: 0, scope: !48)
!76 = !DILocation(line: 46, column: 23, scope: !52)
!77 = !DILocation(line: 46, column: 5, scope: !48)
!78 = !DILocation(line: 42, column: 30, scope: !79)
!79 = distinct !DILexicalBlock(scope: !73, file: !9, line: 41, column: 33)
!80 = !DILocation(line: 42, column: 23, scope: !79)
!81 = !{!82, !82, i64 0}
!82 = !{!"any pointer", !83, i64 0}
!83 = !{!"omnipotent char", !84, i64 0}
!84 = !{!"Simple C/C++ TBAA"}
!85 = !DILocation(line: 42, column: 18, scope: !79)
!86 = !DILocation(line: 42, column: 9, scope: !79)
!87 = !DILocation(line: 42, column: 16, scope: !79)
!88 = !{!89, !89, i64 0}
!89 = !{!"int", !83, i64 0}
!90 = !DILocation(line: 43, column: 9, scope: !79)
!91 = !DILocation(line: 43, column: 16, scope: !79)
!92 = distinct !{!92, !74, !93}
!93 = !DILocation(line: 44, column: 5, scope: !46)
!94 = !DILocation(line: 0, scope: !50)
!95 = !DILocation(line: 0, scope: !96)
!96 = distinct !DILexicalBlock(scope: !97, file: !9, line: 48, column: 17)
!97 = distinct !DILexicalBlock(scope: !98, file: !9, line: 47, column: 37)
!98 = distinct !DILexicalBlock(scope: !50, file: !9, line: 47, column: 9)
!99 = !DILocation(line: 47, column: 9, scope: !50)
!100 = !DILocation(line: 0, scope: !55)
!101 = !DILocation(line: 55, column: 23, scope: !102)
!102 = distinct !DILexicalBlock(scope: !55, file: !9, line: 55, column: 5)
!103 = !DILocation(line: 55, column: 5, scope: !55)
!104 = !DILocation(line: 55, column: 28, scope: !102)
!105 = !DILocation(line: 56, column: 13, scope: !106)
!106 = distinct !DILexicalBlock(scope: !107, file: !9, line: 56, column: 13)
!107 = distinct !DILexicalBlock(scope: !102, file: !9, line: 55, column: 33)
!108 = !DILocation(line: 56, column: 20, scope: !106)
!109 = !DILocation(line: 56, column: 13, scope: !107)
!110 = distinct !{!110, !103, !111, !112}
!111 = !DILocation(line: 59, column: 5, scope: !55)
!112 = !{!"llvm.loop.isvectorized", i32 1}
!113 = !DILocation(line: 48, column: 33, scope: !96)
!114 = !DILocation(line: 48, column: 26, scope: !96)
!115 = !DILocation(line: 48, column: 24, scope: !96)
!116 = !DILocation(line: 48, column: 36, scope: !96)
!117 = !DILocation(line: 48, column: 45, scope: !96)
!118 = !DILocation(line: 48, column: 43, scope: !96)
!119 = !DILocation(line: 48, column: 17, scope: !97)
!120 = !DILocation(line: 48, column: 52, scope: !96)
!121 = !DILocation(line: 49, column: 24, scope: !122)
!122 = distinct !DILexicalBlock(scope: !96, file: !9, line: 48, column: 57)
!123 = !DILocation(line: 50, column: 13, scope: !122)
!124 = !DILocation(line: 46, column: 28, scope: !52)
!125 = distinct !{!125, !77, !126}
!126 = !DILocation(line: 52, column: 5, scope: !48)
!127 = !DILocation(line: 47, column: 32, scope: !98)
!128 = !DILocation(line: 61, column: 12, scope: !34)
!129 = !DILocation(line: 63, column: 5, scope: !34)
!130 = !DILocation(line: 64, column: 5, scope: !34)
!131 = !DILocation(line: 66, column: 5, scope: !34)
!132 = distinct !{!132, !103, !111, !133, !112}
!133 = !{!"llvm.loop.unroll.runtime.disable"}
!134 = !DILocation(line: 68, column: 1, scope: !34)
!135 = distinct !{!135, !99, !136}
!136 = !DILocation(line: 51, column: 9, scope: !50)

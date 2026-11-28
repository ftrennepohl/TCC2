; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @isqrt(i32 %n) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !28, metadata !DIExpression()), !dbg !31
  %cmp = icmp slt i32 %n, 1, !dbg !32
  br i1 %cmp, label %return, label %if.end, !dbg !34

if.end:                                           ; preds = %entry
  call void @llvm.dbg.value(metadata i32 %n, metadata !29, metadata !DIExpression()), !dbg !31
  %add = add nuw nsw i32 %n, 1, !dbg !35
  call void @llvm.dbg.value(metadata i32 %add, metadata !30, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_stack_value)), !dbg !31
  %y.014 = sdiv i32 %add, 2, !dbg !31
  call void @llvm.dbg.value(metadata i32 %y.014, metadata !30, metadata !DIExpression()), !dbg !31
  call void @llvm.dbg.value(metadata i32 %n, metadata !29, metadata !DIExpression()), !dbg !31
  %cmp115 = icmp slt i32 %y.014, %n, !dbg !36
  br i1 %cmp115, label %while.body, label %return, !dbg !37

while.body:                                       ; preds = %if.end, %while.body
  %y.016 = phi i32 [ %y.0, %while.body ], [ %y.014, %if.end ]
  call void @llvm.dbg.value(metadata i32 %y.016, metadata !29, metadata !DIExpression()), !dbg !31
  %div2 = sdiv i32 %n, %y.016, !dbg !38
  %add3 = add nsw i32 %div2, %y.016, !dbg !40
  call void @llvm.dbg.value(metadata i32 %add3, metadata !30, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_stack_value)), !dbg !31
  %y.0 = sdiv i32 %add3, 2, !dbg !31
  call void @llvm.dbg.value(metadata i32 %y.0, metadata !30, metadata !DIExpression()), !dbg !31
  %cmp1 = icmp slt i32 %y.0, %y.016, !dbg !36
  br i1 %cmp1, label %while.body, label %return, !dbg !37, !llvm.loop !41

return:                                           ; preds = %while.body, %if.end, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ %n, %if.end ], [ %y.016, %while.body ], !dbg !31
  ret i32 %retval.0, !dbg !43
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !44 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !50, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i8** %argv, metadata !51, metadata !DIExpression()), !dbg !69
  %cmp = icmp slt i32 %argc, 2, !dbg !70
  br i1 %cmp, label %return, label %if.end, !dbg !72

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !73
  call void @llvm.dbg.value(metadata i32 %sub, metadata !52, metadata !DIExpression()), !dbg !69
  %conv = sext i32 %sub to i64, !dbg !74
  %mul = shl nuw nsw i64 %conv, 2, !dbg !75
  %call = tail call i8* @malloc(i64 %mul), !dbg !76
  %0 = bitcast i8* %call to i32*, !dbg !77
  call void @llvm.dbg.value(metadata i32* %0, metadata !53, metadata !DIExpression()), !dbg !69
  %tobool = icmp eq i8* %call, null, !dbg !78
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !80

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !54, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i32 0, metadata !55, metadata !DIExpression()), !dbg !81
  %wide.trip.count64 = zext i32 %sub to i64, !dbg !82
  br label %for.body, !dbg !83

for.body14.preheader:                             ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %add8, metadata !54, metadata !DIExpression()), !dbg !69
  %div = sdiv i32 %add8, %sub, !dbg !84
  call void @llvm.dbg.value(metadata i32 %div, metadata !60, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i32 0, metadata !61, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i32 0, metadata !62, metadata !DIExpression()), !dbg !85
  %wide.trip.count = zext i32 %sub to i64, !dbg !86
  %min.iters.check = icmp ult i32 %sub, 8, !dbg !87
  br i1 %min.iters.check, label %for.body14.preheader76, label %vector.ph, !dbg !87

for.body14.preheader76:                           ; preds = %middle.block, %for.body14.preheader
  %indvars.iv.ph = phi i64 [ 0, %for.body14.preheader ], [ %n.vec, %middle.block ]
  %squared_diff_sum.056.ph = phi i32 [ 0, %for.body14.preheader ], [ %35, %middle.block ]
  br label %for.body14, !dbg !87

vector.ph:                                        ; preds = %for.body14.preheader
  %n.vec = and i64 %wide.trip.count, 4294967288, !dbg !87
  %broadcast.splatinsert69 = insertelement <4 x i32> undef, i32 %div, i32 0, !dbg !87
  %broadcast.splat70 = shufflevector <4 x i32> %broadcast.splatinsert69, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !87
  %broadcast.splatinsert71 = insertelement <4 x i32> undef, i32 %div, i32 0, !dbg !87
  %broadcast.splat72 = shufflevector <4 x i32> %broadcast.splatinsert71, <4 x i32> undef, <4 x i32> zeroinitializer, !dbg !87
  %1 = add nsw i64 %n.vec, -8, !dbg !87
  %2 = lshr exact i64 %1, 3, !dbg !87
  %3 = add nuw nsw i64 %2, 1, !dbg !87
  %xtraiter = and i64 %3, 1, !dbg !87
  %4 = icmp eq i64 %1, 0, !dbg !87
  br i1 %4, label %middle.block.unr-lcssa, label %vector.ph.new, !dbg !87

vector.ph.new:                                    ; preds = %vector.ph
  %unroll_iter = sub nuw nsw i64 %3, %xtraiter, !dbg !87
  br label %vector.body, !dbg !87

vector.body:                                      ; preds = %vector.body, %vector.ph.new
  %index = phi i64 [ 0, %vector.ph.new ], [ %index.next.1, %vector.body ], !dbg !88
  %vec.phi = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %23, %vector.body ]
  %vec.phi67 = phi <4 x i32> [ zeroinitializer, %vector.ph.new ], [ %24, %vector.body ]
  %niter = phi i64 [ %unroll_iter, %vector.ph.new ], [ %niter.nsub.1, %vector.body ]
  %5 = getelementptr inbounds i32, i32* %0, i64 %index, !dbg !89
  %6 = bitcast i32* %5 to <4 x i32>*, !dbg !89
  %wide.load = load <4 x i32>, <4 x i32>* %6, align 4, !dbg !89, !tbaa !90
  %7 = getelementptr inbounds i32, i32* %5, i64 4, !dbg !89
  %8 = bitcast i32* %7 to <4 x i32>*, !dbg !89
  %wide.load68 = load <4 x i32>, <4 x i32>* %8, align 4, !dbg !89, !tbaa !90
  %9 = sub nsw <4 x i32> %wide.load, %broadcast.splat70, !dbg !94
  %10 = sub nsw <4 x i32> %wide.load68, %broadcast.splat72, !dbg !94
  %11 = mul nsw <4 x i32> %9, %9, !dbg !95
  %12 = mul nsw <4 x i32> %10, %10, !dbg !95
  %13 = add <4 x i32> %11, %vec.phi, !dbg !96
  %14 = add <4 x i32> %12, %vec.phi67, !dbg !96
  %index.next = or i64 %index, 8, !dbg !88
  %15 = getelementptr inbounds i32, i32* %0, i64 %index.next, !dbg !89
  %16 = bitcast i32* %15 to <4 x i32>*, !dbg !89
  %wide.load.1 = load <4 x i32>, <4 x i32>* %16, align 4, !dbg !89, !tbaa !90
  %17 = getelementptr inbounds i32, i32* %15, i64 4, !dbg !89
  %18 = bitcast i32* %17 to <4 x i32>*, !dbg !89
  %wide.load68.1 = load <4 x i32>, <4 x i32>* %18, align 4, !dbg !89, !tbaa !90
  %19 = sub nsw <4 x i32> %wide.load.1, %broadcast.splat70, !dbg !94
  %20 = sub nsw <4 x i32> %wide.load68.1, %broadcast.splat72, !dbg !94
  %21 = mul nsw <4 x i32> %19, %19, !dbg !95
  %22 = mul nsw <4 x i32> %20, %20, !dbg !95
  %23 = add <4 x i32> %21, %13, !dbg !96
  %24 = add <4 x i32> %22, %14, !dbg !96
  %index.next.1 = add i64 %index, 16, !dbg !88
  %niter.nsub.1 = add i64 %niter, -2, !dbg !88
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !88
  br i1 %niter.ncmp.1, label %middle.block.unr-lcssa, label %vector.body, !dbg !88, !llvm.loop !97

middle.block.unr-lcssa:                           ; preds = %vector.body, %vector.ph
  %.lcssa78.ph = phi <4 x i32> [ undef, %vector.ph ], [ %23, %vector.body ]
  %.lcssa.ph = phi <4 x i32> [ undef, %vector.ph ], [ %24, %vector.body ]
  %index.unr = phi i64 [ 0, %vector.ph ], [ %index.next.1, %vector.body ]
  %vec.phi.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %23, %vector.body ]
  %vec.phi67.unr = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %24, %vector.body ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !88
  br i1 %lcmp.mod, label %middle.block, label %vector.body.epil, !dbg !88

vector.body.epil:                                 ; preds = %middle.block.unr-lcssa
  %25 = getelementptr inbounds i32, i32* %0, i64 %index.unr, !dbg !89
  %26 = bitcast i32* %25 to <4 x i32>*, !dbg !89
  %wide.load.epil = load <4 x i32>, <4 x i32>* %26, align 4, !dbg !89, !tbaa !90
  %27 = getelementptr inbounds i32, i32* %25, i64 4, !dbg !89
  %28 = bitcast i32* %27 to <4 x i32>*, !dbg !89
  %wide.load68.epil = load <4 x i32>, <4 x i32>* %28, align 4, !dbg !89, !tbaa !90
  %29 = sub nsw <4 x i32> %wide.load.epil, %broadcast.splat70, !dbg !94
  %30 = sub nsw <4 x i32> %wide.load68.epil, %broadcast.splat72, !dbg !94
  %31 = mul nsw <4 x i32> %30, %30, !dbg !95
  %32 = add <4 x i32> %31, %vec.phi67.unr, !dbg !96
  %33 = mul nsw <4 x i32> %29, %29, !dbg !95
  %34 = add <4 x i32> %33, %vec.phi.unr, !dbg !96
  br label %middle.block, !dbg !87

middle.block:                                     ; preds = %middle.block.unr-lcssa, %vector.body.epil
  %.lcssa78 = phi <4 x i32> [ %.lcssa78.ph, %middle.block.unr-lcssa ], [ %34, %vector.body.epil ], !dbg !96
  %.lcssa = phi <4 x i32> [ %.lcssa.ph, %middle.block.unr-lcssa ], [ %32, %vector.body.epil ], !dbg !96
  %bin.rdx = add <4 x i32> %.lcssa, %.lcssa78, !dbg !87
  %rdx.shuf = shufflevector <4 x i32> %bin.rdx, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !87
  %bin.rdx73 = add <4 x i32> %bin.rdx, %rdx.shuf, !dbg !87
  %rdx.shuf74 = shufflevector <4 x i32> %bin.rdx73, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !87
  %bin.rdx75 = add <4 x i32> %bin.rdx73, %rdx.shuf74, !dbg !87
  %35 = extractelement <4 x i32> %bin.rdx75, i32 0, !dbg !87
  %cmp.n = icmp eq i64 %n.vec, %wide.trip.count, !dbg !87
  br i1 %cmp.n, label %for.cond.cleanup13, label %for.body14.preheader76, !dbg !87

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv62 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next63, %for.body ]
  %sum.060 = phi i32 [ 0, %for.body.preheader ], [ %add8, %for.body ]
  call void @llvm.dbg.value(metadata i32 %sum.060, metadata !54, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i64 %indvars.iv62, metadata !55, metadata !DIExpression()), !dbg !81
  %indvars.iv.next63 = add nuw nsw i64 %indvars.iv62, 1, !dbg !100
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next63, !dbg !101
  %36 = load i8*, i8** %arrayidx, align 8, !dbg !101, !tbaa !102
  %call5 = tail call i32 @atoi(i8* %36), !dbg !104
  call void @llvm.dbg.value(metadata i32 %call5, metadata !57, metadata !DIExpression()), !dbg !105
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv62, !dbg !106
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !107, !tbaa !90
  %add8 = add nsw i32 %call5, %sum.060, !dbg !108
  call void @llvm.dbg.value(metadata i32 %add8, metadata !54, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next63, metadata !55, metadata !DIExpression()), !dbg !81
  %exitcond65 = icmp eq i64 %indvars.iv.next63, %wide.trip.count64, !dbg !82
  br i1 %exitcond65, label %for.body14.preheader, label %for.body, !dbg !83, !llvm.loop !109

for.cond.cleanup13:                               ; preds = %for.body14, %middle.block
  %add19.lcssa = phi i32 [ %35, %middle.block ], [ %add19, %for.body14 ], !dbg !96
  call void @llvm.dbg.value(metadata i32 %add19.lcssa, metadata !61, metadata !DIExpression()), !dbg !69
  %div23 = sdiv i32 %add19.lcssa, %sub, !dbg !111
  call void @llvm.dbg.value(metadata i32 %div23, metadata !67, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.value(metadata i32 %div23, metadata !28, metadata !DIExpression()), !dbg !112
  %cmp.i = icmp slt i32 %div23, 1, !dbg !114
  br i1 %cmp.i, label %isqrt.exit, label %if.end.i, !dbg !115

if.end.i:                                         ; preds = %for.cond.cleanup13
  call void @llvm.dbg.value(metadata i32 %div23, metadata !29, metadata !DIExpression()), !dbg !112
  %add.i = add nuw nsw i32 %div23, 1, !dbg !116
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !30, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_stack_value)), !dbg !112
  %y.014.i = sdiv i32 %add.i, 2, !dbg !112
  call void @llvm.dbg.value(metadata i32 %y.014.i, metadata !30, metadata !DIExpression()), !dbg !112
  call void @llvm.dbg.value(metadata i32 %div23, metadata !29, metadata !DIExpression()), !dbg !112
  %cmp115.i = icmp slt i32 %y.014.i, %div23, !dbg !117
  br i1 %cmp115.i, label %while.body.i, label %isqrt.exit, !dbg !118

while.body.i:                                     ; preds = %if.end.i, %while.body.i
  %y.016.i = phi i32 [ %y.0.i, %while.body.i ], [ %y.014.i, %if.end.i ]
  call void @llvm.dbg.value(metadata i32 %y.016.i, metadata !29, metadata !DIExpression()), !dbg !112
  %div2.i = sdiv i32 %div23, %y.016.i, !dbg !119
  %add3.i = add nsw i32 %div2.i, %y.016.i, !dbg !120
  call void @llvm.dbg.value(metadata i32 %add3.i, metadata !30, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_stack_value)), !dbg !112
  %y.0.i = sdiv i32 %add3.i, 2, !dbg !112
  call void @llvm.dbg.value(metadata i32 %y.0.i, metadata !30, metadata !DIExpression()), !dbg !112
  %cmp1.i = icmp slt i32 %y.0.i, %y.016.i, !dbg !117
  br i1 %cmp1.i, label %while.body.i, label %isqrt.exit, !dbg !118, !llvm.loop !121

isqrt.exit:                                       ; preds = %while.body.i, %for.cond.cleanup13, %if.end.i
  %retval.0.i = phi i32 [ 0, %for.cond.cleanup13 ], [ %div23, %if.end.i ], [ %y.016.i, %while.body.i ], !dbg !112
  call void @llvm.dbg.value(metadata i32 %retval.0.i, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 %retval.0.i, i32* @result, align 4, !dbg !123, !tbaa !90
  tail call void @free(i8* %call), !dbg !124
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !125
  br label %return

for.body14:                                       ; preds = %for.body14.preheader76, %for.body14
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body14 ], [ %indvars.iv.ph, %for.body14.preheader76 ]
  %squared_diff_sum.056 = phi i32 [ %add19, %for.body14 ], [ %squared_diff_sum.056.ph, %for.body14.preheader76 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !62, metadata !DIExpression()), !dbg !85
  call void @llvm.dbg.value(metadata i32 %squared_diff_sum.056, metadata !61, metadata !DIExpression()), !dbg !69
  %arrayidx16 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !89
  %37 = load i32, i32* %arrayidx16, align 4, !dbg !89, !tbaa !90
  %sub17 = sub nsw i32 %37, %div, !dbg !94
  call void @llvm.dbg.value(metadata i32 %sub17, metadata !64, metadata !DIExpression()), !dbg !126
  %mul18 = mul nsw i32 %sub17, %sub17, !dbg !95
  %add19 = add nuw nsw i32 %mul18, %squared_diff_sum.056, !dbg !96
  call void @llvm.dbg.value(metadata i32 %add19, metadata !61, metadata !DIExpression()), !dbg !69
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !88
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !62, metadata !DIExpression()), !dbg !85
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !86
  br i1 %exitcond, label %for.cond.cleanup13, label %for.body14, !dbg !87, !llvm.loop !127

return:                                           ; preds = %isqrt.exit, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %isqrt.exit ], [ 1, %if.end ], !dbg !69
  ret i32 %retval.1, !dbg !129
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 19, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/stddev.c", directory: "/CC-Artifact")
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
!24 = distinct !DISubprogram(name: "isqrt", scope: !9, file: !9, line: 26, type: !25, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !27)
!25 = !DISubroutineType(types: !26)
!26 = !{!7, !7}
!27 = !{!28, !29, !30}
!28 = !DILocalVariable(name: "n", arg: 1, scope: !24, file: !9, line: 26, type: !7)
!29 = !DILocalVariable(name: "x", scope: !24, file: !9, line: 28, type: !7)
!30 = !DILocalVariable(name: "y", scope: !24, file: !9, line: 29, type: !7)
!31 = !DILocation(line: 0, scope: !24)
!32 = !DILocation(line: 27, column: 11, scope: !33)
!33 = distinct !DILexicalBlock(scope: !24, file: !9, line: 27, column: 9)
!34 = !DILocation(line: 27, column: 9, scope: !24)
!35 = !DILocation(line: 29, column: 16, scope: !24)
!36 = !DILocation(line: 30, column: 14, scope: !24)
!37 = !DILocation(line: 30, column: 5, scope: !24)
!38 = !DILocation(line: 32, column: 20, scope: !39)
!39 = distinct !DILexicalBlock(scope: !24, file: !9, line: 30, column: 19)
!40 = !DILocation(line: 32, column: 16, scope: !39)
!41 = distinct !{!41, !37, !42}
!42 = !DILocation(line: 33, column: 5, scope: !24)
!43 = !DILocation(line: 35, column: 1, scope: !24)
!44 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 37, type: !45, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !49)
!45 = !DISubroutineType(types: !46)
!46 = !{!7, !7, !47}
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!49 = !{!50, !51, !52, !53, !54, !55, !57, !60, !61, !62, !64, !67, !68}
!50 = !DILocalVariable(name: "argc", arg: 1, scope: !44, file: !9, line: 37, type: !7)
!51 = !DILocalVariable(name: "argv", arg: 2, scope: !44, file: !9, line: 37, type: !47)
!52 = !DILocalVariable(name: "n", scope: !44, file: !9, line: 42, type: !7)
!53 = !DILocalVariable(name: "arr", scope: !44, file: !9, line: 43, type: !6)
!54 = !DILocalVariable(name: "sum", scope: !44, file: !9, line: 48, type: !7)
!55 = !DILocalVariable(name: "i", scope: !56, file: !9, line: 49, type: !7)
!56 = distinct !DILexicalBlock(scope: !44, file: !9, line: 49, column: 5)
!57 = !DILocalVariable(name: "val", scope: !58, file: !9, line: 50, type: !7)
!58 = distinct !DILexicalBlock(scope: !59, file: !9, line: 49, column: 33)
!59 = distinct !DILexicalBlock(scope: !56, file: !9, line: 49, column: 5)
!60 = !DILocalVariable(name: "mean", scope: !44, file: !9, line: 55, type: !7)
!61 = !DILocalVariable(name: "squared_diff_sum", scope: !44, file: !9, line: 57, type: !7)
!62 = !DILocalVariable(name: "i", scope: !63, file: !9, line: 58, type: !7)
!63 = distinct !DILexicalBlock(scope: !44, file: !9, line: 58, column: 5)
!64 = !DILocalVariable(name: "diff", scope: !65, file: !9, line: 59, type: !7)
!65 = distinct !DILexicalBlock(scope: !66, file: !9, line: 58, column: 33)
!66 = distinct !DILexicalBlock(scope: !63, file: !9, line: 58, column: 5)
!67 = !DILocalVariable(name: "variance", scope: !44, file: !9, line: 63, type: !7)
!68 = !DILocalVariable(name: "stddev", scope: !44, file: !9, line: 64, type: !7)
!69 = !DILocation(line: 0, scope: !44)
!70 = !DILocation(line: 38, column: 14, scope: !71)
!71 = distinct !DILexicalBlock(scope: !44, file: !9, line: 38, column: 9)
!72 = !DILocation(line: 38, column: 9, scope: !44)
!73 = !DILocation(line: 42, column: 18, scope: !44)
!74 = !DILocation(line: 43, column: 30, scope: !44)
!75 = !DILocation(line: 43, column: 32, scope: !44)
!76 = !DILocation(line: 43, column: 23, scope: !44)
!77 = !DILocation(line: 43, column: 16, scope: !44)
!78 = !DILocation(line: 44, column: 10, scope: !79)
!79 = distinct !DILexicalBlock(scope: !44, file: !9, line: 44, column: 9)
!80 = !DILocation(line: 44, column: 9, scope: !44)
!81 = !DILocation(line: 0, scope: !56)
!82 = !DILocation(line: 49, column: 23, scope: !59)
!83 = !DILocation(line: 49, column: 5, scope: !56)
!84 = !DILocation(line: 55, column: 20, scope: !44)
!85 = !DILocation(line: 0, scope: !63)
!86 = !DILocation(line: 58, column: 23, scope: !66)
!87 = !DILocation(line: 58, column: 5, scope: !63)
!88 = !DILocation(line: 58, column: 28, scope: !66)
!89 = !DILocation(line: 59, column: 20, scope: !65)
!90 = !{!91, !91, i64 0}
!91 = !{!"int", !92, i64 0}
!92 = !{!"omnipotent char", !93, i64 0}
!93 = !{!"Simple C/C++ TBAA"}
!94 = !DILocation(line: 59, column: 27, scope: !65)
!95 = !DILocation(line: 60, column: 34, scope: !65)
!96 = !DILocation(line: 60, column: 26, scope: !65)
!97 = distinct !{!97, !87, !98, !99}
!98 = !DILocation(line: 61, column: 5, scope: !63)
!99 = !{!"llvm.loop.isvectorized", i32 1}
!100 = !DILocation(line: 50, column: 31, scope: !58)
!101 = !DILocation(line: 50, column: 24, scope: !58)
!102 = !{!103, !103, i64 0}
!103 = !{!"any pointer", !92, i64 0}
!104 = !DILocation(line: 50, column: 19, scope: !58)
!105 = !DILocation(line: 0, scope: !58)
!106 = !DILocation(line: 51, column: 9, scope: !58)
!107 = !DILocation(line: 51, column: 16, scope: !58)
!108 = !DILocation(line: 52, column: 13, scope: !58)
!109 = distinct !{!109, !83, !110}
!110 = !DILocation(line: 53, column: 5, scope: !56)
!111 = !DILocation(line: 63, column: 37, scope: !44)
!112 = !DILocation(line: 0, scope: !24, inlinedAt: !113)
!113 = distinct !DILocation(line: 64, column: 18, scope: !44)
!114 = !DILocation(line: 27, column: 11, scope: !33, inlinedAt: !113)
!115 = !DILocation(line: 27, column: 9, scope: !24, inlinedAt: !113)
!116 = !DILocation(line: 29, column: 16, scope: !24, inlinedAt: !113)
!117 = !DILocation(line: 30, column: 14, scope: !24, inlinedAt: !113)
!118 = !DILocation(line: 30, column: 5, scope: !24, inlinedAt: !113)
!119 = !DILocation(line: 32, column: 20, scope: !39, inlinedAt: !113)
!120 = !DILocation(line: 32, column: 16, scope: !39, inlinedAt: !113)
!121 = distinct !{!121, !118, !122}
!122 = !DILocation(line: 33, column: 5, scope: !24, inlinedAt: !113)
!123 = !DILocation(line: 66, column: 12, scope: !44)
!124 = !DILocation(line: 68, column: 5, scope: !44)
!125 = !DILocation(line: 70, column: 5, scope: !44)
!126 = !DILocation(line: 0, scope: !65)
!127 = distinct !{!127, !87, !98, !128, !99}
!128 = !{!"llvm.loop.unroll.runtime.disable"}
!129 = !DILocation(line: 73, column: 1, scope: !44)

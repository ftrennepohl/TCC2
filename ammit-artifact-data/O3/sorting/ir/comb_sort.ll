; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @comb_sort(i32* nocapture %arr, i32 %n) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !29, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %n, metadata !30, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %n, metadata !31, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 1, metadata !32, metadata !DIExpression()), !dbg !36
  %sext = sext i32 %n to i64
  %0 = sub nsw i64 0, %sext, !dbg !37
  br label %while.body, !dbg !38

while.cond.loopexit.loopexit.unr-lcssa:           ; preds = %for.inc.1, %for.body.preheader
  %swapped.2.lcssa.ph = phi i32 [ undef, %for.body.preheader ], [ %swapped.2.1, %for.inc.1 ]
  %indvars.iv46.unr = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next47.1, %for.inc.1 ]
  %indvars.iv.unr = phi i64 [ %7, %for.body.preheader ], [ %indvars.iv.next.1, %for.inc.1 ]
  %swapped.141.unr = phi i32 [ 0, %for.body.preheader ], [ %swapped.2.1, %for.inc.1 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !39
  br i1 %lcmp.mod, label %while.cond.loopexit, label %for.body.epil, !dbg !39

for.body.epil:                                    ; preds = %while.cond.loopexit.loopexit.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv46.unr, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %swapped.141.unr, metadata !32, metadata !DIExpression()), !dbg !36
  %arrayidx.epil = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv46.unr, !dbg !42
  %1 = load i32, i32* %arrayidx.epil, align 4, !dbg !42, !tbaa !44
  %arrayidx9.epil = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.unr, !dbg !48
  %2 = load i32, i32* %arrayidx9.epil, align 4, !dbg !48, !tbaa !44
  %cmp10.epil = icmp sgt i32 %1, %2, !dbg !49
  br i1 %cmp10.epil, label %if.then11.epil, label %while.cond.loopexit, !dbg !39

if.then11.epil:                                   ; preds = %for.body.epil
  call void @llvm.dbg.value(metadata i32* %arrayidx.epil, metadata !50, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32* %arrayidx9.epil, metadata !55, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %1, metadata !56, metadata !DIExpression()), !dbg !57
  store i32 %2, i32* %arrayidx.epil, align 4, !dbg !60, !tbaa !44
  store i32 %1, i32* %arrayidx9.epil, align 4, !dbg !61, !tbaa !44
  call void @llvm.dbg.value(metadata i32 1, metadata !32, metadata !DIExpression()), !dbg !36
  br label %while.cond.loopexit, !dbg !62

while.cond.loopexit:                              ; preds = %while.cond.loopexit.loopexit.unr-lcssa, %for.body.epil, %if.then11.epil, %while.body
  %swapped.1.lcssa = phi i32 [ 0, %while.body ], [ %swapped.2.lcssa.ph, %while.cond.loopexit.loopexit.unr-lcssa ], [ 1, %if.then11.epil ], [ %swapped.141.unr, %for.body.epil ], !dbg !63
  call void @llvm.dbg.value(metadata i32 %swapped.1.lcssa, metadata !32, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %spec.store.select18, metadata !31, metadata !DIExpression()), !dbg !36
  %tobool = icmp ne i32 %swapped.1.lcssa, 0, !dbg !64
  %3 = or i1 %6, %tobool, !dbg !64
  br i1 %3, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %entry, %while.cond.loopexit
  %gap.045 = phi i32 [ %n, %entry ], [ %spec.store.select18, %while.cond.loopexit ]
  call void @llvm.dbg.value(metadata i32 %gap.045, metadata !31, metadata !DIExpression()), !dbg !36
  %mul = mul nsw i32 %gap.045, 10, !dbg !65
  %div = sdiv i32 %mul, 13, !dbg !66
  call void @llvm.dbg.value(metadata i32 %div, metadata !31, metadata !DIExpression()), !dbg !36
  %mul.off = add i32 %mul, -117, !dbg !67
  %4 = icmp ult i32 %mul.off, 13, !dbg !67
  %mul.off38 = add i32 %mul, -130, !dbg !69
  %5 = icmp ult i32 %mul.off38, 13, !dbg !69
  %or.cond = or i1 %4, %5, !dbg !70
  %spec.store.select = select i1 %or.cond, i32 11, i32 %div, !dbg !70
  call void @llvm.dbg.value(metadata i32 %spec.store.select, metadata !31, metadata !DIExpression()), !dbg !36
  %6 = icmp sgt i32 %spec.store.select, 1, !dbg !71
  %spec.store.select18 = select i1 %6, i32 %spec.store.select, i32 1, !dbg !71
  call void @llvm.dbg.value(metadata i32 %spec.store.select18, metadata !31, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 0, metadata !32, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 0, metadata !33, metadata !DIExpression()), !dbg !37
  %cmp640 = icmp slt i32 %spec.store.select18, %n, !dbg !72
  br i1 %cmp640, label %for.body.preheader, label %while.cond.loopexit, !dbg !73, !llvm.loop !74

for.body.preheader:                               ; preds = %while.body
  %7 = zext i32 %spec.store.select18 to i64, !dbg !73
  %8 = sub nsw i64 %sext, %7, !dbg !73
  %9 = xor i64 %7, -1, !dbg !73
  %xtraiter = and i64 %8, 1, !dbg !73
  %10 = icmp eq i64 %9, %0, !dbg !73
  br i1 %10, label %while.cond.loopexit.loopexit.unr-lcssa, label %for.body.preheader.new, !dbg !73

for.body.preheader.new:                           ; preds = %for.body.preheader
  %unroll_iter = sub nsw i64 %8, %xtraiter, !dbg !73
  br label %for.body, !dbg !73

for.body:                                         ; preds = %for.inc.1, %for.body.preheader.new
  %indvars.iv46 = phi i64 [ 0, %for.body.preheader.new ], [ %indvars.iv.next47.1, %for.inc.1 ]
  %indvars.iv = phi i64 [ %7, %for.body.preheader.new ], [ %indvars.iv.next.1, %for.inc.1 ]
  %swapped.141 = phi i32 [ 0, %for.body.preheader.new ], [ %swapped.2.1, %for.inc.1 ]
  %niter = phi i64 [ %unroll_iter, %for.body.preheader.new ], [ %niter.nsub.1, %for.inc.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv46, metadata !33, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i32 %swapped.141, metadata !32, metadata !DIExpression()), !dbg !36
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv46, !dbg !42
  %11 = load i32, i32* %arrayidx, align 4, !dbg !42, !tbaa !44
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !48
  %12 = load i32, i32* %arrayidx9, align 4, !dbg !48, !tbaa !44
  %cmp10 = icmp sgt i32 %11, %12, !dbg !49
  br i1 %cmp10, label %if.then11, label %for.inc, !dbg !39

if.then11:                                        ; preds = %for.body
  call void @llvm.dbg.value(metadata i32* %arrayidx, metadata !50, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32* %arrayidx9, metadata !55, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %11, metadata !56, metadata !DIExpression()), !dbg !57
  store i32 %12, i32* %arrayidx, align 4, !dbg !60, !tbaa !44
  store i32 %11, i32* %arrayidx9, align 4, !dbg !61, !tbaa !44
  call void @llvm.dbg.value(metadata i32 1, metadata !32, metadata !DIExpression()), !dbg !36
  br label %for.inc, !dbg !62

for.inc:                                          ; preds = %for.body, %if.then11
  %swapped.2 = phi i32 [ 1, %if.then11 ], [ %swapped.141, %for.body ], !dbg !63
  call void @llvm.dbg.value(metadata i32 %swapped.2, metadata !32, metadata !DIExpression()), !dbg !36
  %indvars.iv.next47 = or i64 %indvars.iv46, 1, !dbg !76
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next47, metadata !33, metadata !DIExpression()), !dbg !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !77
  %arrayidx.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next47, !dbg !42
  %13 = load i32, i32* %arrayidx.1, align 4, !dbg !42, !tbaa !44
  %arrayidx9.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next, !dbg !48
  %14 = load i32, i32* %arrayidx9.1, align 4, !dbg !48, !tbaa !44
  %cmp10.1 = icmp sgt i32 %13, %14, !dbg !49
  br i1 %cmp10.1, label %if.then11.1, label %for.inc.1, !dbg !39

while.end:                                        ; preds = %while.cond.loopexit
  ret void, !dbg !78

if.then11.1:                                      ; preds = %for.inc
  call void @llvm.dbg.value(metadata i32* %arrayidx.1, metadata !50, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32* %arrayidx9.1, metadata !55, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32 %13, metadata !56, metadata !DIExpression()), !dbg !57
  store i32 %14, i32* %arrayidx.1, align 4, !dbg !60, !tbaa !44
  store i32 %13, i32* %arrayidx9.1, align 4, !dbg !61, !tbaa !44
  call void @llvm.dbg.value(metadata i32 1, metadata !32, metadata !DIExpression()), !dbg !36
  br label %for.inc.1, !dbg !62

for.inc.1:                                        ; preds = %if.then11.1, %for.inc
  %swapped.2.1 = phi i32 [ 1, %if.then11.1 ], [ %swapped.2, %for.inc ], !dbg !63
  call void @llvm.dbg.value(metadata i32 %swapped.2.1, metadata !32, metadata !DIExpression()), !dbg !36
  %indvars.iv.next47.1 = add nuw nsw i64 %indvars.iv46, 2, !dbg !76
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next47.1, metadata !33, metadata !DIExpression()), !dbg !37
  %indvars.iv.next.1 = add nuw nsw i64 %indvars.iv, 2, !dbg !77
  %niter.nsub.1 = add i64 %niter, -2, !dbg !73
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !73
  br i1 %niter.ncmp.1, label %while.cond.loopexit.loopexit.unr-lcssa, label %for.body, !dbg !73, !llvm.loop !79
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !81 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !87, metadata !DIExpression()), !dbg !93
  call void @llvm.dbg.value(metadata i8** %argv, metadata !88, metadata !DIExpression()), !dbg !93
  %cmp = icmp slt i32 %argc, 2, !dbg !94
  br i1 %cmp, label %return, label %if.end, !dbg !96

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !97
  call void @llvm.dbg.value(metadata i32 %sub, metadata !89, metadata !DIExpression()), !dbg !93
  %conv = sext i32 %sub to i64, !dbg !98
  %mul = shl nuw nsw i64 %conv, 2, !dbg !99
  %call = tail call i8* @malloc(i64 %mul), !dbg !100
  %0 = bitcast i8* %call to i32*, !dbg !101
  call void @llvm.dbg.value(metadata i32* %0, metadata !90, metadata !DIExpression()), !dbg !93
  %tobool = icmp eq i8* %call, null, !dbg !102
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !104

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !91, metadata !DIExpression()), !dbg !105
  %wide.trip.count = zext i32 %sub to i64, !dbg !106
  br label %for.body, !dbg !108

while.cond.loopexit.i.loopexit.unr-lcssa:         ; preds = %for.inc.i.1, %for.body.preheader.i
  %swapped.2.i.lcssa.ph = phi i32 [ undef, %for.body.preheader.i ], [ %swapped.2.i.1, %for.inc.i.1 ]
  %indvars.iv46.i.unr = phi i64 [ 0, %for.body.preheader.i ], [ %indvars.iv.next47.i.1, %for.inc.i.1 ]
  %indvars.iv.i.unr = phi i64 [ %7, %for.body.preheader.i ], [ %indvars.iv.next.i.1, %for.inc.i.1 ]
  %swapped.141.i.unr = phi i32 [ 0, %for.body.preheader.i ], [ %swapped.2.i.1, %for.inc.i.1 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !109
  br i1 %lcmp.mod, label %while.cond.loopexit.i, label %for.body.i.epil, !dbg !109

for.body.i.epil:                                  ; preds = %while.cond.loopexit.i.loopexit.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv46.i.unr, metadata !33, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %swapped.141.i.unr, metadata !32, metadata !DIExpression()), !dbg !112
  %arrayidx.i.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv46.i.unr, !dbg !113
  %1 = load i32, i32* %arrayidx.i.epil, align 4, !dbg !113, !tbaa !44
  %arrayidx9.i.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i.unr, !dbg !114
  %2 = load i32, i32* %arrayidx9.i.epil, align 4, !dbg !114, !tbaa !44
  %cmp10.i.epil = icmp sgt i32 %1, %2, !dbg !115
  br i1 %cmp10.i.epil, label %if.then11.i.epil, label %while.cond.loopexit.i, !dbg !109

if.then11.i.epil:                                 ; preds = %for.body.i.epil
  call void @llvm.dbg.value(metadata i32* %arrayidx.i.epil, metadata !50, metadata !DIExpression()), !dbg !116
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i.epil, metadata !55, metadata !DIExpression()), !dbg !116
  call void @llvm.dbg.value(metadata i32 %1, metadata !56, metadata !DIExpression()), !dbg !116
  store i32 %2, i32* %arrayidx.i.epil, align 4, !dbg !118, !tbaa !44
  store i32 %1, i32* %arrayidx9.i.epil, align 4, !dbg !119, !tbaa !44
  call void @llvm.dbg.value(metadata i32 1, metadata !32, metadata !DIExpression()), !dbg !112
  br label %while.cond.loopexit.i, !dbg !120

while.cond.loopexit.i:                            ; preds = %while.cond.loopexit.i.loopexit.unr-lcssa, %for.body.i.epil, %if.then11.i.epil, %while.body.i
  %swapped.1.lcssa.i = phi i32 [ 0, %while.body.i ], [ %swapped.2.i.lcssa.ph, %while.cond.loopexit.i.loopexit.unr-lcssa ], [ 1, %if.then11.i.epil ], [ %swapped.141.i.unr, %for.body.i.epil ], !dbg !121
  call void @llvm.dbg.value(metadata i32 %swapped.1.lcssa.i, metadata !32, metadata !DIExpression()), !dbg !112
  call void @llvm.dbg.value(metadata i32 %spec.store.select18.i, metadata !31, metadata !DIExpression()), !dbg !112
  %tobool.i = icmp ne i32 %swapped.1.lcssa.i, 0, !dbg !122
  %3 = or i1 %6, %tobool.i, !dbg !122
  br i1 %3, label %while.body.i, label %comb_sort.exit, !dbg !123

while.body.i:                                     ; preds = %while.body.i.preheader, %while.cond.loopexit.i
  %gap.045.i = phi i32 [ %spec.store.select18.i, %while.cond.loopexit.i ], [ %sub, %while.body.i.preheader ]
  call void @llvm.dbg.value(metadata i32 %gap.045.i, metadata !31, metadata !DIExpression()), !dbg !112
  %mul.i = mul nsw i32 %gap.045.i, 10, !dbg !124
  %div.i = sdiv i32 %mul.i, 13, !dbg !125
  call void @llvm.dbg.value(metadata i32 %div.i, metadata !31, metadata !DIExpression()), !dbg !112
  %mul.off.i = add i32 %mul.i, -117, !dbg !126
  %4 = icmp ult i32 %mul.off.i, 13, !dbg !126
  %mul.off38.i = add i32 %mul.i, -130, !dbg !127
  %5 = icmp ult i32 %mul.off38.i, 13, !dbg !127
  %or.cond.i = or i1 %4, %5, !dbg !128
  %spec.store.select.i = select i1 %or.cond.i, i32 11, i32 %div.i, !dbg !128
  call void @llvm.dbg.value(metadata i32 %spec.store.select.i, metadata !31, metadata !DIExpression()), !dbg !112
  %6 = icmp sgt i32 %spec.store.select.i, 1, !dbg !129
  %spec.store.select18.i = select i1 %6, i32 %spec.store.select.i, i32 1, !dbg !129
  call void @llvm.dbg.value(metadata i32 %spec.store.select18.i, metadata !31, metadata !DIExpression()), !dbg !112
  call void @llvm.dbg.value(metadata i32 0, metadata !32, metadata !DIExpression()), !dbg !112
  call void @llvm.dbg.value(metadata i32 0, metadata !33, metadata !DIExpression()), !dbg !111
  %cmp640.i = icmp slt i32 %spec.store.select18.i, %sub, !dbg !130
  br i1 %cmp640.i, label %for.body.preheader.i, label %while.cond.loopexit.i, !dbg !131, !llvm.loop !132

for.body.preheader.i:                             ; preds = %while.body.i
  %7 = zext i32 %spec.store.select18.i to i64, !dbg !131
  %8 = sub nsw i64 %conv, %7, !dbg !131
  %9 = xor i64 %7, -1, !dbg !131
  %xtraiter = and i64 %8, 1, !dbg !131
  %10 = icmp eq i64 %9, %17, !dbg !131
  br i1 %10, label %while.cond.loopexit.i.loopexit.unr-lcssa, label %for.body.preheader.i.new, !dbg !131

for.body.preheader.i.new:                         ; preds = %for.body.preheader.i
  %unroll_iter = sub nsw i64 %8, %xtraiter, !dbg !131
  br label %for.body.i, !dbg !131

for.body.i:                                       ; preds = %for.inc.i.1, %for.body.preheader.i.new
  %indvars.iv46.i = phi i64 [ 0, %for.body.preheader.i.new ], [ %indvars.iv.next47.i.1, %for.inc.i.1 ]
  %indvars.iv.i = phi i64 [ %7, %for.body.preheader.i.new ], [ %indvars.iv.next.i.1, %for.inc.i.1 ]
  %swapped.141.i = phi i32 [ 0, %for.body.preheader.i.new ], [ %swapped.2.i.1, %for.inc.i.1 ]
  %niter = phi i64 [ %unroll_iter, %for.body.preheader.i.new ], [ %niter.nsub.1, %for.inc.i.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv46.i, metadata !33, metadata !DIExpression()), !dbg !111
  call void @llvm.dbg.value(metadata i32 %swapped.141.i, metadata !32, metadata !DIExpression()), !dbg !112
  %arrayidx.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv46.i, !dbg !113
  %11 = load i32, i32* %arrayidx.i, align 4, !dbg !113, !tbaa !44
  %arrayidx9.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i, !dbg !114
  %12 = load i32, i32* %arrayidx9.i, align 4, !dbg !114, !tbaa !44
  %cmp10.i = icmp sgt i32 %11, %12, !dbg !115
  br i1 %cmp10.i, label %if.then11.i, label %for.inc.i, !dbg !109

if.then11.i:                                      ; preds = %for.body.i
  call void @llvm.dbg.value(metadata i32* %arrayidx.i, metadata !50, metadata !DIExpression()), !dbg !116
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i, metadata !55, metadata !DIExpression()), !dbg !116
  call void @llvm.dbg.value(metadata i32 %11, metadata !56, metadata !DIExpression()), !dbg !116
  store i32 %12, i32* %arrayidx.i, align 4, !dbg !118, !tbaa !44
  store i32 %11, i32* %arrayidx9.i, align 4, !dbg !119, !tbaa !44
  call void @llvm.dbg.value(metadata i32 1, metadata !32, metadata !DIExpression()), !dbg !112
  br label %for.inc.i, !dbg !120

for.inc.i:                                        ; preds = %if.then11.i, %for.body.i
  %swapped.2.i = phi i32 [ 1, %if.then11.i ], [ %swapped.141.i, %for.body.i ], !dbg !121
  call void @llvm.dbg.value(metadata i32 %swapped.2.i, metadata !32, metadata !DIExpression()), !dbg !112
  %indvars.iv.next47.i = or i64 %indvars.iv46.i, 1, !dbg !134
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next47.i, metadata !33, metadata !DIExpression()), !dbg !111
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1, !dbg !135
  %arrayidx.i.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next47.i, !dbg !113
  %13 = load i32, i32* %arrayidx.i.1, align 4, !dbg !113, !tbaa !44
  %arrayidx9.i.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i, !dbg !114
  %14 = load i32, i32* %arrayidx9.i.1, align 4, !dbg !114, !tbaa !44
  %cmp10.i.1 = icmp sgt i32 %13, %14, !dbg !115
  br i1 %cmp10.i.1, label %if.then11.i.1, label %for.inc.i.1, !dbg !109

comb_sort.exit:                                   ; preds = %while.cond.loopexit.i
  %15 = load i32, i32* %0, align 4, !dbg !136, !tbaa !44
  store i32 %15, i32* @result, align 4, !dbg !137, !tbaa !44
  tail call void @free(i8* %call), !dbg !138
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !139
  br label %return, !dbg !140

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !91, metadata !DIExpression()), !dbg !105
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !141
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !143
  %16 = load i8*, i8** %arrayidx, align 8, !dbg !143, !tbaa !144
  %call5 = tail call i32 @atoi(i8* %16), !dbg !146
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !147
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !148, !tbaa !44
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !91, metadata !DIExpression()), !dbg !105
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !106
  br i1 %exitcond, label %while.body.i.preheader, label %for.body, !dbg !108, !llvm.loop !149

while.body.i.preheader:                           ; preds = %for.body
  %17 = sub nsw i64 0, %conv, !dbg !111
  br label %while.body.i, !dbg !131

return:                                           ; preds = %comb_sort.exit, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %comb_sort.exit ], [ 1, %if.end ], !dbg !93
  ret i32 %retval.1, !dbg !151

if.then11.i.1:                                    ; preds = %for.inc.i
  call void @llvm.dbg.value(metadata i32* %arrayidx.i.1, metadata !50, metadata !DIExpression()), !dbg !116
  call void @llvm.dbg.value(metadata i32* %arrayidx9.i.1, metadata !55, metadata !DIExpression()), !dbg !116
  call void @llvm.dbg.value(metadata i32 %13, metadata !56, metadata !DIExpression()), !dbg !116
  store i32 %14, i32* %arrayidx.i.1, align 4, !dbg !118, !tbaa !44
  store i32 %13, i32* %arrayidx9.i.1, align 4, !dbg !119, !tbaa !44
  call void @llvm.dbg.value(metadata i32 1, metadata !32, metadata !DIExpression()), !dbg !112
  br label %for.inc.i.1, !dbg !120

for.inc.i.1:                                      ; preds = %if.then11.i.1, %for.inc.i
  %swapped.2.i.1 = phi i32 [ 1, %if.then11.i.1 ], [ %swapped.2.i, %for.inc.i ], !dbg !121
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.1, metadata !32, metadata !DIExpression()), !dbg !112
  %indvars.iv.next47.i.1 = add nuw nsw i64 %indvars.iv46.i, 2, !dbg !134
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next47.i.1, metadata !33, metadata !DIExpression()), !dbg !111
  %indvars.iv.next.i.1 = add nuw nsw i64 %indvars.iv.i, 2, !dbg !135
  %niter.nsub.1 = add i64 %niter, -2, !dbg !131
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !131
  br i1 %niter.ncmp.1, label %while.cond.loopexit.i.loopexit.unr-lcssa, label %for.body.i, !dbg !131, !llvm.loop !152
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #2

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #4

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
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/comb_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 19, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "comb_sort", scope: !10, file: !10, line: 30, type: !26, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !7}
!28 = !{!29, !30, !31, !32, !33}
!29 = !DILocalVariable(name: "arr", arg: 1, scope: !25, file: !10, line: 30, type: !6)
!30 = !DILocalVariable(name: "n", arg: 2, scope: !25, file: !10, line: 30, type: !7)
!31 = !DILocalVariable(name: "gap", scope: !25, file: !10, line: 32, type: !7)
!32 = !DILocalVariable(name: "swapped", scope: !25, file: !10, line: 33, type: !7)
!33 = !DILocalVariable(name: "i", scope: !34, file: !10, line: 42, type: !7)
!34 = distinct !DILexicalBlock(scope: !35, file: !10, line: 42, column: 9)
!35 = distinct !DILexicalBlock(scope: !25, file: !10, line: 35, column: 32)
!36 = !DILocation(line: 0, scope: !25)
!37 = !DILocation(line: 0, scope: !34)
!38 = !DILocation(line: 35, column: 5, scope: !25)
!39 = !DILocation(line: 43, column: 17, scope: !40)
!40 = distinct !DILexicalBlock(scope: !41, file: !10, line: 42, column: 43)
!41 = distinct !DILexicalBlock(scope: !34, file: !10, line: 42, column: 9)
!42 = !DILocation(line: 43, column: 17, scope: !43)
!43 = distinct !DILexicalBlock(scope: !40, file: !10, line: 43, column: 17)
!44 = !{!45, !45, i64 0}
!45 = !{!"int", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C/C++ TBAA"}
!48 = !DILocation(line: 43, column: 26, scope: !43)
!49 = !DILocation(line: 43, column: 24, scope: !43)
!50 = !DILocalVariable(name: "a", arg: 1, scope: !51, file: !10, line: 22, type: !6)
!51 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 22, type: !52, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !54)
!52 = !DISubroutineType(types: !53)
!53 = !{null, !6, !6}
!54 = !{!50, !55, !56}
!55 = !DILocalVariable(name: "b", arg: 2, scope: !51, file: !10, line: 22, type: !6)
!56 = !DILocalVariable(name: "tmp", scope: !51, file: !10, line: 24, type: !7)
!57 = !DILocation(line: 0, scope: !51, inlinedAt: !58)
!58 = distinct !DILocation(line: 44, column: 17, scope: !59)
!59 = distinct !DILexicalBlock(scope: !43, file: !10, line: 43, column: 40)
!60 = !DILocation(line: 25, column: 8, scope: !51, inlinedAt: !58)
!61 = !DILocation(line: 26, column: 8, scope: !51, inlinedAt: !58)
!62 = !DILocation(line: 46, column: 13, scope: !59)
!63 = !DILocation(line: 0, scope: !35)
!64 = !DILocation(line: 35, column: 20, scope: !25)
!65 = !DILocation(line: 37, column: 20, scope: !35)
!66 = !DILocation(line: 37, column: 26, scope: !35)
!67 = !DILocation(line: 38, column: 17, scope: !68)
!68 = distinct !DILexicalBlock(scope: !35, file: !10, line: 38, column: 13)
!69 = !DILocation(line: 38, column: 29, scope: !68)
!70 = !DILocation(line: 38, column: 22, scope: !68)
!71 = !DILocation(line: 39, column: 13, scope: !35)
!72 = !DILocation(line: 42, column: 33, scope: !41)
!73 = !DILocation(line: 42, column: 9, scope: !34)
!74 = distinct !{!74, !38, !75}
!75 = !DILocation(line: 48, column: 5, scope: !25)
!76 = !DILocation(line: 42, column: 38, scope: !41)
!77 = !DILocation(line: 42, column: 27, scope: !41)
!78 = !DILocation(line: 49, column: 1, scope: !25)
!79 = distinct !{!79, !73, !80}
!80 = !DILocation(line: 47, column: 9, scope: !34)
!81 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 51, type: !82, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !86)
!82 = !DISubroutineType(types: !83)
!83 = !{!7, !7, !84}
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!86 = !{!87, !88, !89, !90, !91}
!87 = !DILocalVariable(name: "argc", arg: 1, scope: !81, file: !10, line: 51, type: !7)
!88 = !DILocalVariable(name: "argv", arg: 2, scope: !81, file: !10, line: 51, type: !84)
!89 = !DILocalVariable(name: "n", scope: !81, file: !10, line: 57, type: !7)
!90 = !DILocalVariable(name: "data", scope: !81, file: !10, line: 60, type: !6)
!91 = !DILocalVariable(name: "i", scope: !92, file: !10, line: 64, type: !7)
!92 = distinct !DILexicalBlock(scope: !81, file: !10, line: 64, column: 5)
!93 = !DILocation(line: 0, scope: !81)
!94 = !DILocation(line: 53, column: 14, scope: !95)
!95 = distinct !DILexicalBlock(scope: !81, file: !10, line: 53, column: 9)
!96 = !DILocation(line: 53, column: 9, scope: !81)
!97 = !DILocation(line: 57, column: 18, scope: !81)
!98 = !DILocation(line: 60, column: 31, scope: !81)
!99 = !DILocation(line: 60, column: 48, scope: !81)
!100 = !DILocation(line: 60, column: 24, scope: !81)
!101 = !DILocation(line: 60, column: 17, scope: !81)
!102 = !DILocation(line: 61, column: 10, scope: !103)
!103 = distinct !DILexicalBlock(scope: !81, file: !10, line: 61, column: 9)
!104 = !DILocation(line: 61, column: 9, scope: !81)
!105 = !DILocation(line: 0, scope: !92)
!106 = !DILocation(line: 64, column: 23, scope: !107)
!107 = distinct !DILexicalBlock(scope: !92, file: !10, line: 64, column: 5)
!108 = !DILocation(line: 64, column: 5, scope: !92)
!109 = !DILocation(line: 43, column: 17, scope: !40, inlinedAt: !110)
!110 = distinct !DILocation(line: 69, column: 5, scope: !81)
!111 = !DILocation(line: 0, scope: !34, inlinedAt: !110)
!112 = !DILocation(line: 0, scope: !25, inlinedAt: !110)
!113 = !DILocation(line: 43, column: 17, scope: !43, inlinedAt: !110)
!114 = !DILocation(line: 43, column: 26, scope: !43, inlinedAt: !110)
!115 = !DILocation(line: 43, column: 24, scope: !43, inlinedAt: !110)
!116 = !DILocation(line: 0, scope: !51, inlinedAt: !117)
!117 = distinct !DILocation(line: 44, column: 17, scope: !59, inlinedAt: !110)
!118 = !DILocation(line: 25, column: 8, scope: !51, inlinedAt: !117)
!119 = !DILocation(line: 26, column: 8, scope: !51, inlinedAt: !117)
!120 = !DILocation(line: 46, column: 13, scope: !59, inlinedAt: !110)
!121 = !DILocation(line: 0, scope: !35, inlinedAt: !110)
!122 = !DILocation(line: 35, column: 20, scope: !25, inlinedAt: !110)
!123 = !DILocation(line: 35, column: 5, scope: !25, inlinedAt: !110)
!124 = !DILocation(line: 37, column: 20, scope: !35, inlinedAt: !110)
!125 = !DILocation(line: 37, column: 26, scope: !35, inlinedAt: !110)
!126 = !DILocation(line: 38, column: 17, scope: !68, inlinedAt: !110)
!127 = !DILocation(line: 38, column: 29, scope: !68, inlinedAt: !110)
!128 = !DILocation(line: 38, column: 22, scope: !68, inlinedAt: !110)
!129 = !DILocation(line: 39, column: 13, scope: !35, inlinedAt: !110)
!130 = !DILocation(line: 42, column: 33, scope: !41, inlinedAt: !110)
!131 = !DILocation(line: 42, column: 9, scope: !34, inlinedAt: !110)
!132 = distinct !{!132, !123, !133}
!133 = !DILocation(line: 48, column: 5, scope: !25, inlinedAt: !110)
!134 = !DILocation(line: 42, column: 38, scope: !41, inlinedAt: !110)
!135 = !DILocation(line: 42, column: 27, scope: !41, inlinedAt: !110)
!136 = !DILocation(line: 72, column: 14, scope: !81)
!137 = !DILocation(line: 72, column: 12, scope: !81)
!138 = !DILocation(line: 74, column: 5, scope: !81)
!139 = !DILocation(line: 76, column: 5, scope: !81)
!140 = !DILocation(line: 77, column: 5, scope: !81)
!141 = !DILocation(line: 65, column: 31, scope: !142)
!142 = distinct !DILexicalBlock(scope: !107, file: !10, line: 64, column: 33)
!143 = !DILocation(line: 65, column: 24, scope: !142)
!144 = !{!145, !145, i64 0}
!145 = !{!"any pointer", !46, i64 0}
!146 = !DILocation(line: 65, column: 19, scope: !142)
!147 = !DILocation(line: 65, column: 9, scope: !142)
!148 = !DILocation(line: 65, column: 17, scope: !142)
!149 = distinct !{!149, !108, !150}
!150 = !DILocation(line: 66, column: 5, scope: !92)
!151 = !DILocation(line: 78, column: 1, scope: !81)
!152 = distinct !{!152, !131, !153}
!153 = !DILocation(line: 47, column: 9, scope: !34, inlinedAt: !110)

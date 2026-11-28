; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c"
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
define dso_local void @bubble_sort(i32* nocapture %arr, i32 %n) local_unnamed_addr #0 !dbg !41 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !45, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %n, metadata !46, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 0, metadata !47, metadata !DIExpression()), !dbg !54
  %cmp33 = icmp sgt i32 %n, 1, !dbg !55
  br i1 %cmp33, label %for.cond1.preheader.preheader, label %for.cond.cleanup, !dbg !56

for.cond1.preheader.preheader:                    ; preds = %entry
  %0 = add nsw i32 %n, -1, !dbg !56
  br label %for.cond1.preheader, !dbg !56

for.cond1.preheader:                              ; preds = %for.cond.cleanup5, %for.cond1.preheader.preheader
  %i.034 = phi i32 [ 0, %for.cond1.preheader.preheader ], [ %inc16, %for.cond.cleanup5 ]
  call void @llvm.dbg.value(metadata i32 %i.034, metadata !47, metadata !DIExpression()), !dbg !54
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !57
  %1 = xor i32 %i.034, -1, !dbg !58
  %2 = add i32 %1, %n, !dbg !58
  %3 = zext i32 %2 to i64, !dbg !58
  %4 = xor i32 %i.034, -1, !dbg !58
  %sub3 = add i32 %4, %n, !dbg !58
  %cmp431 = icmp sgt i32 %sub3, 0, !dbg !60
  br i1 %cmp431, label %for.body6.preheader, label %for.cond.cleanup5, !dbg !61

for.body6.preheader:                              ; preds = %for.cond1.preheader
  %.pre = load i32, i32* %arr, align 4, !dbg !62, !tbaa !33
  %xtraiter = and i64 %3, 1, !dbg !61
  %5 = icmp eq i32 %2, 1, !dbg !61
  br i1 %5, label %for.cond.cleanup5.loopexit.unr-lcssa, label %for.body6.preheader.new, !dbg !61

for.body6.preheader.new:                          ; preds = %for.body6.preheader
  %unroll_iter = sub nsw i64 %3, %xtraiter, !dbg !61
  br label %for.body6, !dbg !61

for.cond.cleanup:                                 ; preds = %for.cond.cleanup5, %entry
  ret void, !dbg !65

for.cond.cleanup5.loopexit.unr-lcssa:             ; preds = %for.inc.1, %for.body6.preheader
  %.unr = phi i32 [ %.pre, %for.body6.preheader ], [ %11, %for.inc.1 ]
  %indvars.iv.unr = phi i64 [ 0, %for.body6.preheader ], [ %indvars.iv.next.1, %for.inc.1 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !66
  br i1 %lcmp.mod, label %for.cond.cleanup5, label %for.body6.epil, !dbg !66

for.body6.epil:                                   ; preds = %for.cond.cleanup5.loopexit.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv.unr, metadata !49, metadata !DIExpression()), !dbg !57
  %indvars.iv.next.epil = add nuw nsw i64 %indvars.iv.unr, 1, !dbg !67
  %arrayidx8.epil = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next.epil, !dbg !68
  %6 = load i32, i32* %arrayidx8.epil, align 4, !dbg !68, !tbaa !33
  %cmp9.epil = icmp sgt i32 %.unr, %6, !dbg !69
  br i1 %cmp9.epil, label %if.then.epil, label %for.cond.cleanup5, !dbg !66

if.then.epil:                                     ; preds = %for.body6.epil
  %arrayidx.epil = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.unr, !dbg !62
  call void @llvm.dbg.value(metadata i32* %arrayidx.epil, metadata !28, metadata !DIExpression()), !dbg !70
  call void @llvm.dbg.value(metadata i32* %arrayidx8.epil, metadata !29, metadata !DIExpression()), !dbg !70
  call void @llvm.dbg.value(metadata i32 %.unr, metadata !30, metadata !DIExpression()), !dbg !70
  store i32 %6, i32* %arrayidx.epil, align 4, !dbg !73, !tbaa !33
  store i32 %.unr, i32* %arrayidx8.epil, align 4, !dbg !74, !tbaa !33
  br label %for.cond.cleanup5, !dbg !75

for.cond.cleanup5:                                ; preds = %for.cond.cleanup5.loopexit.unr-lcssa, %for.body6.epil, %if.then.epil, %for.cond1.preheader
  %inc16 = add nuw nsw i32 %i.034, 1, !dbg !76
  call void @llvm.dbg.value(metadata i32 %inc16, metadata !47, metadata !DIExpression()), !dbg !54
  %exitcond37 = icmp eq i32 %inc16, %0, !dbg !55
  br i1 %exitcond37, label %for.cond.cleanup, label %for.cond1.preheader, !dbg !56, !llvm.loop !77

for.body6:                                        ; preds = %for.inc.1, %for.body6.preheader.new
  %7 = phi i32 [ %.pre, %for.body6.preheader.new ], [ %11, %for.inc.1 ], !dbg !62
  %indvars.iv = phi i64 [ 0, %for.body6.preheader.new ], [ %indvars.iv.next.1, %for.inc.1 ]
  %niter = phi i64 [ %unroll_iter, %for.body6.preheader.new ], [ %niter.nsub.1, %for.inc.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !57
  %indvars.iv.next = or i64 %indvars.iv, 1, !dbg !67
  %arrayidx8 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next, !dbg !68
  %8 = load i32, i32* %arrayidx8, align 4, !dbg !68, !tbaa !33
  %cmp9 = icmp sgt i32 %7, %8, !dbg !69
  br i1 %cmp9, label %if.then, label %for.inc, !dbg !66

if.then:                                          ; preds = %for.body6
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !62
  call void @llvm.dbg.value(metadata i32* %arrayidx, metadata !28, metadata !DIExpression()), !dbg !70
  call void @llvm.dbg.value(metadata i32* %arrayidx8, metadata !29, metadata !DIExpression()), !dbg !70
  call void @llvm.dbg.value(metadata i32 %7, metadata !30, metadata !DIExpression()), !dbg !70
  store i32 %8, i32* %arrayidx, align 4, !dbg !73, !tbaa !33
  store i32 %7, i32* %arrayidx8, align 4, !dbg !74, !tbaa !33
  br label %for.inc, !dbg !75

for.inc:                                          ; preds = %for.body6, %if.then
  %9 = phi i32 [ %8, %for.body6 ], [ %7, %if.then ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !49, metadata !DIExpression()), !dbg !57
  %indvars.iv.next.1 = add nuw nsw i64 %indvars.iv, 2, !dbg !67
  %arrayidx8.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next.1, !dbg !68
  %10 = load i32, i32* %arrayidx8.1, align 4, !dbg !68, !tbaa !33
  %cmp9.1 = icmp sgt i32 %9, %10, !dbg !69
  br i1 %cmp9.1, label %if.then.1, label %for.inc.1, !dbg !66

if.then.1:                                        ; preds = %for.inc
  %arrayidx.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next, !dbg !62
  call void @llvm.dbg.value(metadata i32* %arrayidx.1, metadata !28, metadata !DIExpression()), !dbg !70
  call void @llvm.dbg.value(metadata i32* %arrayidx8.1, metadata !29, metadata !DIExpression()), !dbg !70
  call void @llvm.dbg.value(metadata i32 %9, metadata !30, metadata !DIExpression()), !dbg !70
  store i32 %10, i32* %arrayidx.1, align 4, !dbg !73, !tbaa !33
  store i32 %9, i32* %arrayidx8.1, align 4, !dbg !74, !tbaa !33
  br label %for.inc.1, !dbg !75

for.inc.1:                                        ; preds = %if.then.1, %for.inc
  %11 = phi i32 [ %10, %for.inc ], [ %9, %if.then.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.1, metadata !49, metadata !DIExpression()), !dbg !57
  %niter.nsub.1 = add i64 %niter, -2, !dbg !61
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !61
  br i1 %niter.ncmp.1, label %for.cond.cleanup5.loopexit.unr-lcssa, label %for.body6, !dbg !61, !llvm.loop !79
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !81 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !87, metadata !DIExpression()), !dbg !95
  call void @llvm.dbg.value(metadata i8** %argv, metadata !88, metadata !DIExpression()), !dbg !95
  %cmp = icmp slt i32 %argc, 3, !dbg !96
  br i1 %cmp, label %return, label %if.end, !dbg !98

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !99
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !99, !tbaa !100
  %call = tail call i32 @atoi(i8* %0), !dbg !102
  call void @llvm.dbg.value(metadata i32 %call, metadata !89, metadata !DIExpression()), !dbg !95
  %sub = add nsw i32 %argc, -2, !dbg !103
  call void @llvm.dbg.value(metadata i32 %sub, metadata !90, metadata !DIExpression()), !dbg !95
  %cmp1 = icmp slt i32 %call, 1, !dbg !104
  %cmp2 = icmp sgt i32 %call, %sub, !dbg !106
  %or.cond = or i1 %cmp1, %cmp2, !dbg !107
  br i1 %or.cond, label %return, label %if.end4, !dbg !107

if.end4:                                          ; preds = %if.end
  %conv39 = zext i32 %sub to i64, !dbg !108
  %mul = shl nuw nsw i64 %conv39, 2, !dbg !109
  %call5 = tail call i8* @malloc(i64 %mul), !dbg !110
  %1 = bitcast i8* %call5 to i32*, !dbg !111
  call void @llvm.dbg.value(metadata i32* %1, metadata !91, metadata !DIExpression()), !dbg !95
  %tobool = icmp eq i8* %call5, null, !dbg !112
  br i1 %tobool, label %return, label %for.body, !dbg !114

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32* %1, metadata !45, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %sub, metadata !46, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 0, metadata !47, metadata !DIExpression()), !dbg !117
  %cmp33.i = icmp sgt i32 %argc, 3, !dbg !118
  br i1 %cmp33.i, label %for.cond1.preheader.preheader.i, label %bubble_sort.exit, !dbg !119

for.cond1.preheader.preheader.i:                  ; preds = %for.cond.cleanup
  %2 = add nsw i32 %argc, -3, !dbg !119
  %3 = add i32 %argc, -3, !dbg !119
  br label %for.cond1.preheader.i, !dbg !119

for.cond1.preheader.i:                            ; preds = %for.cond.cleanup5.i, %for.cond1.preheader.preheader.i
  %i.034.i = phi i32 [ 0, %for.cond1.preheader.preheader.i ], [ %inc16.i, %for.cond.cleanup5.i ]
  call void @llvm.dbg.value(metadata i32 %i.034.i, metadata !47, metadata !DIExpression()), !dbg !117
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !120
  %4 = sub i32 %3, %i.034.i, !dbg !121
  %5 = zext i32 %4 to i64, !dbg !121
  %6 = xor i32 %i.034.i, -1, !dbg !121
  %sub3.i = add i32 %sub, %6, !dbg !121
  %cmp431.i = icmp sgt i32 %sub3.i, 0, !dbg !122
  br i1 %cmp431.i, label %for.body6.preheader.i, label %for.cond.cleanup5.i, !dbg !123

for.body6.preheader.i:                            ; preds = %for.cond1.preheader.i
  %.pre.i = load i32, i32* %1, align 4, !dbg !124, !tbaa !33
  %xtraiter = and i64 %5, 1, !dbg !123
  %7 = icmp eq i32 %4, 1, !dbg !123
  br i1 %7, label %for.cond.cleanup5.i.loopexit.unr-lcssa, label %for.body6.preheader.i.new, !dbg !123

for.body6.preheader.i.new:                        ; preds = %for.body6.preheader.i
  %unroll_iter = sub nsw i64 %5, %xtraiter, !dbg !123
  br label %for.body6.i, !dbg !123

for.cond.cleanup5.i.loopexit.unr-lcssa:           ; preds = %for.inc.i.1, %for.body6.preheader.i
  %.unr = phi i32 [ %.pre.i, %for.body6.preheader.i ], [ %16, %for.inc.i.1 ]
  %indvars.iv.i.unr = phi i64 [ 0, %for.body6.preheader.i ], [ %indvars.iv.next.i.1, %for.inc.i.1 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !125
  br i1 %lcmp.mod, label %for.cond.cleanup5.i, label %for.body6.i.epil, !dbg !125

for.body6.i.epil:                                 ; preds = %for.cond.cleanup5.i.loopexit.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i.unr, metadata !49, metadata !DIExpression()), !dbg !120
  %indvars.iv.next.i.epil = add nuw nsw i64 %indvars.iv.i.unr, 1, !dbg !126
  %arrayidx8.i.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next.i.epil, !dbg !127
  %8 = load i32, i32* %arrayidx8.i.epil, align 4, !dbg !127, !tbaa !33
  %cmp9.i.epil = icmp sgt i32 %.unr, %8, !dbg !128
  br i1 %cmp9.i.epil, label %if.then.i.epil, label %for.cond.cleanup5.i, !dbg !125

if.then.i.epil:                                   ; preds = %for.body6.i.epil
  %arrayidx.i.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.i.unr, !dbg !124
  call void @llvm.dbg.value(metadata i32* %arrayidx.i.epil, metadata !28, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.value(metadata i32* %arrayidx8.i.epil, metadata !29, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.value(metadata i32 %.unr, metadata !30, metadata !DIExpression()), !dbg !129
  store i32 %8, i32* %arrayidx.i.epil, align 4, !dbg !131, !tbaa !33
  store i32 %.unr, i32* %arrayidx8.i.epil, align 4, !dbg !132, !tbaa !33
  br label %for.cond.cleanup5.i, !dbg !133

for.cond.cleanup5.i:                              ; preds = %for.cond.cleanup5.i.loopexit.unr-lcssa, %for.body6.i.epil, %if.then.i.epil, %for.cond1.preheader.i
  %inc16.i = add nuw nsw i32 %i.034.i, 1, !dbg !134
  call void @llvm.dbg.value(metadata i32 %inc16.i, metadata !47, metadata !DIExpression()), !dbg !117
  %exitcond37.i = icmp eq i32 %inc16.i, %2, !dbg !118
  br i1 %exitcond37.i, label %bubble_sort.exit, label %for.cond1.preheader.i, !dbg !119, !llvm.loop !135

for.body6.i:                                      ; preds = %for.inc.i.1, %for.body6.preheader.i.new
  %9 = phi i32 [ %.pre.i, %for.body6.preheader.i.new ], [ %16, %for.inc.i.1 ], !dbg !124
  %indvars.iv.i = phi i64 [ 0, %for.body6.preheader.i.new ], [ %indvars.iv.next.i.1, %for.inc.i.1 ]
  %niter = phi i64 [ %unroll_iter, %for.body6.preheader.i.new ], [ %niter.nsub.1, %for.inc.i.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !49, metadata !DIExpression()), !dbg !120
  %indvars.iv.next.i = or i64 %indvars.iv.i, 1, !dbg !126
  %arrayidx8.i = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next.i, !dbg !127
  %10 = load i32, i32* %arrayidx8.i, align 4, !dbg !127, !tbaa !33
  %cmp9.i = icmp sgt i32 %9, %10, !dbg !128
  br i1 %cmp9.i, label %if.then.i, label %for.inc.i, !dbg !125

if.then.i:                                        ; preds = %for.body6.i
  %arrayidx.i = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.i, !dbg !124
  call void @llvm.dbg.value(metadata i32* %arrayidx.i, metadata !28, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.value(metadata i32* %arrayidx8.i, metadata !29, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.value(metadata i32 %9, metadata !30, metadata !DIExpression()), !dbg !129
  store i32 %10, i32* %arrayidx.i, align 4, !dbg !131, !tbaa !33
  store i32 %9, i32* %arrayidx8.i, align 4, !dbg !132, !tbaa !33
  br label %for.inc.i, !dbg !133

for.inc.i:                                        ; preds = %if.then.i, %for.body6.i
  %11 = phi i32 [ %10, %for.body6.i ], [ %9, %if.then.i ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i, metadata !49, metadata !DIExpression()), !dbg !120
  %indvars.iv.next.i.1 = add nuw nsw i64 %indvars.iv.i, 2, !dbg !126
  %arrayidx8.i.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next.i.1, !dbg !127
  %12 = load i32, i32* %arrayidx8.i.1, align 4, !dbg !127, !tbaa !33
  %cmp9.i.1 = icmp sgt i32 %11, %12, !dbg !128
  br i1 %cmp9.i.1, label %if.then.i.1, label %for.inc.i.1, !dbg !125

bubble_sort.exit:                                 ; preds = %for.cond.cleanup5.i, %for.cond.cleanup
  %sub14 = add nsw i32 %call, -1, !dbg !137
  %idxprom15 = sext i32 %sub14 to i64, !dbg !138
  %arrayidx16 = getelementptr inbounds i32, i32* %1, i64 %idxprom15, !dbg !138
  %13 = load i32, i32* %arrayidx16, align 4, !dbg !138, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %13, metadata !94, metadata !DIExpression()), !dbg !95
  store i32 %13, i32* @result, align 4, !dbg !139, !tbaa !33
  tail call void @free(i8* %call5), !dbg !140
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !141
  br label %return

for.body:                                         ; preds = %if.end4, %for.body
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body ], [ 0, %if.end4 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !92, metadata !DIExpression()), !dbg !142
  %14 = add nuw nsw i64 %indvars.iv, 2, !dbg !143
  %arrayidx10 = getelementptr inbounds i8*, i8** %argv, i64 %14, !dbg !146
  %15 = load i8*, i8** %arrayidx10, align 8, !dbg !146, !tbaa !100
  %call11 = tail call i32 @atoi(i8* %15), !dbg !147
  %arrayidx13 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv, !dbg !148
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !149, !tbaa !33
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !150
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !92, metadata !DIExpression()), !dbg !142
  %exitcond = icmp eq i64 %indvars.iv.next, %conv39, !dbg !151
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !152, !llvm.loop !153

return:                                           ; preds = %if.end, %if.end4, %bubble_sort.exit, %entry
  %retval.2 = phi i32 [ 1, %entry ], [ 1, %if.end ], [ 0, %bubble_sort.exit ], [ 1, %if.end4 ], !dbg !95
  ret i32 %retval.2, !dbg !155

if.then.i.1:                                      ; preds = %for.inc.i
  %arrayidx.i.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next.i, !dbg !124
  call void @llvm.dbg.value(metadata i32* %arrayidx.i.1, metadata !28, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.value(metadata i32* %arrayidx8.i.1, metadata !29, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.value(metadata i32 %11, metadata !30, metadata !DIExpression()), !dbg !129
  store i32 %12, i32* %arrayidx.i.1, align 4, !dbg !131, !tbaa !33
  store i32 %11, i32* %arrayidx8.i.1, align 4, !dbg !132, !tbaa !33
  br label %for.inc.i.1, !dbg !133

for.inc.i.1:                                      ; preds = %if.then.i.1, %for.inc.i
  %16 = phi i32 [ %12, %for.inc.i ], [ %11, %if.then.i.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.1, metadata !49, metadata !DIExpression()), !dbg !120
  %niter.nsub.1 = add i64 %niter, -2, !dbg !123
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !123
  br i1 %niter.ncmp.1, label %for.cond.cleanup5.i.loopexit.unr-lcssa, label %for.body6.i, !dbg !123, !llvm.loop !156
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #5

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #6

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind readnone speculatable willreturn }
attributes #6 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 18, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14, !15}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 21, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c", directory: "/CC-Artifact")
!8 = !DISubroutineType(types: !9)
!9 = !{!10, !11}
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!15 = !DISubprogram(name: "free", scope: !7, file: !7, line: 23, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "swap", scope: !7, file: !7, line: 25, type: !25, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !27)
!25 = !DISubroutineType(types: !26)
!26 = !{null, !14, !14}
!27 = !{!28, !29, !30}
!28 = !DILocalVariable(name: "a", arg: 1, scope: !24, file: !7, line: 25, type: !14)
!29 = !DILocalVariable(name: "b", arg: 2, scope: !24, file: !7, line: 25, type: !14)
!30 = !DILocalVariable(name: "tmp", scope: !24, file: !7, line: 26, type: !10)
!31 = !DILocation(line: 0, scope: !24)
!32 = !DILocation(line: 26, column: 15, scope: !24)
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C/C++ TBAA"}
!37 = !DILocation(line: 27, column: 10, scope: !24)
!38 = !DILocation(line: 27, column: 8, scope: !24)
!39 = !DILocation(line: 28, column: 8, scope: !24)
!40 = !DILocation(line: 29, column: 1, scope: !24)
!41 = distinct !DISubprogram(name: "bubble_sort", scope: !7, file: !7, line: 31, type: !42, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !44)
!42 = !DISubroutineType(types: !43)
!43 = !{null, !14, !10}
!44 = !{!45, !46, !47, !49}
!45 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !7, line: 31, type: !14)
!46 = !DILocalVariable(name: "n", arg: 2, scope: !41, file: !7, line: 31, type: !10)
!47 = !DILocalVariable(name: "i", scope: !48, file: !7, line: 32, type: !10)
!48 = distinct !DILexicalBlock(scope: !41, file: !7, line: 32, column: 5)
!49 = !DILocalVariable(name: "j", scope: !50, file: !7, line: 33, type: !10)
!50 = distinct !DILexicalBlock(scope: !51, file: !7, line: 33, column: 9)
!51 = distinct !DILexicalBlock(scope: !52, file: !7, line: 32, column: 37)
!52 = distinct !DILexicalBlock(scope: !48, file: !7, line: 32, column: 5)
!53 = !DILocation(line: 0, scope: !41)
!54 = !DILocation(line: 0, scope: !48)
!55 = !DILocation(line: 32, column: 23, scope: !52)
!56 = !DILocation(line: 32, column: 5, scope: !48)
!57 = !DILocation(line: 0, scope: !50)
!58 = !DILocation(line: 33, column: 35, scope: !59)
!59 = distinct !DILexicalBlock(scope: !50, file: !7, line: 33, column: 9)
!60 = !DILocation(line: 33, column: 27, scope: !59)
!61 = !DILocation(line: 33, column: 9, scope: !50)
!62 = !DILocation(line: 34, column: 17, scope: !63)
!63 = distinct !DILexicalBlock(scope: !64, file: !7, line: 34, column: 17)
!64 = distinct !DILexicalBlock(scope: !59, file: !7, line: 33, column: 45)
!65 = !DILocation(line: 39, column: 1, scope: !41)
!66 = !DILocation(line: 34, column: 17, scope: !64)
!67 = !DILocation(line: 34, column: 32, scope: !63)
!68 = !DILocation(line: 34, column: 26, scope: !63)
!69 = !DILocation(line: 34, column: 24, scope: !63)
!70 = !DILocation(line: 0, scope: !24, inlinedAt: !71)
!71 = distinct !DILocation(line: 35, column: 17, scope: !72)
!72 = distinct !DILexicalBlock(scope: !63, file: !7, line: 34, column: 38)
!73 = !DILocation(line: 27, column: 8, scope: !24, inlinedAt: !71)
!74 = !DILocation(line: 28, column: 8, scope: !24, inlinedAt: !71)
!75 = !DILocation(line: 36, column: 13, scope: !72)
!76 = !DILocation(line: 32, column: 32, scope: !52)
!77 = distinct !{!77, !56, !78}
!78 = !DILocation(line: 38, column: 5, scope: !48)
!79 = distinct !{!79, !61, !80}
!80 = !DILocation(line: 37, column: 9, scope: !50)
!81 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 41, type: !82, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !86)
!82 = !DISubroutineType(types: !83)
!83 = !{!10, !10, !84}
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!86 = !{!87, !88, !89, !90, !91, !92, !94}
!87 = !DILocalVariable(name: "argc", arg: 1, scope: !81, file: !7, line: 41, type: !10)
!88 = !DILocalVariable(name: "argv", arg: 2, scope: !81, file: !7, line: 41, type: !84)
!89 = !DILocalVariable(name: "k", scope: !81, file: !7, line: 46, type: !10)
!90 = !DILocalVariable(name: "n", scope: !81, file: !7, line: 47, type: !10)
!91 = !DILocalVariable(name: "arr", scope: !81, file: !7, line: 53, type: !14)
!92 = !DILocalVariable(name: "i", scope: !93, file: !7, line: 58, type: !10)
!93 = distinct !DILexicalBlock(scope: !81, file: !7, line: 58, column: 5)
!94 = !DILocalVariable(name: "kth", scope: !81, file: !7, line: 64, type: !10)
!95 = !DILocation(line: 0, scope: !81)
!96 = !DILocation(line: 42, column: 14, scope: !97)
!97 = distinct !DILexicalBlock(scope: !81, file: !7, line: 42, column: 9)
!98 = !DILocation(line: 42, column: 9, scope: !81)
!99 = !DILocation(line: 46, column: 18, scope: !81)
!100 = !{!101, !101, i64 0}
!101 = !{!"any pointer", !35, i64 0}
!102 = !DILocation(line: 46, column: 13, scope: !81)
!103 = !DILocation(line: 47, column: 18, scope: !81)
!104 = !DILocation(line: 49, column: 11, scope: !105)
!105 = distinct !DILexicalBlock(scope: !81, file: !7, line: 49, column: 9)
!106 = !DILocation(line: 49, column: 20, scope: !105)
!107 = !DILocation(line: 49, column: 15, scope: !105)
!108 = !DILocation(line: 53, column: 30, scope: !81)
!109 = !DILocation(line: 53, column: 32, scope: !81)
!110 = !DILocation(line: 53, column: 23, scope: !81)
!111 = !DILocation(line: 53, column: 16, scope: !81)
!112 = !DILocation(line: 54, column: 10, scope: !113)
!113 = distinct !DILexicalBlock(scope: !81, file: !7, line: 54, column: 9)
!114 = !DILocation(line: 54, column: 9, scope: !81)
!115 = !DILocation(line: 0, scope: !41, inlinedAt: !116)
!116 = distinct !DILocation(line: 62, column: 5, scope: !81)
!117 = !DILocation(line: 0, scope: !48, inlinedAt: !116)
!118 = !DILocation(line: 32, column: 23, scope: !52, inlinedAt: !116)
!119 = !DILocation(line: 32, column: 5, scope: !48, inlinedAt: !116)
!120 = !DILocation(line: 0, scope: !50, inlinedAt: !116)
!121 = !DILocation(line: 33, column: 35, scope: !59, inlinedAt: !116)
!122 = !DILocation(line: 33, column: 27, scope: !59, inlinedAt: !116)
!123 = !DILocation(line: 33, column: 9, scope: !50, inlinedAt: !116)
!124 = !DILocation(line: 34, column: 17, scope: !63, inlinedAt: !116)
!125 = !DILocation(line: 34, column: 17, scope: !64, inlinedAt: !116)
!126 = !DILocation(line: 34, column: 32, scope: !63, inlinedAt: !116)
!127 = !DILocation(line: 34, column: 26, scope: !63, inlinedAt: !116)
!128 = !DILocation(line: 34, column: 24, scope: !63, inlinedAt: !116)
!129 = !DILocation(line: 0, scope: !24, inlinedAt: !130)
!130 = distinct !DILocation(line: 35, column: 17, scope: !72, inlinedAt: !116)
!131 = !DILocation(line: 27, column: 8, scope: !24, inlinedAt: !130)
!132 = !DILocation(line: 28, column: 8, scope: !24, inlinedAt: !130)
!133 = !DILocation(line: 36, column: 13, scope: !72, inlinedAt: !116)
!134 = !DILocation(line: 32, column: 32, scope: !52, inlinedAt: !116)
!135 = distinct !{!135, !119, !136}
!136 = !DILocation(line: 38, column: 5, scope: !48, inlinedAt: !116)
!137 = !DILocation(line: 64, column: 21, scope: !81)
!138 = !DILocation(line: 64, column: 15, scope: !81)
!139 = !DILocation(line: 66, column: 12, scope: !81)
!140 = !DILocation(line: 68, column: 5, scope: !81)
!141 = !DILocation(line: 70, column: 5, scope: !81)
!142 = !DILocation(line: 0, scope: !93)
!143 = !DILocation(line: 59, column: 30, scope: !144)
!144 = distinct !DILexicalBlock(scope: !145, file: !7, line: 58, column: 33)
!145 = distinct !DILexicalBlock(scope: !93, file: !7, line: 58, column: 5)
!146 = !DILocation(line: 59, column: 23, scope: !144)
!147 = !DILocation(line: 59, column: 18, scope: !144)
!148 = !DILocation(line: 59, column: 9, scope: !144)
!149 = !DILocation(line: 59, column: 16, scope: !144)
!150 = !DILocation(line: 58, column: 28, scope: !145)
!151 = !DILocation(line: 58, column: 23, scope: !145)
!152 = !DILocation(line: 58, column: 5, scope: !93)
!153 = distinct !{!153, !152, !154}
!154 = !DILocation(line: 60, column: 5, scope: !93)
!155 = !DILocation(line: 72, column: 1, scope: !81)
!156 = distinct !{!156, !123, !157}
!157 = !DILocation(line: 37, column: 9, scope: !50, inlinedAt: !116)

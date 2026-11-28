; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @swap(i32* nocapture %a, i32* nocapture %b) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !29, metadata !DIExpression()), !dbg !32
  call void @llvm.dbg.value(metadata i32* %b, metadata !30, metadata !DIExpression()), !dbg !32
  %0 = load i32, i32* %a, align 4, !dbg !33, !tbaa !34
  call void @llvm.dbg.value(metadata i32 %0, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %b, align 4, !dbg !38, !tbaa !34
  store i32 %1, i32* %a, align 4, !dbg !39, !tbaa !34
  store i32 %0, i32* %b, align 4, !dbg !40, !tbaa !34
  ret void, !dbg !41
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @cocktail_sort(i32* nocapture %arr, i32 %n) local_unnamed_addr #0 !dbg !42 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !46, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %n, metadata !47, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 0, metadata !48, metadata !DIExpression()), !dbg !56
  %sub = add nsw i32 %n, -1, !dbg !57
  call void @llvm.dbg.value(metadata i32 %sub, metadata !49, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 0, metadata !48, metadata !DIExpression()), !dbg !56
  %0 = add i32 %n, -2, !dbg !58
  br label %for.cond.preheader, !dbg !58

for.cond.preheader:                               ; preds = %entry, %for.cond.cleanup15
  %indvars.iv72 = phi i32 [ %0, %entry ], [ %indvars.iv.next73, %for.cond.cleanup15 ]
  %indvars.iv = phi i64 [ 0, %entry ], [ %indvars.iv.next, %for.cond.cleanup15 ]
  %end.069 = phi i32 [ %sub, %entry ], [ %dec, %for.cond.cleanup15 ]
  call void @llvm.dbg.value(metadata i32 %end.069, metadata !49, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !48, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !51, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !56
  %1 = trunc i64 %indvars.iv to i32, !dbg !60
  %2 = sub i32 %0, %1, !dbg !60
  %3 = sext i32 %2 to i64, !dbg !60
  %4 = sub i64 %3, %indvars.iv, !dbg !60
  %5 = xor i64 %indvars.iv, -1, !dbg !60
  %6 = trunc i64 %indvars.iv to i32, !dbg !60
  %7 = xor i32 %6, -1, !dbg !60
  %8 = add i32 %7, %n, !dbg !60
  %9 = zext i32 %8 to i64, !dbg !60
  %10 = sub nsw i64 %9, %indvars.iv, !dbg !60
  %11 = sext i32 %indvars.iv72 to i64, !dbg !60
  %12 = sext i32 %end.069 to i64, !dbg !60
  %cmp61 = icmp slt i64 %indvars.iv, %12, !dbg !60
  br i1 %cmp61, label %for.body.preheader, label %while.end, !dbg !62

for.body.preheader:                               ; preds = %for.cond.preheader
  %13 = xor i64 %indvars.iv, -1, !dbg !60
  %arrayidx.phi.trans.insert = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !63
  %.pre = load i32, i32* %arrayidx.phi.trans.insert, align 4, !dbg !66, !tbaa !34
  %xtraiter = and i64 %10, 1, !dbg !62
  %14 = sub nsw i64 0, %9, !dbg !62
  %15 = icmp eq i64 %13, %14, !dbg !62
  br i1 %15, label %for.cond.cleanup.unr-lcssa, label %for.body.preheader.new, !dbg !62

for.body.preheader.new:                           ; preds = %for.body.preheader
  %unroll_iter = sub i64 %10, %xtraiter, !dbg !62
  br label %for.body, !dbg !62

for.cond.cleanup.unr-lcssa:                       ; preds = %for.inc.1, %for.body.preheader
  %swapped.2.lcssa.ph = phi i32 [ undef, %for.body.preheader ], [ %swapped.2.1, %for.inc.1 ]
  %.unr = phi i32 [ %.pre, %for.body.preheader ], [ %29, %for.inc.1 ]
  %indvars.iv70.unr = phi i64 [ %indvars.iv, %for.body.preheader ], [ %indvars.iv.next71.1, %for.inc.1 ]
  %swapped.162.unr = phi i32 [ 0, %for.body.preheader ], [ %swapped.2.1, %for.inc.1 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !67
  br i1 %lcmp.mod, label %for.cond.cleanup, label %for.body.epil, !dbg !67

for.body.epil:                                    ; preds = %for.cond.cleanup.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv70.unr, metadata !51, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %swapped.162.unr, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next71.epil = add nuw i64 %indvars.iv70.unr, 1, !dbg !68
  %arrayidx2.epil = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next71.epil, !dbg !69
  %16 = load i32, i32* %arrayidx2.epil, align 4, !dbg !69, !tbaa !34
  %cmp3.epil = icmp sgt i32 %.unr, %16, !dbg !70
  br i1 %cmp3.epil, label %if.then.epil, label %for.cond.cleanup, !dbg !67

if.then.epil:                                     ; preds = %for.body.epil
  %arrayidx.epil = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv70.unr, !dbg !66
  call void @llvm.dbg.value(metadata i32* %arrayidx.epil, metadata !29, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.value(metadata i32* %arrayidx2.epil, metadata !30, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.value(metadata i32 %.unr, metadata !31, metadata !DIExpression()), !dbg !71
  store i32 %16, i32* %arrayidx.epil, align 4, !dbg !74, !tbaa !34
  store i32 %.unr, i32* %arrayidx2.epil, align 4, !dbg !75, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  br label %for.cond.cleanup, !dbg !76

for.cond.cleanup:                                 ; preds = %if.then.epil, %for.body.epil, %for.cond.cleanup.unr-lcssa
  %swapped.2.lcssa = phi i32 [ %swapped.2.lcssa.ph, %for.cond.cleanup.unr-lcssa ], [ 1, %if.then.epil ], [ %swapped.162.unr, %for.body.epil ], !dbg !77
  call void @llvm.dbg.value(metadata i32 %swapped.2.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %swapped.2.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %swapped.2.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %swapped.2.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  %tobool9 = icmp eq i32 %swapped.2.lcssa, 0, !dbg !78
  br i1 %tobool9, label %while.end, label %if.end11, !dbg !80

for.body:                                         ; preds = %for.inc.1, %for.body.preheader.new
  %17 = phi i32 [ %.pre, %for.body.preheader.new ], [ %29, %for.inc.1 ], !dbg !66
  %indvars.iv70 = phi i64 [ %indvars.iv, %for.body.preheader.new ], [ %indvars.iv.next71.1, %for.inc.1 ]
  %swapped.162 = phi i32 [ 0, %for.body.preheader.new ], [ %swapped.2.1, %for.inc.1 ]
  %niter = phi i64 [ %unroll_iter, %for.body.preheader.new ], [ %niter.nsub.1, %for.inc.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv70, metadata !51, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %swapped.162, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next71 = add nuw i64 %indvars.iv70, 1, !dbg !68
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next71, !dbg !69
  %18 = load i32, i32* %arrayidx2, align 4, !dbg !69, !tbaa !34
  %cmp3 = icmp sgt i32 %17, %18, !dbg !70
  br i1 %cmp3, label %if.then, label %for.inc, !dbg !67

if.then:                                          ; preds = %for.body
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv70, !dbg !66
  call void @llvm.dbg.value(metadata i32* %arrayidx, metadata !29, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.value(metadata i32* %arrayidx2, metadata !30, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.value(metadata i32 %17, metadata !31, metadata !DIExpression()), !dbg !71
  store i32 %18, i32* %arrayidx, align 4, !dbg !74, !tbaa !34
  store i32 %17, i32* %arrayidx2, align 4, !dbg !75, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  br label %for.inc, !dbg !76

for.inc:                                          ; preds = %for.body, %if.then
  %19 = phi i32 [ %17, %if.then ], [ %18, %for.body ]
  %swapped.2 = phi i32 [ 1, %if.then ], [ %swapped.162, %for.body ], !dbg !77
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71, metadata !51, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %swapped.2, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next71.1 = add nuw i64 %indvars.iv70, 2, !dbg !68
  %arrayidx2.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next71.1, !dbg !69
  %20 = load i32, i32* %arrayidx2.1, align 4, !dbg !69, !tbaa !34
  %cmp3.1 = icmp sgt i32 %19, %20, !dbg !70
  br i1 %cmp3.1, label %if.then.1, label %for.inc.1, !dbg !67

if.end11:                                         ; preds = %for.cond.cleanup
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !56
  %dec = add nsw i32 %end.069, -1, !dbg !81
  call void @llvm.dbg.value(metadata i32 %dec, metadata !49, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %dec, metadata !54, metadata !DIExpression()), !dbg !82
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !56
  %21 = sext i32 %dec to i64, !dbg !83
  %cmp1464 = icmp slt i64 %indvars.iv, %21, !dbg !83
  br i1 %cmp1464, label %for.body16.preheader, label %while.end, !dbg !85

for.body16.preheader:                             ; preds = %if.end11
  %arrayidx21.phi.trans.insert = getelementptr inbounds i32, i32* %arr, i64 %11, !dbg !86
  %.pre76 = load i32, i32* %arrayidx21.phi.trans.insert, align 4, !dbg !89, !tbaa !34
  %xtraiter83 = and i64 %4, 1, !dbg !85
  %22 = sub nsw i64 0, %3, !dbg !85
  %23 = icmp eq i64 %5, %22, !dbg !85
  br i1 %23, label %for.cond.cleanup15.unr-lcssa, label %for.body16.preheader.new, !dbg !85

for.body16.preheader.new:                         ; preds = %for.body16.preheader
  %unroll_iter86 = sub i64 %4, %xtraiter83, !dbg !85
  br label %for.body16, !dbg !85

for.cond.cleanup15.unr-lcssa:                     ; preds = %for.inc30.1, %for.body16.preheader
  %swapped.4.lcssa.ph = phi i32 [ undef, %for.body16.preheader ], [ %swapped.4.1, %for.inc30.1 ]
  %.unr84 = phi i32 [ %.pre76, %for.body16.preheader ], [ %30, %for.inc30.1 ]
  %indvars.iv74.unr = phi i64 [ %11, %for.body16.preheader ], [ %indvars.iv.next75.1, %for.inc30.1 ]
  %swapped.365.unr = phi i32 [ 0, %for.body16.preheader ], [ %swapped.4.1, %for.inc30.1 ]
  %lcmp.mod85 = icmp eq i64 %xtraiter83, 0, !dbg !90
  br i1 %lcmp.mod85, label %for.cond.cleanup15, label %for.body16.epil, !dbg !90

for.body16.epil:                                  ; preds = %for.cond.cleanup15.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv74.unr, metadata !54, metadata !DIExpression()), !dbg !82
  call void @llvm.dbg.value(metadata i32 %swapped.365.unr, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next75.epil = add nsw i64 %indvars.iv74.unr, -1, !dbg !91
  %arrayidx19.epil = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next75.epil, !dbg !92
  %24 = load i32, i32* %arrayidx19.epil, align 4, !dbg !92, !tbaa !34
  %cmp22.epil = icmp sgt i32 %24, %.unr84, !dbg !93
  br i1 %cmp22.epil, label %if.then23.epil, label %for.cond.cleanup15, !dbg !90

if.then23.epil:                                   ; preds = %for.body16.epil
  %arrayidx21.epil = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv74.unr, !dbg !89
  call void @llvm.dbg.value(metadata i32* %arrayidx19.epil, metadata !29, metadata !DIExpression()), !dbg !94
  call void @llvm.dbg.value(metadata i32* %arrayidx21.epil, metadata !30, metadata !DIExpression()), !dbg !94
  call void @llvm.dbg.value(metadata i32 %24, metadata !31, metadata !DIExpression()), !dbg !94
  store i32 %.unr84, i32* %arrayidx19.epil, align 4, !dbg !97, !tbaa !34
  store i32 %24, i32* %arrayidx21.epil, align 4, !dbg !98, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  br label %for.cond.cleanup15, !dbg !99

for.cond.cleanup15:                               ; preds = %if.then23.epil, %for.body16.epil, %for.cond.cleanup15.unr-lcssa
  %swapped.4.lcssa = phi i32 [ %swapped.4.lcssa.ph, %for.cond.cleanup15.unr-lcssa ], [ 1, %if.then23.epil ], [ %swapped.365.unr, %for.body16.epil ], !dbg !77
  call void @llvm.dbg.value(metadata i32 %swapped.4.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %swapped.4.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %swapped.4.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %swapped.4.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !100
  call void @llvm.dbg.value(metadata i32 %dec, metadata !49, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !48, metadata !DIExpression()), !dbg !56
  %tobool = icmp eq i32 %swapped.4.lcssa, 0, !dbg !58
  %indvars.iv.next73 = add i32 %indvars.iv72, -1, !dbg !58
  br i1 %tobool, label %while.end, label %for.cond.preheader, !dbg !58, !llvm.loop !101

for.body16:                                       ; preds = %for.inc30.1, %for.body16.preheader.new
  %25 = phi i32 [ %.pre76, %for.body16.preheader.new ], [ %30, %for.inc30.1 ], !dbg !89
  %indvars.iv74 = phi i64 [ %11, %for.body16.preheader.new ], [ %indvars.iv.next75.1, %for.inc30.1 ]
  %swapped.365 = phi i32 [ 0, %for.body16.preheader.new ], [ %swapped.4.1, %for.inc30.1 ]
  %niter87 = phi i64 [ %unroll_iter86, %for.body16.preheader.new ], [ %niter87.nsub.1, %for.inc30.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv74, metadata !54, metadata !DIExpression()), !dbg !82
  call void @llvm.dbg.value(metadata i32 %swapped.365, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next75 = add nsw i64 %indvars.iv74, -1, !dbg !91
  %arrayidx19 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next75, !dbg !92
  %26 = load i32, i32* %arrayidx19, align 4, !dbg !92, !tbaa !34
  %cmp22 = icmp sgt i32 %26, %25, !dbg !93
  br i1 %cmp22, label %if.then23, label %for.inc30, !dbg !90

if.then23:                                        ; preds = %for.body16
  %arrayidx21 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv74, !dbg !89
  call void @llvm.dbg.value(metadata i32* %arrayidx19, metadata !29, metadata !DIExpression()), !dbg !94
  call void @llvm.dbg.value(metadata i32* %arrayidx21, metadata !30, metadata !DIExpression()), !dbg !94
  call void @llvm.dbg.value(metadata i32 %26, metadata !31, metadata !DIExpression()), !dbg !94
  store i32 %25, i32* %arrayidx19, align 4, !dbg !97, !tbaa !34
  store i32 %26, i32* %arrayidx21, align 4, !dbg !98, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  br label %for.inc30, !dbg !99

for.inc30:                                        ; preds = %for.body16, %if.then23
  %27 = phi i32 [ %25, %if.then23 ], [ %26, %for.body16 ]
  %swapped.4 = phi i32 [ 1, %if.then23 ], [ %swapped.365, %for.body16 ], !dbg !77
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next75, metadata !54, metadata !DIExpression()), !dbg !82
  call void @llvm.dbg.value(metadata i32 %swapped.4, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next75.1 = add nsw i64 %indvars.iv74, -2, !dbg !91
  %arrayidx19.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next75.1, !dbg !92
  %28 = load i32, i32* %arrayidx19.1, align 4, !dbg !92, !tbaa !34
  %cmp22.1 = icmp sgt i32 %28, %27, !dbg !93
  br i1 %cmp22.1, label %if.then23.1, label %for.inc30.1, !dbg !90

while.end:                                        ; preds = %if.end11, %for.cond.preheader, %for.cond.cleanup, %for.cond.cleanup15
  ret void, !dbg !103

if.then.1:                                        ; preds = %for.inc
  %arrayidx.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next71, !dbg !66
  call void @llvm.dbg.value(metadata i32* %arrayidx.1, metadata !29, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.value(metadata i32* %arrayidx2.1, metadata !30, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.value(metadata i32 %19, metadata !31, metadata !DIExpression()), !dbg !71
  store i32 %20, i32* %arrayidx.1, align 4, !dbg !74, !tbaa !34
  store i32 %19, i32* %arrayidx2.1, align 4, !dbg !75, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  br label %for.inc.1, !dbg !76

for.inc.1:                                        ; preds = %if.then.1, %for.inc
  %29 = phi i32 [ %19, %if.then.1 ], [ %20, %for.inc ]
  %swapped.2.1 = phi i32 [ 1, %if.then.1 ], [ %swapped.2, %for.inc ], !dbg !77
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71.1, metadata !51, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %swapped.2.1, metadata !50, metadata !DIExpression()), !dbg !56
  %niter.nsub.1 = add i64 %niter, -2, !dbg !62
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !62
  br i1 %niter.ncmp.1, label %for.cond.cleanup.unr-lcssa, label %for.body, !dbg !62, !llvm.loop !104

if.then23.1:                                      ; preds = %for.inc30
  %arrayidx21.1 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next75, !dbg !89
  call void @llvm.dbg.value(metadata i32* %arrayidx19.1, metadata !29, metadata !DIExpression()), !dbg !94
  call void @llvm.dbg.value(metadata i32* %arrayidx21.1, metadata !30, metadata !DIExpression()), !dbg !94
  call void @llvm.dbg.value(metadata i32 %28, metadata !31, metadata !DIExpression()), !dbg !94
  store i32 %27, i32* %arrayidx19.1, align 4, !dbg !97, !tbaa !34
  store i32 %28, i32* %arrayidx21.1, align 4, !dbg !98, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  br label %for.inc30.1, !dbg !99

for.inc30.1:                                      ; preds = %if.then23.1, %for.inc30
  %30 = phi i32 [ %27, %if.then23.1 ], [ %28, %for.inc30 ]
  %swapped.4.1 = phi i32 [ 1, %if.then23.1 ], [ %swapped.4, %for.inc30 ], !dbg !77
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next75.1, metadata !54, metadata !DIExpression()), !dbg !82
  call void @llvm.dbg.value(metadata i32 %swapped.4.1, metadata !50, metadata !DIExpression()), !dbg !56
  %niter87.nsub.1 = add i64 %niter87, -2, !dbg !85
  %niter87.ncmp.1 = icmp eq i64 %niter87.nsub.1, 0, !dbg !85
  br i1 %niter87.ncmp.1, label %for.cond.cleanup15.unr-lcssa, label %for.body16, !dbg !85, !llvm.loop !106
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !108 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !114, metadata !DIExpression()), !dbg !120
  call void @llvm.dbg.value(metadata i8** %argv, metadata !115, metadata !DIExpression()), !dbg !120
  %cmp = icmp slt i32 %argc, 2, !dbg !121
  br i1 %cmp, label %return, label %if.end, !dbg !123

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !124
  call void @llvm.dbg.value(metadata i32 %sub, metadata !116, metadata !DIExpression()), !dbg !120
  %conv = sext i32 %sub to i64, !dbg !125
  %mul = shl nuw nsw i64 %conv, 2, !dbg !126
  %call = tail call i8* @malloc(i64 %mul), !dbg !127
  %0 = bitcast i8* %call to i32*, !dbg !128
  call void @llvm.dbg.value(metadata i32* %0, metadata !117, metadata !DIExpression()), !dbg !120
  %tobool = icmp eq i8* %call, null, !dbg !129
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !131

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !118, metadata !DIExpression()), !dbg !132
  %wide.trip.count = zext i32 %sub to i64, !dbg !133
  br label %for.body, !dbg !135

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32* %0, metadata !46, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %sub, metadata !47, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 0, metadata !48, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %argc, metadata !49, metadata !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value)), !dbg !136
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 0, metadata !48, metadata !DIExpression()), !dbg !136
  %1 = add i32 %argc, -3, !dbg !138
  %2 = add i32 %argc, -2, !dbg !138
  %3 = sext i32 %2 to i64, !dbg !138
  br label %for.cond.preheader.i, !dbg !138

for.cond.preheader.i:                             ; preds = %for.cond.cleanup15.i, %for.cond.cleanup
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.cond.cleanup15.i ], [ %3, %for.cond.cleanup ]
  %indvars.iv72.i = phi i32 [ %indvars.iv.next73.i, %for.cond.cleanup15.i ], [ %1, %for.cond.cleanup ]
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %for.cond.cleanup15.i ], [ 0, %for.cond.cleanup ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !48, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !51, metadata !DIExpression()), !dbg !139
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !136
  %4 = trunc i64 %indvars.iv.i to i32, !dbg !140
  %5 = sub i32 %2, %4, !dbg !140
  %6 = zext i32 %5 to i64, !dbg !140
  %7 = sub nsw i64 %6, %indvars.iv.i, !dbg !140
  %8 = sext i32 %indvars.iv72.i to i64, !dbg !140
  %cmp61.i = icmp slt i64 %indvars.iv.i, %indvars.iv, !dbg !140
  br i1 %cmp61.i, label %for.body.preheader.i, label %cocktail_sort.exit, !dbg !141

for.body.preheader.i:                             ; preds = %for.cond.preheader.i
  %9 = xor i64 %indvars.iv.i, -1, !dbg !140
  %arrayidx.phi.trans.insert.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i, !dbg !142
  %.pre.i = load i32, i32* %arrayidx.phi.trans.insert.i, align 4, !dbg !143, !tbaa !34
  %xtraiter = and i64 %7, 1, !dbg !141
  %10 = sub nsw i64 0, %6, !dbg !141
  %11 = icmp eq i64 %9, %10, !dbg !141
  br i1 %11, label %for.cond.cleanup.i.unr-lcssa, label %for.body.preheader.i.new, !dbg !141

for.body.preheader.i.new:                         ; preds = %for.body.preheader.i
  %unroll_iter = sub i64 %7, %xtraiter, !dbg !141
  br label %for.body.i, !dbg !141

for.cond.cleanup.i.unr-lcssa:                     ; preds = %for.inc.i.1, %for.body.preheader.i
  %swapped.2.i.lcssa.ph = phi i32 [ undef, %for.body.preheader.i ], [ %swapped.2.i.1, %for.inc.i.1 ]
  %.unr = phi i32 [ %.pre.i, %for.body.preheader.i ], [ %22, %for.inc.i.1 ]
  %indvars.iv70.i.unr = phi i64 [ %indvars.iv.i, %for.body.preheader.i ], [ %indvars.iv.next71.i.1, %for.inc.i.1 ]
  %swapped.162.i.unr = phi i32 [ 0, %for.body.preheader.i ], [ %swapped.2.i.1, %for.inc.i.1 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !144
  br i1 %lcmp.mod, label %for.cond.cleanup.i, label %for.body.i.epil, !dbg !144

for.body.i.epil:                                  ; preds = %for.cond.cleanup.i.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv70.i.unr, metadata !51, metadata !DIExpression()), !dbg !139
  call void @llvm.dbg.value(metadata i32 %swapped.162.i.unr, metadata !50, metadata !DIExpression()), !dbg !136
  %indvars.iv.next71.i.epil = add nuw i64 %indvars.iv70.i.unr, 1, !dbg !145
  %arrayidx2.i.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next71.i.epil, !dbg !146
  %12 = load i32, i32* %arrayidx2.i.epil, align 4, !dbg !146, !tbaa !34
  %cmp3.i.epil = icmp sgt i32 %.unr, %12, !dbg !147
  br i1 %cmp3.i.epil, label %if.then.i.epil, label %for.cond.cleanup.i, !dbg !144

if.then.i.epil:                                   ; preds = %for.body.i.epil
  %arrayidx.i.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv70.i.unr, !dbg !143
  call void @llvm.dbg.value(metadata i32* %arrayidx.i.epil, metadata !29, metadata !DIExpression()), !dbg !148
  call void @llvm.dbg.value(metadata i32* %arrayidx2.i.epil, metadata !30, metadata !DIExpression()), !dbg !148
  call void @llvm.dbg.value(metadata i32 %.unr, metadata !31, metadata !DIExpression()), !dbg !148
  store i32 %12, i32* %arrayidx.i.epil, align 4, !dbg !150, !tbaa !34
  store i32 %.unr, i32* %arrayidx2.i.epil, align 4, !dbg !151, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !136
  br label %for.cond.cleanup.i, !dbg !152

for.cond.cleanup.i:                               ; preds = %if.then.i.epil, %for.body.i.epil, %for.cond.cleanup.i.unr-lcssa
  %swapped.2.i.lcssa = phi i32 [ %swapped.2.i.lcssa.ph, %for.cond.cleanup.i.unr-lcssa ], [ 1, %if.then.i.epil ], [ %swapped.162.i.unr, %for.body.i.epil ], !dbg !153
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.lcssa, metadata !50, metadata !DIExpression()), !dbg !136
  %tobool9.i = icmp eq i32 %swapped.2.i.lcssa, 0, !dbg !154
  br i1 %tobool9.i, label %cocktail_sort.exit, label %if.end11.i, !dbg !155

for.body.i:                                       ; preds = %for.inc.i.1, %for.body.preheader.i.new
  %13 = phi i32 [ %.pre.i, %for.body.preheader.i.new ], [ %22, %for.inc.i.1 ], !dbg !143
  %indvars.iv70.i = phi i64 [ %indvars.iv.i, %for.body.preheader.i.new ], [ %indvars.iv.next71.i.1, %for.inc.i.1 ]
  %swapped.162.i = phi i32 [ 0, %for.body.preheader.i.new ], [ %swapped.2.i.1, %for.inc.i.1 ]
  %niter = phi i64 [ %unroll_iter, %for.body.preheader.i.new ], [ %niter.nsub.1, %for.inc.i.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv70.i, metadata !51, metadata !DIExpression()), !dbg !139
  call void @llvm.dbg.value(metadata i32 %swapped.162.i, metadata !50, metadata !DIExpression()), !dbg !136
  %indvars.iv.next71.i = add nuw i64 %indvars.iv70.i, 1, !dbg !145
  %arrayidx2.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next71.i, !dbg !146
  %14 = load i32, i32* %arrayidx2.i, align 4, !dbg !146, !tbaa !34
  %cmp3.i = icmp sgt i32 %13, %14, !dbg !147
  br i1 %cmp3.i, label %if.then.i, label %for.inc.i, !dbg !144

if.then.i:                                        ; preds = %for.body.i
  %arrayidx.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv70.i, !dbg !143
  call void @llvm.dbg.value(metadata i32* %arrayidx.i, metadata !29, metadata !DIExpression()), !dbg !148
  call void @llvm.dbg.value(metadata i32* %arrayidx2.i, metadata !30, metadata !DIExpression()), !dbg !148
  call void @llvm.dbg.value(metadata i32 %13, metadata !31, metadata !DIExpression()), !dbg !148
  store i32 %14, i32* %arrayidx.i, align 4, !dbg !150, !tbaa !34
  store i32 %13, i32* %arrayidx2.i, align 4, !dbg !151, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !136
  br label %for.inc.i, !dbg !152

for.inc.i:                                        ; preds = %if.then.i, %for.body.i
  %15 = phi i32 [ %13, %if.then.i ], [ %14, %for.body.i ]
  %swapped.2.i = phi i32 [ 1, %if.then.i ], [ %swapped.162.i, %for.body.i ], !dbg !153
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71.i, metadata !51, metadata !DIExpression()), !dbg !139
  call void @llvm.dbg.value(metadata i32 %swapped.2.i, metadata !50, metadata !DIExpression()), !dbg !136
  %indvars.iv.next71.i.1 = add nuw i64 %indvars.iv70.i, 2, !dbg !145
  %arrayidx2.i.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next71.i.1, !dbg !146
  %16 = load i32, i32* %arrayidx2.i.1, align 4, !dbg !146, !tbaa !34
  %cmp3.i.1 = icmp sgt i32 %15, %16, !dbg !147
  br i1 %cmp3.i.1, label %if.then.i.1, label %for.inc.i.1, !dbg !144

if.end11.i:                                       ; preds = %for.cond.cleanup.i
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !136
  %indvars.iv.next = add nsw i64 %indvars.iv, -1, !dbg !156
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !49, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !54, metadata !DIExpression()), !dbg !157
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !136
  %cmp1464.i = icmp slt i64 %indvars.iv.i, %indvars.iv.next, !dbg !158
  br i1 %cmp1464.i, label %for.body16.preheader.i, label %cocktail_sort.exit, !dbg !159

for.body16.preheader.i:                           ; preds = %if.end11.i
  %arrayidx21.phi.trans.insert.i = getelementptr inbounds i32, i32* %0, i64 %8, !dbg !160
  %.pre76.i = load i32, i32* %arrayidx21.phi.trans.insert.i, align 4, !dbg !161, !tbaa !34
  br label %for.body16.i, !dbg !159

for.cond.cleanup15.i:                             ; preds = %for.inc30.i
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1, !dbg !162
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !49, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i, metadata !48, metadata !DIExpression()), !dbg !136
  %tobool.i = icmp eq i32 %swapped.4.i, 0, !dbg !138
  %indvars.iv.next73.i = add i32 %indvars.iv72.i, -1, !dbg !138
  br i1 %tobool.i, label %cocktail_sort.exit, label %for.cond.preheader.i, !dbg !138, !llvm.loop !163

for.body16.i:                                     ; preds = %for.inc30.i, %for.body16.preheader.i
  %17 = phi i32 [ %.pre76.i, %for.body16.preheader.i ], [ %19, %for.inc30.i ], !dbg !161
  %indvars.iv74.i = phi i64 [ %8, %for.body16.preheader.i ], [ %indvars.iv.next75.i, %for.inc30.i ]
  %swapped.365.i = phi i32 [ 0, %for.body16.preheader.i ], [ %swapped.4.i, %for.inc30.i ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv74.i, metadata !54, metadata !DIExpression()), !dbg !157
  call void @llvm.dbg.value(metadata i32 %swapped.365.i, metadata !50, metadata !DIExpression()), !dbg !136
  %indvars.iv.next75.i = add nsw i64 %indvars.iv74.i, -1, !dbg !165
  %arrayidx19.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next75.i, !dbg !166
  %18 = load i32, i32* %arrayidx19.i, align 4, !dbg !166, !tbaa !34
  %cmp22.i = icmp sgt i32 %18, %17, !dbg !167
  br i1 %cmp22.i, label %if.then23.i, label %for.inc30.i, !dbg !168

if.then23.i:                                      ; preds = %for.body16.i
  %arrayidx21.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv74.i, !dbg !161
  call void @llvm.dbg.value(metadata i32* %arrayidx19.i, metadata !29, metadata !DIExpression()), !dbg !169
  call void @llvm.dbg.value(metadata i32* %arrayidx21.i, metadata !30, metadata !DIExpression()), !dbg !169
  call void @llvm.dbg.value(metadata i32 %18, metadata !31, metadata !DIExpression()), !dbg !169
  store i32 %17, i32* %arrayidx19.i, align 4, !dbg !171, !tbaa !34
  store i32 %18, i32* %arrayidx21.i, align 4, !dbg !172, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !136
  br label %for.inc30.i, !dbg !173

for.inc30.i:                                      ; preds = %if.then23.i, %for.body16.i
  %19 = phi i32 [ %17, %if.then23.i ], [ %18, %for.body16.i ]
  %swapped.4.i = phi i32 [ 1, %if.then23.i ], [ %swapped.365.i, %for.body16.i ], !dbg !153
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next75.i, metadata !54, metadata !DIExpression()), !dbg !157
  call void @llvm.dbg.value(metadata i32 %swapped.4.i, metadata !50, metadata !DIExpression()), !dbg !136
  %cmp14.i = icmp sgt i64 %indvars.iv.next75.i, %indvars.iv.i, !dbg !158
  br i1 %cmp14.i, label %for.body16.i, label %for.cond.cleanup15.i, !dbg !159, !llvm.loop !174

cocktail_sort.exit:                               ; preds = %for.cond.preheader.i, %for.cond.cleanup.i, %if.end11.i, %for.cond.cleanup15.i
  %20 = load i32, i32* %0, align 4, !dbg !176, !tbaa !34
  store i32 %20, i32* @result, align 4, !dbg !177, !tbaa !34
  tail call void @free(i8* nonnull %call), !dbg !178
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !179
  br label %return, !dbg !180

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv26 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next27, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv26, metadata !118, metadata !DIExpression()), !dbg !132
  %indvars.iv.next27 = add nuw nsw i64 %indvars.iv26, 1, !dbg !181
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next27, !dbg !183
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !183, !tbaa !184
  %call5 = tail call i32 @atoi(i8* %21), !dbg !186
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv26, !dbg !187
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !188, !tbaa !34
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next27, metadata !118, metadata !DIExpression()), !dbg !132
  %exitcond = icmp eq i64 %indvars.iv.next27, %wide.trip.count, !dbg !133
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !135, !llvm.loop !189

return:                                           ; preds = %cocktail_sort.exit, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %cocktail_sort.exit ], [ 1, %if.end ], !dbg !120
  ret i32 %retval.1, !dbg !191

if.then.i.1:                                      ; preds = %for.inc.i
  %arrayidx.i.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next71.i, !dbg !143
  call void @llvm.dbg.value(metadata i32* %arrayidx.i.1, metadata !29, metadata !DIExpression()), !dbg !148
  call void @llvm.dbg.value(metadata i32* %arrayidx2.i.1, metadata !30, metadata !DIExpression()), !dbg !148
  call void @llvm.dbg.value(metadata i32 %15, metadata !31, metadata !DIExpression()), !dbg !148
  store i32 %16, i32* %arrayidx.i.1, align 4, !dbg !150, !tbaa !34
  store i32 %15, i32* %arrayidx2.i.1, align 4, !dbg !151, !tbaa !34
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !136
  br label %for.inc.i.1, !dbg !152

for.inc.i.1:                                      ; preds = %if.then.i.1, %for.inc.i
  %22 = phi i32 [ %15, %if.then.i.1 ], [ %16, %for.inc.i ]
  %swapped.2.i.1 = phi i32 [ 1, %if.then.i.1 ], [ %swapped.2.i, %for.inc.i ], !dbg !153
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71.i.1, metadata !51, metadata !DIExpression()), !dbg !139
  call void @llvm.dbg.value(metadata i32 %swapped.2.i.1, metadata !50, metadata !DIExpression()), !dbg !136
  %niter.nsub.1 = add i64 %niter, -2, !dbg !141
  %niter.ncmp.1 = icmp eq i64 %niter.nsub.1, 0, !dbg !141
  br i1 %niter.ncmp.1, label %for.cond.cleanup.i.unr-lcssa, label %for.body.i, !dbg !141, !llvm.loop !192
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 20, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/cocktail_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 22, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 24, type: !26, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !6}
!28 = !{!29, !30, !31}
!29 = !DILocalVariable(name: "a", arg: 1, scope: !25, file: !10, line: 24, type: !6)
!30 = !DILocalVariable(name: "b", arg: 2, scope: !25, file: !10, line: 24, type: !6)
!31 = !DILocalVariable(name: "t", scope: !25, file: !10, line: 25, type: !7)
!32 = !DILocation(line: 0, scope: !25)
!33 = !DILocation(line: 25, column: 13, scope: !25)
!34 = !{!35, !35, i64 0}
!35 = !{!"int", !36, i64 0}
!36 = !{!"omnipotent char", !37, i64 0}
!37 = !{!"Simple C/C++ TBAA"}
!38 = !DILocation(line: 26, column: 10, scope: !25)
!39 = !DILocation(line: 26, column: 8, scope: !25)
!40 = !DILocation(line: 27, column: 8, scope: !25)
!41 = !DILocation(line: 28, column: 1, scope: !25)
!42 = distinct !DISubprogram(name: "cocktail_sort", scope: !10, file: !10, line: 30, type: !43, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !45)
!43 = !DISubroutineType(types: !44)
!44 = !{null, !6, !7}
!45 = !{!46, !47, !48, !49, !50, !51, !54}
!46 = !DILocalVariable(name: "arr", arg: 1, scope: !42, file: !10, line: 30, type: !6)
!47 = !DILocalVariable(name: "n", arg: 2, scope: !42, file: !10, line: 30, type: !7)
!48 = !DILocalVariable(name: "start", scope: !42, file: !10, line: 31, type: !7)
!49 = !DILocalVariable(name: "end", scope: !42, file: !10, line: 31, type: !7)
!50 = !DILocalVariable(name: "swapped", scope: !42, file: !10, line: 32, type: !7)
!51 = !DILocalVariable(name: "i", scope: !52, file: !10, line: 37, type: !7)
!52 = distinct !DILexicalBlock(scope: !53, file: !10, line: 37, column: 9)
!53 = distinct !DILexicalBlock(scope: !42, file: !10, line: 34, column: 21)
!54 = !DILocalVariable(name: "i", scope: !55, file: !10, line: 49, type: !7)
!55 = distinct !DILexicalBlock(scope: !53, file: !10, line: 49, column: 9)
!56 = !DILocation(line: 0, scope: !42)
!57 = !DILocation(line: 31, column: 28, scope: !42)
!58 = !DILocation(line: 34, column: 5, scope: !42)
!59 = !DILocation(line: 0, scope: !52)
!60 = !DILocation(line: 37, column: 31, scope: !61)
!61 = distinct !DILexicalBlock(scope: !52, file: !10, line: 37, column: 9)
!62 = !DILocation(line: 37, column: 9, scope: !52)
!63 = !DILocation(line: 0, scope: !64)
!64 = distinct !DILexicalBlock(scope: !65, file: !10, line: 38, column: 17)
!65 = distinct !DILexicalBlock(scope: !61, file: !10, line: 37, column: 43)
!66 = !DILocation(line: 38, column: 17, scope: !64)
!67 = !DILocation(line: 38, column: 17, scope: !65)
!68 = !DILocation(line: 38, column: 32, scope: !64)
!69 = !DILocation(line: 38, column: 26, scope: !64)
!70 = !DILocation(line: 38, column: 24, scope: !64)
!71 = !DILocation(line: 0, scope: !25, inlinedAt: !72)
!72 = distinct !DILocation(line: 39, column: 17, scope: !73)
!73 = distinct !DILexicalBlock(scope: !64, file: !10, line: 38, column: 38)
!74 = !DILocation(line: 26, column: 8, scope: !25, inlinedAt: !72)
!75 = !DILocation(line: 27, column: 8, scope: !25, inlinedAt: !72)
!76 = !DILocation(line: 41, column: 13, scope: !73)
!77 = !DILocation(line: 0, scope: !53)
!78 = !DILocation(line: 44, column: 14, scope: !79)
!79 = distinct !DILexicalBlock(scope: !53, file: !10, line: 44, column: 13)
!80 = !DILocation(line: 44, column: 13, scope: !53)
!81 = !DILocation(line: 47, column: 9, scope: !53)
!82 = !DILocation(line: 0, scope: !55)
!83 = !DILocation(line: 49, column: 29, scope: !84)
!84 = distinct !DILexicalBlock(scope: !55, file: !10, line: 49, column: 9)
!85 = !DILocation(line: 49, column: 9, scope: !55)
!86 = !DILocation(line: 0, scope: !87)
!87 = distinct !DILexicalBlock(scope: !88, file: !10, line: 50, column: 17)
!88 = distinct !DILexicalBlock(scope: !84, file: !10, line: 49, column: 43)
!89 = !DILocation(line: 50, column: 30, scope: !87)
!90 = !DILocation(line: 50, column: 17, scope: !88)
!91 = !DILocation(line: 50, column: 23, scope: !87)
!92 = !DILocation(line: 50, column: 17, scope: !87)
!93 = !DILocation(line: 50, column: 28, scope: !87)
!94 = !DILocation(line: 0, scope: !25, inlinedAt: !95)
!95 = distinct !DILocation(line: 51, column: 17, scope: !96)
!96 = distinct !DILexicalBlock(scope: !87, file: !10, line: 50, column: 38)
!97 = !DILocation(line: 26, column: 8, scope: !25, inlinedAt: !95)
!98 = !DILocation(line: 27, column: 8, scope: !25, inlinedAt: !95)
!99 = !DILocation(line: 53, column: 13, scope: !96)
!100 = !DILocation(line: 56, column: 9, scope: !53)
!101 = distinct !{!101, !58, !102}
!102 = !DILocation(line: 57, column: 5, scope: !42)
!103 = !DILocation(line: 58, column: 1, scope: !42)
!104 = distinct !{!104, !62, !105}
!105 = !DILocation(line: 42, column: 9, scope: !52)
!106 = distinct !{!106, !85, !107}
!107 = !DILocation(line: 54, column: 9, scope: !55)
!108 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 60, type: !109, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !113)
!109 = !DISubroutineType(types: !110)
!110 = !{!7, !7, !111}
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 64)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!113 = !{!114, !115, !116, !117, !118}
!114 = !DILocalVariable(name: "argc", arg: 1, scope: !108, file: !10, line: 60, type: !7)
!115 = !DILocalVariable(name: "argv", arg: 2, scope: !108, file: !10, line: 60, type: !111)
!116 = !DILocalVariable(name: "n", scope: !108, file: !10, line: 65, type: !7)
!117 = !DILocalVariable(name: "arr", scope: !108, file: !10, line: 66, type: !6)
!118 = !DILocalVariable(name: "i", scope: !119, file: !10, line: 69, type: !7)
!119 = distinct !DILexicalBlock(scope: !108, file: !10, line: 69, column: 5)
!120 = !DILocation(line: 0, scope: !108)
!121 = !DILocation(line: 61, column: 14, scope: !122)
!122 = distinct !DILexicalBlock(scope: !108, file: !10, line: 61, column: 9)
!123 = !DILocation(line: 61, column: 9, scope: !108)
!124 = !DILocation(line: 65, column: 18, scope: !108)
!125 = !DILocation(line: 66, column: 30, scope: !108)
!126 = !DILocation(line: 66, column: 47, scope: !108)
!127 = !DILocation(line: 66, column: 23, scope: !108)
!128 = !DILocation(line: 66, column: 16, scope: !108)
!129 = !DILocation(line: 67, column: 10, scope: !130)
!130 = distinct !DILexicalBlock(scope: !108, file: !10, line: 67, column: 9)
!131 = !DILocation(line: 67, column: 9, scope: !108)
!132 = !DILocation(line: 0, scope: !119)
!133 = !DILocation(line: 69, column: 23, scope: !134)
!134 = distinct !DILexicalBlock(scope: !119, file: !10, line: 69, column: 5)
!135 = !DILocation(line: 69, column: 5, scope: !119)
!136 = !DILocation(line: 0, scope: !42, inlinedAt: !137)
!137 = distinct !DILocation(line: 73, column: 5, scope: !108)
!138 = !DILocation(line: 34, column: 5, scope: !42, inlinedAt: !137)
!139 = !DILocation(line: 0, scope: !52, inlinedAt: !137)
!140 = !DILocation(line: 37, column: 31, scope: !61, inlinedAt: !137)
!141 = !DILocation(line: 37, column: 9, scope: !52, inlinedAt: !137)
!142 = !DILocation(line: 0, scope: !64, inlinedAt: !137)
!143 = !DILocation(line: 38, column: 17, scope: !64, inlinedAt: !137)
!144 = !DILocation(line: 38, column: 17, scope: !65, inlinedAt: !137)
!145 = !DILocation(line: 38, column: 32, scope: !64, inlinedAt: !137)
!146 = !DILocation(line: 38, column: 26, scope: !64, inlinedAt: !137)
!147 = !DILocation(line: 38, column: 24, scope: !64, inlinedAt: !137)
!148 = !DILocation(line: 0, scope: !25, inlinedAt: !149)
!149 = distinct !DILocation(line: 39, column: 17, scope: !73, inlinedAt: !137)
!150 = !DILocation(line: 26, column: 8, scope: !25, inlinedAt: !149)
!151 = !DILocation(line: 27, column: 8, scope: !25, inlinedAt: !149)
!152 = !DILocation(line: 41, column: 13, scope: !73, inlinedAt: !137)
!153 = !DILocation(line: 0, scope: !53, inlinedAt: !137)
!154 = !DILocation(line: 44, column: 14, scope: !79, inlinedAt: !137)
!155 = !DILocation(line: 44, column: 13, scope: !53, inlinedAt: !137)
!156 = !DILocation(line: 47, column: 9, scope: !53, inlinedAt: !137)
!157 = !DILocation(line: 0, scope: !55, inlinedAt: !137)
!158 = !DILocation(line: 49, column: 29, scope: !84, inlinedAt: !137)
!159 = !DILocation(line: 49, column: 9, scope: !55, inlinedAt: !137)
!160 = !DILocation(line: 0, scope: !87, inlinedAt: !137)
!161 = !DILocation(line: 50, column: 30, scope: !87, inlinedAt: !137)
!162 = !DILocation(line: 56, column: 9, scope: !53, inlinedAt: !137)
!163 = distinct !{!163, !138, !164}
!164 = !DILocation(line: 57, column: 5, scope: !42, inlinedAt: !137)
!165 = !DILocation(line: 50, column: 23, scope: !87, inlinedAt: !137)
!166 = !DILocation(line: 50, column: 17, scope: !87, inlinedAt: !137)
!167 = !DILocation(line: 50, column: 28, scope: !87, inlinedAt: !137)
!168 = !DILocation(line: 50, column: 17, scope: !88, inlinedAt: !137)
!169 = !DILocation(line: 0, scope: !25, inlinedAt: !170)
!170 = distinct !DILocation(line: 51, column: 17, scope: !96, inlinedAt: !137)
!171 = !DILocation(line: 26, column: 8, scope: !25, inlinedAt: !170)
!172 = !DILocation(line: 27, column: 8, scope: !25, inlinedAt: !170)
!173 = !DILocation(line: 53, column: 13, scope: !96, inlinedAt: !137)
!174 = distinct !{!174, !159, !175}
!175 = !DILocation(line: 54, column: 9, scope: !55, inlinedAt: !137)
!176 = !DILocation(line: 75, column: 14, scope: !108)
!177 = !DILocation(line: 75, column: 12, scope: !108)
!178 = !DILocation(line: 77, column: 5, scope: !108)
!179 = !DILocation(line: 79, column: 5, scope: !108)
!180 = !DILocation(line: 80, column: 5, scope: !108)
!181 = !DILocation(line: 70, column: 30, scope: !182)
!182 = distinct !DILexicalBlock(scope: !134, file: !10, line: 69, column: 33)
!183 = !DILocation(line: 70, column: 23, scope: !182)
!184 = !{!185, !185, i64 0}
!185 = !{!"any pointer", !36, i64 0}
!186 = !DILocation(line: 70, column: 18, scope: !182)
!187 = !DILocation(line: 70, column: 9, scope: !182)
!188 = !DILocation(line: 70, column: 16, scope: !182)
!189 = distinct !{!189, !135, !190}
!190 = !DILocation(line: 71, column: 5, scope: !119)
!191 = !DILocation(line: 81, column: 1, scope: !108)
!192 = distinct !{!192, !141, !193}
!193 = !DILocation(line: 42, column: 9, scope: !52, inlinedAt: !137)

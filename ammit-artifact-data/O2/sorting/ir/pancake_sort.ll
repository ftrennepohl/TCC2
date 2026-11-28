; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !31, metadata !DIExpression()), !dbg !37
  call void @llvm.dbg.value(metadata i8** %argv, metadata !32, metadata !DIExpression()), !dbg !37
  %cmp = icmp slt i32 %argc, 2, !dbg !38
  br i1 %cmp, label %return, label %if.end, !dbg !40

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !41
  call void @llvm.dbg.value(metadata i32 %sub, metadata !33, metadata !DIExpression()), !dbg !37
  %conv = sext i32 %sub to i64, !dbg !42
  %mul = shl nuw nsw i64 %conv, 2, !dbg !43
  %call = tail call i8* @malloc(i64 %mul), !dbg !44
  %0 = bitcast i8* %call to i32*, !dbg !45
  call void @llvm.dbg.value(metadata i32* %0, metadata !34, metadata !DIExpression()), !dbg !37
  %tobool = icmp eq i8* %call, null, !dbg !46
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !48

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !35, metadata !DIExpression()), !dbg !49
  %wide.trip.count = zext i32 %sub to i64, !dbg !50
  br label %for.body, !dbg !52

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32* %0, metadata !53, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %sub, metadata !58, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %sub, metadata !59, metadata !DIExpression()), !dbg !66
  %cmp33.i = icmp sgt i32 %argc, 2, !dbg !67
  br i1 %cmp33.i, label %for.body.preheader.i.preheader.i, label %pancake_sort.exit, !dbg !68

for.body.preheader.i.preheader.i:                 ; preds = %for.cond.cleanup
  %1 = zext i32 %sub to i64, !dbg !68
  %2 = add nsw i64 %1, -2, !dbg !68
  br label %for.body.preheader.i.i, !dbg !68

for.body.preheader.i.i:                           ; preds = %cleanup.i, %for.body.preheader.i.preheader.i
  %indvar = phi i64 [ %indvar.next, %cleanup.i ], [ 0, %for.body.preheader.i.preheader.i ]
  %indvars.iv.i = phi i64 [ %indvars.iv.next.i, %cleanup.i ], [ %1, %for.body.preheader.i.preheader.i ]
  %curr_size.034.i = phi i32 [ %sub.i, %cleanup.i ], [ %sub, %for.body.preheader.i.preheader.i ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !59, metadata !DIExpression()), !dbg !66
  call void @llvm.dbg.value(metadata i32* %0, metadata !69, metadata !DIExpression()), !dbg !78
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !74, metadata !DIExpression()), !dbg !78
  call void @llvm.dbg.value(metadata i32 0, metadata !75, metadata !DIExpression()), !dbg !78
  call void @llvm.dbg.value(metadata i32 1, metadata !76, metadata !DIExpression()), !dbg !80
  %3 = xor i64 %indvar, -1, !dbg !81
  %4 = add i64 %3, %1, !dbg !81
  %5 = sub i64 %2, %indvar, !dbg !81
  %xtraiter = and i64 %4, 3, !dbg !81
  %6 = icmp ult i64 %5, 3, !dbg !81
  br i1 %6, label %max_index.exit.i.unr-lcssa, label %for.body.preheader.i.i.new, !dbg !81

for.body.preheader.i.i.new:                       ; preds = %for.body.preheader.i.i
  %unroll_iter = sub i64 %4, %xtraiter, !dbg !81
  br label %for.body.i.i, !dbg !81

for.body.i.i:                                     ; preds = %for.body.i.i, %for.body.preheader.i.i.new
  %indvars.iv.i.i = phi i64 [ 1, %for.body.preheader.i.i.new ], [ %indvars.iv.next.i.i.3, %for.body.i.i ]
  %idx.012.i.i = phi i32 [ 0, %for.body.preheader.i.i.new ], [ %spec.select.i.i.3, %for.body.i.i ]
  %niter = phi i64 [ %unroll_iter, %for.body.preheader.i.i.new ], [ %niter.nsub.3, %for.body.i.i ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i.i, metadata !76, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %idx.012.i.i, metadata !75, metadata !DIExpression()), !dbg !78
  %arrayidx.i.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i.i, !dbg !82
  %7 = load i32, i32* %arrayidx.i.i, align 4, !dbg !82, !tbaa !86
  %idxprom1.i.i = sext i32 %idx.012.i.i to i64, !dbg !90
  %arrayidx2.i.i = getelementptr inbounds i32, i32* %0, i64 %idxprom1.i.i, !dbg !90
  %8 = load i32, i32* %arrayidx2.i.i, align 4, !dbg !90, !tbaa !86
  %cmp3.i.i = icmp sgt i32 %7, %8, !dbg !91
  %9 = trunc i64 %indvars.iv.i.i to i32, !dbg !92
  %spec.select.i.i = select i1 %cmp3.i.i, i32 %9, i32 %idx.012.i.i, !dbg !92
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i, metadata !75, metadata !DIExpression()), !dbg !78
  %indvars.iv.next.i.i = add nuw nsw i64 %indvars.iv.i.i, 1, !dbg !93
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.i, metadata !76, metadata !DIExpression()), !dbg !80
  %arrayidx.i.i.1 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i.i, !dbg !82
  %10 = load i32, i32* %arrayidx.i.i.1, align 4, !dbg !82, !tbaa !86
  %idxprom1.i.i.1 = sext i32 %spec.select.i.i to i64, !dbg !90
  %arrayidx2.i.i.1 = getelementptr inbounds i32, i32* %0, i64 %idxprom1.i.i.1, !dbg !90
  %11 = load i32, i32* %arrayidx2.i.i.1, align 4, !dbg !90, !tbaa !86
  %cmp3.i.i.1 = icmp sgt i32 %10, %11, !dbg !91
  %12 = trunc i64 %indvars.iv.next.i.i to i32, !dbg !92
  %spec.select.i.i.1 = select i1 %cmp3.i.i.1, i32 %12, i32 %spec.select.i.i, !dbg !92
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i.1, metadata !75, metadata !DIExpression()), !dbg !78
  %indvars.iv.next.i.i.1 = add nuw nsw i64 %indvars.iv.i.i, 2, !dbg !93
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.i.1, metadata !76, metadata !DIExpression()), !dbg !80
  %arrayidx.i.i.2 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i.i.1, !dbg !82
  %13 = load i32, i32* %arrayidx.i.i.2, align 4, !dbg !82, !tbaa !86
  %idxprom1.i.i.2 = sext i32 %spec.select.i.i.1 to i64, !dbg !90
  %arrayidx2.i.i.2 = getelementptr inbounds i32, i32* %0, i64 %idxprom1.i.i.2, !dbg !90
  %14 = load i32, i32* %arrayidx2.i.i.2, align 4, !dbg !90, !tbaa !86
  %cmp3.i.i.2 = icmp sgt i32 %13, %14, !dbg !91
  %15 = trunc i64 %indvars.iv.next.i.i.1 to i32, !dbg !92
  %spec.select.i.i.2 = select i1 %cmp3.i.i.2, i32 %15, i32 %spec.select.i.i.1, !dbg !92
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i.2, metadata !75, metadata !DIExpression()), !dbg !78
  %indvars.iv.next.i.i.2 = add nuw nsw i64 %indvars.iv.i.i, 3, !dbg !93
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.i.2, metadata !76, metadata !DIExpression()), !dbg !80
  %arrayidx.i.i.3 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.next.i.i.2, !dbg !82
  %16 = load i32, i32* %arrayidx.i.i.3, align 4, !dbg !82, !tbaa !86
  %idxprom1.i.i.3 = sext i32 %spec.select.i.i.2 to i64, !dbg !90
  %arrayidx2.i.i.3 = getelementptr inbounds i32, i32* %0, i64 %idxprom1.i.i.3, !dbg !90
  %17 = load i32, i32* %arrayidx2.i.i.3, align 4, !dbg !90, !tbaa !86
  %cmp3.i.i.3 = icmp sgt i32 %16, %17, !dbg !91
  %18 = trunc i64 %indvars.iv.next.i.i.2 to i32, !dbg !92
  %spec.select.i.i.3 = select i1 %cmp3.i.i.3, i32 %18, i32 %spec.select.i.i.2, !dbg !92
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i.3, metadata !75, metadata !DIExpression()), !dbg !78
  %indvars.iv.next.i.i.3 = add nuw nsw i64 %indvars.iv.i.i, 4, !dbg !93
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.i.3, metadata !76, metadata !DIExpression()), !dbg !80
  %niter.nsub.3 = add i64 %niter, -4, !dbg !81
  %niter.ncmp.3 = icmp eq i64 %niter.nsub.3, 0, !dbg !81
  br i1 %niter.ncmp.3, label %max_index.exit.i.unr-lcssa, label %for.body.i.i, !dbg !81, !llvm.loop !94

max_index.exit.i.unr-lcssa:                       ; preds = %for.body.i.i, %for.body.preheader.i.i
  %spec.select.i.i.lcssa.ph = phi i32 [ undef, %for.body.preheader.i.i ], [ %spec.select.i.i.3, %for.body.i.i ]
  %indvars.iv.i.i.unr = phi i64 [ 1, %for.body.preheader.i.i ], [ %indvars.iv.next.i.i.3, %for.body.i.i ]
  %idx.012.i.i.unr = phi i32 [ 0, %for.body.preheader.i.i ], [ %spec.select.i.i.3, %for.body.i.i ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !81
  br i1 %lcmp.mod, label %max_index.exit.i, label %for.body.i.i.epil, !dbg !81

for.body.i.i.epil:                                ; preds = %max_index.exit.i.unr-lcssa, %for.body.i.i.epil
  %indvars.iv.i.i.epil = phi i64 [ %indvars.iv.next.i.i.epil, %for.body.i.i.epil ], [ %indvars.iv.i.i.unr, %max_index.exit.i.unr-lcssa ]
  %idx.012.i.i.epil = phi i32 [ %spec.select.i.i.epil, %for.body.i.i.epil ], [ %idx.012.i.i.unr, %max_index.exit.i.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.sub, %for.body.i.i.epil ], [ %xtraiter, %max_index.exit.i.unr-lcssa ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i.i.epil, metadata !76, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %idx.012.i.i.epil, metadata !75, metadata !DIExpression()), !dbg !78
  %arrayidx.i.i.epil = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i.i.epil, !dbg !82
  %19 = load i32, i32* %arrayidx.i.i.epil, align 4, !dbg !82, !tbaa !86
  %idxprom1.i.i.epil = sext i32 %idx.012.i.i.epil to i64, !dbg !90
  %arrayidx2.i.i.epil = getelementptr inbounds i32, i32* %0, i64 %idxprom1.i.i.epil, !dbg !90
  %20 = load i32, i32* %arrayidx2.i.i.epil, align 4, !dbg !90, !tbaa !86
  %cmp3.i.i.epil = icmp sgt i32 %19, %20, !dbg !91
  %21 = trunc i64 %indvars.iv.i.i.epil to i32, !dbg !92
  %spec.select.i.i.epil = select i1 %cmp3.i.i.epil, i32 %21, i32 %idx.012.i.i.epil, !dbg !92
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i.epil, metadata !75, metadata !DIExpression()), !dbg !78
  %indvars.iv.next.i.i.epil = add nuw nsw i64 %indvars.iv.i.i.epil, 1, !dbg !93
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i.i.epil, metadata !76, metadata !DIExpression()), !dbg !80
  %epil.iter.sub = add i64 %epil.iter, -1, !dbg !81
  %epil.iter.cmp = icmp eq i64 %epil.iter.sub, 0, !dbg !81
  br i1 %epil.iter.cmp, label %max_index.exit.i, label %for.body.i.i.epil, !dbg !81, !llvm.loop !96

max_index.exit.i:                                 ; preds = %for.body.i.i.epil, %max_index.exit.i.unr-lcssa
  %spec.select.i.i.lcssa = phi i32 [ %spec.select.i.i.lcssa.ph, %max_index.exit.i.unr-lcssa ], [ %spec.select.i.i.epil, %for.body.i.i.epil ], !dbg !92
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i.lcssa, metadata !75, metadata !DIExpression()), !dbg !78
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i.lcssa, metadata !61, metadata !DIExpression()), !dbg !98
  %sub.i = add nsw i32 %curr_size.034.i, -1, !dbg !99
  %cmp1.i = icmp eq i32 %spec.select.i.i.lcssa, %sub.i, !dbg !101
  br i1 %cmp1.i, label %cleanup.i, label %if.end.i, !dbg !102

if.end.i:                                         ; preds = %max_index.exit.i
  %cmp2.i = icmp sgt i32 %spec.select.i.i.lcssa, 0, !dbg !103
  br i1 %cmp2.i, label %while.body.preheader.i23.i, label %while.body.preheader.i.i, !dbg !105

while.body.preheader.i23.i:                       ; preds = %if.end.i
  call void @llvm.dbg.value(metadata i32* %0, metadata !106, metadata !DIExpression()), !dbg !113
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i.lcssa, metadata !109, metadata !DIExpression()), !dbg !113
  call void @llvm.dbg.value(metadata i32 0, metadata !110, metadata !DIExpression()), !dbg !113
  %22 = zext i32 %spec.select.i.i.lcssa to i64, !dbg !116
  br label %while.body.i31.i, !dbg !116

while.body.i31.i:                                 ; preds = %while.body.i31.i, %while.body.preheader.i23.i
  %indvars.iv21.i24.i = phi i64 [ 0, %while.body.preheader.i23.i ], [ %indvars.iv.next22.i28.i, %while.body.i31.i ]
  %indvars.iv.i25.i = phi i64 [ %22, %while.body.preheader.i23.i ], [ %indvars.iv.next.i29.i, %while.body.i31.i ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i25.i, metadata !109, metadata !DIExpression()), !dbg !113
  call void @llvm.dbg.value(metadata i64 %indvars.iv21.i24.i, metadata !110, metadata !DIExpression()), !dbg !113
  %arrayidx.i26.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv21.i24.i, !dbg !117
  %23 = load i32, i32* %arrayidx.i26.i, align 4, !dbg !117, !tbaa !86
  call void @llvm.dbg.value(metadata i32 %23, metadata !111, metadata !DIExpression()), !dbg !118
  %arrayidx2.i27.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i25.i, !dbg !119
  %24 = load i32, i32* %arrayidx2.i27.i, align 4, !dbg !119, !tbaa !86
  store i32 %24, i32* %arrayidx.i26.i, align 4, !dbg !120, !tbaa !86
  store i32 %23, i32* %arrayidx2.i27.i, align 4, !dbg !121, !tbaa !86
  %indvars.iv.next22.i28.i = add nuw nsw i64 %indvars.iv21.i24.i, 1, !dbg !122
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next22.i28.i, metadata !110, metadata !DIExpression()), !dbg !113
  %indvars.iv.next.i29.i = add nsw i64 %indvars.iv.i25.i, -1, !dbg !123
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i29.i, metadata !109, metadata !DIExpression()), !dbg !113
  %cmp.i30.i = icmp slt i64 %indvars.iv.next22.i28.i, %indvars.iv.next.i29.i, !dbg !124
  br i1 %cmp.i30.i, label %while.body.i31.i, label %while.body.preheader.i.i, !dbg !116, !llvm.loop !125

while.body.preheader.i.i:                         ; preds = %while.body.i31.i, %if.end.i
  call void @llvm.dbg.value(metadata i32* %0, metadata !106, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.value(metadata i32 %sub.i, metadata !109, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.value(metadata i32 0, metadata !110, metadata !DIExpression()), !dbg !127
  %25 = zext i32 %sub.i to i64, !dbg !129
  br label %while.body.i.i, !dbg !129

while.body.i.i:                                   ; preds = %while.body.i.i, %while.body.preheader.i.i
  %indvars.iv21.i.i = phi i64 [ 0, %while.body.preheader.i.i ], [ %indvars.iv.next22.i.i, %while.body.i.i ]
  %indvars.iv.i18.i = phi i64 [ %25, %while.body.preheader.i.i ], [ %indvars.iv.next.i21.i, %while.body.i.i ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i18.i, metadata !109, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv21.i.i, metadata !110, metadata !DIExpression()), !dbg !127
  %arrayidx.i19.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv21.i.i, !dbg !130
  %26 = load i32, i32* %arrayidx.i19.i, align 4, !dbg !130, !tbaa !86
  call void @llvm.dbg.value(metadata i32 %26, metadata !111, metadata !DIExpression()), !dbg !131
  %arrayidx2.i20.i = getelementptr inbounds i32, i32* %0, i64 %indvars.iv.i18.i, !dbg !132
  %27 = load i32, i32* %arrayidx2.i20.i, align 4, !dbg !132, !tbaa !86
  store i32 %27, i32* %arrayidx.i19.i, align 4, !dbg !133, !tbaa !86
  store i32 %26, i32* %arrayidx2.i20.i, align 4, !dbg !134, !tbaa !86
  %indvars.iv.next22.i.i = add nuw nsw i64 %indvars.iv21.i.i, 1, !dbg !135
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next22.i.i, metadata !110, metadata !DIExpression()), !dbg !127
  %indvars.iv.next.i21.i = add nsw i64 %indvars.iv.i18.i, -1, !dbg !136
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i21.i, metadata !109, metadata !DIExpression()), !dbg !127
  %cmp.i.i = icmp slt i64 %indvars.iv.next22.i.i, %indvars.iv.next.i21.i, !dbg !137
  br i1 %cmp.i.i, label %while.body.i.i, label %cleanup.i, !dbg !129, !llvm.loop !138

cleanup.i:                                        ; preds = %while.body.i.i, %max_index.exit.i
  call void @llvm.dbg.value(metadata i32 %sub.i, metadata !59, metadata !DIExpression()), !dbg !66
  %cmp.i = icmp sgt i64 %indvars.iv.i, 2, !dbg !67
  %indvars.iv.next.i = add nsw i64 %indvars.iv.i, -1, !dbg !99
  %indvar.next = add i64 %indvar, 1, !dbg !68
  br i1 %cmp.i, label %for.body.preheader.i.i, label %pancake_sort.exit, !dbg !68, !llvm.loop !140

pancake_sort.exit:                                ; preds = %cleanup.i, %for.cond.cleanup
  %28 = load i32, i32* %0, align 4, !dbg !142, !tbaa !86
  store i32 %28, i32* @result, align 4, !dbg !143, !tbaa !86
  tail call void @free(i8* nonnull %call), !dbg !144
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !145
  br label %return, !dbg !146

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !35, metadata !DIExpression()), !dbg !49
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !147
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !149
  %29 = load i8*, i8** %arrayidx, align 8, !dbg !149, !tbaa !150
  %call5 = tail call i32 @atoi(i8* %29), !dbg !152
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !153
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !154, !tbaa !86
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !35, metadata !DIExpression()), !dbg !49
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !50
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !52, !llvm.loop !155

return:                                           ; preds = %pancake_sort.exit, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %pancake_sort.exit ], [ 1, %if.end ], !dbg !37
  ret i32 %retval.1, !dbg !157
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

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind readnone speculatable willreturn }
attributes #5 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact")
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
!25 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 59, type: !26, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !30)
!26 = !DISubroutineType(types: !27)
!27 = !{!7, !7, !28}
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!31, !32, !33, !34, !35}
!31 = !DILocalVariable(name: "argc", arg: 1, scope: !25, file: !10, line: 59, type: !7)
!32 = !DILocalVariable(name: "argv", arg: 2, scope: !25, file: !10, line: 59, type: !28)
!33 = !DILocalVariable(name: "n", scope: !25, file: !10, line: 65, type: !7)
!34 = !DILocalVariable(name: "data", scope: !25, file: !10, line: 68, type: !6)
!35 = !DILocalVariable(name: "i", scope: !36, file: !10, line: 72, type: !7)
!36 = distinct !DILexicalBlock(scope: !25, file: !10, line: 72, column: 5)
!37 = !DILocation(line: 0, scope: !25)
!38 = !DILocation(line: 61, column: 14, scope: !39)
!39 = distinct !DILexicalBlock(scope: !25, file: !10, line: 61, column: 9)
!40 = !DILocation(line: 61, column: 9, scope: !25)
!41 = !DILocation(line: 65, column: 18, scope: !25)
!42 = !DILocation(line: 68, column: 31, scope: !25)
!43 = !DILocation(line: 68, column: 48, scope: !25)
!44 = !DILocation(line: 68, column: 24, scope: !25)
!45 = !DILocation(line: 68, column: 17, scope: !25)
!46 = !DILocation(line: 69, column: 10, scope: !47)
!47 = distinct !DILexicalBlock(scope: !25, file: !10, line: 69, column: 9)
!48 = !DILocation(line: 69, column: 9, scope: !25)
!49 = !DILocation(line: 0, scope: !36)
!50 = !DILocation(line: 72, column: 23, scope: !51)
!51 = distinct !DILexicalBlock(scope: !36, file: !10, line: 72, column: 5)
!52 = !DILocation(line: 72, column: 5, scope: !36)
!53 = !DILocalVariable(name: "arr", arg: 1, scope: !54, file: !10, line: 45, type: !6)
!54 = distinct !DISubprogram(name: "pancake_sort", scope: !10, file: !10, line: 45, type: !55, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !57)
!55 = !DISubroutineType(types: !56)
!56 = !{null, !6, !7}
!57 = !{!53, !58, !59, !61}
!58 = !DILocalVariable(name: "n", arg: 2, scope: !54, file: !10, line: 45, type: !7)
!59 = !DILocalVariable(name: "curr_size", scope: !60, file: !10, line: 47, type: !7)
!60 = distinct !DILexicalBlock(scope: !54, file: !10, line: 47, column: 5)
!61 = !DILocalVariable(name: "max_idx", scope: !62, file: !10, line: 48, type: !7)
!62 = distinct !DILexicalBlock(scope: !63, file: !10, line: 47, column: 57)
!63 = distinct !DILexicalBlock(scope: !60, file: !10, line: 47, column: 5)
!64 = !DILocation(line: 0, scope: !54, inlinedAt: !65)
!65 = distinct !DILocation(line: 77, column: 5, scope: !25)
!66 = !DILocation(line: 0, scope: !60, inlinedAt: !65)
!67 = !DILocation(line: 47, column: 39, scope: !63, inlinedAt: !65)
!68 = !DILocation(line: 47, column: 5, scope: !60, inlinedAt: !65)
!69 = !DILocalVariable(name: "arr", arg: 1, scope: !70, file: !10, line: 35, type: !6)
!70 = distinct !DISubprogram(name: "max_index", scope: !10, file: !10, line: 35, type: !71, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !73)
!71 = !DISubroutineType(types: !72)
!72 = !{!7, !6, !7}
!73 = !{!69, !74, !75, !76}
!74 = !DILocalVariable(name: "n", arg: 2, scope: !70, file: !10, line: 35, type: !7)
!75 = !DILocalVariable(name: "idx", scope: !70, file: !10, line: 37, type: !7)
!76 = !DILocalVariable(name: "i", scope: !77, file: !10, line: 38, type: !7)
!77 = distinct !DILexicalBlock(scope: !70, file: !10, line: 38, column: 5)
!78 = !DILocation(line: 0, scope: !70, inlinedAt: !79)
!79 = distinct !DILocation(line: 48, column: 23, scope: !62, inlinedAt: !65)
!80 = !DILocation(line: 0, scope: !77, inlinedAt: !79)
!81 = !DILocation(line: 38, column: 5, scope: !77, inlinedAt: !79)
!82 = !DILocation(line: 39, column: 13, scope: !83, inlinedAt: !79)
!83 = distinct !DILexicalBlock(scope: !84, file: !10, line: 39, column: 13)
!84 = distinct !DILexicalBlock(scope: !85, file: !10, line: 38, column: 33)
!85 = distinct !DILexicalBlock(scope: !77, file: !10, line: 38, column: 5)
!86 = !{!87, !87, i64 0}
!87 = !{!"int", !88, i64 0}
!88 = !{!"omnipotent char", !89, i64 0}
!89 = !{!"Simple C/C++ TBAA"}
!90 = !DILocation(line: 39, column: 22, scope: !83, inlinedAt: !79)
!91 = !DILocation(line: 39, column: 20, scope: !83, inlinedAt: !79)
!92 = !DILocation(line: 39, column: 13, scope: !84, inlinedAt: !79)
!93 = !DILocation(line: 38, column: 28, scope: !85, inlinedAt: !79)
!94 = distinct !{!94, !81, !95}
!95 = !DILocation(line: 40, column: 5, scope: !77, inlinedAt: !79)
!96 = distinct !{!96, !97}
!97 = !{!"llvm.loop.unroll.disable"}
!98 = !DILocation(line: 0, scope: !62, inlinedAt: !65)
!99 = !DILocation(line: 50, column: 34, scope: !100, inlinedAt: !65)
!100 = distinct !DILexicalBlock(scope: !62, file: !10, line: 50, column: 13)
!101 = !DILocation(line: 50, column: 21, scope: !100, inlinedAt: !65)
!102 = !DILocation(line: 50, column: 13, scope: !62, inlinedAt: !65)
!103 = !DILocation(line: 52, column: 21, scope: !104, inlinedAt: !65)
!104 = distinct !DILexicalBlock(scope: !62, file: !10, line: 52, column: 13)
!105 = !DILocation(line: 52, column: 13, scope: !62, inlinedAt: !65)
!106 = !DILocalVariable(name: "arr", arg: 1, scope: !107, file: !10, line: 22, type: !6)
!107 = distinct !DISubprogram(name: "flip", scope: !10, file: !10, line: 22, type: !55, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !108)
!108 = !{!106, !109, !110, !111}
!109 = !DILocalVariable(name: "k", arg: 2, scope: !107, file: !10, line: 22, type: !7)
!110 = !DILocalVariable(name: "i", scope: !107, file: !10, line: 24, type: !7)
!111 = !DILocalVariable(name: "tmp", scope: !112, file: !10, line: 26, type: !7)
!112 = distinct !DILexicalBlock(scope: !107, file: !10, line: 25, column: 19)
!113 = !DILocation(line: 0, scope: !107, inlinedAt: !114)
!114 = distinct !DILocation(line: 53, column: 13, scope: !115, inlinedAt: !65)
!115 = distinct !DILexicalBlock(scope: !104, file: !10, line: 52, column: 26)
!116 = !DILocation(line: 25, column: 5, scope: !107, inlinedAt: !114)
!117 = !DILocation(line: 26, column: 23, scope: !112, inlinedAt: !114)
!118 = !DILocation(line: 0, scope: !112, inlinedAt: !114)
!119 = !DILocation(line: 27, column: 23, scope: !112, inlinedAt: !114)
!120 = !DILocation(line: 27, column: 21, scope: !112, inlinedAt: !114)
!121 = !DILocation(line: 28, column: 21, scope: !112, inlinedAt: !114)
!122 = !DILocation(line: 29, column: 9, scope: !112, inlinedAt: !114)
!123 = !DILocation(line: 30, column: 9, scope: !112, inlinedAt: !114)
!124 = !DILocation(line: 25, column: 14, scope: !107, inlinedAt: !114)
!125 = distinct !{!125, !116, !126}
!126 = !DILocation(line: 31, column: 5, scope: !107, inlinedAt: !114)
!127 = !DILocation(line: 0, scope: !107, inlinedAt: !128)
!128 = distinct !DILocation(line: 55, column: 9, scope: !62, inlinedAt: !65)
!129 = !DILocation(line: 25, column: 5, scope: !107, inlinedAt: !128)
!130 = !DILocation(line: 26, column: 23, scope: !112, inlinedAt: !128)
!131 = !DILocation(line: 0, scope: !112, inlinedAt: !128)
!132 = !DILocation(line: 27, column: 23, scope: !112, inlinedAt: !128)
!133 = !DILocation(line: 27, column: 21, scope: !112, inlinedAt: !128)
!134 = !DILocation(line: 28, column: 21, scope: !112, inlinedAt: !128)
!135 = !DILocation(line: 29, column: 9, scope: !112, inlinedAt: !128)
!136 = !DILocation(line: 30, column: 9, scope: !112, inlinedAt: !128)
!137 = !DILocation(line: 25, column: 14, scope: !107, inlinedAt: !128)
!138 = distinct !{!138, !129, !139}
!139 = !DILocation(line: 31, column: 5, scope: !107, inlinedAt: !128)
!140 = distinct !{!140, !68, !141}
!141 = !DILocation(line: 56, column: 5, scope: !60, inlinedAt: !65)
!142 = !DILocation(line: 80, column: 14, scope: !25)
!143 = !DILocation(line: 80, column: 12, scope: !25)
!144 = !DILocation(line: 82, column: 5, scope: !25)
!145 = !DILocation(line: 84, column: 5, scope: !25)
!146 = !DILocation(line: 85, column: 5, scope: !25)
!147 = !DILocation(line: 73, column: 31, scope: !148)
!148 = distinct !DILexicalBlock(scope: !51, file: !10, line: 72, column: 33)
!149 = !DILocation(line: 73, column: 24, scope: !148)
!150 = !{!151, !151, i64 0}
!151 = !{!"any pointer", !88, i64 0}
!152 = !DILocation(line: 73, column: 19, scope: !148)
!153 = !DILocation(line: 73, column: 9, scope: !148)
!154 = !DILocation(line: 73, column: 17, scope: !148)
!155 = distinct !{!155, !52, !156}
!156 = !DILocation(line: 74, column: 5, scope: !36)
!157 = !DILocation(line: 86, column: 1, scope: !25)

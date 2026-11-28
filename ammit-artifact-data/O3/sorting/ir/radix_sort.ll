; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/radix_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/radix_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !26 {
entry:
  %count = alloca [256 x i32], align 16
  %0 = bitcast [256 x i32]* %count to i8*
  call void @llvm.dbg.value(metadata i32 %argc, metadata !32, metadata !DIExpression()), !dbg !81
  call void @llvm.dbg.value(metadata i8** %argv, metadata !33, metadata !DIExpression()), !dbg !81
  %cmp = icmp slt i32 %argc, 2, !dbg !82
  br i1 %cmp, label %return, label %if.end, !dbg !84

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !85
  call void @llvm.dbg.value(metadata i32 %sub, metadata !34, metadata !DIExpression()), !dbg !81
  %conv = sext i32 %sub to i64, !dbg !86
  %mul = shl nuw nsw i64 %conv, 2, !dbg !87
  %call = tail call i8* @malloc(i64 %mul), !dbg !88
  %1 = bitcast i8* %call to i32*, !dbg !89
  call void @llvm.dbg.value(metadata i32* %1, metadata !35, metadata !DIExpression()), !dbg !81
  %tobool = icmp eq i8* %call, null, !dbg !90
  br i1 %tobool, label %return, label %if.end2, !dbg !92

if.end2:                                          ; preds = %if.end
  %call5 = tail call i8* @malloc(i64 %mul), !dbg !93
  %2 = bitcast i8* %call5 to i32*, !dbg !94
  call void @llvm.dbg.value(metadata i32* %2, metadata !36, metadata !DIExpression()), !dbg !81
  %tobool6 = icmp eq i8* %call5, null, !dbg !95
  br i1 %tobool6, label %if.then7, label %for.body.preheader, !dbg !97

for.body.preheader:                               ; preds = %if.end2
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !98
  %wide.trip.count328 = zext i32 %sub to i64, !dbg !99
  br label %for.body, !dbg !101

if.then7:                                         ; preds = %if.end2
  tail call void @free(i8* nonnull %call), !dbg !102
  br label %return, !dbg !104

for.body64.us:                                    ; preds = %for.body64.us, %for.body64.us.preheader.new
  %indvars.iv302 = phi i64 [ 0, %for.body64.us.preheader.new ], [ %indvars.iv.next303.1371, %for.body64.us ]
  %niter362 = phi i64 [ %unroll_iter361, %for.body64.us.preheader.new ], [ %niter362.nsub.1, %for.body64.us ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv302, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us = getelementptr inbounds i32, i32* %1, i64 %indvars.iv302, !dbg !106
  %3 = load i32, i32* %arrayidx67.us, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %3, metadata !63, metadata !DIExpression()), !dbg !111
  %and71.us = and i32 %3, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us = zext i32 %and71.us to i64, !dbg !113
  %arrayidx75.us = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us, !dbg !113
  %4 = load i32, i32* %arrayidx75.us, align 4, !dbg !114, !tbaa !107
  %inc76.us = add nsw i32 %4, 1, !dbg !114
  store i32 %inc76.us, i32* %arrayidx75.us, align 4, !dbg !114, !tbaa !107
  %idxprom77.us = sext i32 %4 to i64, !dbg !115
  %arrayidx78.us = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us, !dbg !115
  store i32 %3, i32* %arrayidx78.us, align 4, !dbg !116, !tbaa !107
  %indvars.iv.next303 = or i64 %indvars.iv302, 1, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next303, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.1364 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next303, !dbg !106
  %5 = load i32, i32* %arrayidx67.us.1364, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %5, metadata !63, metadata !DIExpression()), !dbg !111
  %and71.us.1365 = and i32 %5, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us.1365, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.1366 = zext i32 %and71.us.1365 to i64, !dbg !113
  %arrayidx75.us.1367 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.1366, !dbg !113
  %6 = load i32, i32* %arrayidx75.us.1367, align 4, !dbg !114, !tbaa !107
  %inc76.us.1368 = add nsw i32 %6, 1, !dbg !114
  store i32 %inc76.us.1368, i32* %arrayidx75.us.1367, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.1369 = sext i32 %6 to i64, !dbg !115
  %arrayidx78.us.1370 = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.1369, !dbg !115
  store i32 %5, i32* %arrayidx78.us.1370, align 4, !dbg !116, !tbaa !107
  %indvars.iv.next303.1371 = add nuw nsw i64 %indvars.iv302, 2, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next303.1371, metadata !61, metadata !DIExpression()), !dbg !105
  %niter362.nsub.1 = add i64 %niter362, -2, !dbg !118
  %niter362.ncmp.1 = icmp eq i64 %niter362.nsub.1, 0, !dbg !118
  br i1 %niter362.ncmp.1, label %for.body35.lr.ph.us.1.unr-lcssa, label %for.body64.us, !dbg !118, !llvm.loop !119

for.body50.us:                                    ; preds = %for.body50.us, %for.body50.us.preheader
  %indvars.iv299 = phi i64 [ 0, %for.body50.us.preheader ], [ %indvars.iv.next300.3389, %for.body50.us ]
  %sum.0267.us = phi i32 [ 0, %for.body50.us.preheader ], [ %add55.us.3388, %for.body50.us ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv299, metadata !56, metadata !DIExpression()), !dbg !121
  call void @llvm.dbg.value(metadata i32 %sum.0267.us, metadata !55, metadata !DIExpression()), !dbg !122
  %arrayidx52.us = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv299, !dbg !123
  %7 = load i32, i32* %arrayidx52.us, align 16, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %7, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %sum.0267.us, i32* %arrayidx52.us, align 16, !dbg !125, !tbaa !107
  %add55.us = add nsw i32 %7, %sum.0267.us, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300 = or i64 %indvars.iv299, 1, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.1375 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300, !dbg !123
  %8 = load i32, i32* %arrayidx52.us.1375, align 4, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %8, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us, i32* %arrayidx52.us.1375, align 4, !dbg !125, !tbaa !107
  %add55.us.1376 = add nsw i32 %8, %add55.us, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.1376, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.1377 = or i64 %indvars.iv299, 2, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.1377, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.2381 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.1377, !dbg !123
  %9 = load i32, i32* %arrayidx52.us.2381, align 8, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %9, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.1376, i32* %arrayidx52.us.2381, align 8, !dbg !125, !tbaa !107
  %add55.us.2382 = add nsw i32 %9, %add55.us.1376, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.2382, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.2383 = or i64 %indvars.iv299, 3, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.2383, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.3387 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.2383, !dbg !123
  %10 = load i32, i32* %arrayidx52.us.3387, align 4, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %10, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.2382, i32* %arrayidx52.us.3387, align 4, !dbg !125, !tbaa !107
  %add55.us.3388 = add nsw i32 %10, %add55.us.2382, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.3388, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.3389 = add nuw nsw i64 %indvars.iv299, 4, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.3389, metadata !56, metadata !DIExpression()), !dbg !121
  %exitcond301.3 = icmp eq i64 %indvars.iv.next300.3389, 256, !dbg !128
  br i1 %exitcond301.3, label %for.body64.us.preheader, label %for.body50.us, !dbg !129, !llvm.loop !130

for.body64.us.preheader:                          ; preds = %for.body50.us
  %xtraiter359 = and i64 %18, 1, !dbg !118
  %11 = icmp eq i32 %sub, 1, !dbg !118
  br i1 %11, label %for.body35.lr.ph.us.1.unr-lcssa, label %for.body64.us.preheader.new, !dbg !118

for.body64.us.preheader.new:                      ; preds = %for.body64.us.preheader
  %unroll_iter361 = sub nsw i64 %18, %xtraiter359, !dbg !118
  br label %for.body64.us, !dbg !118

for.body35.us:                                    ; preds = %for.body35.us, %for.body35.lr.ph.us.new
  %indvars.iv295 = phi i64 [ 0, %for.body35.lr.ph.us.new ], [ %indvars.iv.next296.1401, %for.body35.us ]
  %niter394 = phi i64 [ %unroll_iter393, %for.body35.lr.ph.us.new ], [ %niter394.nsub.1, %for.body35.us ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv295, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us = getelementptr inbounds i32, i32* %1, i64 %indvars.iv295, !dbg !133
  %12 = load i32, i32* %arrayidx37.us, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %12, metadata !51, metadata !DIExpression()), !dbg !134
  %and.us = and i32 %12, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us = zext i32 %and.us to i64, !dbg !136
  %arrayidx40.us = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us, !dbg !136
  %13 = load i32, i32* %arrayidx40.us, align 4, !dbg !137, !tbaa !107
  %inc41.us = add nsw i32 %13, 1, !dbg !137
  store i32 %inc41.us, i32* %arrayidx40.us, align 4, !dbg !137, !tbaa !107
  %indvars.iv.next296 = or i64 %indvars.iv295, 1, !dbg !138
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next296, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.1396 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next296, !dbg !133
  %14 = load i32, i32* %arrayidx37.us.1396, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %14, metadata !51, metadata !DIExpression()), !dbg !134
  %and.us.1397 = and i32 %14, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us.1397, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.1398 = zext i32 %and.us.1397 to i64, !dbg !136
  %arrayidx40.us.1399 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.1398, !dbg !136
  %15 = load i32, i32* %arrayidx40.us.1399, align 4, !dbg !137, !tbaa !107
  %inc41.us.1400 = add nsw i32 %15, 1, !dbg !137
  store i32 %inc41.us.1400, i32* %arrayidx40.us.1399, align 4, !dbg !137, !tbaa !107
  %indvars.iv.next296.1401 = add nuw nsw i64 %indvars.iv295, 2, !dbg !138
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next296.1401, metadata !49, metadata !DIExpression()), !dbg !132
  %niter394.nsub.1 = add i64 %niter394, -2, !dbg !139
  %niter394.ncmp.1 = icmp eq i64 %niter394.nsub.1, 0, !dbg !139
  br i1 %niter394.ncmp.1, label %for.body50.us.preheader.unr-lcssa, label %for.body35.us, !dbg !139, !llvm.loop !140

for.body50.us.preheader.unr-lcssa:                ; preds = %for.body35.us, %for.body35.lr.ph.us
  %indvars.iv295.unr = phi i64 [ 0, %for.body35.lr.ph.us ], [ %indvars.iv.next296.1401, %for.body35.us ]
  %lcmp.mod392 = icmp eq i64 %xtraiter391, 0, !dbg !139
  br i1 %lcmp.mod392, label %for.body50.us.preheader, label %for.body35.us.epil, !dbg !139

for.body35.us.epil:                               ; preds = %for.body50.us.preheader.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.unr, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv295.unr, !dbg !133
  %16 = load i32, i32* %arrayidx37.us.epil, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %16, metadata !51, metadata !DIExpression()), !dbg !134
  %and.us.epil = and i32 %16, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us.epil, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.epil = zext i32 %and.us.epil to i64, !dbg !136
  %arrayidx40.us.epil = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.epil, !dbg !136
  %17 = load i32, i32* %arrayidx40.us.epil, align 4, !dbg !137, !tbaa !107
  %inc41.us.epil = add nsw i32 %17, 1, !dbg !137
  store i32 %inc41.us.epil, i32* %arrayidx40.us.epil, align 4, !dbg !137, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.unr, metadata !49, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !132
  br label %for.body50.us.preheader, !dbg !129

for.body50.us.preheader:                          ; preds = %for.body50.us.preheader.unr-lcssa, %for.body35.us.epil
  br label %for.body50.us, !dbg !129

for.body35.lr.ph.us:                              ; preds = %for.body
  call void @llvm.lifetime.start.p0i8(i64 1024, i8* nonnull %0) #7, !dbg !142
  call void @llvm.dbg.declare(metadata [256 x i32]* %count, metadata !39, metadata !DIExpression()), !dbg !143
  call void @llvm.dbg.value(metadata i32 0, metadata !43, metadata !DIExpression()), !dbg !144
  %18 = zext i32 %sub to i64, !dbg !145
  %19 = shl nuw nsw i64 %18, 2, !dbg !145
  call void @llvm.dbg.value(metadata i32 0, metadata !43, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.value(metadata i32 0, metadata !45, metadata !DIExpression()), !dbg !146
  call void @llvm.memset.p0i8.i64(i8* nonnull align 16 dereferenceable(1024) %0, i8 0, i64 1024, i1 false), !dbg !147
  call void @llvm.dbg.value(metadata i32 undef, metadata !45, metadata !DIExpression()), !dbg !146
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !132
  %xtraiter391 = and i64 %18, 1, !dbg !139
  %20 = icmp eq i32 %sub, 1, !dbg !139
  br i1 %20, label %for.body50.us.preheader.unr-lcssa, label %for.body35.lr.ph.us.new, !dbg !139

for.body35.lr.ph.us.new:                          ; preds = %for.body35.lr.ph.us
  %unroll_iter393 = sub nsw i64 %18, %xtraiter391, !dbg !139
  br label %for.body35.us, !dbg !139

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv326 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next327, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv326, metadata !37, metadata !DIExpression()), !dbg !98
  %indvars.iv.next327 = add nuw nsw i64 %indvars.iv326, 1, !dbg !149
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next327, !dbg !151
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !151, !tbaa !152
  %call11 = tail call i32 @atoi(i8* %21), !dbg !154
  %arrayidx13 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv326, !dbg !155
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !156, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next327, metadata !37, metadata !DIExpression()), !dbg !98
  %exitcond329 = icmp eq i64 %indvars.iv.next327, %wide.trip.count328, !dbg !99
  br i1 %exitcond329, label %for.body35.lr.ph.us, label %for.body, !dbg !101, !llvm.loop !157

for.body103.preheader.unr-lcssa:                  ; preds = %for.body64.us.3, %for.body64.us.3.preheader
  %indvars.iv302.3.unr = phi i64 [ 0, %for.body64.us.3.preheader ], [ %indvars.iv.next303.3.1, %for.body64.us.3 ]
  %lcmp.mod336 = icmp eq i64 %xtraiter335, 0, !dbg !118
  br i1 %lcmp.mod336, label %for.body103.preheader, label %for.body64.us.3.epil, !dbg !118

for.body64.us.3.epil:                             ; preds = %for.body103.preheader.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.3.unr, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.3.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv302.3.unr, !dbg !106
  %22 = load i32, i32* %arrayidx67.us.3.epil, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %22, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.3.epil = lshr i32 %22, 24, !dbg !159
  call void @llvm.dbg.value(metadata i32 %shr70.us.3.epil, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.3.epil = zext i32 %shr70.us.3.epil to i64, !dbg !113
  %arrayidx75.us.3.epil = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.3.epil, !dbg !113
  %23 = load i32, i32* %arrayidx75.us.3.epil, align 4, !dbg !114, !tbaa !107
  %inc76.us.3.epil = add nsw i32 %23, 1, !dbg !114
  store i32 %inc76.us.3.epil, i32* %arrayidx75.us.3.epil, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.3.epil = sext i32 %23 to i64, !dbg !115
  %arrayidx78.us.3.epil = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.3.epil, !dbg !115
  store i32 %22, i32* %arrayidx78.us.3.epil, align 4, !dbg !116, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.3.unr, metadata !61, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !105
  br label %for.body103.preheader, !dbg !160

for.body103.preheader:                            ; preds = %for.body103.preheader.unr-lcssa, %for.body64.us.3.epil
  call void @llvm.dbg.value(metadata i32 0, metadata !67, metadata !DIExpression()), !dbg !163
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call, i8* nonnull align 4 %call5, i64 %19, i1 false), !dbg !160
  call void @llvm.dbg.value(metadata i32 undef, metadata !67, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.value(metadata i32 4, metadata !43, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.value(metadata i32 0, metadata !70, metadata !DIExpression()), !dbg !164
  %wide.trip.count290 = zext i32 %sub to i64, !dbg !165
  br label %for.body103, !dbg !167

for.body103:                                      ; preds = %for.inc110, %for.body103.preheader
  %indvars.iv288 = phi i64 [ 0, %for.body103.preheader ], [ %indvars.iv.next289, %for.inc110 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv288, metadata !70, metadata !DIExpression()), !dbg !164
  %arrayidx105 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv288, !dbg !168
  %24 = load i32, i32* %arrayidx105, align 4, !dbg !168, !tbaa !107
  %cmp106 = icmp slt i32 %24, 0, !dbg !171
  br i1 %cmp106, label %cleanup, label %for.inc110, !dbg !172

for.inc110:                                       ; preds = %for.body103
  %indvars.iv.next289 = add nuw nsw i64 %indvars.iv288, 1, !dbg !173
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next289, metadata !70, metadata !DIExpression()), !dbg !164
  %exitcond291 = icmp eq i64 %indvars.iv.next289, %wide.trip.count290, !dbg !165
  br i1 %exitcond291, label %if.end160, label %for.body103, !dbg !167, !llvm.loop !174

cleanup:                                          ; preds = %for.body103
  call void @llvm.dbg.value(metadata i64 %indvars.iv288, metadata !70, metadata !DIExpression()), !dbg !164
  call void @llvm.dbg.value(metadata i64 %indvars.iv288, metadata !70, metadata !DIExpression()), !dbg !164
  call void @llvm.dbg.value(metadata i64 %indvars.iv288, metadata !70, metadata !DIExpression()), !dbg !164
  call void @llvm.dbg.value(metadata i64 %indvars.iv288, metadata !70, metadata !DIExpression()), !dbg !164
  %25 = trunc i64 %indvars.iv288 to i32, !dbg !164
  call void @llvm.dbg.value(metadata i32 %25, metadata !70, metadata !DIExpression()), !dbg !164
  call void @llvm.dbg.value(metadata i32 %25, metadata !70, metadata !DIExpression()), !dbg !164
  call void @llvm.dbg.value(metadata i32 %25, metadata !69, metadata !DIExpression()), !dbg !81
  %cmp113 = icmp eq i32 %25, 0, !dbg !176
  br i1 %cmp113, label %if.end160, label %for.cond117.preheader, !dbg !177

for.cond117.preheader:                            ; preds = %cleanup
  call void @llvm.dbg.value(metadata i32 %25, metadata !75, metadata !DIExpression()), !dbg !178
  call void @llvm.dbg.value(metadata i32 0, metadata !72, metadata !DIExpression()), !dbg !179
  %cmp118259 = icmp sgt i32 %sub, %25, !dbg !180
  br i1 %cmp118259, label %for.body121.preheader, label %for.body151.preheader, !dbg !182

for.body121.preheader:                            ; preds = %for.cond117.preheader
  %26 = sub i32 %sub, %25, !dbg !182
  %wide.trip.count286 = zext i32 %26 to i64, !dbg !180
  %27 = shl i64 %indvars.iv288, 2, !dbg !182
  %28 = and i64 %27, 17179869180, !dbg !182
  %scevgep287 = getelementptr i8, i8* %call, i64 %28, !dbg !182
  %29 = add i32 %argc, -2, !dbg !182
  %30 = sub i32 %29, %25, !dbg !182
  %31 = zext i32 %30 to i64, !dbg !182
  %32 = shl nuw nsw i64 %31, 2, !dbg !182
  %33 = add nuw nsw i64 %32, 4, !dbg !182
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call5, i8* nonnull align 4 dereferenceable(1) %scevgep287, i64 %33, i1 false), !dbg !183
  %34 = add nsw i64 %wide.trip.count286, -1, !dbg !182
  %xtraiter = and i64 %wide.trip.count286, 7, !dbg !182
  %35 = icmp ult i64 %34, 7, !dbg !182
  br i1 %35, label %for.cond132.preheader.loopexit.unr-lcssa, label %for.body121.preheader.new, !dbg !182

for.body121.preheader.new:                        ; preds = %for.body121.preheader
  %unroll_iter = sub nsw i64 %wide.trip.count286, %xtraiter, !dbg !182
  br label %for.body121, !dbg !182

for.cond132.preheader.loopexit.unr-lcssa:         ; preds = %for.body121, %for.body121.preheader
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !182
  br i1 %lcmp.mod, label %for.cond132.preheader.loopexit, label %for.body121.epil, !dbg !182

for.body121.epil:                                 ; preds = %for.cond132.preheader.loopexit.unr-lcssa, %for.body121.epil
  %epil.iter = phi i64 [ %epil.iter.sub, %for.body121.epil ], [ %xtraiter, %for.cond132.preheader.loopexit.unr-lcssa ]
  call void @llvm.dbg.value(metadata i64 undef, metadata !75, metadata !DIExpression()), !dbg !178
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression()), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !179
  %epil.iter.sub = add i64 %epil.iter, -1, !dbg !182
  %epil.iter.cmp = icmp eq i64 %epil.iter.sub, 0, !dbg !182
  br i1 %epil.iter.cmp, label %for.cond132.preheader.loopexit, label %for.body121.epil, !dbg !182, !llvm.loop !184

for.cond132.preheader.loopexit:                   ; preds = %for.body121.epil, %for.cond132.preheader.loopexit.unr-lcssa
  %phitmp = zext i32 %26 to i64, !dbg !186
  %phitmp330 = shl nuw nsw i64 %phitmp, 2, !dbg !186
  br label %for.body151.preheader, !dbg !186

for.body121:                                      ; preds = %for.body121, %for.body121.preheader.new
  %niter = phi i64 [ %unroll_iter, %for.body121.preheader.new ], [ %niter.nsub.7, %for.body121 ]
  call void @llvm.dbg.value(metadata i64 undef, metadata !75, metadata !DIExpression()), !dbg !178
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression()), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value)), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value)), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value)), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value)), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value)), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value)), !dbg !179
  call void @llvm.dbg.value(metadata i64 undef, metadata !72, metadata !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)), !dbg !179
  %niter.nsub.7 = add i64 %niter, -8, !dbg !182
  %niter.ncmp.7 = icmp eq i64 %niter.nsub.7, 0, !dbg !182
  br i1 %niter.ncmp.7, label %for.cond132.preheader.loopexit.unr-lcssa, label %for.body121, !dbg !182, !llvm.loop !187

for.body151.preheader:                            ; preds = %for.cond117.preheader, %for.cond132.preheader.loopexit
  %idx.0.lcssa = phi i64 [ 0, %for.cond117.preheader ], [ %phitmp330, %for.cond132.preheader.loopexit ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !72, metadata !DIExpression()), !dbg !179
  call void @llvm.dbg.value(metadata i32 0, metadata !77, metadata !DIExpression()), !dbg !189
  %scevgep = getelementptr i8, i8* %call5, i64 %idx.0.lcssa, !dbg !186
  %36 = icmp ugt i32 %25, 1, !dbg !186
  %indvars.iv288.op = shl i64 %indvars.iv288, 2, !dbg !186
  %indvars.iv288.op.op = and i64 %indvars.iv288.op, 17179869180, !dbg !186
  %37 = select i1 %36, i64 %indvars.iv288.op.op, i64 4, !dbg !186
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 4 %scevgep, i8* nonnull align 4 %call, i64 %37, i1 false), !dbg !190
  call void @llvm.dbg.value(metadata i32 undef, metadata !77, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 undef, metadata !72, metadata !DIExpression()), !dbg !179
  call void @llvm.dbg.value(metadata i32 0, metadata !79, metadata !DIExpression()), !dbg !192
  %38 = shl nuw nsw i64 %wide.trip.count290, 2, !dbg !193
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call, i8* nonnull align 4 %call5, i64 %38, i1 false), !dbg !194
  call void @llvm.dbg.value(metadata i32 undef, metadata !79, metadata !DIExpression()), !dbg !192
  br label %if.end160, !dbg !196

if.end160:                                        ; preds = %for.inc110, %for.body151.preheader, %cleanup
  %39 = load i32, i32* %1, align 4, !dbg !196, !tbaa !107
  store i32 %39, i32* @result, align 4, !dbg !197, !tbaa !107
  tail call void @free(i8* %call5), !dbg !198
  tail call void @free(i8* %call), !dbg !199
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !200
  call void @llvm.lifetime.end.p0i8(i64 1024, i8* nonnull %0) #7, !dbg !201
  br label %return

return:                                           ; preds = %if.end, %if.end160, %if.then7, %entry
  %retval.2 = phi i32 [ 1, %entry ], [ 1, %if.end ], [ 0, %if.end160 ], [ 1, %if.then7 ], !dbg !81
  ret i32 %retval.2, !dbg !201

for.body35.lr.ph.us.1.unr-lcssa:                  ; preds = %for.body64.us, %for.body64.us.preheader
  %indvars.iv302.unr = phi i64 [ 0, %for.body64.us.preheader ], [ %indvars.iv.next303.1371, %for.body64.us ]
  %lcmp.mod360 = icmp eq i64 %xtraiter359, 0, !dbg !118
  br i1 %lcmp.mod360, label %for.body35.lr.ph.us.1, label %for.body64.us.epil, !dbg !118

for.body64.us.epil:                               ; preds = %for.body35.lr.ph.us.1.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.unr, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv302.unr, !dbg !106
  %40 = load i32, i32* %arrayidx67.us.epil, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %40, metadata !63, metadata !DIExpression()), !dbg !111
  %and71.us.epil = and i32 %40, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us.epil, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.epil = zext i32 %and71.us.epil to i64, !dbg !113
  %arrayidx75.us.epil = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.epil, !dbg !113
  %41 = load i32, i32* %arrayidx75.us.epil, align 4, !dbg !114, !tbaa !107
  %inc76.us.epil = add nsw i32 %41, 1, !dbg !114
  store i32 %inc76.us.epil, i32* %arrayidx75.us.epil, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.epil = sext i32 %41 to i64, !dbg !115
  %arrayidx78.us.epil = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.epil, !dbg !115
  store i32 %40, i32* %arrayidx78.us.epil, align 4, !dbg !116, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.unr, metadata !61, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !105
  br label %for.body35.lr.ph.us.1, !dbg !160

for.body35.lr.ph.us.1:                            ; preds = %for.body35.lr.ph.us.1.unr-lcssa, %for.body64.us.epil
  call void @llvm.dbg.value(metadata i32 0, metadata !67, metadata !DIExpression()), !dbg !163
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call, i8* nonnull align 4 %call5, i64 %19, i1 false), !dbg !160
  call void @llvm.dbg.value(metadata i32 undef, metadata !67, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.value(metadata i32 1, metadata !43, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.value(metadata i32 0, metadata !45, metadata !DIExpression()), !dbg !146
  call void @llvm.memset.p0i8.i64(i8* nonnull align 16 dereferenceable(1024) %0, i8 0, i64 1024, i1 false), !dbg !147
  call void @llvm.dbg.value(metadata i32 undef, metadata !45, metadata !DIExpression()), !dbg !146
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !132
  %xtraiter355 = and i64 %18, 1, !dbg !139
  %42 = icmp eq i32 %sub, 1, !dbg !139
  br i1 %42, label %for.body50.us.1.preheader.unr-lcssa, label %for.body35.lr.ph.us.1.new, !dbg !139

for.body35.lr.ph.us.1.new:                        ; preds = %for.body35.lr.ph.us.1
  %unroll_iter357 = sub nsw i64 %18, %xtraiter355, !dbg !139
  br label %for.body35.us.1, !dbg !139

for.body35.us.1:                                  ; preds = %for.body35.us.1, %for.body35.lr.ph.us.1.new
  %indvars.iv295.1 = phi i64 [ 0, %for.body35.lr.ph.us.1.new ], [ %indvars.iv.next296.1.1, %for.body35.us.1 ]
  %niter358 = phi i64 [ %unroll_iter357, %for.body35.lr.ph.us.1.new ], [ %niter358.nsub.1, %for.body35.us.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.1, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv295.1, !dbg !133
  %43 = load i32, i32* %arrayidx37.us.1, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %43, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.1 = lshr i32 %43, 8, !dbg !202
  %and.us.1 = and i32 %shr.us.1, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us.1, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.1 = zext i32 %and.us.1 to i64, !dbg !136
  %arrayidx40.us.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.1, !dbg !136
  %44 = load i32, i32* %arrayidx40.us.1, align 4, !dbg !137, !tbaa !107
  %inc41.us.1 = add nsw i32 %44, 1, !dbg !137
  store i32 %inc41.us.1, i32* %arrayidx40.us.1, align 4, !dbg !137, !tbaa !107
  %indvars.iv.next296.1 = or i64 %indvars.iv295.1, 1, !dbg !138
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next296.1, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.1.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next296.1, !dbg !133
  %45 = load i32, i32* %arrayidx37.us.1.1, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %45, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.1.1 = lshr i32 %45, 8, !dbg !202
  %and.us.1.1 = and i32 %shr.us.1.1, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us.1.1, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.1.1 = zext i32 %and.us.1.1 to i64, !dbg !136
  %arrayidx40.us.1.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.1.1, !dbg !136
  %46 = load i32, i32* %arrayidx40.us.1.1, align 4, !dbg !137, !tbaa !107
  %inc41.us.1.1 = add nsw i32 %46, 1, !dbg !137
  store i32 %inc41.us.1.1, i32* %arrayidx40.us.1.1, align 4, !dbg !137, !tbaa !107
  %indvars.iv.next296.1.1 = add nuw nsw i64 %indvars.iv295.1, 2, !dbg !138
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next296.1.1, metadata !49, metadata !DIExpression()), !dbg !132
  %niter358.nsub.1 = add i64 %niter358, -2, !dbg !139
  %niter358.ncmp.1 = icmp eq i64 %niter358.nsub.1, 0, !dbg !139
  br i1 %niter358.ncmp.1, label %for.body50.us.1.preheader.unr-lcssa, label %for.body35.us.1, !dbg !139, !llvm.loop !140

for.body50.us.1.preheader.unr-lcssa:              ; preds = %for.body35.us.1, %for.body35.lr.ph.us.1
  %indvars.iv295.1.unr = phi i64 [ 0, %for.body35.lr.ph.us.1 ], [ %indvars.iv.next296.1.1, %for.body35.us.1 ]
  %lcmp.mod356 = icmp eq i64 %xtraiter355, 0, !dbg !139
  br i1 %lcmp.mod356, label %for.body50.us.1.preheader, label %for.body35.us.1.epil, !dbg !139

for.body35.us.1.epil:                             ; preds = %for.body50.us.1.preheader.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.1.unr, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.1.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv295.1.unr, !dbg !133
  %47 = load i32, i32* %arrayidx37.us.1.epil, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %47, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.1.epil = lshr i32 %47, 8, !dbg !202
  %and.us.1.epil = and i32 %shr.us.1.epil, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us.1.epil, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.1.epil = zext i32 %and.us.1.epil to i64, !dbg !136
  %arrayidx40.us.1.epil = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.1.epil, !dbg !136
  %48 = load i32, i32* %arrayidx40.us.1.epil, align 4, !dbg !137, !tbaa !107
  %inc41.us.1.epil = add nsw i32 %48, 1, !dbg !137
  store i32 %inc41.us.1.epil, i32* %arrayidx40.us.1.epil, align 4, !dbg !137, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.1.unr, metadata !49, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !132
  br label %for.body50.us.1.preheader, !dbg !129

for.body50.us.1.preheader:                        ; preds = %for.body50.us.1.preheader.unr-lcssa, %for.body35.us.1.epil
  br label %for.body50.us.1, !dbg !129

for.body50.us.1:                                  ; preds = %for.body50.us.1, %for.body50.us.1.preheader
  %indvars.iv299.1 = phi i64 [ 0, %for.body50.us.1.preheader ], [ %indvars.iv.next300.1.3, %for.body50.us.1 ]
  %sum.0267.us.1 = phi i32 [ 0, %for.body50.us.1.preheader ], [ %add55.us.1.3, %for.body50.us.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv299.1, metadata !56, metadata !DIExpression()), !dbg !121
  call void @llvm.dbg.value(metadata i32 %sum.0267.us.1, metadata !55, metadata !DIExpression()), !dbg !122
  %arrayidx52.us.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv299.1, !dbg !123
  %49 = load i32, i32* %arrayidx52.us.1, align 16, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %49, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %sum.0267.us.1, i32* %arrayidx52.us.1, align 16, !dbg !125, !tbaa !107
  %add55.us.1 = add nsw i32 %49, %sum.0267.us.1, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.1, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.1 = or i64 %indvars.iv299.1, 1, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.1, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.1.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.1, !dbg !123
  %50 = load i32, i32* %arrayidx52.us.1.1, align 4, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %50, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.1, i32* %arrayidx52.us.1.1, align 4, !dbg !125, !tbaa !107
  %add55.us.1.1 = add nsw i32 %50, %add55.us.1, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.1.1, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.1.1 = or i64 %indvars.iv299.1, 2, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.1.1, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.1.2 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.1.1, !dbg !123
  %51 = load i32, i32* %arrayidx52.us.1.2, align 8, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %51, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.1.1, i32* %arrayidx52.us.1.2, align 8, !dbg !125, !tbaa !107
  %add55.us.1.2 = add nsw i32 %51, %add55.us.1.1, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.1.2, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.1.2 = or i64 %indvars.iv299.1, 3, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.1.2, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.1.3 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.1.2, !dbg !123
  %52 = load i32, i32* %arrayidx52.us.1.3, align 4, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %52, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.1.2, i32* %arrayidx52.us.1.3, align 4, !dbg !125, !tbaa !107
  %add55.us.1.3 = add nsw i32 %52, %add55.us.1.2, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.1.3, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.1.3 = add nuw nsw i64 %indvars.iv299.1, 4, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.1.3, metadata !56, metadata !DIExpression()), !dbg !121
  %exitcond301.1.3 = icmp eq i64 %indvars.iv.next300.1.3, 256, !dbg !128
  br i1 %exitcond301.1.3, label %for.body64.us.1.preheader, label %for.body50.us.1, !dbg !129, !llvm.loop !130

for.body64.us.1.preheader:                        ; preds = %for.body50.us.1
  %xtraiter351 = and i64 %18, 1, !dbg !118
  %53 = icmp eq i32 %sub, 1, !dbg !118
  br i1 %53, label %for.body35.lr.ph.us.2.unr-lcssa, label %for.body64.us.1.preheader.new, !dbg !118

for.body64.us.1.preheader.new:                    ; preds = %for.body64.us.1.preheader
  %unroll_iter353 = sub nsw i64 %18, %xtraiter351, !dbg !118
  br label %for.body64.us.1, !dbg !118

for.body64.us.1:                                  ; preds = %for.body64.us.1, %for.body64.us.1.preheader.new
  %indvars.iv302.1 = phi i64 [ 0, %for.body64.us.1.preheader.new ], [ %indvars.iv.next303.1.1, %for.body64.us.1 ]
  %niter354 = phi i64 [ %unroll_iter353, %for.body64.us.1.preheader.new ], [ %niter354.nsub.1, %for.body64.us.1 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.1, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv302.1, !dbg !106
  %54 = load i32, i32* %arrayidx67.us.1, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %54, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.1 = lshr i32 %54, 8, !dbg !159
  %and71.us.1 = and i32 %shr70.us.1, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us.1, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.1 = zext i32 %and71.us.1 to i64, !dbg !113
  %arrayidx75.us.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.1, !dbg !113
  %55 = load i32, i32* %arrayidx75.us.1, align 4, !dbg !114, !tbaa !107
  %inc76.us.1 = add nsw i32 %55, 1, !dbg !114
  store i32 %inc76.us.1, i32* %arrayidx75.us.1, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.1 = sext i32 %55 to i64, !dbg !115
  %arrayidx78.us.1 = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.1, !dbg !115
  store i32 %54, i32* %arrayidx78.us.1, align 4, !dbg !116, !tbaa !107
  %indvars.iv.next303.1 = or i64 %indvars.iv302.1, 1, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next303.1, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.1.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next303.1, !dbg !106
  %56 = load i32, i32* %arrayidx67.us.1.1, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %56, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.1.1 = lshr i32 %56, 8, !dbg !159
  %and71.us.1.1 = and i32 %shr70.us.1.1, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us.1.1, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.1.1 = zext i32 %and71.us.1.1 to i64, !dbg !113
  %arrayidx75.us.1.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.1.1, !dbg !113
  %57 = load i32, i32* %arrayidx75.us.1.1, align 4, !dbg !114, !tbaa !107
  %inc76.us.1.1 = add nsw i32 %57, 1, !dbg !114
  store i32 %inc76.us.1.1, i32* %arrayidx75.us.1.1, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.1.1 = sext i32 %57 to i64, !dbg !115
  %arrayidx78.us.1.1 = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.1.1, !dbg !115
  store i32 %56, i32* %arrayidx78.us.1.1, align 4, !dbg !116, !tbaa !107
  %indvars.iv.next303.1.1 = add nuw nsw i64 %indvars.iv302.1, 2, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next303.1.1, metadata !61, metadata !DIExpression()), !dbg !105
  %niter354.nsub.1 = add i64 %niter354, -2, !dbg !118
  %niter354.ncmp.1 = icmp eq i64 %niter354.nsub.1, 0, !dbg !118
  br i1 %niter354.ncmp.1, label %for.body35.lr.ph.us.2.unr-lcssa, label %for.body64.us.1, !dbg !118, !llvm.loop !119

for.body35.lr.ph.us.2.unr-lcssa:                  ; preds = %for.body64.us.1, %for.body64.us.1.preheader
  %indvars.iv302.1.unr = phi i64 [ 0, %for.body64.us.1.preheader ], [ %indvars.iv.next303.1.1, %for.body64.us.1 ]
  %lcmp.mod352 = icmp eq i64 %xtraiter351, 0, !dbg !118
  br i1 %lcmp.mod352, label %for.body35.lr.ph.us.2, label %for.body64.us.1.epil, !dbg !118

for.body64.us.1.epil:                             ; preds = %for.body35.lr.ph.us.2.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.1.unr, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.1.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv302.1.unr, !dbg !106
  %58 = load i32, i32* %arrayidx67.us.1.epil, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %58, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.1.epil = lshr i32 %58, 8, !dbg !159
  %and71.us.1.epil = and i32 %shr70.us.1.epil, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us.1.epil, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.1.epil = zext i32 %and71.us.1.epil to i64, !dbg !113
  %arrayidx75.us.1.epil = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.1.epil, !dbg !113
  %59 = load i32, i32* %arrayidx75.us.1.epil, align 4, !dbg !114, !tbaa !107
  %inc76.us.1.epil = add nsw i32 %59, 1, !dbg !114
  store i32 %inc76.us.1.epil, i32* %arrayidx75.us.1.epil, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.1.epil = sext i32 %59 to i64, !dbg !115
  %arrayidx78.us.1.epil = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.1.epil, !dbg !115
  store i32 %58, i32* %arrayidx78.us.1.epil, align 4, !dbg !116, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.1.unr, metadata !61, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !105
  br label %for.body35.lr.ph.us.2, !dbg !160

for.body35.lr.ph.us.2:                            ; preds = %for.body35.lr.ph.us.2.unr-lcssa, %for.body64.us.1.epil
  call void @llvm.dbg.value(metadata i32 0, metadata !67, metadata !DIExpression()), !dbg !163
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call, i8* nonnull align 4 %call5, i64 %19, i1 false), !dbg !160
  call void @llvm.dbg.value(metadata i32 undef, metadata !67, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.value(metadata i32 2, metadata !43, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.value(metadata i32 0, metadata !45, metadata !DIExpression()), !dbg !146
  call void @llvm.memset.p0i8.i64(i8* nonnull align 16 dereferenceable(1024) %0, i8 0, i64 1024, i1 false), !dbg !147
  call void @llvm.dbg.value(metadata i32 undef, metadata !45, metadata !DIExpression()), !dbg !146
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !132
  %xtraiter347 = and i64 %18, 1, !dbg !139
  %60 = icmp eq i32 %sub, 1, !dbg !139
  br i1 %60, label %for.body50.us.2.preheader.unr-lcssa, label %for.body35.lr.ph.us.2.new, !dbg !139

for.body35.lr.ph.us.2.new:                        ; preds = %for.body35.lr.ph.us.2
  %unroll_iter349 = sub nsw i64 %18, %xtraiter347, !dbg !139
  br label %for.body35.us.2, !dbg !139

for.body35.us.2:                                  ; preds = %for.body35.us.2, %for.body35.lr.ph.us.2.new
  %indvars.iv295.2 = phi i64 [ 0, %for.body35.lr.ph.us.2.new ], [ %indvars.iv.next296.2.1, %for.body35.us.2 ]
  %niter350 = phi i64 [ %unroll_iter349, %for.body35.lr.ph.us.2.new ], [ %niter350.nsub.1, %for.body35.us.2 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.2, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.2 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv295.2, !dbg !133
  %61 = load i32, i32* %arrayidx37.us.2, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %61, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.2 = lshr i32 %61, 16, !dbg !202
  %and.us.2 = and i32 %shr.us.2, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us.2, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.2 = zext i32 %and.us.2 to i64, !dbg !136
  %arrayidx40.us.2 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.2, !dbg !136
  %62 = load i32, i32* %arrayidx40.us.2, align 4, !dbg !137, !tbaa !107
  %inc41.us.2 = add nsw i32 %62, 1, !dbg !137
  store i32 %inc41.us.2, i32* %arrayidx40.us.2, align 4, !dbg !137, !tbaa !107
  %indvars.iv.next296.2 = or i64 %indvars.iv295.2, 1, !dbg !138
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next296.2, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.2.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next296.2, !dbg !133
  %63 = load i32, i32* %arrayidx37.us.2.1, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %63, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.2.1 = lshr i32 %63, 16, !dbg !202
  %and.us.2.1 = and i32 %shr.us.2.1, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us.2.1, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.2.1 = zext i32 %and.us.2.1 to i64, !dbg !136
  %arrayidx40.us.2.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.2.1, !dbg !136
  %64 = load i32, i32* %arrayidx40.us.2.1, align 4, !dbg !137, !tbaa !107
  %inc41.us.2.1 = add nsw i32 %64, 1, !dbg !137
  store i32 %inc41.us.2.1, i32* %arrayidx40.us.2.1, align 4, !dbg !137, !tbaa !107
  %indvars.iv.next296.2.1 = add nuw nsw i64 %indvars.iv295.2, 2, !dbg !138
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next296.2.1, metadata !49, metadata !DIExpression()), !dbg !132
  %niter350.nsub.1 = add i64 %niter350, -2, !dbg !139
  %niter350.ncmp.1 = icmp eq i64 %niter350.nsub.1, 0, !dbg !139
  br i1 %niter350.ncmp.1, label %for.body50.us.2.preheader.unr-lcssa, label %for.body35.us.2, !dbg !139, !llvm.loop !140

for.body50.us.2.preheader.unr-lcssa:              ; preds = %for.body35.us.2, %for.body35.lr.ph.us.2
  %indvars.iv295.2.unr = phi i64 [ 0, %for.body35.lr.ph.us.2 ], [ %indvars.iv.next296.2.1, %for.body35.us.2 ]
  %lcmp.mod348 = icmp eq i64 %xtraiter347, 0, !dbg !139
  br i1 %lcmp.mod348, label %for.body50.us.2.preheader, label %for.body35.us.2.epil, !dbg !139

for.body35.us.2.epil:                             ; preds = %for.body50.us.2.preheader.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.2.unr, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.2.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv295.2.unr, !dbg !133
  %65 = load i32, i32* %arrayidx37.us.2.epil, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %65, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.2.epil = lshr i32 %65, 16, !dbg !202
  %and.us.2.epil = and i32 %shr.us.2.epil, 255, !dbg !135
  call void @llvm.dbg.value(metadata i32 %and.us.2.epil, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.2.epil = zext i32 %and.us.2.epil to i64, !dbg !136
  %arrayidx40.us.2.epil = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.2.epil, !dbg !136
  %66 = load i32, i32* %arrayidx40.us.2.epil, align 4, !dbg !137, !tbaa !107
  %inc41.us.2.epil = add nsw i32 %66, 1, !dbg !137
  store i32 %inc41.us.2.epil, i32* %arrayidx40.us.2.epil, align 4, !dbg !137, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.2.unr, metadata !49, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !132
  br label %for.body50.us.2.preheader, !dbg !129

for.body50.us.2.preheader:                        ; preds = %for.body50.us.2.preheader.unr-lcssa, %for.body35.us.2.epil
  br label %for.body50.us.2, !dbg !129

for.body50.us.2:                                  ; preds = %for.body50.us.2, %for.body50.us.2.preheader
  %indvars.iv299.2 = phi i64 [ 0, %for.body50.us.2.preheader ], [ %indvars.iv.next300.2.3, %for.body50.us.2 ]
  %sum.0267.us.2 = phi i32 [ 0, %for.body50.us.2.preheader ], [ %add55.us.2.3, %for.body50.us.2 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv299.2, metadata !56, metadata !DIExpression()), !dbg !121
  call void @llvm.dbg.value(metadata i32 %sum.0267.us.2, metadata !55, metadata !DIExpression()), !dbg !122
  %arrayidx52.us.2 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv299.2, !dbg !123
  %67 = load i32, i32* %arrayidx52.us.2, align 16, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %67, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %sum.0267.us.2, i32* %arrayidx52.us.2, align 16, !dbg !125, !tbaa !107
  %add55.us.2 = add nsw i32 %67, %sum.0267.us.2, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.2, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.2 = or i64 %indvars.iv299.2, 1, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.2, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.2.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.2, !dbg !123
  %68 = load i32, i32* %arrayidx52.us.2.1, align 4, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %68, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.2, i32* %arrayidx52.us.2.1, align 4, !dbg !125, !tbaa !107
  %add55.us.2.1 = add nsw i32 %68, %add55.us.2, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.2.1, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.2.1 = or i64 %indvars.iv299.2, 2, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.2.1, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.2.2 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.2.1, !dbg !123
  %69 = load i32, i32* %arrayidx52.us.2.2, align 8, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %69, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.2.1, i32* %arrayidx52.us.2.2, align 8, !dbg !125, !tbaa !107
  %add55.us.2.2 = add nsw i32 %69, %add55.us.2.1, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.2.2, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.2.2 = or i64 %indvars.iv299.2, 3, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.2.2, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.2.3 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.2.2, !dbg !123
  %70 = load i32, i32* %arrayidx52.us.2.3, align 4, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %70, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.2.2, i32* %arrayidx52.us.2.3, align 4, !dbg !125, !tbaa !107
  %add55.us.2.3 = add nsw i32 %70, %add55.us.2.2, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.2.3, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.2.3 = add nuw nsw i64 %indvars.iv299.2, 4, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.2.3, metadata !56, metadata !DIExpression()), !dbg !121
  %exitcond301.2.3 = icmp eq i64 %indvars.iv.next300.2.3, 256, !dbg !128
  br i1 %exitcond301.2.3, label %for.body64.us.2.preheader, label %for.body50.us.2, !dbg !129, !llvm.loop !130

for.body64.us.2.preheader:                        ; preds = %for.body50.us.2
  %xtraiter343 = and i64 %18, 1, !dbg !118
  %71 = icmp eq i32 %sub, 1, !dbg !118
  br i1 %71, label %for.body35.lr.ph.us.3.unr-lcssa, label %for.body64.us.2.preheader.new, !dbg !118

for.body64.us.2.preheader.new:                    ; preds = %for.body64.us.2.preheader
  %unroll_iter345 = sub nsw i64 %18, %xtraiter343, !dbg !118
  br label %for.body64.us.2, !dbg !118

for.body64.us.2:                                  ; preds = %for.body64.us.2, %for.body64.us.2.preheader.new
  %indvars.iv302.2 = phi i64 [ 0, %for.body64.us.2.preheader.new ], [ %indvars.iv.next303.2.1, %for.body64.us.2 ]
  %niter346 = phi i64 [ %unroll_iter345, %for.body64.us.2.preheader.new ], [ %niter346.nsub.1, %for.body64.us.2 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.2, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.2 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv302.2, !dbg !106
  %72 = load i32, i32* %arrayidx67.us.2, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %72, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.2 = lshr i32 %72, 16, !dbg !159
  %and71.us.2 = and i32 %shr70.us.2, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us.2, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.2 = zext i32 %and71.us.2 to i64, !dbg !113
  %arrayidx75.us.2 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.2, !dbg !113
  %73 = load i32, i32* %arrayidx75.us.2, align 4, !dbg !114, !tbaa !107
  %inc76.us.2 = add nsw i32 %73, 1, !dbg !114
  store i32 %inc76.us.2, i32* %arrayidx75.us.2, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.2 = sext i32 %73 to i64, !dbg !115
  %arrayidx78.us.2 = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.2, !dbg !115
  store i32 %72, i32* %arrayidx78.us.2, align 4, !dbg !116, !tbaa !107
  %indvars.iv.next303.2 = or i64 %indvars.iv302.2, 1, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next303.2, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.2.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next303.2, !dbg !106
  %74 = load i32, i32* %arrayidx67.us.2.1, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %74, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.2.1 = lshr i32 %74, 16, !dbg !159
  %and71.us.2.1 = and i32 %shr70.us.2.1, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us.2.1, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.2.1 = zext i32 %and71.us.2.1 to i64, !dbg !113
  %arrayidx75.us.2.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.2.1, !dbg !113
  %75 = load i32, i32* %arrayidx75.us.2.1, align 4, !dbg !114, !tbaa !107
  %inc76.us.2.1 = add nsw i32 %75, 1, !dbg !114
  store i32 %inc76.us.2.1, i32* %arrayidx75.us.2.1, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.2.1 = sext i32 %75 to i64, !dbg !115
  %arrayidx78.us.2.1 = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.2.1, !dbg !115
  store i32 %74, i32* %arrayidx78.us.2.1, align 4, !dbg !116, !tbaa !107
  %indvars.iv.next303.2.1 = add nuw nsw i64 %indvars.iv302.2, 2, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next303.2.1, metadata !61, metadata !DIExpression()), !dbg !105
  %niter346.nsub.1 = add i64 %niter346, -2, !dbg !118
  %niter346.ncmp.1 = icmp eq i64 %niter346.nsub.1, 0, !dbg !118
  br i1 %niter346.ncmp.1, label %for.body35.lr.ph.us.3.unr-lcssa, label %for.body64.us.2, !dbg !118, !llvm.loop !119

for.body35.lr.ph.us.3.unr-lcssa:                  ; preds = %for.body64.us.2, %for.body64.us.2.preheader
  %indvars.iv302.2.unr = phi i64 [ 0, %for.body64.us.2.preheader ], [ %indvars.iv.next303.2.1, %for.body64.us.2 ]
  %lcmp.mod344 = icmp eq i64 %xtraiter343, 0, !dbg !118
  br i1 %lcmp.mod344, label %for.body35.lr.ph.us.3, label %for.body64.us.2.epil, !dbg !118

for.body64.us.2.epil:                             ; preds = %for.body35.lr.ph.us.3.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.2.unr, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.2.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv302.2.unr, !dbg !106
  %76 = load i32, i32* %arrayidx67.us.2.epil, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %76, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.2.epil = lshr i32 %76, 16, !dbg !159
  %and71.us.2.epil = and i32 %shr70.us.2.epil, 255, !dbg !112
  call void @llvm.dbg.value(metadata i32 %and71.us.2.epil, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.2.epil = zext i32 %and71.us.2.epil to i64, !dbg !113
  %arrayidx75.us.2.epil = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.2.epil, !dbg !113
  %77 = load i32, i32* %arrayidx75.us.2.epil, align 4, !dbg !114, !tbaa !107
  %inc76.us.2.epil = add nsw i32 %77, 1, !dbg !114
  store i32 %inc76.us.2.epil, i32* %arrayidx75.us.2.epil, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.2.epil = sext i32 %77 to i64, !dbg !115
  %arrayidx78.us.2.epil = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.2.epil, !dbg !115
  store i32 %76, i32* %arrayidx78.us.2.epil, align 4, !dbg !116, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.2.unr, metadata !61, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !105
  br label %for.body35.lr.ph.us.3, !dbg !160

for.body35.lr.ph.us.3:                            ; preds = %for.body35.lr.ph.us.3.unr-lcssa, %for.body64.us.2.epil
  call void @llvm.dbg.value(metadata i32 0, metadata !67, metadata !DIExpression()), !dbg !163
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call, i8* nonnull align 4 %call5, i64 %19, i1 false), !dbg !160
  call void @llvm.dbg.value(metadata i32 undef, metadata !67, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.value(metadata i32 3, metadata !43, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.value(metadata i32 0, metadata !45, metadata !DIExpression()), !dbg !146
  call void @llvm.memset.p0i8.i64(i8* nonnull align 16 dereferenceable(1024) %0, i8 0, i64 1024, i1 false), !dbg !147
  call void @llvm.dbg.value(metadata i32 undef, metadata !45, metadata !DIExpression()), !dbg !146
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !132
  %xtraiter339 = and i64 %18, 1, !dbg !139
  %78 = icmp eq i32 %sub, 1, !dbg !139
  br i1 %78, label %for.body50.us.3.preheader.unr-lcssa, label %for.body35.lr.ph.us.3.new, !dbg !139

for.body35.lr.ph.us.3.new:                        ; preds = %for.body35.lr.ph.us.3
  %unroll_iter341 = sub nsw i64 %18, %xtraiter339, !dbg !139
  br label %for.body35.us.3, !dbg !139

for.body35.us.3:                                  ; preds = %for.body35.us.3, %for.body35.lr.ph.us.3.new
  %indvars.iv295.3 = phi i64 [ 0, %for.body35.lr.ph.us.3.new ], [ %indvars.iv.next296.3.1, %for.body35.us.3 ]
  %niter342 = phi i64 [ %unroll_iter341, %for.body35.lr.ph.us.3.new ], [ %niter342.nsub.1, %for.body35.us.3 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.3, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.3 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv295.3, !dbg !133
  %79 = load i32, i32* %arrayidx37.us.3, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %79, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.3 = lshr i32 %79, 24, !dbg !202
  call void @llvm.dbg.value(metadata i32 %shr.us.3, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.3 = zext i32 %shr.us.3 to i64, !dbg !136
  %arrayidx40.us.3 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.3, !dbg !136
  %80 = load i32, i32* %arrayidx40.us.3, align 4, !dbg !137, !tbaa !107
  %inc41.us.3 = add nsw i32 %80, 1, !dbg !137
  store i32 %inc41.us.3, i32* %arrayidx40.us.3, align 4, !dbg !137, !tbaa !107
  %indvars.iv.next296.3 = or i64 %indvars.iv295.3, 1, !dbg !138
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next296.3, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.3.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next296.3, !dbg !133
  %81 = load i32, i32* %arrayidx37.us.3.1, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %81, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.3.1 = lshr i32 %81, 24, !dbg !202
  call void @llvm.dbg.value(metadata i32 %shr.us.3.1, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.3.1 = zext i32 %shr.us.3.1 to i64, !dbg !136
  %arrayidx40.us.3.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.3.1, !dbg !136
  %82 = load i32, i32* %arrayidx40.us.3.1, align 4, !dbg !137, !tbaa !107
  %inc41.us.3.1 = add nsw i32 %82, 1, !dbg !137
  store i32 %inc41.us.3.1, i32* %arrayidx40.us.3.1, align 4, !dbg !137, !tbaa !107
  %indvars.iv.next296.3.1 = add nuw nsw i64 %indvars.iv295.3, 2, !dbg !138
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next296.3.1, metadata !49, metadata !DIExpression()), !dbg !132
  %niter342.nsub.1 = add i64 %niter342, -2, !dbg !139
  %niter342.ncmp.1 = icmp eq i64 %niter342.nsub.1, 0, !dbg !139
  br i1 %niter342.ncmp.1, label %for.body50.us.3.preheader.unr-lcssa, label %for.body35.us.3, !dbg !139, !llvm.loop !140

for.body50.us.3.preheader.unr-lcssa:              ; preds = %for.body35.us.3, %for.body35.lr.ph.us.3
  %indvars.iv295.3.unr = phi i64 [ 0, %for.body35.lr.ph.us.3 ], [ %indvars.iv.next296.3.1, %for.body35.us.3 ]
  %lcmp.mod340 = icmp eq i64 %xtraiter339, 0, !dbg !139
  br i1 %lcmp.mod340, label %for.body50.us.3.preheader, label %for.body35.us.3.epil, !dbg !139

for.body35.us.3.epil:                             ; preds = %for.body50.us.3.preheader.unr-lcssa
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.3.unr, metadata !49, metadata !DIExpression()), !dbg !132
  %arrayidx37.us.3.epil = getelementptr inbounds i32, i32* %1, i64 %indvars.iv295.3.unr, !dbg !133
  %83 = load i32, i32* %arrayidx37.us.3.epil, align 4, !dbg !133, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %83, metadata !51, metadata !DIExpression()), !dbg !134
  %shr.us.3.epil = lshr i32 %83, 24, !dbg !202
  call void @llvm.dbg.value(metadata i32 %shr.us.3.epil, metadata !54, metadata !DIExpression()), !dbg !134
  %idxprom39.us.3.epil = zext i32 %shr.us.3.epil to i64, !dbg !136
  %arrayidx40.us.3.epil = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39.us.3.epil, !dbg !136
  %84 = load i32, i32* %arrayidx40.us.3.epil, align 4, !dbg !137, !tbaa !107
  %inc41.us.3.epil = add nsw i32 %84, 1, !dbg !137
  store i32 %inc41.us.3.epil, i32* %arrayidx40.us.3.epil, align 4, !dbg !137, !tbaa !107
  call void @llvm.dbg.value(metadata i64 %indvars.iv295.3.unr, metadata !49, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !132
  br label %for.body50.us.3.preheader, !dbg !129

for.body50.us.3.preheader:                        ; preds = %for.body50.us.3.preheader.unr-lcssa, %for.body35.us.3.epil
  br label %for.body50.us.3, !dbg !129

for.body50.us.3:                                  ; preds = %for.body50.us.3, %for.body50.us.3.preheader
  %indvars.iv299.3 = phi i64 [ 0, %for.body50.us.3.preheader ], [ %indvars.iv.next300.3.3, %for.body50.us.3 ]
  %sum.0267.us.3 = phi i32 [ 0, %for.body50.us.3.preheader ], [ %add55.us.3.3, %for.body50.us.3 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv299.3, metadata !56, metadata !DIExpression()), !dbg !121
  call void @llvm.dbg.value(metadata i32 %sum.0267.us.3, metadata !55, metadata !DIExpression()), !dbg !122
  %arrayidx52.us.3 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv299.3, !dbg !123
  %85 = load i32, i32* %arrayidx52.us.3, align 16, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %85, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %sum.0267.us.3, i32* %arrayidx52.us.3, align 16, !dbg !125, !tbaa !107
  %add55.us.3 = add nsw i32 %85, %sum.0267.us.3, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.3, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.3 = or i64 %indvars.iv299.3, 1, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.3, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.3.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.3, !dbg !123
  %86 = load i32, i32* %arrayidx52.us.3.1, align 4, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %86, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.3, i32* %arrayidx52.us.3.1, align 4, !dbg !125, !tbaa !107
  %add55.us.3.1 = add nsw i32 %86, %add55.us.3, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.3.1, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.3.1 = or i64 %indvars.iv299.3, 2, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.3.1, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.3.2 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.3.1, !dbg !123
  %87 = load i32, i32* %arrayidx52.us.3.2, align 8, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %87, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.3.1, i32* %arrayidx52.us.3.2, align 8, !dbg !125, !tbaa !107
  %add55.us.3.2 = add nsw i32 %87, %add55.us.3.1, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.3.2, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.3.2 = or i64 %indvars.iv299.3, 3, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.3.2, metadata !56, metadata !DIExpression()), !dbg !121
  %arrayidx52.us.3.3 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv.next300.3.2, !dbg !123
  %88 = load i32, i32* %arrayidx52.us.3.3, align 4, !dbg !123, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %88, metadata !58, metadata !DIExpression()), !dbg !124
  store i32 %add55.us.3.2, i32* %arrayidx52.us.3.3, align 4, !dbg !125, !tbaa !107
  %add55.us.3.3 = add nsw i32 %88, %add55.us.3.2, !dbg !126
  call void @llvm.dbg.value(metadata i32 %add55.us.3.3, metadata !55, metadata !DIExpression()), !dbg !122
  %indvars.iv.next300.3.3 = add nuw nsw i64 %indvars.iv299.3, 4, !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next300.3.3, metadata !56, metadata !DIExpression()), !dbg !121
  %exitcond301.3.3 = icmp eq i64 %indvars.iv.next300.3.3, 256, !dbg !128
  br i1 %exitcond301.3.3, label %for.body64.us.3.preheader, label %for.body50.us.3, !dbg !129, !llvm.loop !130

for.body64.us.3.preheader:                        ; preds = %for.body50.us.3
  %xtraiter335 = and i64 %18, 1, !dbg !118
  %89 = icmp eq i32 %sub, 1, !dbg !118
  br i1 %89, label %for.body103.preheader.unr-lcssa, label %for.body64.us.3.preheader.new, !dbg !118

for.body64.us.3.preheader.new:                    ; preds = %for.body64.us.3.preheader
  %unroll_iter337 = sub nsw i64 %18, %xtraiter335, !dbg !118
  br label %for.body64.us.3, !dbg !118

for.body64.us.3:                                  ; preds = %for.body64.us.3, %for.body64.us.3.preheader.new
  %indvars.iv302.3 = phi i64 [ 0, %for.body64.us.3.preheader.new ], [ %indvars.iv.next303.3.1, %for.body64.us.3 ]
  %niter338 = phi i64 [ %unroll_iter337, %for.body64.us.3.preheader.new ], [ %niter338.nsub.1, %for.body64.us.3 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv302.3, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.3 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv302.3, !dbg !106
  %90 = load i32, i32* %arrayidx67.us.3, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %90, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.3 = lshr i32 %90, 24, !dbg !159
  call void @llvm.dbg.value(metadata i32 %shr70.us.3, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.3 = zext i32 %shr70.us.3 to i64, !dbg !113
  %arrayidx75.us.3 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.3, !dbg !113
  %91 = load i32, i32* %arrayidx75.us.3, align 4, !dbg !114, !tbaa !107
  %inc76.us.3 = add nsw i32 %91, 1, !dbg !114
  store i32 %inc76.us.3, i32* %arrayidx75.us.3, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.3 = sext i32 %91 to i64, !dbg !115
  %arrayidx78.us.3 = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.3, !dbg !115
  store i32 %90, i32* %arrayidx78.us.3, align 4, !dbg !116, !tbaa !107
  %indvars.iv.next303.3 = or i64 %indvars.iv302.3, 1, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next303.3, metadata !61, metadata !DIExpression()), !dbg !105
  %arrayidx67.us.3.1 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv.next303.3, !dbg !106
  %92 = load i32, i32* %arrayidx67.us.3.1, align 4, !dbg !106, !tbaa !107
  call void @llvm.dbg.value(metadata i32 %92, metadata !63, metadata !DIExpression()), !dbg !111
  %shr70.us.3.1 = lshr i32 %92, 24, !dbg !159
  call void @llvm.dbg.value(metadata i32 %shr70.us.3.1, metadata !66, metadata !DIExpression()), !dbg !111
  %idxprom74.us.3.1 = zext i32 %shr70.us.3.1 to i64, !dbg !113
  %arrayidx75.us.3.1 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74.us.3.1, !dbg !113
  %93 = load i32, i32* %arrayidx75.us.3.1, align 4, !dbg !114, !tbaa !107
  %inc76.us.3.1 = add nsw i32 %93, 1, !dbg !114
  store i32 %inc76.us.3.1, i32* %arrayidx75.us.3.1, align 4, !dbg !114, !tbaa !107
  %idxprom77.us.3.1 = sext i32 %93 to i64, !dbg !115
  %arrayidx78.us.3.1 = getelementptr inbounds i32, i32* %2, i64 %idxprom77.us.3.1, !dbg !115
  store i32 %92, i32* %arrayidx78.us.3.1, align 4, !dbg !116, !tbaa !107
  %indvars.iv.next303.3.1 = add nuw nsw i64 %indvars.iv302.3, 2, !dbg !117
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next303.3.1, metadata !61, metadata !DIExpression()), !dbg !105
  %niter338.nsub.1 = add i64 %niter338, -2, !dbg !118
  %niter338.ncmp.1 = icmp eq i64 %niter338.nsub.1, 0, !dbg !118
  br i1 %niter338.ncmp.1, label %for.body103.preheader.unr-lcssa, label %for.body64.us.3, !dbg !118, !llvm.loop !119
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !9 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nofree nounwind readonly
declare !dbg !14 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #5

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #6

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #2

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nounwind willreturn }
attributes #3 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nofree nounwind }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!22, !23, !24}
!llvm.ident = !{!25}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !21, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/radix_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !14, !20}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "free", scope: !10, file: !10, line: 22, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/radix_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{null, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!14 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 20, type: !15, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!21 = !{!0}
!22 = !{i32 7, !"Dwarf Version", i32 4}
!23 = !{i32 2, !"Debug Info Version", i32 3}
!24 = !{i32 1, !"wchar_size", i32 4}
!25 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!26 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 24, type: !27, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !31)
!27 = !DISubroutineType(types: !28)
!28 = !{!7, !7, !29}
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!31 = !{!32, !33, !34, !35, !36, !37, !39, !43, !45, !49, !51, !54, !55, !56, !58, !61, !63, !66, !67, !69, !70, !72, !75, !77, !79}
!32 = !DILocalVariable(name: "argc", arg: 1, scope: !26, file: !10, line: 24, type: !7)
!33 = !DILocalVariable(name: "argv", arg: 2, scope: !26, file: !10, line: 24, type: !29)
!34 = !DILocalVariable(name: "n", scope: !26, file: !10, line: 30, type: !7)
!35 = !DILocalVariable(name: "data", scope: !26, file: !10, line: 32, type: !6)
!36 = !DILocalVariable(name: "tmp", scope: !26, file: !10, line: 35, type: !6)
!37 = !DILocalVariable(name: "i", scope: !38, file: !10, line: 41, type: !7)
!38 = distinct !DILexicalBlock(scope: !26, file: !10, line: 41, column: 5)
!39 = !DILocalVariable(name: "count", scope: !26, file: !10, line: 45, type: !40)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 8192, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 256)
!43 = !DILocalVariable(name: "byte", scope: !44, file: !10, line: 46, type: !7)
!44 = distinct !DILexicalBlock(scope: !26, file: !10, line: 46, column: 5)
!45 = !DILocalVariable(name: "i", scope: !46, file: !10, line: 47, type: !7)
!46 = distinct !DILexicalBlock(scope: !47, file: !10, line: 47, column: 9)
!47 = distinct !DILexicalBlock(scope: !48, file: !10, line: 46, column: 42)
!48 = distinct !DILexicalBlock(scope: !44, file: !10, line: 46, column: 5)
!49 = !DILocalVariable(name: "i", scope: !50, file: !10, line: 49, type: !7)
!50 = distinct !DILexicalBlock(scope: !47, file: !10, line: 49, column: 9)
!51 = !DILocalVariable(name: "key", scope: !52, file: !10, line: 50, type: !20)
!52 = distinct !DILexicalBlock(scope: !53, file: !10, line: 49, column: 37)
!53 = distinct !DILexicalBlock(scope: !50, file: !10, line: 49, column: 9)
!54 = !DILocalVariable(name: "digit", scope: !52, file: !10, line: 51, type: !20)
!55 = !DILocalVariable(name: "sum", scope: !47, file: !10, line: 55, type: !7)
!56 = !DILocalVariable(name: "i", scope: !57, file: !10, line: 56, type: !7)
!57 = distinct !DILexicalBlock(scope: !47, file: !10, line: 56, column: 9)
!58 = !DILocalVariable(name: "c", scope: !59, file: !10, line: 57, type: !7)
!59 = distinct !DILexicalBlock(scope: !60, file: !10, line: 56, column: 39)
!60 = distinct !DILexicalBlock(scope: !57, file: !10, line: 56, column: 9)
!61 = !DILocalVariable(name: "i", scope: !62, file: !10, line: 62, type: !7)
!62 = distinct !DILexicalBlock(scope: !47, file: !10, line: 62, column: 9)
!63 = !DILocalVariable(name: "key", scope: !64, file: !10, line: 63, type: !20)
!64 = distinct !DILexicalBlock(scope: !65, file: !10, line: 62, column: 37)
!65 = distinct !DILexicalBlock(scope: !62, file: !10, line: 62, column: 9)
!66 = !DILocalVariable(name: "digit", scope: !64, file: !10, line: 64, type: !20)
!67 = !DILocalVariable(name: "i", scope: !68, file: !10, line: 68, type: !7)
!68 = distinct !DILexicalBlock(scope: !47, file: !10, line: 68, column: 9)
!69 = !DILocalVariable(name: "first_neg", scope: !26, file: !10, line: 73, type: !7)
!70 = !DILocalVariable(name: "i", scope: !71, file: !10, line: 74, type: !7)
!71 = distinct !DILexicalBlock(scope: !26, file: !10, line: 74, column: 5)
!72 = !DILocalVariable(name: "idx", scope: !73, file: !10, line: 82, type: !7)
!73 = distinct !DILexicalBlock(scope: !74, file: !10, line: 81, column: 24)
!74 = distinct !DILexicalBlock(scope: !26, file: !10, line: 81, column: 9)
!75 = !DILocalVariable(name: "i", scope: !76, file: !10, line: 83, type: !7)
!76 = distinct !DILexicalBlock(scope: !73, file: !10, line: 83, column: 9)
!77 = !DILocalVariable(name: "i", scope: !78, file: !10, line: 84, type: !7)
!78 = distinct !DILexicalBlock(scope: !73, file: !10, line: 84, column: 9)
!79 = !DILocalVariable(name: "i", scope: !80, file: !10, line: 85, type: !7)
!80 = distinct !DILexicalBlock(scope: !73, file: !10, line: 85, column: 9)
!81 = !DILocation(line: 0, scope: !26)
!82 = !DILocation(line: 26, column: 14, scope: !83)
!83 = distinct !DILexicalBlock(scope: !26, file: !10, line: 26, column: 9)
!84 = !DILocation(line: 26, column: 9, scope: !26)
!85 = !DILocation(line: 30, column: 18, scope: !26)
!86 = !DILocation(line: 32, column: 31, scope: !26)
!87 = !DILocation(line: 32, column: 48, scope: !26)
!88 = !DILocation(line: 32, column: 24, scope: !26)
!89 = !DILocation(line: 32, column: 17, scope: !26)
!90 = !DILocation(line: 33, column: 10, scope: !91)
!91 = distinct !DILexicalBlock(scope: !26, file: !10, line: 33, column: 9)
!92 = !DILocation(line: 33, column: 9, scope: !26)
!93 = !DILocation(line: 35, column: 23, scope: !26)
!94 = !DILocation(line: 35, column: 16, scope: !26)
!95 = !DILocation(line: 36, column: 10, scope: !96)
!96 = distinct !DILexicalBlock(scope: !26, file: !10, line: 36, column: 9)
!97 = !DILocation(line: 36, column: 9, scope: !26)
!98 = !DILocation(line: 0, scope: !38)
!99 = !DILocation(line: 41, column: 23, scope: !100)
!100 = distinct !DILexicalBlock(scope: !38, file: !10, line: 41, column: 5)
!101 = !DILocation(line: 41, column: 5, scope: !38)
!102 = !DILocation(line: 37, column: 9, scope: !103)
!103 = distinct !DILexicalBlock(scope: !96, file: !10, line: 36, column: 15)
!104 = !DILocation(line: 38, column: 9, scope: !103)
!105 = !DILocation(line: 0, scope: !62)
!106 = !DILocation(line: 63, column: 46, scope: !64)
!107 = !{!108, !108, i64 0}
!108 = !{!"int", !109, i64 0}
!109 = !{!"omnipotent char", !110, i64 0}
!110 = !{!"Simple C/C++ TBAA"}
!111 = !DILocation(line: 0, scope: !64)
!112 = !DILocation(line: 64, column: 54, scope: !64)
!113 = !DILocation(line: 65, column: 17, scope: !64)
!114 = !DILocation(line: 65, column: 29, scope: !64)
!115 = !DILocation(line: 65, column: 13, scope: !64)
!116 = !DILocation(line: 65, column: 33, scope: !64)
!117 = !DILocation(line: 62, column: 32, scope: !65)
!118 = !DILocation(line: 62, column: 9, scope: !62)
!119 = distinct !{!119, !118, !120}
!120 = !DILocation(line: 66, column: 9, scope: !62)
!121 = !DILocation(line: 0, scope: !57)
!122 = !DILocation(line: 0, scope: !47)
!123 = !DILocation(line: 57, column: 21, scope: !59)
!124 = !DILocation(line: 0, scope: !59)
!125 = !DILocation(line: 58, column: 22, scope: !59)
!126 = !DILocation(line: 59, column: 17, scope: !59)
!127 = !DILocation(line: 56, column: 34, scope: !60)
!128 = !DILocation(line: 56, column: 27, scope: !60)
!129 = !DILocation(line: 56, column: 9, scope: !57)
!130 = distinct !{!130, !129, !131}
!131 = !DILocation(line: 60, column: 9, scope: !57)
!132 = !DILocation(line: 0, scope: !50)
!133 = !DILocation(line: 50, column: 46, scope: !52)
!134 = !DILocation(line: 0, scope: !52)
!135 = !DILocation(line: 51, column: 54, scope: !52)
!136 = !DILocation(line: 52, column: 13, scope: !52)
!137 = !DILocation(line: 52, column: 25, scope: !52)
!138 = !DILocation(line: 49, column: 32, scope: !53)
!139 = !DILocation(line: 49, column: 9, scope: !50)
!140 = distinct !{!140, !139, !141}
!141 = !DILocation(line: 53, column: 9, scope: !50)
!142 = !DILocation(line: 45, column: 5, scope: !26)
!143 = !DILocation(line: 45, column: 9, scope: !26)
!144 = !DILocation(line: 0, scope: !44)
!145 = !DILocation(line: 46, column: 5, scope: !44)
!146 = !DILocation(line: 0, scope: !46)
!147 = !DILocation(line: 47, column: 48, scope: !148)
!148 = distinct !DILexicalBlock(scope: !46, file: !10, line: 47, column: 9)
!149 = !DILocation(line: 42, column: 31, scope: !150)
!150 = distinct !DILexicalBlock(scope: !100, file: !10, line: 41, column: 33)
!151 = !DILocation(line: 42, column: 24, scope: !150)
!152 = !{!153, !153, i64 0}
!153 = !{!"any pointer", !109, i64 0}
!154 = !DILocation(line: 42, column: 19, scope: !150)
!155 = !DILocation(line: 42, column: 9, scope: !150)
!156 = !DILocation(line: 42, column: 17, scope: !150)
!157 = distinct !{!157, !101, !158}
!158 = !DILocation(line: 43, column: 5, scope: !38)
!159 = !DILocation(line: 64, column: 39, scope: !64)
!160 = !DILocation(line: 69, column: 21, scope: !161)
!161 = distinct !DILexicalBlock(scope: !162, file: !10, line: 68, column: 37)
!162 = distinct !DILexicalBlock(scope: !68, file: !10, line: 68, column: 9)
!163 = !DILocation(line: 0, scope: !68)
!164 = !DILocation(line: 0, scope: !71)
!165 = !DILocation(line: 74, column: 23, scope: !166)
!166 = distinct !DILexicalBlock(scope: !71, file: !10, line: 74, column: 5)
!167 = !DILocation(line: 74, column: 5, scope: !71)
!168 = !DILocation(line: 75, column: 13, scope: !169)
!169 = distinct !DILexicalBlock(scope: !170, file: !10, line: 75, column: 13)
!170 = distinct !DILexicalBlock(scope: !166, file: !10, line: 74, column: 33)
!171 = !DILocation(line: 75, column: 21, scope: !169)
!172 = !DILocation(line: 75, column: 13, scope: !170)
!173 = !DILocation(line: 74, column: 28, scope: !166)
!174 = distinct !{!174, !167, !175}
!175 = !DILocation(line: 79, column: 5, scope: !71)
!176 = !DILocation(line: 81, column: 19, scope: !74)
!177 = !DILocation(line: 81, column: 9, scope: !26)
!178 = !DILocation(line: 0, scope: !76)
!179 = !DILocation(line: 0, scope: !73)
!180 = !DILocation(line: 83, column: 35, scope: !181)
!181 = distinct !DILexicalBlock(scope: !76, file: !10, line: 83, column: 9)
!182 = !DILocation(line: 83, column: 9, scope: !76)
!183 = !DILocation(line: 83, column: 56, scope: !181)
!184 = distinct !{!184, !185}
!185 = !{!"llvm.loop.unroll.disable"}
!186 = !DILocation(line: 84, column: 9, scope: !78)
!187 = distinct !{!187, !182, !188}
!188 = !DILocation(line: 83, column: 64, scope: !76)
!189 = !DILocation(line: 0, scope: !78)
!190 = !DILocation(line: 84, column: 56, scope: !191)
!191 = distinct !DILexicalBlock(scope: !78, file: !10, line: 84, column: 9)
!192 = !DILocation(line: 0, scope: !80)
!193 = !DILocation(line: 85, column: 9, scope: !80)
!194 = !DILocation(line: 85, column: 45, scope: !195)
!195 = distinct !DILexicalBlock(scope: !80, file: !10, line: 85, column: 9)
!196 = !DILocation(line: 88, column: 14, scope: !26)
!197 = !DILocation(line: 88, column: 12, scope: !26)
!198 = !DILocation(line: 90, column: 5, scope: !26)
!199 = !DILocation(line: 91, column: 5, scope: !26)
!200 = !DILocation(line: 93, column: 5, scope: !26)
!201 = !DILocation(line: 95, column: 1, scope: !26)
!202 = !DILocation(line: 51, column: 39, scope: !52)

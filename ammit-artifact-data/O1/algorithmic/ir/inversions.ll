; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local i64 @merge_and_count(i32* nocapture %arr, i32* nocapture %temp, i32 %left, i32 %mid, i32 %right) local_unnamed_addr #0 !dbg !24 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !29, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32* %temp, metadata !30, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %left, metadata !31, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %mid, metadata !32, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %right, metadata !33, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %left, metadata !34, metadata !DIExpression()), !dbg !38
  %add = add nsw i32 %mid, 1, !dbg !39
  call void @llvm.dbg.value(metadata i32 %add, metadata !35, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %left, metadata !36, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 0, metadata !37, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %left, metadata !34, metadata !DIExpression()), !dbg !38
  %cmp93 = icmp sle i32 %left, %mid, !dbg !40
  %cmp194 = icmp slt i32 %mid, %right, !dbg !41
  %0 = and i1 %cmp93, %cmp194, !dbg !41
  br i1 %0, label %while.body.lr.ph, label %while.cond18.preheader, !dbg !42

while.body.lr.ph:                                 ; preds = %entry
  %sub = add i32 %mid, 1, !dbg !43
  %1 = sext i32 %left to i64, !dbg !42
  br label %while.body, !dbg !42

while.cond18.preheader.loopexit:                  ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %inv_count.1, metadata !37, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %inv_count.1, metadata !37, metadata !DIExpression()), !dbg !38
  %2 = trunc i64 %indvars.iv.next115 to i32, !dbg !38
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %inv_count.1, metadata !37, metadata !DIExpression()), !dbg !38
  br label %while.cond18.preheader, !dbg !47

while.cond18.preheader:                           ; preds = %while.cond18.preheader.loopexit, %entry
  %i.0.lcssa = phi i32 [ %left, %entry ], [ %i.1, %while.cond18.preheader.loopexit ], !dbg !38
  %j.0.lcssa = phi i32 [ %add, %entry ], [ %j.1, %while.cond18.preheader.loopexit ], !dbg !48
  %k.0.lcssa = phi i32 [ %left, %entry ], [ %2, %while.cond18.preheader.loopexit ], !dbg !38
  %inv_count.0.lcssa = phi i64 [ 0, %entry ], [ %inv_count.1, %while.cond18.preheader.loopexit ], !dbg !49
  call void @llvm.dbg.value(metadata i32 %i.0.lcssa, metadata !34, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa, metadata !35, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %k.0.lcssa, metadata !36, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %inv_count.0.lcssa, metadata !37, metadata !DIExpression()), !dbg !38
  %cmp1990 = icmp sgt i32 %i.0.lcssa, %mid, !dbg !47
  br i1 %cmp1990, label %while.cond29.preheader, label %while.body21.preheader, !dbg !50

while.body21.preheader:                           ; preds = %while.cond18.preheader
  %3 = sext i32 %k.0.lcssa to i64, !dbg !50
  %4 = sext i32 %i.0.lcssa to i64, !dbg !50
  %5 = sext i32 %mid to i64, !dbg !50
  br label %while.body21, !dbg !50

while.body:                                       ; preds = %while.body.lr.ph, %if.end
  %indvars.iv114 = phi i64 [ %1, %while.body.lr.ph ], [ %indvars.iv.next115, %if.end ]
  %inv_count.098 = phi i64 [ 0, %while.body.lr.ph ], [ %inv_count.1, %if.end ]
  %j.096 = phi i32 [ %add, %while.body.lr.ph ], [ %j.1, %if.end ]
  %i.095 = phi i32 [ %left, %while.body.lr.ph ], [ %i.1, %if.end ]
  call void @llvm.dbg.value(metadata i64 %inv_count.098, metadata !37, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %indvars.iv114, metadata !36, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %j.096, metadata !35, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %i.095, metadata !34, metadata !DIExpression()), !dbg !38
  %idxprom = sext i32 %i.095 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !51
  %6 = load i32, i32* %arrayidx, align 4, !dbg !51, !tbaa !52
  %idxprom2 = sext i32 %j.096 to i64, !dbg !56
  %arrayidx3 = getelementptr inbounds i32, i32* %arr, i64 %idxprom2, !dbg !56
  %7 = load i32, i32* %arrayidx3, align 4, !dbg !56, !tbaa !52
  %cmp4 = icmp sgt i32 %6, %7, !dbg !57
  br i1 %cmp4, label %if.else, label %if.then, !dbg !58

if.then:                                          ; preds = %while.body
  %inc = add nsw i32 %i.095, 1, !dbg !59
  call void @llvm.dbg.value(metadata i32 %inc, metadata !34, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %indvars.iv114, metadata !36, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !38
  %arrayidx9 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv114, !dbg !61
  store i32 %6, i32* %arrayidx9, align 4, !dbg !62, !tbaa !52
  br label %if.end, !dbg !63

if.else:                                          ; preds = %while.body
  %inc10 = add nsw i32 %j.096, 1, !dbg !64
  call void @llvm.dbg.value(metadata i32 %inc10, metadata !35, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %indvars.iv114, metadata !36, metadata !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value)), !dbg !38
  %arrayidx15 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv114, !dbg !65
  store i32 %7, i32* %arrayidx15, align 4, !dbg !66, !tbaa !52
  %add16 = sub i32 %sub, %i.095, !dbg !67
  %conv = sext i32 %add16 to i64, !dbg !68
  %add17 = add nsw i64 %inv_count.098, %conv, !dbg !69
  call void @llvm.dbg.value(metadata i64 %add17, metadata !37, metadata !DIExpression()), !dbg !38
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %i.1 = phi i32 [ %inc, %if.then ], [ %i.095, %if.else ], !dbg !38
  %j.1 = phi i32 [ %j.096, %if.then ], [ %inc10, %if.else ], !dbg !38
  %inv_count.1 = phi i64 [ %inv_count.098, %if.then ], [ %add17, %if.else ], !dbg !38
  %indvars.iv.next115 = add i64 %indvars.iv114, 1, !dbg !70
  call void @llvm.dbg.value(metadata i64 %inv_count.1, metadata !37, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next115, metadata !36, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !38
  %cmp = icmp sle i32 %i.1, %mid, !dbg !40
  %cmp1 = icmp sle i32 %j.1, %right, !dbg !41
  %8 = and i1 %cmp, %cmp1, !dbg !41
  br i1 %8, label %while.body, label %while.cond18.preheader.loopexit, !dbg !42, !llvm.loop !71

while.cond29.preheader.loopexit:                  ; preds = %while.body21
  %9 = trunc i64 %indvars.iv.next110 to i32, !dbg !73
  br label %while.cond29.preheader, !dbg !73

while.cond29.preheader:                           ; preds = %while.cond29.preheader.loopexit, %while.cond18.preheader
  %k.2.lcssa = phi i32 [ %k.0.lcssa, %while.cond18.preheader ], [ %9, %while.cond29.preheader.loopexit ], !dbg !38
  call void @llvm.dbg.value(metadata i32 %k.2.lcssa, metadata !36, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa, metadata !35, metadata !DIExpression()), !dbg !38
  %cmp3087 = icmp sgt i32 %j.0.lcssa, %right, !dbg !73
  br i1 %cmp3087, label %for.cond.preheader, label %while.body32.preheader, !dbg !74

while.body32.preheader:                           ; preds = %while.cond29.preheader
  %10 = sext i32 %k.2.lcssa to i64, !dbg !74
  %11 = sext i32 %j.0.lcssa to i64, !dbg !74
  %12 = sext i32 %right to i64, !dbg !74
  br label %while.body32, !dbg !74

while.body21:                                     ; preds = %while.body21.preheader, %while.body21
  %indvars.iv111 = phi i64 [ %4, %while.body21.preheader ], [ %indvars.iv.next112, %while.body21 ]
  %indvars.iv109 = phi i64 [ %3, %while.body21.preheader ], [ %indvars.iv.next110, %while.body21 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv109, metadata !36, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %indvars.iv111, metadata !34, metadata !DIExpression()), !dbg !38
  %indvars.iv.next112 = add nsw i64 %indvars.iv111, 1, !dbg !75
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next112, metadata !34, metadata !DIExpression()), !dbg !38
  %arrayidx24 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv111, !dbg !77
  %13 = load i32, i32* %arrayidx24, align 4, !dbg !77, !tbaa !52
  %indvars.iv.next110 = add nsw i64 %indvars.iv109, 1, !dbg !78
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next110, metadata !36, metadata !DIExpression()), !dbg !38
  %arrayidx27 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv109, !dbg !79
  store i32 %13, i32* %arrayidx27, align 4, !dbg !80, !tbaa !52
  %cmp19 = icmp slt i64 %indvars.iv111, %5, !dbg !47
  br i1 %cmp19, label %while.body21, label %while.cond29.preheader.loopexit, !dbg !50, !llvm.loop !81

for.cond.preheader:                               ; preds = %while.body32, %while.cond29.preheader
  call void @llvm.dbg.value(metadata i32 %left, metadata !34, metadata !DIExpression()), !dbg !38
  %cmp4085 = icmp sgt i32 %left, %right, !dbg !83
  br i1 %cmp4085, label %for.end, label %for.body.preheader, !dbg !86

for.body.preheader:                               ; preds = %for.cond.preheader
  %14 = sext i32 %left to i64, !dbg !86
  %15 = sext i32 %right to i64, !dbg !86
  br label %for.body, !dbg !86

while.body32:                                     ; preds = %while.body32.preheader, %while.body32
  %indvars.iv106 = phi i64 [ %11, %while.body32.preheader ], [ %indvars.iv.next107, %while.body32 ]
  %indvars.iv104 = phi i64 [ %10, %while.body32.preheader ], [ %indvars.iv.next105, %while.body32 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv104, metadata !36, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i64 %indvars.iv106, metadata !35, metadata !DIExpression()), !dbg !38
  %indvars.iv.next107 = add nsw i64 %indvars.iv106, 1, !dbg !87
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next107, metadata !35, metadata !DIExpression()), !dbg !38
  %arrayidx35 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv106, !dbg !89
  %16 = load i32, i32* %arrayidx35, align 4, !dbg !89, !tbaa !52
  %indvars.iv.next105 = add nsw i64 %indvars.iv104, 1, !dbg !90
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next105, metadata !36, metadata !DIExpression()), !dbg !38
  %arrayidx38 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv104, !dbg !91
  store i32 %16, i32* %arrayidx38, align 4, !dbg !92, !tbaa !52
  %cmp30 = icmp slt i64 %indvars.iv106, %12, !dbg !73
  br i1 %cmp30, label %while.body32, label %for.cond.preheader, !dbg !74, !llvm.loop !93

for.body:                                         ; preds = %for.body.preheader, %for.body
  %indvars.iv = phi i64 [ %14, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !34, metadata !DIExpression()), !dbg !38
  %arrayidx43 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv, !dbg !95
  %17 = load i32, i32* %arrayidx43, align 4, !dbg !95, !tbaa !52
  %arrayidx45 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !97
  store i32 %17, i32* %arrayidx45, align 4, !dbg !98, !tbaa !52
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !99
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !34, metadata !DIExpression()), !dbg !38
  %cmp40 = icmp slt i64 %indvars.iv, %15, !dbg !83
  br i1 %cmp40, label %for.body, label %for.end, !dbg !86, !llvm.loop !100

for.end:                                          ; preds = %for.body, %for.cond.preheader
  ret i64 %inv_count.0.lcssa, !dbg !102
}

; Function Attrs: nofree nounwind uwtable
define dso_local i64 @merge_sort_and_count(i32* %arr, i32* %temp, i32 %left, i32 %right) local_unnamed_addr #1 !dbg !103 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !107, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32* %temp, metadata !108, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %left, metadata !109, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %right, metadata !110, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i64 0, metadata !111, metadata !DIExpression()), !dbg !115
  %cmp = icmp slt i32 %left, %right, !dbg !116
  br i1 %cmp, label %if.then, label %if.end, !dbg !117

if.then:                                          ; preds = %entry
  %add = add nsw i32 %right, %left, !dbg !118
  %div = sdiv i32 %add, 2, !dbg !119
  call void @llvm.dbg.value(metadata i32 %div, metadata !112, metadata !DIExpression()), !dbg !120
  %call = call i64 @merge_sort_and_count(i32* %arr, i32* %temp, i32 %left, i32 %div), !dbg !121
  call void @llvm.dbg.value(metadata i64 %call, metadata !111, metadata !DIExpression()), !dbg !115
  %add2 = add nsw i32 %div, 1, !dbg !122
  %call3 = call i64 @merge_sort_and_count(i32* %arr, i32* %temp, i32 %add2, i32 %right), !dbg !123
  %add4 = add nsw i64 %call3, %call, !dbg !124
  call void @llvm.dbg.value(metadata i64 %add4, metadata !111, metadata !DIExpression()), !dbg !115
  %call5 = call i64 @merge_and_count(i32* %arr, i32* %temp, i32 %left, i32 %div, i32 %right), !dbg !125
  %add6 = add nsw i64 %add4, %call5, !dbg !126
  call void @llvm.dbg.value(metadata i64 %add6, metadata !111, metadata !DIExpression()), !dbg !115
  br label %if.end, !dbg !127

if.end:                                           ; preds = %if.then, %entry
  %inv_count.0 = phi i64 [ %add6, %if.then ], [ 0, %entry ], !dbg !115
  call void @llvm.dbg.value(metadata i64 %inv_count.0, metadata !111, metadata !DIExpression()), !dbg !115
  ret i64 %inv_count.0, !dbg !128
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !129 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !135, metadata !DIExpression()), !dbg !143
  call void @llvm.dbg.value(metadata i8** %argv, metadata !136, metadata !DIExpression()), !dbg !143
  %cmp = icmp slt i32 %argc, 2, !dbg !144
  br i1 %cmp, label %return, label %if.end, !dbg !146

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !147
  call void @llvm.dbg.value(metadata i32 %sub, metadata !137, metadata !DIExpression()), !dbg !143
  %conv = sext i32 %sub to i64, !dbg !148
  %mul = shl nsw i64 %conv, 2, !dbg !149
  %call = call i8* @malloc(i64 %mul), !dbg !150
  %0 = bitcast i8* %call to i32*, !dbg !151
  call void @llvm.dbg.value(metadata i32* %0, metadata !138, metadata !DIExpression()), !dbg !143
  %call3 = call i8* @malloc(i64 %mul), !dbg !152
  %1 = bitcast i8* %call3 to i32*, !dbg !153
  call void @llvm.dbg.value(metadata i32* %1, metadata !139, metadata !DIExpression()), !dbg !143
  %tobool = icmp ne i8* %call, null, !dbg !154
  %tobool4 = icmp ne i8* %call3, null, !dbg !156
  %or.cond = and i1 %tobool, %tobool4, !dbg !157
  br i1 %or.cond, label %for.cond.preheader, label %return, !dbg !157

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !140, metadata !DIExpression()), !dbg !158
  %cmp736 = icmp sgt i32 %argc, 1, !dbg !159
  br i1 %cmp736, label %for.body.preheader, label %for.cond.cleanup, !dbg !161

for.body.preheader:                               ; preds = %for.cond.preheader
  %2 = add i32 %argc, -1, !dbg !161
  %wide.trip.count = zext i32 %2 to i64, !dbg !159
  br label %for.body, !dbg !161

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  %sub12 = add nsw i32 %argc, -2, !dbg !162
  %call13 = call i64 @merge_sort_and_count(i32* nonnull %0, i32* nonnull %1, i32 0, i32 %sub12), !dbg !163
  call void @llvm.dbg.value(metadata i64 %call13, metadata !142, metadata !DIExpression()), !dbg !143
  %conv14 = trunc i64 %call13 to i32, !dbg !164
  store i32 %conv14, i32* @result, align 4, !dbg !165, !tbaa !52
  call void @free(i8* %call), !dbg !166
  call void @free(i8* %call3), !dbg !167
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !168
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !140, metadata !DIExpression()), !dbg !158
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !169
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !171
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !171, !tbaa !172
  %call9 = call i32 @atoi(i8* %3), !dbg !174
  %arrayidx11 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !175
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !176, !tbaa !52
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !140, metadata !DIExpression()), !dbg !158
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !159
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !161, !llvm.loop !177

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !143
  ret i32 %retval.1, !dbg !179
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #3

; Function Attrs: nofree nounwind readonly
declare !dbg !8 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !7, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 23, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/inversions.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 25, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "merge_and_count", scope: !9, file: !9, line: 27, type: !25, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!25 = !DISubroutineType(types: !26)
!26 = !{!27, !6, !6, !7, !7, !7}
!27 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!28 = !{!29, !30, !31, !32, !33, !34, !35, !36, !37}
!29 = !DILocalVariable(name: "arr", arg: 1, scope: !24, file: !9, line: 27, type: !6)
!30 = !DILocalVariable(name: "temp", arg: 2, scope: !24, file: !9, line: 27, type: !6)
!31 = !DILocalVariable(name: "left", arg: 3, scope: !24, file: !9, line: 27, type: !7)
!32 = !DILocalVariable(name: "mid", arg: 4, scope: !24, file: !9, line: 27, type: !7)
!33 = !DILocalVariable(name: "right", arg: 5, scope: !24, file: !9, line: 27, type: !7)
!34 = !DILocalVariable(name: "i", scope: !24, file: !9, line: 28, type: !7)
!35 = !DILocalVariable(name: "j", scope: !24, file: !9, line: 29, type: !7)
!36 = !DILocalVariable(name: "k", scope: !24, file: !9, line: 30, type: !7)
!37 = !DILocalVariable(name: "inv_count", scope: !24, file: !9, line: 31, type: !27)
!38 = !DILocation(line: 0, scope: !24)
!39 = !DILocation(line: 29, column: 17, scope: !24)
!40 = !DILocation(line: 33, column: 14, scope: !24)
!41 = !DILocation(line: 33, column: 21, scope: !24)
!42 = !DILocation(line: 33, column: 5, scope: !24)
!43 = !DILocation(line: 0, scope: !44)
!44 = distinct !DILexicalBlock(scope: !45, file: !9, line: 36, column: 16)
!45 = distinct !DILexicalBlock(scope: !46, file: !9, line: 34, column: 13)
!46 = distinct !DILexicalBlock(scope: !24, file: !9, line: 33, column: 36)
!47 = !DILocation(line: 42, column: 14, scope: !24)
!48 = !DILocation(line: 29, column: 9, scope: !24)
!49 = !DILocation(line: 31, column: 10, scope: !24)
!50 = !DILocation(line: 42, column: 5, scope: !24)
!51 = !DILocation(line: 34, column: 13, scope: !45)
!52 = !{!53, !53, i64 0}
!53 = !{!"int", !54, i64 0}
!54 = !{!"omnipotent char", !55, i64 0}
!55 = !{!"Simple C/C++ TBAA"}
!56 = !DILocation(line: 34, column: 23, scope: !45)
!57 = !DILocation(line: 34, column: 20, scope: !45)
!58 = !DILocation(line: 34, column: 13, scope: !46)
!59 = !DILocation(line: 35, column: 30, scope: !60)
!60 = distinct !DILexicalBlock(scope: !45, file: !9, line: 34, column: 31)
!61 = !DILocation(line: 35, column: 13, scope: !60)
!62 = !DILocation(line: 35, column: 23, scope: !60)
!63 = !DILocation(line: 36, column: 9, scope: !60)
!64 = !DILocation(line: 37, column: 30, scope: !44)
!65 = !DILocation(line: 37, column: 13, scope: !44)
!66 = !DILocation(line: 37, column: 23, scope: !44)
!67 = !DILocation(line: 38, column: 35, scope: !44)
!68 = !DILocation(line: 38, column: 26, scope: !44)
!69 = !DILocation(line: 38, column: 23, scope: !44)
!70 = !DILocation(line: 0, scope: !45)
!71 = distinct !{!71, !42, !72}
!72 = !DILocation(line: 40, column: 5, scope: !24)
!73 = !DILocation(line: 45, column: 14, scope: !24)
!74 = !DILocation(line: 45, column: 5, scope: !24)
!75 = !DILocation(line: 43, column: 26, scope: !76)
!76 = distinct !DILexicalBlock(scope: !24, file: !9, line: 42, column: 22)
!77 = !DILocation(line: 43, column: 21, scope: !76)
!78 = !DILocation(line: 43, column: 15, scope: !76)
!79 = !DILocation(line: 43, column: 9, scope: !76)
!80 = !DILocation(line: 43, column: 19, scope: !76)
!81 = distinct !{!81, !50, !82}
!82 = !DILocation(line: 44, column: 5, scope: !24)
!83 = !DILocation(line: 49, column: 22, scope: !84)
!84 = distinct !DILexicalBlock(scope: !85, file: !9, line: 49, column: 5)
!85 = distinct !DILexicalBlock(scope: !24, file: !9, line: 49, column: 5)
!86 = !DILocation(line: 49, column: 5, scope: !85)
!87 = !DILocation(line: 46, column: 26, scope: !88)
!88 = distinct !DILexicalBlock(scope: !24, file: !9, line: 45, column: 24)
!89 = !DILocation(line: 46, column: 21, scope: !88)
!90 = !DILocation(line: 46, column: 15, scope: !88)
!91 = !DILocation(line: 46, column: 9, scope: !88)
!92 = !DILocation(line: 46, column: 19, scope: !88)
!93 = distinct !{!93, !74, !94}
!94 = !DILocation(line: 47, column: 5, scope: !24)
!95 = !DILocation(line: 50, column: 18, scope: !96)
!96 = distinct !DILexicalBlock(scope: !84, file: !9, line: 49, column: 37)
!97 = !DILocation(line: 50, column: 9, scope: !96)
!98 = !DILocation(line: 50, column: 16, scope: !96)
!99 = !DILocation(line: 49, column: 33, scope: !84)
!100 = distinct !{!100, !86, !101}
!101 = !DILocation(line: 51, column: 5, scope: !85)
!102 = !DILocation(line: 53, column: 5, scope: !24)
!103 = distinct !DISubprogram(name: "merge_sort_and_count", scope: !9, file: !9, line: 56, type: !104, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !106)
!104 = !DISubroutineType(types: !105)
!105 = !{!27, !6, !6, !7, !7}
!106 = !{!107, !108, !109, !110, !111, !112}
!107 = !DILocalVariable(name: "arr", arg: 1, scope: !103, file: !9, line: 56, type: !6)
!108 = !DILocalVariable(name: "temp", arg: 2, scope: !103, file: !9, line: 56, type: !6)
!109 = !DILocalVariable(name: "left", arg: 3, scope: !103, file: !9, line: 56, type: !7)
!110 = !DILocalVariable(name: "right", arg: 4, scope: !103, file: !9, line: 56, type: !7)
!111 = !DILocalVariable(name: "inv_count", scope: !103, file: !9, line: 57, type: !27)
!112 = !DILocalVariable(name: "mid", scope: !113, file: !9, line: 59, type: !7)
!113 = distinct !DILexicalBlock(scope: !114, file: !9, line: 58, column: 23)
!114 = distinct !DILexicalBlock(scope: !103, file: !9, line: 58, column: 9)
!115 = !DILocation(line: 0, scope: !103)
!116 = !DILocation(line: 58, column: 14, scope: !114)
!117 = !DILocation(line: 58, column: 9, scope: !103)
!118 = !DILocation(line: 59, column: 25, scope: !113)
!119 = !DILocation(line: 59, column: 34, scope: !113)
!120 = !DILocation(line: 0, scope: !113)
!121 = !DILocation(line: 61, column: 22, scope: !113)
!122 = !DILocation(line: 62, column: 58, scope: !113)
!123 = !DILocation(line: 62, column: 22, scope: !113)
!124 = !DILocation(line: 62, column: 19, scope: !113)
!125 = !DILocation(line: 63, column: 22, scope: !113)
!126 = !DILocation(line: 63, column: 19, scope: !113)
!127 = !DILocation(line: 64, column: 5, scope: !113)
!128 = !DILocation(line: 65, column: 5, scope: !103)
!129 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 68, type: !130, scopeLine: 68, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !134)
!130 = !DISubroutineType(types: !131)
!131 = !{!7, !7, !132}
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 64)
!133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!134 = !{!135, !136, !137, !138, !139, !140, !142}
!135 = !DILocalVariable(name: "argc", arg: 1, scope: !129, file: !9, line: 68, type: !7)
!136 = !DILocalVariable(name: "argv", arg: 2, scope: !129, file: !9, line: 68, type: !132)
!137 = !DILocalVariable(name: "n", scope: !129, file: !9, line: 73, type: !7)
!138 = !DILocalVariable(name: "arr", scope: !129, file: !9, line: 74, type: !6)
!139 = !DILocalVariable(name: "temp", scope: !129, file: !9, line: 75, type: !6)
!140 = !DILocalVariable(name: "i", scope: !141, file: !9, line: 80, type: !7)
!141 = distinct !DILexicalBlock(scope: !129, file: !9, line: 80, column: 5)
!142 = !DILocalVariable(name: "inv_count", scope: !129, file: !9, line: 84, type: !27)
!143 = !DILocation(line: 0, scope: !129)
!144 = !DILocation(line: 69, column: 14, scope: !145)
!145 = distinct !DILexicalBlock(scope: !129, file: !9, line: 69, column: 9)
!146 = !DILocation(line: 69, column: 9, scope: !129)
!147 = !DILocation(line: 73, column: 18, scope: !129)
!148 = !DILocation(line: 74, column: 30, scope: !129)
!149 = !DILocation(line: 74, column: 32, scope: !129)
!150 = !DILocation(line: 74, column: 23, scope: !129)
!151 = !DILocation(line: 74, column: 16, scope: !129)
!152 = !DILocation(line: 75, column: 24, scope: !129)
!153 = !DILocation(line: 75, column: 17, scope: !129)
!154 = !DILocation(line: 76, column: 10, scope: !155)
!155 = distinct !DILexicalBlock(scope: !129, file: !9, line: 76, column: 9)
!156 = !DILocation(line: 76, column: 18, scope: !155)
!157 = !DILocation(line: 76, column: 14, scope: !155)
!158 = !DILocation(line: 0, scope: !141)
!159 = !DILocation(line: 80, column: 23, scope: !160)
!160 = distinct !DILexicalBlock(scope: !141, file: !9, line: 80, column: 5)
!161 = !DILocation(line: 80, column: 5, scope: !141)
!162 = !DILocation(line: 84, column: 59, scope: !129)
!163 = !DILocation(line: 84, column: 22, scope: !129)
!164 = !DILocation(line: 86, column: 14, scope: !129)
!165 = !DILocation(line: 86, column: 12, scope: !129)
!166 = !DILocation(line: 88, column: 5, scope: !129)
!167 = !DILocation(line: 89, column: 5, scope: !129)
!168 = !DILocation(line: 91, column: 5, scope: !129)
!169 = !DILocation(line: 81, column: 30, scope: !170)
!170 = distinct !DILexicalBlock(scope: !160, file: !9, line: 80, column: 33)
!171 = !DILocation(line: 81, column: 23, scope: !170)
!172 = !{!173, !173, i64 0}
!173 = !{!"any pointer", !54, i64 0}
!174 = !DILocation(line: 81, column: 18, scope: !170)
!175 = !DILocation(line: 81, column: 9, scope: !170)
!176 = !DILocation(line: 81, column: 16, scope: !170)
!177 = distinct !{!177, !161, !178}
!178 = !DILocation(line: 82, column: 5, scope: !141)
!179 = !DILocation(line: 93, column: 1, scope: !129)

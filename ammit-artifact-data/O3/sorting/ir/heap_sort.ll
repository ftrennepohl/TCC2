; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree nounwind uwtable
define dso_local void @heapify(i32* nocapture %arr, i32 %n, i32 %i) local_unnamed_addr #0 !dbg !25 {
entry:
  br label %tailrecurse, !dbg !38

tailrecurse:                                      ; preds = %if.then16, %entry
  %i.tr = phi i32 [ %i, %entry ], [ %largest.1, %if.then16 ]
  call void @llvm.dbg.value(metadata i32* %arr, metadata !29, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %n, metadata !30, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.tr, metadata !31, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.tr, metadata !32, metadata !DIExpression()), !dbg !39
  %mul = shl nsw i32 %i.tr, 1, !dbg !40
  %add = or i32 %mul, 1, !dbg !41
  call void @llvm.dbg.value(metadata i32 %add, metadata !33, metadata !DIExpression()), !dbg !39
  %add2 = add nsw i32 %mul, 2, !dbg !42
  call void @llvm.dbg.value(metadata i32 %add2, metadata !34, metadata !DIExpression()), !dbg !39
  %cmp = icmp slt i32 %add, %n, !dbg !43
  br i1 %cmp, label %land.lhs.true, label %if.end, !dbg !45

land.lhs.true:                                    ; preds = %tailrecurse
  %idxprom = sext i32 %add to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !46
  %0 = load i32, i32* %arrayidx, align 4, !dbg !46, !tbaa !47
  %idxprom3 = sext i32 %i.tr to i64, !dbg !51
  %arrayidx4 = getelementptr inbounds i32, i32* %arr, i64 %idxprom3, !dbg !51
  %1 = load i32, i32* %arrayidx4, align 4, !dbg !51, !tbaa !47
  %cmp5 = icmp sgt i32 %0, %1, !dbg !52
  %spec.select = select i1 %cmp5, i32 %add, i32 %i.tr, !dbg !53
  br label %if.end, !dbg !53

if.end:                                           ; preds = %land.lhs.true, %tailrecurse
  %largest.0 = phi i32 [ %i.tr, %tailrecurse ], [ %spec.select, %land.lhs.true ], !dbg !39
  call void @llvm.dbg.value(metadata i32 %largest.0, metadata !32, metadata !DIExpression()), !dbg !39
  %cmp6 = icmp slt i32 %add2, %n, !dbg !54
  br i1 %cmp6, label %land.lhs.true7, label %if.end14, !dbg !56

land.lhs.true7:                                   ; preds = %if.end
  %idxprom8 = sext i32 %add2 to i64, !dbg !57
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %idxprom8, !dbg !57
  %2 = load i32, i32* %arrayidx9, align 4, !dbg !57, !tbaa !47
  %idxprom10 = sext i32 %largest.0 to i64, !dbg !58
  %arrayidx11 = getelementptr inbounds i32, i32* %arr, i64 %idxprom10, !dbg !58
  %3 = load i32, i32* %arrayidx11, align 4, !dbg !58, !tbaa !47
  %cmp12 = icmp sgt i32 %2, %3, !dbg !59
  %spec.select54 = select i1 %cmp12, i32 %add2, i32 %largest.0, !dbg !60
  br label %if.end14, !dbg !60

if.end14:                                         ; preds = %land.lhs.true7, %if.end
  %largest.1 = phi i32 [ %largest.0, %if.end ], [ %spec.select54, %land.lhs.true7 ], !dbg !39
  call void @llvm.dbg.value(metadata i32 %largest.1, metadata !32, metadata !DIExpression()), !dbg !39
  %cmp15 = icmp eq i32 %largest.1, %i.tr, !dbg !61
  br i1 %cmp15, label %if.end25, label %if.then16, !dbg !62

if.then16:                                        ; preds = %if.end14
  %idxprom17 = sext i32 %i.tr to i64, !dbg !63
  %arrayidx18 = getelementptr inbounds i32, i32* %arr, i64 %idxprom17, !dbg !63
  %4 = load i32, i32* %arrayidx18, align 4, !dbg !63, !tbaa !47
  call void @llvm.dbg.value(metadata i32 %4, metadata !35, metadata !DIExpression()), !dbg !64
  %idxprom19 = sext i32 %largest.1 to i64, !dbg !65
  %arrayidx20 = getelementptr inbounds i32, i32* %arr, i64 %idxprom19, !dbg !65
  %5 = load i32, i32* %arrayidx20, align 4, !dbg !65, !tbaa !47
  store i32 %5, i32* %arrayidx18, align 4, !dbg !66, !tbaa !47
  store i32 %4, i32* %arrayidx20, align 4, !dbg !67, !tbaa !47
  br label %tailrecurse, !dbg !38

if.end25:                                         ; preds = %if.end14
  ret void, !dbg !68
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @heap_sort(i32* nocapture %arr, i32 %n) local_unnamed_addr #1 !dbg !69 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !73, metadata !DIExpression()), !dbg !82
  call void @llvm.dbg.value(metadata i32 %n, metadata !74, metadata !DIExpression()), !dbg !82
  call void @llvm.dbg.value(metadata i32 %n, metadata !75, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !83
  call void @llvm.dbg.value(metadata i32 %n, metadata !75, metadata !DIExpression(DW_OP_constu, 2, DW_OP_div, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !83
  %cmp66 = icmp sgt i32 %n, 1, !dbg !84
  br i1 %cmp66, label %tailrecurse.i.preheader.preheader, label %for.cond.cleanup5, !dbg !86

tailrecurse.i.preheader.preheader:                ; preds = %entry
  %div68 = lshr i32 %n, 1, !dbg !87
  call void @llvm.dbg.value(metadata i32 %div68, metadata !75, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !83
  call void @llvm.dbg.value(metadata i32 %div68, metadata !75, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !83
  br label %tailrecurse.i.preheader, !dbg !88

for.cond.loopexit:                                ; preds = %if.end14.i
  call void @llvm.dbg.value(metadata i32 %i.067, metadata !75, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !83
  %cmp = icmp sgt i32 %i.067.in, 1, !dbg !84
  br i1 %cmp, label %tailrecurse.i.preheader, label %for.cond3.preheader, !dbg !86

tailrecurse.i.preheader:                          ; preds = %tailrecurse.i.preheader.preheader, %for.cond.loopexit
  %i.067.in = phi i32 [ %i.067, %for.cond.loopexit ], [ %div68, %tailrecurse.i.preheader.preheader ]
  %i.067 = add nsw i32 %i.067.in, -1, !dbg !83
  br label %tailrecurse.i, !dbg !88

for.cond3.preheader:                              ; preds = %for.cond.loopexit
  call void @llvm.dbg.value(metadata i32 %n, metadata !77, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !91
  br i1 %cmp66, label %for.body6.preheader, label %for.cond.cleanup5, !dbg !92

for.body6.preheader:                              ; preds = %for.cond3.preheader
  %0 = zext i32 %n to i64, !dbg !93
  br label %for.body6, !dbg !93

tailrecurse.i:                                    ; preds = %tailrecurse.i.preheader, %if.then16.i
  %i.tr.i = phi i32 [ %largest.1.i, %if.then16.i ], [ %i.067, %tailrecurse.i.preheader ]
  call void @llvm.dbg.value(metadata i32* %arr, metadata !29, metadata !DIExpression()), !dbg !95
  call void @llvm.dbg.value(metadata i32 %n, metadata !30, metadata !DIExpression()), !dbg !95
  call void @llvm.dbg.value(metadata i32 %i.tr.i, metadata !31, metadata !DIExpression()), !dbg !95
  call void @llvm.dbg.value(metadata i32 %i.tr.i, metadata !32, metadata !DIExpression()), !dbg !95
  %mul.i = shl nsw i32 %i.tr.i, 1, !dbg !96
  %add.i = or i32 %mul.i, 1, !dbg !97
  call void @llvm.dbg.value(metadata i32 %add.i, metadata !33, metadata !DIExpression()), !dbg !95
  %add2.i = add nsw i32 %mul.i, 2, !dbg !98
  call void @llvm.dbg.value(metadata i32 %add2.i, metadata !34, metadata !DIExpression()), !dbg !95
  %cmp.i = icmp slt i32 %add.i, %n, !dbg !99
  br i1 %cmp.i, label %land.lhs.true.i, label %if.end.i, !dbg !88

land.lhs.true.i:                                  ; preds = %tailrecurse.i
  %idxprom.i = sext i32 %add.i to i64, !dbg !100
  %arrayidx.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom.i, !dbg !100
  %1 = load i32, i32* %arrayidx.i, align 4, !dbg !100, !tbaa !47
  %idxprom3.i = sext i32 %i.tr.i to i64, !dbg !101
  %arrayidx4.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom3.i, !dbg !101
  %2 = load i32, i32* %arrayidx4.i, align 4, !dbg !101, !tbaa !47
  %cmp5.i = icmp sgt i32 %1, %2, !dbg !102
  %spec.select.i = select i1 %cmp5.i, i32 %add.i, i32 %i.tr.i, !dbg !103
  br label %if.end.i, !dbg !103

if.end.i:                                         ; preds = %land.lhs.true.i, %tailrecurse.i
  %largest.0.i = phi i32 [ %i.tr.i, %tailrecurse.i ], [ %spec.select.i, %land.lhs.true.i ], !dbg !95
  call void @llvm.dbg.value(metadata i32 %largest.0.i, metadata !32, metadata !DIExpression()), !dbg !95
  %cmp6.i = icmp slt i32 %add2.i, %n, !dbg !104
  br i1 %cmp6.i, label %land.lhs.true7.i, label %if.end14.i, !dbg !105

land.lhs.true7.i:                                 ; preds = %if.end.i
  %idxprom8.i = sext i32 %add2.i to i64, !dbg !106
  %arrayidx9.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom8.i, !dbg !106
  %3 = load i32, i32* %arrayidx9.i, align 4, !dbg !106, !tbaa !47
  %idxprom10.i = sext i32 %largest.0.i to i64, !dbg !107
  %arrayidx11.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom10.i, !dbg !107
  %4 = load i32, i32* %arrayidx11.i, align 4, !dbg !107, !tbaa !47
  %cmp12.i = icmp sgt i32 %3, %4, !dbg !108
  %spec.select54.i = select i1 %cmp12.i, i32 %add2.i, i32 %largest.0.i, !dbg !109
  br label %if.end14.i, !dbg !109

if.end14.i:                                       ; preds = %land.lhs.true7.i, %if.end.i
  %largest.1.i = phi i32 [ %largest.0.i, %if.end.i ], [ %spec.select54.i, %land.lhs.true7.i ], !dbg !95
  call void @llvm.dbg.value(metadata i32 %largest.1.i, metadata !32, metadata !DIExpression()), !dbg !95
  %cmp15.i = icmp eq i32 %largest.1.i, %i.tr.i, !dbg !110
  br i1 %cmp15.i, label %for.cond.loopexit, label %if.then16.i, !dbg !111, !llvm.loop !112

if.then16.i:                                      ; preds = %if.end14.i
  %idxprom17.i = sext i32 %i.tr.i to i64, !dbg !114
  %arrayidx18.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom17.i, !dbg !114
  %5 = load i32, i32* %arrayidx18.i, align 4, !dbg !114, !tbaa !47
  call void @llvm.dbg.value(metadata i32 %5, metadata !35, metadata !DIExpression()), !dbg !115
  %idxprom19.i = sext i32 %largest.1.i to i64, !dbg !116
  %arrayidx20.i = getelementptr inbounds i32, i32* %arr, i64 %idxprom19.i, !dbg !116
  %6 = load i32, i32* %arrayidx20.i, align 4, !dbg !116, !tbaa !47
  store i32 %6, i32* %arrayidx18.i, align 4, !dbg !117, !tbaa !47
  store i32 %5, i32* %arrayidx20.i, align 4, !dbg !118, !tbaa !47
  br label %tailrecurse.i, !dbg !119

for.cond3.loopexit:                               ; preds = %if.end14.i55
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !77, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !91
  %cmp4 = icmp sgt i64 %indvars.iv, 2, !dbg !120
  br i1 %cmp4, label %for.body6, label %for.cond.cleanup5, !dbg !92

for.cond.cleanup5:                                ; preds = %for.cond3.loopexit, %entry, %for.cond3.preheader
  ret void, !dbg !121

for.body6:                                        ; preds = %for.body6.preheader, %for.cond3.loopexit
  %indvars.iv = phi i64 [ %0, %for.body6.preheader ], [ %indvars.iv.next, %for.cond3.loopexit ]
  %indvars.iv.next = add nsw i64 %indvars.iv, -1, !dbg !91
  %7 = load i32, i32* %arr, align 4, !dbg !122, !tbaa !47
  call void @llvm.dbg.value(metadata i32 %7, metadata !79, metadata !DIExpression()), !dbg !123
  %arrayidx7 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next, !dbg !124
  %8 = load i32, i32* %arrayidx7, align 4, !dbg !124, !tbaa !47
  store i32 %8, i32* %arr, align 4, !dbg !125, !tbaa !47
  store i32 %7, i32* %arrayidx7, align 4, !dbg !126, !tbaa !47
  br label %tailrecurse.i35, !dbg !93

tailrecurse.i35:                                  ; preds = %if.then16.i60, %for.body6
  %i.tr.i30 = phi i32 [ 0, %for.body6 ], [ %largest.1.i53, %if.then16.i60 ]
  call void @llvm.dbg.value(metadata i32* %arr, metadata !29, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !30, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.value(metadata i32 %i.tr.i30, metadata !31, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.value(metadata i32 %i.tr.i30, metadata !32, metadata !DIExpression()), !dbg !127
  %mul.i31 = shl nsw i32 %i.tr.i30, 1, !dbg !128
  %add.i32 = or i32 %mul.i31, 1, !dbg !129
  call void @llvm.dbg.value(metadata i32 %add.i32, metadata !33, metadata !DIExpression()), !dbg !127
  %add2.i33 = add nsw i32 %mul.i31, 2, !dbg !130
  call void @llvm.dbg.value(metadata i32 %add2.i33, metadata !34, metadata !DIExpression()), !dbg !127
  %9 = sext i32 %add.i32 to i64, !dbg !131
  %cmp.i34 = icmp sgt i64 %indvars.iv.next, %9, !dbg !131
  br i1 %cmp.i34, label %land.lhs.true.i42, label %if.end.i45, !dbg !132

land.lhs.true.i42:                                ; preds = %tailrecurse.i35
  %arrayidx.i37 = getelementptr inbounds i32, i32* %arr, i64 %9, !dbg !133
  %10 = load i32, i32* %arrayidx.i37, align 4, !dbg !133, !tbaa !47
  %idxprom3.i38 = sext i32 %i.tr.i30 to i64, !dbg !134
  %arrayidx4.i39 = getelementptr inbounds i32, i32* %arr, i64 %idxprom3.i38, !dbg !134
  %11 = load i32, i32* %arrayidx4.i39, align 4, !dbg !134, !tbaa !47
  %cmp5.i40 = icmp sgt i32 %10, %11, !dbg !135
  %spec.select.i41 = select i1 %cmp5.i40, i32 %add.i32, i32 %i.tr.i30, !dbg !136
  br label %if.end.i45, !dbg !136

if.end.i45:                                       ; preds = %land.lhs.true.i42, %tailrecurse.i35
  %largest.0.i43 = phi i32 [ %i.tr.i30, %tailrecurse.i35 ], [ %spec.select.i41, %land.lhs.true.i42 ], !dbg !127
  call void @llvm.dbg.value(metadata i32 %largest.0.i43, metadata !32, metadata !DIExpression()), !dbg !127
  %12 = sext i32 %add2.i33 to i64, !dbg !137
  %cmp6.i44 = icmp sgt i64 %indvars.iv.next, %12, !dbg !137
  br i1 %cmp6.i44, label %land.lhs.true7.i52, label %if.end14.i55, !dbg !138

land.lhs.true7.i52:                               ; preds = %if.end.i45
  %arrayidx9.i47 = getelementptr inbounds i32, i32* %arr, i64 %12, !dbg !139
  %13 = load i32, i32* %arrayidx9.i47, align 4, !dbg !139, !tbaa !47
  %idxprom10.i48 = sext i32 %largest.0.i43 to i64, !dbg !140
  %arrayidx11.i49 = getelementptr inbounds i32, i32* %arr, i64 %idxprom10.i48, !dbg !140
  %14 = load i32, i32* %arrayidx11.i49, align 4, !dbg !140, !tbaa !47
  %cmp12.i50 = icmp sgt i32 %13, %14, !dbg !141
  %spec.select54.i51 = select i1 %cmp12.i50, i32 %add2.i33, i32 %largest.0.i43, !dbg !142
  br label %if.end14.i55, !dbg !142

if.end14.i55:                                     ; preds = %land.lhs.true7.i52, %if.end.i45
  %largest.1.i53 = phi i32 [ %largest.0.i43, %if.end.i45 ], [ %spec.select54.i51, %land.lhs.true7.i52 ], !dbg !127
  call void @llvm.dbg.value(metadata i32 %largest.1.i53, metadata !32, metadata !DIExpression()), !dbg !127
  %cmp15.i54 = icmp eq i32 %largest.1.i53, %i.tr.i30, !dbg !143
  br i1 %cmp15.i54, label %for.cond3.loopexit, label %if.then16.i60, !dbg !144, !llvm.loop !145

if.then16.i60:                                    ; preds = %if.end14.i55
  %idxprom17.i56 = sext i32 %i.tr.i30 to i64, !dbg !147
  %arrayidx18.i57 = getelementptr inbounds i32, i32* %arr, i64 %idxprom17.i56, !dbg !147
  %15 = load i32, i32* %arrayidx18.i57, align 4, !dbg !147, !tbaa !47
  call void @llvm.dbg.value(metadata i32 %15, metadata !35, metadata !DIExpression()), !dbg !148
  %idxprom19.i58 = sext i32 %largest.1.i53 to i64, !dbg !149
  %arrayidx20.i59 = getelementptr inbounds i32, i32* %arr, i64 %idxprom19.i58, !dbg !149
  %16 = load i32, i32* %arrayidx20.i59, align 4, !dbg !149, !tbaa !47
  store i32 %16, i32* %arrayidx18.i57, align 4, !dbg !150, !tbaa !47
  store i32 %15, i32* %arrayidx20.i59, align 4, !dbg !151, !tbaa !47
  br label %tailrecurse.i35, !dbg !93
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !152 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !158, metadata !DIExpression()), !dbg !164
  call void @llvm.dbg.value(metadata i8** %argv, metadata !159, metadata !DIExpression()), !dbg !164
  %cmp = icmp slt i32 %argc, 2, !dbg !165
  br i1 %cmp, label %return, label %if.end, !dbg !167

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !168
  call void @llvm.dbg.value(metadata i32 %sub, metadata !160, metadata !DIExpression()), !dbg !164
  %conv = sext i32 %sub to i64, !dbg !169
  %mul = shl nuw nsw i64 %conv, 2, !dbg !170
  %call = tail call i8* @malloc(i64 %mul), !dbg !171
  %0 = bitcast i8* %call to i32*, !dbg !172
  call void @llvm.dbg.value(metadata i32* %0, metadata !161, metadata !DIExpression()), !dbg !164
  %tobool = icmp eq i8* %call, null, !dbg !173
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !175

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !162, metadata !DIExpression()), !dbg !176
  %wide.trip.count = zext i32 %sub to i64, !dbg !177
  br label %for.body, !dbg !179

for.cond.cleanup:                                 ; preds = %for.body
  tail call void @heap_sort(i32* nonnull %0, i32 %sub), !dbg !180
  %1 = load i32, i32* %0, align 4, !dbg !181, !tbaa !47
  store i32 %1, i32* @result, align 4, !dbg !182, !tbaa !47
  tail call void @free(i8* nonnull %call), !dbg !183
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !184
  br label %return, !dbg !185

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !162, metadata !DIExpression()), !dbg !176
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !186
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !188
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !188, !tbaa !189
  %call5 = tail call i32 @atoi(i8* %2), !dbg !191
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !192
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !193, !tbaa !47
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !162, metadata !DIExpression()), !dbg !176
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !177
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !179, !llvm.loop !194

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !164
  ret i32 %retval.1, !dbg !196
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #3

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/heap_sort.c", directory: "/CC-Artifact")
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
!25 = distinct !DISubprogram(name: "heapify", scope: !10, file: !10, line: 22, type: !26, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !7, !7}
!28 = !{!29, !30, !31, !32, !33, !34, !35}
!29 = !DILocalVariable(name: "arr", arg: 1, scope: !25, file: !10, line: 22, type: !6)
!30 = !DILocalVariable(name: "n", arg: 2, scope: !25, file: !10, line: 22, type: !7)
!31 = !DILocalVariable(name: "i", arg: 3, scope: !25, file: !10, line: 22, type: !7)
!32 = !DILocalVariable(name: "largest", scope: !25, file: !10, line: 23, type: !7)
!33 = !DILocalVariable(name: "l", scope: !25, file: !10, line: 24, type: !7)
!34 = !DILocalVariable(name: "r", scope: !25, file: !10, line: 25, type: !7)
!35 = !DILocalVariable(name: "tmp", scope: !36, file: !10, line: 35, type: !7)
!36 = distinct !DILexicalBlock(scope: !37, file: !10, line: 34, column: 23)
!37 = distinct !DILexicalBlock(scope: !25, file: !10, line: 34, column: 9)
!38 = !DILocation(line: 39, column: 9, scope: !36)
!39 = !DILocation(line: 0, scope: !25)
!40 = !DILocation(line: 24, column: 15, scope: !25)
!41 = !DILocation(line: 24, column: 19, scope: !25)
!42 = !DILocation(line: 25, column: 19, scope: !25)
!43 = !DILocation(line: 27, column: 11, scope: !44)
!44 = distinct !DILexicalBlock(scope: !25, file: !10, line: 27, column: 9)
!45 = !DILocation(line: 27, column: 15, scope: !44)
!46 = !DILocation(line: 27, column: 18, scope: !44)
!47 = !{!48, !48, i64 0}
!48 = !{!"int", !49, i64 0}
!49 = !{!"omnipotent char", !50, i64 0}
!50 = !{!"Simple C/C++ TBAA"}
!51 = !DILocation(line: 27, column: 27, scope: !44)
!52 = !DILocation(line: 27, column: 25, scope: !44)
!53 = !DILocation(line: 27, column: 9, scope: !25)
!54 = !DILocation(line: 30, column: 11, scope: !55)
!55 = distinct !DILexicalBlock(scope: !25, file: !10, line: 30, column: 9)
!56 = !DILocation(line: 30, column: 15, scope: !55)
!57 = !DILocation(line: 30, column: 18, scope: !55)
!58 = !DILocation(line: 30, column: 27, scope: !55)
!59 = !DILocation(line: 30, column: 25, scope: !55)
!60 = !DILocation(line: 30, column: 9, scope: !25)
!61 = !DILocation(line: 34, column: 17, scope: !37)
!62 = !DILocation(line: 34, column: 9, scope: !25)
!63 = !DILocation(line: 35, column: 19, scope: !36)
!64 = !DILocation(line: 0, scope: !36)
!65 = !DILocation(line: 36, column: 18, scope: !36)
!66 = !DILocation(line: 36, column: 16, scope: !36)
!67 = !DILocation(line: 37, column: 22, scope: !36)
!68 = !DILocation(line: 41, column: 1, scope: !25)
!69 = distinct !DISubprogram(name: "heap_sort", scope: !10, file: !10, line: 44, type: !70, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !72)
!70 = !DISubroutineType(types: !71)
!71 = !{null, !6, !7}
!72 = !{!73, !74, !75, !77, !79}
!73 = !DILocalVariable(name: "arr", arg: 1, scope: !69, file: !10, line: 44, type: !6)
!74 = !DILocalVariable(name: "n", arg: 2, scope: !69, file: !10, line: 44, type: !7)
!75 = !DILocalVariable(name: "i", scope: !76, file: !10, line: 46, type: !7)
!76 = distinct !DILexicalBlock(scope: !69, file: !10, line: 46, column: 5)
!77 = !DILocalVariable(name: "i", scope: !78, file: !10, line: 51, type: !7)
!78 = distinct !DILexicalBlock(scope: !69, file: !10, line: 51, column: 5)
!79 = !DILocalVariable(name: "tmp", scope: !80, file: !10, line: 52, type: !7)
!80 = distinct !DILexicalBlock(scope: !81, file: !10, line: 51, column: 37)
!81 = distinct !DILexicalBlock(scope: !78, file: !10, line: 51, column: 5)
!82 = !DILocation(line: 0, scope: !69)
!83 = !DILocation(line: 0, scope: !76)
!84 = !DILocation(line: 46, column: 31, scope: !85)
!85 = distinct !DILexicalBlock(scope: !76, file: !10, line: 46, column: 5)
!86 = !DILocation(line: 46, column: 5, scope: !76)
!87 = !DILocation(line: 46, column: 20, scope: !76)
!88 = !DILocation(line: 27, column: 15, scope: !44, inlinedAt: !89)
!89 = distinct !DILocation(line: 47, column: 9, scope: !90)
!90 = distinct !DILexicalBlock(scope: !85, file: !10, line: 46, column: 42)
!91 = !DILocation(line: 0, scope: !78)
!92 = !DILocation(line: 51, column: 5, scope: !78)
!93 = !DILocation(line: 39, column: 9, scope: !36, inlinedAt: !94)
!94 = distinct !DILocation(line: 56, column: 9, scope: !80)
!95 = !DILocation(line: 0, scope: !25, inlinedAt: !89)
!96 = !DILocation(line: 24, column: 15, scope: !25, inlinedAt: !89)
!97 = !DILocation(line: 24, column: 19, scope: !25, inlinedAt: !89)
!98 = !DILocation(line: 25, column: 19, scope: !25, inlinedAt: !89)
!99 = !DILocation(line: 27, column: 11, scope: !44, inlinedAt: !89)
!100 = !DILocation(line: 27, column: 18, scope: !44, inlinedAt: !89)
!101 = !DILocation(line: 27, column: 27, scope: !44, inlinedAt: !89)
!102 = !DILocation(line: 27, column: 25, scope: !44, inlinedAt: !89)
!103 = !DILocation(line: 27, column: 9, scope: !25, inlinedAt: !89)
!104 = !DILocation(line: 30, column: 11, scope: !55, inlinedAt: !89)
!105 = !DILocation(line: 30, column: 15, scope: !55, inlinedAt: !89)
!106 = !DILocation(line: 30, column: 18, scope: !55, inlinedAt: !89)
!107 = !DILocation(line: 30, column: 27, scope: !55, inlinedAt: !89)
!108 = !DILocation(line: 30, column: 25, scope: !55, inlinedAt: !89)
!109 = !DILocation(line: 30, column: 9, scope: !25, inlinedAt: !89)
!110 = !DILocation(line: 34, column: 17, scope: !37, inlinedAt: !89)
!111 = !DILocation(line: 34, column: 9, scope: !25, inlinedAt: !89)
!112 = distinct !{!112, !86, !113}
!113 = !DILocation(line: 48, column: 5, scope: !76)
!114 = !DILocation(line: 35, column: 19, scope: !36, inlinedAt: !89)
!115 = !DILocation(line: 0, scope: !36, inlinedAt: !89)
!116 = !DILocation(line: 36, column: 18, scope: !36, inlinedAt: !89)
!117 = !DILocation(line: 36, column: 16, scope: !36, inlinedAt: !89)
!118 = !DILocation(line: 37, column: 22, scope: !36, inlinedAt: !89)
!119 = !DILocation(line: 39, column: 9, scope: !36, inlinedAt: !89)
!120 = !DILocation(line: 51, column: 27, scope: !81)
!121 = !DILocation(line: 58, column: 1, scope: !69)
!122 = !DILocation(line: 52, column: 19, scope: !80)
!123 = !DILocation(line: 0, scope: !80)
!124 = !DILocation(line: 53, column: 18, scope: !80)
!125 = !DILocation(line: 53, column: 16, scope: !80)
!126 = !DILocation(line: 54, column: 16, scope: !80)
!127 = !DILocation(line: 0, scope: !25, inlinedAt: !94)
!128 = !DILocation(line: 24, column: 15, scope: !25, inlinedAt: !94)
!129 = !DILocation(line: 24, column: 19, scope: !25, inlinedAt: !94)
!130 = !DILocation(line: 25, column: 19, scope: !25, inlinedAt: !94)
!131 = !DILocation(line: 27, column: 11, scope: !44, inlinedAt: !94)
!132 = !DILocation(line: 27, column: 15, scope: !44, inlinedAt: !94)
!133 = !DILocation(line: 27, column: 18, scope: !44, inlinedAt: !94)
!134 = !DILocation(line: 27, column: 27, scope: !44, inlinedAt: !94)
!135 = !DILocation(line: 27, column: 25, scope: !44, inlinedAt: !94)
!136 = !DILocation(line: 27, column: 9, scope: !25, inlinedAt: !94)
!137 = !DILocation(line: 30, column: 11, scope: !55, inlinedAt: !94)
!138 = !DILocation(line: 30, column: 15, scope: !55, inlinedAt: !94)
!139 = !DILocation(line: 30, column: 18, scope: !55, inlinedAt: !94)
!140 = !DILocation(line: 30, column: 27, scope: !55, inlinedAt: !94)
!141 = !DILocation(line: 30, column: 25, scope: !55, inlinedAt: !94)
!142 = !DILocation(line: 30, column: 9, scope: !25, inlinedAt: !94)
!143 = !DILocation(line: 34, column: 17, scope: !37, inlinedAt: !94)
!144 = !DILocation(line: 34, column: 9, scope: !25, inlinedAt: !94)
!145 = distinct !{!145, !92, !146}
!146 = !DILocation(line: 57, column: 5, scope: !78)
!147 = !DILocation(line: 35, column: 19, scope: !36, inlinedAt: !94)
!148 = !DILocation(line: 0, scope: !36, inlinedAt: !94)
!149 = !DILocation(line: 36, column: 18, scope: !36, inlinedAt: !94)
!150 = !DILocation(line: 36, column: 16, scope: !36, inlinedAt: !94)
!151 = !DILocation(line: 37, column: 22, scope: !36, inlinedAt: !94)
!152 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 60, type: !153, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !157)
!153 = !DISubroutineType(types: !154)
!154 = !{!7, !7, !155}
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64)
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!157 = !{!158, !159, !160, !161, !162}
!158 = !DILocalVariable(name: "argc", arg: 1, scope: !152, file: !10, line: 60, type: !7)
!159 = !DILocalVariable(name: "argv", arg: 2, scope: !152, file: !10, line: 60, type: !155)
!160 = !DILocalVariable(name: "n", scope: !152, file: !10, line: 65, type: !7)
!161 = !DILocalVariable(name: "data", scope: !152, file: !10, line: 67, type: !6)
!162 = !DILocalVariable(name: "i", scope: !163, file: !10, line: 70, type: !7)
!163 = distinct !DILexicalBlock(scope: !152, file: !10, line: 70, column: 5)
!164 = !DILocation(line: 0, scope: !152)
!165 = !DILocation(line: 61, column: 14, scope: !166)
!166 = distinct !DILexicalBlock(scope: !152, file: !10, line: 61, column: 9)
!167 = !DILocation(line: 61, column: 9, scope: !152)
!168 = !DILocation(line: 65, column: 18, scope: !152)
!169 = !DILocation(line: 67, column: 31, scope: !152)
!170 = !DILocation(line: 67, column: 48, scope: !152)
!171 = !DILocation(line: 67, column: 24, scope: !152)
!172 = !DILocation(line: 67, column: 17, scope: !152)
!173 = !DILocation(line: 68, column: 10, scope: !174)
!174 = distinct !DILexicalBlock(scope: !152, file: !10, line: 68, column: 9)
!175 = !DILocation(line: 68, column: 9, scope: !152)
!176 = !DILocation(line: 0, scope: !163)
!177 = !DILocation(line: 70, column: 23, scope: !178)
!178 = distinct !DILexicalBlock(scope: !163, file: !10, line: 70, column: 5)
!179 = !DILocation(line: 70, column: 5, scope: !163)
!180 = !DILocation(line: 74, column: 5, scope: !152)
!181 = !DILocation(line: 76, column: 14, scope: !152)
!182 = !DILocation(line: 76, column: 12, scope: !152)
!183 = !DILocation(line: 78, column: 5, scope: !152)
!184 = !DILocation(line: 80, column: 5, scope: !152)
!185 = !DILocation(line: 81, column: 5, scope: !152)
!186 = !DILocation(line: 71, column: 31, scope: !187)
!187 = distinct !DILexicalBlock(scope: !178, file: !10, line: 70, column: 33)
!188 = !DILocation(line: 71, column: 24, scope: !187)
!189 = !{!190, !190, i64 0}
!190 = !{!"any pointer", !49, i64 0}
!191 = !DILocation(line: 71, column: 19, scope: !187)
!192 = !DILocation(line: 71, column: 9, scope: !187)
!193 = !DILocation(line: 71, column: 17, scope: !187)
!194 = distinct !{!194, !179, !195}
!195 = !DILocation(line: 72, column: 5, scope: !163)
!196 = !DILocation(line: 82, column: 1, scope: !152)

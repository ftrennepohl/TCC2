; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32, %struct.Pair* }

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @hash(i32 %x, i32 %size) local_unnamed_addr #0 !dbg !30 {
entry:
  call void @llvm.dbg.value(metadata i32 %x, metadata !34, metadata !DIExpression()), !dbg !36
  call void @llvm.dbg.value(metadata i32 %size, metadata !35, metadata !DIExpression()), !dbg !36
  %cmp = icmp slt i32 %x, 0, !dbg !37
  %mul = mul i32 %x, -31, !dbg !39
  %spec.select = select i1 %cmp, i32 %mul, i32 %x, !dbg !40
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !34, metadata !DIExpression()), !dbg !36
  %rem = srem i32 %spec.select, %size, !dbg !41
  ret i32 %rem, !dbg !42
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @insert(%struct.Pair** nocapture %table, i32 %size, i32 %sum) local_unnamed_addr #1 !dbg !43 {
entry:
  call void @llvm.dbg.value(metadata %struct.Pair** %table, metadata !47, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %size, metadata !48, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %sum, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %sum, metadata !34, metadata !DIExpression()), !dbg !54
  call void @llvm.dbg.value(metadata i32 %size, metadata !35, metadata !DIExpression()), !dbg !54
  %cmp.i = icmp slt i32 %sum, 0, !dbg !56
  %mul.i = mul i32 %sum, -31, !dbg !57
  %spec.select.i = select i1 %cmp.i, i32 %mul.i, i32 %sum, !dbg !58
  call void @llvm.dbg.value(metadata i32 %spec.select.i, metadata !34, metadata !DIExpression()), !dbg !54
  %rem.i = srem i32 %spec.select.i, %size, !dbg !59
  call void @llvm.dbg.value(metadata i32 %rem.i, metadata !50, metadata !DIExpression()), !dbg !53
  %idxprom = sext i32 %rem.i to i64, !dbg !60
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %table, i64 %idxprom, !dbg !60
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !51, metadata !DIExpression()), !dbg !53
  %node.026 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !53, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %node.026, metadata !51, metadata !DIExpression()), !dbg !53
  %tobool27 = icmp eq %struct.Pair* %node.026, null, !dbg !65
  %0 = ptrtoint %struct.Pair* %node.026 to i64, !dbg !65
  br i1 %tobool27, label %while.end, label %while.body, !dbg !65

while.body:                                       ; preds = %entry, %if.end
  %node.028 = phi %struct.Pair* [ %node.0, %if.end ], [ %node.026, %entry ]
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028, i64 0, i32 0, !dbg !66
  %1 = load i32, i32* %sum1, align 8, !dbg !66, !tbaa !69
  %cmp = icmp eq i32 %1, %sum, !dbg !72
  br i1 %cmp, label %if.then, label %if.end, !dbg !73

if.then:                                          ; preds = %while.body
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028, i64 0, i32 1, !dbg !74
  %2 = load i32, i32* %count, align 4, !dbg !76, !tbaa !77
  %inc = add nsw i32 %2, 1, !dbg !76
  store i32 %inc, i32* %count, align 4, !dbg !76, !tbaa !77
  br label %cleanup, !dbg !78

if.end:                                           ; preds = %while.body
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028, i64 0, i32 2, !dbg !79
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !51, metadata !DIExpression()), !dbg !53
  %node.0 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !53, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %node.0, metadata !51, metadata !DIExpression()), !dbg !53
  %tobool = icmp eq %struct.Pair* %node.0, null, !dbg !65
  br i1 %tobool, label %while.end, label %while.body, !dbg !65, !llvm.loop !80

while.end:                                        ; preds = %if.end, %entry
  %call2 = tail call dereferenceable_or_null(16) i8* @malloc(i64 16), !dbg !82
  call void @llvm.dbg.value(metadata i8* %call2, metadata !52, metadata !DIExpression()), !dbg !53
  %sum3 = bitcast i8* %call2 to i32*, !dbg !83
  store i32 %sum, i32* %sum3, align 8, !dbg !84, !tbaa !69
  %count4 = getelementptr inbounds i8, i8* %call2, i64 4, !dbg !85
  %3 = bitcast i8* %count4 to i32*, !dbg !85
  store i32 1, i32* %3, align 4, !dbg !86, !tbaa !77
  %next7 = getelementptr inbounds i8, i8* %call2, i64 8, !dbg !87
  %4 = bitcast i8* %next7 to i64*, !dbg !88
  store i64 %0, i64* %4, align 8, !dbg !88, !tbaa !89
  %5 = bitcast %struct.Pair** %arrayidx to i8**, !dbg !90
  store i8* %call2, i8** %5, align 8, !dbg !90, !tbaa !61
  br label %cleanup, !dbg !91

cleanup:                                          ; preds = %while.end, %if.then
  ret void, !dbg !91
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #2

; Function Attrs: norecurse nounwind readonly uwtable
define dso_local i32 @get(%struct.Pair** nocapture readonly %table, i32 %size, i32 %sum) local_unnamed_addr #3 !dbg !92 {
entry:
  call void @llvm.dbg.value(metadata %struct.Pair** %table, metadata !96, metadata !DIExpression()), !dbg !101
  call void @llvm.dbg.value(metadata i32 %size, metadata !97, metadata !DIExpression()), !dbg !101
  call void @llvm.dbg.value(metadata i32 %sum, metadata !98, metadata !DIExpression()), !dbg !101
  call void @llvm.dbg.value(metadata i32 %sum, metadata !34, metadata !DIExpression()), !dbg !102
  call void @llvm.dbg.value(metadata i32 %size, metadata !35, metadata !DIExpression()), !dbg !102
  %cmp.i = icmp slt i32 %sum, 0, !dbg !104
  %mul.i = mul i32 %sum, -31, !dbg !105
  %spec.select.i = select i1 %cmp.i, i32 %mul.i, i32 %sum, !dbg !106
  call void @llvm.dbg.value(metadata i32 %spec.select.i, metadata !34, metadata !DIExpression()), !dbg !102
  %rem.i = srem i32 %spec.select.i, %size, !dbg !107
  call void @llvm.dbg.value(metadata i32 %rem.i, metadata !99, metadata !DIExpression()), !dbg !101
  %idxprom = sext i32 %rem.i to i64, !dbg !108
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %table, i64 %idxprom, !dbg !108
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !100, metadata !DIExpression()), !dbg !101
  %node.09 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !101, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %node.09, metadata !100, metadata !DIExpression()), !dbg !101
  %tobool10 = icmp eq %struct.Pair* %node.09, null, !dbg !109
  br i1 %tobool10, label %cleanup, label %while.body, !dbg !109

while.body:                                       ; preds = %entry, %if.end
  %node.011 = phi %struct.Pair* [ %node.0, %if.end ], [ %node.09, %entry ]
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011, i64 0, i32 0, !dbg !110
  %0 = load i32, i32* %sum1, align 8, !dbg !110, !tbaa !69
  %cmp = icmp eq i32 %0, %sum, !dbg !113
  br i1 %cmp, label %if.then, label %if.end, !dbg !114

if.then:                                          ; preds = %while.body
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011, i64 0, i32 1, !dbg !115
  %1 = load i32, i32* %count, align 4, !dbg !115, !tbaa !77
  br label %cleanup, !dbg !117

if.end:                                           ; preds = %while.body
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011, i64 0, i32 2, !dbg !118
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !100, metadata !DIExpression()), !dbg !101
  %node.0 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !101, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %node.0, metadata !100, metadata !DIExpression()), !dbg !101
  %tobool = icmp eq %struct.Pair* %node.0, null, !dbg !109
  br i1 %tobool, label %cleanup, label %while.body, !dbg !109, !llvm.loop !119

cleanup:                                          ; preds = %if.end, %entry, %if.then
  %retval.0 = phi i32 [ %1, %if.then ], [ 0, %entry ], [ 0, %if.end ], !dbg !101
  ret i32 %retval.0, !dbg !121
}

; Function Attrs: nounwind uwtable
define dso_local void @free_table(%struct.Pair** nocapture %table, i32 %size) local_unnamed_addr #4 !dbg !122 {
entry:
  call void @llvm.dbg.value(metadata %struct.Pair** %table, metadata !126, metadata !DIExpression()), !dbg !135
  call void @llvm.dbg.value(metadata i32 %size, metadata !127, metadata !DIExpression()), !dbg !135
  call void @llvm.dbg.value(metadata i32 0, metadata !128, metadata !DIExpression()), !dbg !136
  %cmp11 = icmp sgt i32 %size, 0, !dbg !137
  br i1 %cmp11, label %for.body.preheader, label %for.cond.cleanup, !dbg !138

for.body.preheader:                               ; preds = %entry
  %wide.trip.count = zext i32 %size to i64, !dbg !137
  br label %for.body, !dbg !138

for.cond.cleanup:                                 ; preds = %while.end, %entry
  %0 = bitcast %struct.Pair** %table to i8*, !dbg !139
  tail call void @free(i8* %0), !dbg !140
  ret void, !dbg !141

for.body:                                         ; preds = %while.end, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %while.end ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !128, metadata !DIExpression()), !dbg !136
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %table, i64 %indvars.iv, !dbg !142
  %1 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !142, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %1, metadata !130, metadata !DIExpression()), !dbg !143
  %tobool9 = icmp eq %struct.Pair* %1, null, !dbg !144
  br i1 %tobool9, label %while.end, label %while.body, !dbg !144

while.body:                                       ; preds = %for.body, %while.body
  %node.010 = phi %struct.Pair* [ %2, %while.body ], [ %1, %for.body ]
  call void @llvm.dbg.value(metadata %struct.Pair* %node.010, metadata !130, metadata !DIExpression()), !dbg !143
  call void @llvm.dbg.value(metadata %struct.Pair* %node.010, metadata !133, metadata !DIExpression()), !dbg !145
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %node.010, i64 0, i32 2, !dbg !146
  %2 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !146, !tbaa !89
  call void @llvm.dbg.value(metadata %struct.Pair* %2, metadata !130, metadata !DIExpression()), !dbg !143
  %3 = bitcast %struct.Pair* %node.010 to i8*, !dbg !147
  tail call void @free(i8* %3), !dbg !148
  %tobool = icmp eq %struct.Pair* %2, null, !dbg !144
  br i1 %tobool, label %while.end, label %while.body, !dbg !144, !llvm.loop !149

while.end:                                        ; preds = %while.body, %for.body
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !151
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !128, metadata !DIExpression()), !dbg !136
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !137
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !138, !llvm.loop !152
}

; Function Attrs: nounwind
declare !dbg !14 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #4 !dbg !154 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !160, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.value(metadata i8** %argv, metadata !161, metadata !DIExpression()), !dbg !175
  %cmp = icmp slt i32 %argc, 2, !dbg !176
  br i1 %cmp, label %return, label %if.end, !dbg !178

if.end:                                           ; preds = %entry
  call void @llvm.dbg.value(metadata i32 %argc, metadata !162, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !175
  call void @llvm.dbg.value(metadata i32 0, metadata !163, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.value(metadata i32 0, metadata !164, metadata !DIExpression()), !dbg !175
  %sub = shl nuw i32 %argc, 1, !dbg !179
  %mul = add i32 %sub, -2, !dbg !179
  %add = or i32 %mul, 1, !dbg !180
  call void @llvm.dbg.value(metadata i32 %add, metadata !165, metadata !DIExpression()), !dbg !175
  %conv = sext i32 %add to i64, !dbg !181
  %mul1 = shl nsw i64 %conv, 3, !dbg !182
  %call = tail call i8* @malloc(i64 %mul1), !dbg !183
  %0 = bitcast i8* %call to %struct.Pair**, !dbg !184
  call void @llvm.dbg.value(metadata %struct.Pair** %0, metadata !166, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.value(metadata i32 0, metadata !167, metadata !DIExpression()), !dbg !185
  %cmp297 = icmp sgt i32 %add, 0, !dbg !186
  br i1 %cmp297, label %for.cond.cleanup, label %while.body.i.preheader, !dbg !188

for.cond.cleanup:                                 ; preds = %if.end
  %1 = zext i32 %mul to i64, !dbg !188
  %2 = shl nuw nsw i64 %1, 3, !dbg !188
  %3 = or i64 %2, 8, !dbg !188
  call void @llvm.memset.p0i8.i64(i8* nonnull align 8 dereferenceable(1) %call, i8 0, i64 %3, i1 false), !dbg !189
  call void @llvm.dbg.value(metadata i32 undef, metadata !167, metadata !DIExpression()), !dbg !185
  %node.026.i.pre = load %struct.Pair*, %struct.Pair** %0, align 8, !dbg !191, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair** %0, metadata !47, metadata !DIExpression()) #10, !dbg !191
  call void @llvm.dbg.value(metadata i32 %add, metadata !48, metadata !DIExpression()) #10, !dbg !191
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()) #10, !dbg !191
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()) #10, !dbg !193
  call void @llvm.dbg.value(metadata i32 %add, metadata !35, metadata !DIExpression()) #10, !dbg !193
  call void @llvm.dbg.value(metadata i32 0, metadata !34, metadata !DIExpression()) #10, !dbg !193
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()) #10, !dbg !191
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !51, metadata !DIExpression()) #10, !dbg !191
  call void @llvm.dbg.value(metadata %struct.Pair* %node.026.i.pre, metadata !51, metadata !DIExpression()) #10, !dbg !191
  %tobool27.i = icmp eq %struct.Pair* %node.026.i.pre, null, !dbg !195
  %4 = ptrtoint %struct.Pair* %node.026.i.pre to i64, !dbg !195
  br i1 %tobool27.i, label %while.end.i, label %while.body.i.preheader, !dbg !195

while.body.i.preheader:                           ; preds = %if.end, %for.cond.cleanup
  %5 = phi i64 [ %4, %for.cond.cleanup ], [ undef, %if.end ]
  %node.026.i109 = phi %struct.Pair* [ %node.026.i.pre, %for.cond.cleanup ], [ undef, %if.end ]
  br label %while.body.i, !dbg !195

while.body.i:                                     ; preds = %while.body.i.preheader, %if.end.i
  %node.028.i = phi %struct.Pair* [ %node.0.i, %if.end.i ], [ %node.026.i109, %while.body.i.preheader ]
  %sum1.i = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028.i, i64 0, i32 0, !dbg !196
  %6 = load i32, i32* %sum1.i, align 8, !dbg !196, !tbaa !69
  %cmp.i = icmp eq i32 %6, 0, !dbg !197
  br i1 %cmp.i, label %if.then.i, label %if.end.i, !dbg !198

if.then.i:                                        ; preds = %while.body.i
  %count.i = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028.i, i64 0, i32 1, !dbg !199
  %7 = load i32, i32* %count.i, align 4, !dbg !200, !tbaa !77
  %inc.i = add nsw i32 %7, 1, !dbg !200
  store i32 %inc.i, i32* %count.i, align 4, !dbg !200, !tbaa !77
  br label %insert.exit, !dbg !201

if.end.i:                                         ; preds = %while.body.i
  %next.i = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028.i, i64 0, i32 2, !dbg !202
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !51, metadata !DIExpression()) #10, !dbg !191
  %node.0.i = load %struct.Pair*, %struct.Pair** %next.i, align 8, !dbg !191, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %node.0.i, metadata !51, metadata !DIExpression()) #10, !dbg !191
  %tobool.i = icmp eq %struct.Pair* %node.0.i, null, !dbg !195
  br i1 %tobool.i, label %while.end.i, label %while.body.i, !dbg !195, !llvm.loop !203

while.end.i:                                      ; preds = %if.end.i, %for.cond.cleanup
  %8 = phi i64 [ %4, %for.cond.cleanup ], [ %5, %if.end.i ]
  %call2.i = tail call dereferenceable_or_null(16) i8* @malloc(i64 16) #10, !dbg !205
  call void @llvm.dbg.value(metadata i8* %call2.i, metadata !52, metadata !DIExpression()) #10, !dbg !191
  %sum3.i = bitcast i8* %call2.i to i32*, !dbg !206
  store i32 0, i32* %sum3.i, align 8, !dbg !207, !tbaa !69
  %count4.i = getelementptr inbounds i8, i8* %call2.i, i64 4, !dbg !208
  %9 = bitcast i8* %count4.i to i32*, !dbg !208
  store i32 1, i32* %9, align 4, !dbg !209, !tbaa !77
  %next7.i = getelementptr inbounds i8, i8* %call2.i, i64 8, !dbg !210
  %10 = bitcast i8* %next7.i to i64*, !dbg !211
  store i64 %8, i64* %10, align 8, !dbg !211, !tbaa !89
  %11 = bitcast i8* %call to i8**, !dbg !212
  store i8* %call2.i, i8** %11, align 8, !dbg !212, !tbaa !61
  br label %insert.exit, !dbg !213

insert.exit:                                      ; preds = %if.then.i, %while.end.i
  call void @llvm.dbg.value(metadata i32 1, metadata !169, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.value(metadata i32 0, metadata !163, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.value(metadata i32 0, metadata !164, metadata !DIExpression()), !dbg !175
  %cmp693 = icmp sgt i32 %argc, 1, !dbg !215
  br i1 %cmp693, label %for.body9.preheader, label %for.cond.cleanup8, !dbg !216

for.body9.preheader:                              ; preds = %insert.exit
  %wide.trip.count = zext i32 %argc to i64, !dbg !215
  br label %for.body9, !dbg !216

for.cond.cleanup8:                                ; preds = %insert.exit85, %insert.exit
  %total.0.lcssa = phi i32 [ 0, %insert.exit ], [ %add1588, %insert.exit85 ], !dbg !175
  call void @llvm.dbg.value(metadata i32 %total.0.lcssa, metadata !164, metadata !DIExpression()), !dbg !175
  store i32 %total.0.lcssa, i32* @result, align 4, !dbg !217, !tbaa !218
  call void @llvm.dbg.value(metadata %struct.Pair** %0, metadata !126, metadata !DIExpression()) #10, !dbg !219
  call void @llvm.dbg.value(metadata i32 %add, metadata !127, metadata !DIExpression()) #10, !dbg !219
  call void @llvm.dbg.value(metadata i32 0, metadata !128, metadata !DIExpression()) #10, !dbg !221
  br i1 %cmp297, label %for.body.preheader.i, label %free_table.exit, !dbg !222

for.body.preheader.i:                             ; preds = %for.cond.cleanup8
  %wide.trip.count.i = zext i32 %add to i64, !dbg !223
  br label %for.body.i, !dbg !222

for.body.i:                                       ; preds = %while.end.i50, %for.body.preheader.i
  %indvars.iv.i = phi i64 [ 0, %for.body.preheader.i ], [ %indvars.iv.next.i, %while.end.i50 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.i, metadata !128, metadata !DIExpression()) #10, !dbg !221
  %arrayidx.i = getelementptr inbounds %struct.Pair*, %struct.Pair** %0, i64 %indvars.iv.i, !dbg !224
  %12 = load %struct.Pair*, %struct.Pair** %arrayidx.i, align 8, !dbg !224, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %12, metadata !130, metadata !DIExpression()) #10, !dbg !225
  %tobool9.i = icmp eq %struct.Pair* %12, null, !dbg !226
  br i1 %tobool9.i, label %while.end.i50, label %while.body.i49, !dbg !226

while.body.i49:                                   ; preds = %for.body.i, %while.body.i49
  %node.010.i = phi %struct.Pair* [ %13, %while.body.i49 ], [ %12, %for.body.i ]
  call void @llvm.dbg.value(metadata %struct.Pair* %node.010.i, metadata !130, metadata !DIExpression()) #10, !dbg !225
  call void @llvm.dbg.value(metadata %struct.Pair* %node.010.i, metadata !133, metadata !DIExpression()) #10, !dbg !227
  %next.i47 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.010.i, i64 0, i32 2, !dbg !228
  %13 = load %struct.Pair*, %struct.Pair** %next.i47, align 8, !dbg !228, !tbaa !89
  call void @llvm.dbg.value(metadata %struct.Pair* %13, metadata !130, metadata !DIExpression()) #10, !dbg !225
  %14 = bitcast %struct.Pair* %node.010.i to i8*, !dbg !229
  tail call void @free(i8* %14) #10, !dbg !230
  %tobool.i48 = icmp eq %struct.Pair* %13, null, !dbg !226
  br i1 %tobool.i48, label %while.end.i50, label %while.body.i49, !dbg !226, !llvm.loop !231

while.end.i50:                                    ; preds = %while.body.i49, %for.body.i
  %indvars.iv.next.i = add nuw nsw i64 %indvars.iv.i, 1, !dbg !233
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.i, metadata !128, metadata !DIExpression()) #10, !dbg !221
  %exitcond.i = icmp eq i64 %indvars.iv.next.i, %wide.trip.count.i, !dbg !223
  br i1 %exitcond.i, label %free_table.exit, label %for.body.i, !dbg !222, !llvm.loop !234

free_table.exit:                                  ; preds = %while.end.i50, %for.cond.cleanup8
  tail call void @free(i8* %call) #10, !dbg !236
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !237
  br label %return

for.body9:                                        ; preds = %insert.exit85, %for.body9.preheader
  %indvars.iv = phi i64 [ 1, %for.body9.preheader ], [ %indvars.iv.next, %insert.exit85 ]
  %prefix_sum.096 = phi i32 [ 0, %for.body9.preheader ], [ %add13, %insert.exit85 ]
  %total.094 = phi i32 [ 0, %for.body9.preheader ], [ %add1588, %insert.exit85 ]
  call void @llvm.dbg.value(metadata i32 %prefix_sum.096, metadata !163, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !169, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.value(metadata i32 %total.094, metadata !164, metadata !DIExpression()), !dbg !175
  %arrayidx11 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !238
  %15 = load i8*, i8** %arrayidx11, align 8, !dbg !238, !tbaa !61
  %call12 = tail call i32 @atoi(i8* %15), !dbg !239
  call void @llvm.dbg.value(metadata i32 %call12, metadata !171, metadata !DIExpression()), !dbg !240
  %add13 = add nsw i32 %call12, %prefix_sum.096, !dbg !241
  call void @llvm.dbg.value(metadata i32 %add13, metadata !163, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.value(metadata %struct.Pair** %0, metadata !96, metadata !DIExpression()), !dbg !242
  call void @llvm.dbg.value(metadata i32 %add, metadata !97, metadata !DIExpression()), !dbg !242
  call void @llvm.dbg.value(metadata i32 %add13, metadata !98, metadata !DIExpression()), !dbg !242
  call void @llvm.dbg.value(metadata i32 %add13, metadata !34, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.value(metadata i32 %add, metadata !35, metadata !DIExpression()), !dbg !244
  %cmp.i.i = icmp slt i32 %add13, 0, !dbg !246
  %mul.i.i = mul i32 %add13, -31, !dbg !247
  %spec.select.i.i = select i1 %cmp.i.i, i32 %mul.i.i, i32 %add13, !dbg !248
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i, metadata !34, metadata !DIExpression()), !dbg !244
  %rem.i.i = srem i32 %spec.select.i.i, %add, !dbg !249
  call void @llvm.dbg.value(metadata i32 %rem.i.i, metadata !99, metadata !DIExpression()), !dbg !242
  %idxprom.i = sext i32 %rem.i.i to i64, !dbg !250
  %arrayidx.i51 = getelementptr inbounds %struct.Pair*, %struct.Pair** %0, i64 %idxprom.i, !dbg !250
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !100, metadata !DIExpression()), !dbg !242
  %node.09.i = load %struct.Pair*, %struct.Pair** %arrayidx.i51, align 8, !dbg !242, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %node.09.i, metadata !100, metadata !DIExpression()), !dbg !242
  %tobool10.i = icmp eq %struct.Pair* %node.09.i, null, !dbg !251
  br i1 %tobool10.i, label %while.end.i84, label %while.body.i54, !dbg !251

while.body.i54:                                   ; preds = %for.body9, %if.end.i60
  %node.011.i = phi %struct.Pair* [ %node.0.i58, %if.end.i60 ], [ %node.09.i, %for.body9 ]
  %sum1.i52 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011.i, i64 0, i32 0, !dbg !252
  %16 = load i32, i32* %sum1.i52, align 8, !dbg !252, !tbaa !69
  %cmp.i53 = icmp eq i32 %16, %add13, !dbg !253
  br i1 %cmp.i53, label %if.then.i56, label %if.end.i60, !dbg !254

if.then.i56:                                      ; preds = %while.body.i54
  %count.i55 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011.i, i64 0, i32 1, !dbg !255
  %17 = load i32, i32* %count.i55, align 4, !dbg !255, !tbaa !77
  br label %while.body.i72.preheader, !dbg !256

if.end.i60:                                       ; preds = %while.body.i54
  %next.i57 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.011.i, i64 0, i32 2, !dbg !257
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !100, metadata !DIExpression()), !dbg !242
  %node.0.i58 = load %struct.Pair*, %struct.Pair** %next.i57, align 8, !dbg !242, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %node.0.i58, metadata !100, metadata !DIExpression()), !dbg !242
  %tobool.i59 = icmp eq %struct.Pair* %node.0.i58, null, !dbg !251
  br i1 %tobool.i59, label %while.body.i72.preheader, label %while.body.i54, !dbg !251, !llvm.loop !258

while.body.i72.preheader:                         ; preds = %if.end.i60, %if.then.i56
  %retval.0.i = phi i32 [ %17, %if.then.i56 ], [ 0, %if.end.i60 ], !dbg !242
  call void @llvm.dbg.value(metadata i32 %retval.0.i, metadata !174, metadata !DIExpression()), !dbg !240
  %add15 = add nsw i32 %retval.0.i, %total.094, !dbg !260
  call void @llvm.dbg.value(metadata i32 %add15, metadata !164, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.value(metadata %struct.Pair** %0, metadata !47, metadata !DIExpression()) #10, !dbg !261
  call void @llvm.dbg.value(metadata i32 %add, metadata !48, metadata !DIExpression()) #10, !dbg !261
  call void @llvm.dbg.value(metadata i32 %add13, metadata !49, metadata !DIExpression()) #10, !dbg !261
  call void @llvm.dbg.value(metadata i32 %add13, metadata !34, metadata !DIExpression()) #10, !dbg !263
  call void @llvm.dbg.value(metadata i32 %add, metadata !35, metadata !DIExpression()) #10, !dbg !263
  call void @llvm.dbg.value(metadata i32 %spec.select.i.i, metadata !34, metadata !DIExpression()) #10, !dbg !263
  call void @llvm.dbg.value(metadata i32 %rem.i.i, metadata !50, metadata !DIExpression()) #10, !dbg !261
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !51, metadata !DIExpression()) #10, !dbg !261
  call void @llvm.dbg.value(metadata %struct.Pair* %node.09.i, metadata !51, metadata !DIExpression()) #10, !dbg !261
  %18 = ptrtoint %struct.Pair* %node.09.i to i64, !dbg !265
  br label %while.body.i72, !dbg !265

while.body.i72:                                   ; preds = %while.body.i72.preheader, %if.end.i79
  %node.028.i69 = phi %struct.Pair* [ %node.0.i77, %if.end.i79 ], [ %node.09.i, %while.body.i72.preheader ]
  %sum1.i70 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028.i69, i64 0, i32 0, !dbg !266
  %19 = load i32, i32* %sum1.i70, align 8, !dbg !266, !tbaa !69
  %cmp.i71 = icmp eq i32 %19, %add13, !dbg !267
  br i1 %cmp.i71, label %if.then.i75, label %if.end.i79, !dbg !268

if.then.i75:                                      ; preds = %while.body.i72
  %count.i73 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028.i69, i64 0, i32 1, !dbg !269
  %20 = load i32, i32* %count.i73, align 4, !dbg !270, !tbaa !77
  %inc.i74 = add nsw i32 %20, 1, !dbg !270
  store i32 %inc.i74, i32* %count.i73, align 4, !dbg !270, !tbaa !77
  br label %insert.exit85, !dbg !271

if.end.i79:                                       ; preds = %while.body.i72
  %next.i76 = getelementptr inbounds %struct.Pair, %struct.Pair* %node.028.i69, i64 0, i32 2, !dbg !272
  call void @llvm.dbg.value(metadata %struct.Pair* undef, metadata !51, metadata !DIExpression()) #10, !dbg !261
  %node.0.i77 = load %struct.Pair*, %struct.Pair** %next.i76, align 8, !dbg !261, !tbaa !61
  call void @llvm.dbg.value(metadata %struct.Pair* %node.0.i77, metadata !51, metadata !DIExpression()) #10, !dbg !261
  %tobool.i78 = icmp eq %struct.Pair* %node.0.i77, null, !dbg !265
  br i1 %tobool.i78, label %while.end.i84, label %while.body.i72, !dbg !265, !llvm.loop !273

while.end.i84:                                    ; preds = %if.end.i79, %for.body9
  %21 = phi i64 [ 0, %for.body9 ], [ %18, %if.end.i79 ]
  %add1589 = phi i32 [ %total.094, %for.body9 ], [ %add15, %if.end.i79 ]
  %call2.i80 = tail call dereferenceable_or_null(16) i8* @malloc(i64 16) #10, !dbg !275
  call void @llvm.dbg.value(metadata i8* %call2.i80, metadata !52, metadata !DIExpression()) #10, !dbg !261
  %sum3.i81 = bitcast i8* %call2.i80 to i32*, !dbg !276
  store i32 %add13, i32* %sum3.i81, align 8, !dbg !277, !tbaa !69
  %count4.i82 = getelementptr inbounds i8, i8* %call2.i80, i64 4, !dbg !278
  %22 = bitcast i8* %count4.i82 to i32*, !dbg !278
  store i32 1, i32* %22, align 4, !dbg !279, !tbaa !77
  %next7.i83 = getelementptr inbounds i8, i8* %call2.i80, i64 8, !dbg !280
  %23 = bitcast i8* %next7.i83 to i64*, !dbg !281
  store i64 %21, i64* %23, align 8, !dbg !281, !tbaa !89
  %24 = bitcast %struct.Pair** %arrayidx.i51 to i8**, !dbg !282
  store i8* %call2.i80, i8** %24, align 8, !dbg !282, !tbaa !61
  br label %insert.exit85, !dbg !283

insert.exit85:                                    ; preds = %if.then.i75, %while.end.i84
  %add1588 = phi i32 [ %add15, %if.then.i75 ], [ %add1589, %while.end.i84 ]
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !284
  call void @llvm.dbg.value(metadata i32 %add13, metadata !163, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !169, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.value(metadata i32 %add1588, metadata !164, metadata !DIExpression()), !dbg !175
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !215
  br i1 %exitcond, label %for.cond.cleanup8, label %for.body9, !dbg !216, !llvm.loop !285

return:                                           ; preds = %entry, %free_table.exit
  %retval.0 = phi i32 [ 0, %free_table.exit ], [ 1, %entry ], !dbg !175
  ret i32 %retval.0, !dbg !287
}

; Function Attrs: nofree nounwind readonly
declare !dbg !19 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #6

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #7

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #8

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #9

attributes #0 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { norecurse nounwind readonly uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #7 = { nounwind readnone speculatable willreturn }
attributes #8 = { nofree nounwind }
attributes #9 = { argmemonly nounwind willreturn }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!26, !27, !28}
!llvm.ident = !{!29}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !25, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14, !18, !19}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact")
!9 = !{!10, !12, !13}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !7, file: !8, line: 30, baseType: !6, size: 64, offset: 64)
!14 = !DISubprogram(name: "free", scope: !8, file: !8, line: 25, type: !15, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!19 = !DISubprogram(name: "atoi", scope: !8, file: !8, line: 23, type: !20, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!20 = !DISubroutineType(types: !21)
!21 = !{!11, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!24 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!25 = !{!0}
!26 = !{i32 7, !"Dwarf Version", i32 4}
!27 = !{i32 2, !"Debug Info Version", i32 3}
!28 = !{i32 1, !"wchar_size", i32 4}
!29 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!30 = distinct !DISubprogram(name: "hash", scope: !8, file: !8, line: 34, type: !31, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !33)
!31 = !DISubroutineType(types: !32)
!32 = !{!11, !11, !11}
!33 = !{!34, !35}
!34 = !DILocalVariable(name: "x", arg: 1, scope: !30, file: !8, line: 34, type: !11)
!35 = !DILocalVariable(name: "size", arg: 2, scope: !30, file: !8, line: 34, type: !11)
!36 = !DILocation(line: 0, scope: !30)
!37 = !DILocation(line: 35, column: 11, scope: !38)
!38 = distinct !DILexicalBlock(scope: !30, file: !8, line: 35, column: 9)
!39 = !DILocation(line: 35, column: 23, scope: !38)
!40 = !DILocation(line: 35, column: 9, scope: !30)
!41 = !DILocation(line: 36, column: 14, scope: !30)
!42 = !DILocation(line: 36, column: 5, scope: !30)
!43 = distinct !DISubprogram(name: "insert", scope: !8, file: !8, line: 40, type: !44, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !46)
!44 = !DISubroutineType(types: !45)
!45 = !{null, !18, !11, !11}
!46 = !{!47, !48, !49, !50, !51, !52}
!47 = !DILocalVariable(name: "table", arg: 1, scope: !43, file: !8, line: 40, type: !18)
!48 = !DILocalVariable(name: "size", arg: 2, scope: !43, file: !8, line: 40, type: !11)
!49 = !DILocalVariable(name: "sum", arg: 3, scope: !43, file: !8, line: 40, type: !11)
!50 = !DILocalVariable(name: "h", scope: !43, file: !8, line: 41, type: !11)
!51 = !DILocalVariable(name: "node", scope: !43, file: !8, line: 42, type: !6)
!52 = !DILocalVariable(name: "new_node", scope: !43, file: !8, line: 50, type: !6)
!53 = !DILocation(line: 0, scope: !43)
!54 = !DILocation(line: 0, scope: !30, inlinedAt: !55)
!55 = distinct !DILocation(line: 41, column: 13, scope: !43)
!56 = !DILocation(line: 35, column: 11, scope: !38, inlinedAt: !55)
!57 = !DILocation(line: 35, column: 23, scope: !38, inlinedAt: !55)
!58 = !DILocation(line: 35, column: 9, scope: !30, inlinedAt: !55)
!59 = !DILocation(line: 36, column: 14, scope: !30, inlinedAt: !55)
!60 = !DILocation(line: 42, column: 25, scope: !43)
!61 = !{!62, !62, i64 0}
!62 = !{!"any pointer", !63, i64 0}
!63 = !{!"omnipotent char", !64, i64 0}
!64 = !{!"Simple C/C++ TBAA"}
!65 = !DILocation(line: 43, column: 5, scope: !43)
!66 = !DILocation(line: 44, column: 19, scope: !67)
!67 = distinct !DILexicalBlock(scope: !68, file: !8, line: 44, column: 13)
!68 = distinct !DILexicalBlock(scope: !43, file: !8, line: 43, column: 18)
!69 = !{!70, !71, i64 0}
!70 = !{!"Pair", !71, i64 0, !71, i64 4, !62, i64 8}
!71 = !{!"int", !63, i64 0}
!72 = !DILocation(line: 44, column: 23, scope: !67)
!73 = !DILocation(line: 44, column: 13, scope: !68)
!74 = !DILocation(line: 45, column: 19, scope: !75)
!75 = distinct !DILexicalBlock(scope: !67, file: !8, line: 44, column: 31)
!76 = !DILocation(line: 45, column: 24, scope: !75)
!77 = !{!70, !71, i64 4}
!78 = !DILocation(line: 46, column: 13, scope: !75)
!79 = !DILocation(line: 48, column: 22, scope: !68)
!80 = distinct !{!80, !65, !81}
!81 = !DILocation(line: 49, column: 5, scope: !43)
!82 = !DILocation(line: 50, column: 44, scope: !43)
!83 = !DILocation(line: 51, column: 15, scope: !43)
!84 = !DILocation(line: 51, column: 19, scope: !43)
!85 = !DILocation(line: 52, column: 15, scope: !43)
!86 = !DILocation(line: 52, column: 21, scope: !43)
!87 = !DILocation(line: 53, column: 15, scope: !43)
!88 = !DILocation(line: 53, column: 20, scope: !43)
!89 = !{!70, !62, i64 8}
!90 = !DILocation(line: 54, column: 14, scope: !43)
!91 = !DILocation(line: 55, column: 1, scope: !43)
!92 = distinct !DISubprogram(name: "get", scope: !8, file: !8, line: 58, type: !93, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !95)
!93 = !DISubroutineType(types: !94)
!94 = !{!11, !18, !11, !11}
!95 = !{!96, !97, !98, !99, !100}
!96 = !DILocalVariable(name: "table", arg: 1, scope: !92, file: !8, line: 58, type: !18)
!97 = !DILocalVariable(name: "size", arg: 2, scope: !92, file: !8, line: 58, type: !11)
!98 = !DILocalVariable(name: "sum", arg: 3, scope: !92, file: !8, line: 58, type: !11)
!99 = !DILocalVariable(name: "h", scope: !92, file: !8, line: 59, type: !11)
!100 = !DILocalVariable(name: "node", scope: !92, file: !8, line: 60, type: !6)
!101 = !DILocation(line: 0, scope: !92)
!102 = !DILocation(line: 0, scope: !30, inlinedAt: !103)
!103 = distinct !DILocation(line: 59, column: 13, scope: !92)
!104 = !DILocation(line: 35, column: 11, scope: !38, inlinedAt: !103)
!105 = !DILocation(line: 35, column: 23, scope: !38, inlinedAt: !103)
!106 = !DILocation(line: 35, column: 9, scope: !30, inlinedAt: !103)
!107 = !DILocation(line: 36, column: 14, scope: !30, inlinedAt: !103)
!108 = !DILocation(line: 60, column: 25, scope: !92)
!109 = !DILocation(line: 61, column: 5, scope: !92)
!110 = !DILocation(line: 62, column: 19, scope: !111)
!111 = distinct !DILexicalBlock(scope: !112, file: !8, line: 62, column: 13)
!112 = distinct !DILexicalBlock(scope: !92, file: !8, line: 61, column: 18)
!113 = !DILocation(line: 62, column: 23, scope: !111)
!114 = !DILocation(line: 62, column: 13, scope: !112)
!115 = !DILocation(line: 63, column: 26, scope: !116)
!116 = distinct !DILexicalBlock(scope: !111, file: !8, line: 62, column: 31)
!117 = !DILocation(line: 63, column: 13, scope: !116)
!118 = !DILocation(line: 65, column: 22, scope: !112)
!119 = distinct !{!119, !109, !120}
!120 = !DILocation(line: 66, column: 5, scope: !92)
!121 = !DILocation(line: 68, column: 1, scope: !92)
!122 = distinct !DISubprogram(name: "free_table", scope: !8, file: !8, line: 71, type: !123, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !125)
!123 = !DISubroutineType(types: !124)
!124 = !{null, !18, !11}
!125 = !{!126, !127, !128, !130, !133}
!126 = !DILocalVariable(name: "table", arg: 1, scope: !122, file: !8, line: 71, type: !18)
!127 = !DILocalVariable(name: "size", arg: 2, scope: !122, file: !8, line: 71, type: !11)
!128 = !DILocalVariable(name: "i", scope: !129, file: !8, line: 72, type: !11)
!129 = distinct !DILexicalBlock(scope: !122, file: !8, line: 72, column: 5)
!130 = !DILocalVariable(name: "node", scope: !131, file: !8, line: 73, type: !6)
!131 = distinct !DILexicalBlock(scope: !132, file: !8, line: 72, column: 36)
!132 = distinct !DILexicalBlock(scope: !129, file: !8, line: 72, column: 5)
!133 = !DILocalVariable(name: "tmp", scope: !134, file: !8, line: 75, type: !6)
!134 = distinct !DILexicalBlock(scope: !131, file: !8, line: 74, column: 22)
!135 = !DILocation(line: 0, scope: !122)
!136 = !DILocation(line: 0, scope: !129)
!137 = !DILocation(line: 72, column: 23, scope: !132)
!138 = !DILocation(line: 72, column: 5, scope: !129)
!139 = !DILocation(line: 80, column: 10, scope: !122)
!140 = !DILocation(line: 80, column: 5, scope: !122)
!141 = !DILocation(line: 81, column: 1, scope: !122)
!142 = !DILocation(line: 73, column: 29, scope: !131)
!143 = !DILocation(line: 0, scope: !131)
!144 = !DILocation(line: 74, column: 9, scope: !131)
!145 = !DILocation(line: 0, scope: !134)
!146 = !DILocation(line: 76, column: 26, scope: !134)
!147 = !DILocation(line: 77, column: 18, scope: !134)
!148 = !DILocation(line: 77, column: 13, scope: !134)
!149 = distinct !{!149, !144, !150}
!150 = !DILocation(line: 78, column: 9, scope: !131)
!151 = !DILocation(line: 72, column: 32, scope: !132)
!152 = distinct !{!152, !138, !153}
!153 = !DILocation(line: 79, column: 5, scope: !129)
!154 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 83, type: !155, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !159)
!155 = !DISubroutineType(types: !156)
!156 = !{!11, !11, !157}
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 64)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!159 = !{!160, !161, !162, !163, !164, !165, !166, !167, !169, !171, !174}
!160 = !DILocalVariable(name: "argc", arg: 1, scope: !154, file: !8, line: 83, type: !11)
!161 = !DILocalVariable(name: "argv", arg: 2, scope: !154, file: !8, line: 83, type: !157)
!162 = !DILocalVariable(name: "n", scope: !154, file: !8, line: 88, type: !11)
!163 = !DILocalVariable(name: "prefix_sum", scope: !154, file: !8, line: 89, type: !11)
!164 = !DILocalVariable(name: "total", scope: !154, file: !8, line: 90, type: !11)
!165 = !DILocalVariable(name: "size", scope: !154, file: !8, line: 93, type: !11)
!166 = !DILocalVariable(name: "table", scope: !154, file: !8, line: 94, type: !18)
!167 = !DILocalVariable(name: "i", scope: !168, file: !8, line: 95, type: !11)
!168 = distinct !DILexicalBlock(scope: !154, file: !8, line: 95, column: 5)
!169 = !DILocalVariable(name: "i", scope: !170, file: !8, line: 102, type: !11)
!170 = distinct !DILexicalBlock(scope: !154, file: !8, line: 102, column: 5)
!171 = !DILocalVariable(name: "value", scope: !172, file: !8, line: 103, type: !11)
!172 = distinct !DILexicalBlock(scope: !173, file: !8, line: 102, column: 34)
!173 = distinct !DILexicalBlock(scope: !170, file: !8, line: 102, column: 5)
!174 = !DILocalVariable(name: "count", scope: !172, file: !8, line: 106, type: !11)
!175 = !DILocation(line: 0, scope: !154)
!176 = !DILocation(line: 84, column: 14, scope: !177)
!177 = distinct !DILexicalBlock(scope: !154, file: !8, line: 84, column: 9)
!178 = !DILocation(line: 84, column: 9, scope: !154)
!179 = !DILocation(line: 93, column: 18, scope: !154)
!180 = !DILocation(line: 93, column: 22, scope: !154)
!181 = !DILocation(line: 94, column: 50, scope: !154)
!182 = !DILocation(line: 94, column: 55, scope: !154)
!183 = !DILocation(line: 94, column: 43, scope: !154)
!184 = !DILocation(line: 94, column: 27, scope: !154)
!185 = !DILocation(line: 0, scope: !168)
!186 = !DILocation(line: 95, column: 23, scope: !187)
!187 = distinct !DILexicalBlock(scope: !168, file: !8, line: 95, column: 5)
!188 = !DILocation(line: 95, column: 5, scope: !168)
!189 = !DILocation(line: 96, column: 18, scope: !190)
!190 = distinct !DILexicalBlock(scope: !187, file: !8, line: 95, column: 36)
!191 = !DILocation(line: 0, scope: !43, inlinedAt: !192)
!192 = distinct !DILocation(line: 100, column: 5, scope: !154)
!193 = !DILocation(line: 0, scope: !30, inlinedAt: !194)
!194 = distinct !DILocation(line: 41, column: 13, scope: !43, inlinedAt: !192)
!195 = !DILocation(line: 43, column: 5, scope: !43, inlinedAt: !192)
!196 = !DILocation(line: 44, column: 19, scope: !67, inlinedAt: !192)
!197 = !DILocation(line: 44, column: 23, scope: !67, inlinedAt: !192)
!198 = !DILocation(line: 44, column: 13, scope: !68, inlinedAt: !192)
!199 = !DILocation(line: 45, column: 19, scope: !75, inlinedAt: !192)
!200 = !DILocation(line: 45, column: 24, scope: !75, inlinedAt: !192)
!201 = !DILocation(line: 46, column: 13, scope: !75, inlinedAt: !192)
!202 = !DILocation(line: 48, column: 22, scope: !68, inlinedAt: !192)
!203 = distinct !{!203, !195, !204}
!204 = !DILocation(line: 49, column: 5, scope: !43, inlinedAt: !192)
!205 = !DILocation(line: 50, column: 44, scope: !43, inlinedAt: !192)
!206 = !DILocation(line: 51, column: 15, scope: !43, inlinedAt: !192)
!207 = !DILocation(line: 51, column: 19, scope: !43, inlinedAt: !192)
!208 = !DILocation(line: 52, column: 15, scope: !43, inlinedAt: !192)
!209 = !DILocation(line: 52, column: 21, scope: !43, inlinedAt: !192)
!210 = !DILocation(line: 53, column: 15, scope: !43, inlinedAt: !192)
!211 = !DILocation(line: 53, column: 20, scope: !43, inlinedAt: !192)
!212 = !DILocation(line: 54, column: 14, scope: !43, inlinedAt: !192)
!213 = !DILocation(line: 55, column: 1, scope: !43, inlinedAt: !192)
!214 = !DILocation(line: 0, scope: !170)
!215 = !DILocation(line: 102, column: 23, scope: !173)
!216 = !DILocation(line: 102, column: 5, scope: !170)
!217 = !DILocation(line: 111, column: 12, scope: !154)
!218 = !{!71, !71, i64 0}
!219 = !DILocation(line: 0, scope: !122, inlinedAt: !220)
!220 = distinct !DILocation(line: 113, column: 5, scope: !154)
!221 = !DILocation(line: 0, scope: !129, inlinedAt: !220)
!222 = !DILocation(line: 72, column: 5, scope: !129, inlinedAt: !220)
!223 = !DILocation(line: 72, column: 23, scope: !132, inlinedAt: !220)
!224 = !DILocation(line: 73, column: 29, scope: !131, inlinedAt: !220)
!225 = !DILocation(line: 0, scope: !131, inlinedAt: !220)
!226 = !DILocation(line: 74, column: 9, scope: !131, inlinedAt: !220)
!227 = !DILocation(line: 0, scope: !134, inlinedAt: !220)
!228 = !DILocation(line: 76, column: 26, scope: !134, inlinedAt: !220)
!229 = !DILocation(line: 77, column: 18, scope: !134, inlinedAt: !220)
!230 = !DILocation(line: 77, column: 13, scope: !134, inlinedAt: !220)
!231 = distinct !{!231, !226, !232}
!232 = !DILocation(line: 78, column: 9, scope: !131, inlinedAt: !220)
!233 = !DILocation(line: 72, column: 32, scope: !132, inlinedAt: !220)
!234 = distinct !{!234, !222, !235}
!235 = !DILocation(line: 79, column: 5, scope: !129, inlinedAt: !220)
!236 = !DILocation(line: 80, column: 5, scope: !122, inlinedAt: !220)
!237 = !DILocation(line: 115, column: 5, scope: !154)
!238 = !DILocation(line: 103, column: 26, scope: !172)
!239 = !DILocation(line: 103, column: 21, scope: !172)
!240 = !DILocation(line: 0, scope: !172)
!241 = !DILocation(line: 104, column: 20, scope: !172)
!242 = !DILocation(line: 0, scope: !92, inlinedAt: !243)
!243 = distinct !DILocation(line: 106, column: 21, scope: !172)
!244 = !DILocation(line: 0, scope: !30, inlinedAt: !245)
!245 = distinct !DILocation(line: 59, column: 13, scope: !92, inlinedAt: !243)
!246 = !DILocation(line: 35, column: 11, scope: !38, inlinedAt: !245)
!247 = !DILocation(line: 35, column: 23, scope: !38, inlinedAt: !245)
!248 = !DILocation(line: 35, column: 9, scope: !30, inlinedAt: !245)
!249 = !DILocation(line: 36, column: 14, scope: !30, inlinedAt: !245)
!250 = !DILocation(line: 60, column: 25, scope: !92, inlinedAt: !243)
!251 = !DILocation(line: 61, column: 5, scope: !92, inlinedAt: !243)
!252 = !DILocation(line: 62, column: 19, scope: !111, inlinedAt: !243)
!253 = !DILocation(line: 62, column: 23, scope: !111, inlinedAt: !243)
!254 = !DILocation(line: 62, column: 13, scope: !112, inlinedAt: !243)
!255 = !DILocation(line: 63, column: 26, scope: !116, inlinedAt: !243)
!256 = !DILocation(line: 63, column: 13, scope: !116, inlinedAt: !243)
!257 = !DILocation(line: 65, column: 22, scope: !112, inlinedAt: !243)
!258 = distinct !{!258, !251, !259}
!259 = !DILocation(line: 66, column: 5, scope: !92, inlinedAt: !243)
!260 = !DILocation(line: 107, column: 15, scope: !172)
!261 = !DILocation(line: 0, scope: !43, inlinedAt: !262)
!262 = distinct !DILocation(line: 108, column: 9, scope: !172)
!263 = !DILocation(line: 0, scope: !30, inlinedAt: !264)
!264 = distinct !DILocation(line: 41, column: 13, scope: !43, inlinedAt: !262)
!265 = !DILocation(line: 43, column: 5, scope: !43, inlinedAt: !262)
!266 = !DILocation(line: 44, column: 19, scope: !67, inlinedAt: !262)
!267 = !DILocation(line: 44, column: 23, scope: !67, inlinedAt: !262)
!268 = !DILocation(line: 44, column: 13, scope: !68, inlinedAt: !262)
!269 = !DILocation(line: 45, column: 19, scope: !75, inlinedAt: !262)
!270 = !DILocation(line: 45, column: 24, scope: !75, inlinedAt: !262)
!271 = !DILocation(line: 46, column: 13, scope: !75, inlinedAt: !262)
!272 = !DILocation(line: 48, column: 22, scope: !68, inlinedAt: !262)
!273 = distinct !{!273, !265, !274}
!274 = !DILocation(line: 49, column: 5, scope: !43, inlinedAt: !262)
!275 = !DILocation(line: 50, column: 44, scope: !43, inlinedAt: !262)
!276 = !DILocation(line: 51, column: 15, scope: !43, inlinedAt: !262)
!277 = !DILocation(line: 51, column: 19, scope: !43, inlinedAt: !262)
!278 = !DILocation(line: 52, column: 15, scope: !43, inlinedAt: !262)
!279 = !DILocation(line: 52, column: 21, scope: !43, inlinedAt: !262)
!280 = !DILocation(line: 53, column: 15, scope: !43, inlinedAt: !262)
!281 = !DILocation(line: 53, column: 20, scope: !43, inlinedAt: !262)
!282 = !DILocation(line: 54, column: 14, scope: !43, inlinedAt: !262)
!283 = !DILocation(line: 55, column: 1, scope: !43, inlinedAt: !262)
!284 = !DILocation(line: 102, column: 30, scope: !173)
!285 = distinct !{!285, !216, !286}
!286 = !DILocation(line: 109, column: 5, scope: !170)
!287 = !DILocation(line: 118, column: 1, scope: !154)

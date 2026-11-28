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
  %mul = shl nsw i64 %conv, 2, !dbg !87
  %call = call i8* @malloc(i64 %mul), !dbg !88
  %1 = bitcast i8* %call to i32*, !dbg !89
  call void @llvm.dbg.value(metadata i32* %1, metadata !35, metadata !DIExpression()), !dbg !81
  %tobool = icmp eq i8* %call, null, !dbg !90
  br i1 %tobool, label %return, label %if.end2, !dbg !92

if.end2:                                          ; preds = %if.end
  %call5 = call i8* @malloc(i64 %mul), !dbg !93
  %2 = bitcast i8* %call5 to i32*, !dbg !94
  call void @llvm.dbg.value(metadata i32* %2, metadata !36, metadata !DIExpression()), !dbg !81
  %tobool6 = icmp eq i8* %call5, null, !dbg !95
  br i1 %tobool6, label %if.then7, label %for.cond.preheader, !dbg !97

for.cond.preheader:                               ; preds = %if.end2
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !98
  %cmp9274 = icmp sgt i32 %argc, 1, !dbg !99
  br i1 %cmp9274, label %for.body.preheader, label %for.cond.cleanup, !dbg !101

for.body.preheader:                               ; preds = %for.cond.preheader
  %3 = add i32 %argc, -1, !dbg !101
  %wide.trip.count308 = zext i32 %3 to i64, !dbg !99
  br label %for.body, !dbg !101

if.then7:                                         ; preds = %if.end2
  call void @free(i8* %call), !dbg !102
  br label %return, !dbg !104

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  call void @llvm.lifetime.start.p0i8(i64 1024, i8* nonnull %0) #7, !dbg !105
  call void @llvm.dbg.declare(metadata [256 x i32]* %count, metadata !39, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.value(metadata i32 0, metadata !43, metadata !DIExpression()), !dbg !107
  %cmp32263 = icmp sgt i32 %argc, 1, !dbg !108
  %cmp61267 = icmp sgt i32 %argc, 1, !dbg !109
  %cmp84269 = icmp sgt i32 %argc, 1, !dbg !110
  %4 = add i32 %argc, -1, !dbg !112
  %5 = zext i32 %4 to i64, !dbg !112
  %6 = shl nuw nsw i64 %5, 2, !dbg !112
  br label %for.cond20.preheader, !dbg !112

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv306 = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next307, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv306, metadata !37, metadata !DIExpression()), !dbg !98
  %indvars.iv.next307 = add nuw nsw i64 %indvars.iv306, 1, !dbg !113
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next307, !dbg !115
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !115, !tbaa !116
  %call11 = call i32 @atoi(i8* %7), !dbg !120
  %arrayidx13 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv306, !dbg !121
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !122, !tbaa !123
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next307, metadata !37, metadata !DIExpression()), !dbg !98
  %exitcond309 = icmp eq i64 %indvars.iv.next307, %wide.trip.count308, !dbg !99
  br i1 %exitcond309, label %for.cond.cleanup, label %for.body, !dbg !101, !llvm.loop !125

for.cond20.preheader:                             ; preds = %for.cond.cleanup86, %for.cond.cleanup
  %byte.0271 = phi i32 [ 0, %for.cond.cleanup ], [ %inc96, %for.cond.cleanup86 ]
  call void @llvm.dbg.value(metadata i32 %byte.0271, metadata !43, metadata !DIExpression()), !dbg !107
  call void @llvm.dbg.value(metadata i32 0, metadata !45, metadata !DIExpression()), !dbg !127
  call void @llvm.memset.p0i8.i64(i8* nonnull align 16 dereferenceable(1024) %0, i8 0, i64 1024, i1 false), !dbg !128
  call void @llvm.dbg.value(metadata i32 undef, metadata !45, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.value(metadata i32 0, metadata !49, metadata !DIExpression()), !dbg !130
  br i1 %cmp32263, label %for.body35.lr.ph, label %for.body50.preheader, !dbg !131

for.body50.preheader:                             ; preds = %for.body35, %for.cond20.preheader
  br label %for.body50, !dbg !132

for.cond99.preheader:                             ; preds = %for.cond.cleanup86
  call void @llvm.dbg.value(metadata i32 0, metadata !70, metadata !DIExpression()), !dbg !133
  %cmp100258 = icmp sgt i32 %argc, 1, !dbg !134
  br i1 %cmp100258, label %for.body103.preheader, label %cleanup, !dbg !136

for.body103.preheader:                            ; preds = %for.cond99.preheader
  %8 = add i32 %argc, -1, !dbg !136
  %wide.trip.count285 = zext i32 %8 to i64, !dbg !134
  br label %for.body103, !dbg !136

for.body35.lr.ph:                                 ; preds = %for.cond20.preheader
  %mul38 = shl nsw i32 %byte.0271, 3, !dbg !137
  %wide.trip.count292 = zext i32 %4 to i64, !dbg !138
  br label %for.body35, !dbg !131

for.body35:                                       ; preds = %for.body35, %for.body35.lr.ph
  %indvars.iv290 = phi i64 [ 0, %for.body35.lr.ph ], [ %indvars.iv.next291, %for.body35 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv290, metadata !49, metadata !DIExpression()), !dbg !130
  %arrayidx37 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv290, !dbg !139
  %9 = load i32, i32* %arrayidx37, align 4, !dbg !139, !tbaa !123
  call void @llvm.dbg.value(metadata i32 %9, metadata !51, metadata !DIExpression()), !dbg !137
  %shr = lshr i32 %9, %mul38, !dbg !140
  %and = and i32 %shr, 255, !dbg !141
  call void @llvm.dbg.value(metadata i32 %and, metadata !54, metadata !DIExpression()), !dbg !137
  %idxprom39 = zext i32 %and to i64, !dbg !142
  %arrayidx40 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom39, !dbg !142
  %10 = load i32, i32* %arrayidx40, align 4, !dbg !143, !tbaa !123
  %inc41 = add nsw i32 %10, 1, !dbg !143
  store i32 %inc41, i32* %arrayidx40, align 4, !dbg !143, !tbaa !123
  %indvars.iv.next291 = add nuw nsw i64 %indvars.iv290, 1, !dbg !144
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next291, metadata !49, metadata !DIExpression()), !dbg !130
  %exitcond293 = icmp eq i64 %indvars.iv.next291, %wide.trip.count292, !dbg !138
  br i1 %exitcond293, label %for.body50.preheader, label %for.body35, !dbg !131, !llvm.loop !145

for.cond60.preheader:                             ; preds = %for.body50
  call void @llvm.dbg.value(metadata i32 0, metadata !61, metadata !DIExpression()), !dbg !147
  br i1 %cmp61267, label %for.body64.lr.ph, label %for.cond83.preheader, !dbg !148

for.body64.lr.ph:                                 ; preds = %for.cond60.preheader
  %mul69 = shl nsw i32 %byte.0271, 3, !dbg !149
  %wide.trip.count299 = zext i32 %4 to i64, !dbg !150
  br label %for.body64, !dbg !148

for.body50:                                       ; preds = %for.body50.preheader, %for.body50
  %indvars.iv294 = phi i64 [ %indvars.iv.next295, %for.body50 ], [ 0, %for.body50.preheader ]
  %sum.0265 = phi i32 [ %add55, %for.body50 ], [ 0, %for.body50.preheader ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv294, metadata !56, metadata !DIExpression()), !dbg !151
  call void @llvm.dbg.value(metadata i32 %sum.0265, metadata !55, metadata !DIExpression()), !dbg !152
  %arrayidx52 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %indvars.iv294, !dbg !153
  %11 = load i32, i32* %arrayidx52, align 4, !dbg !153, !tbaa !123
  call void @llvm.dbg.value(metadata i32 %11, metadata !58, metadata !DIExpression()), !dbg !154
  store i32 %sum.0265, i32* %arrayidx52, align 4, !dbg !155, !tbaa !123
  %add55 = add nsw i32 %11, %sum.0265, !dbg !156
  call void @llvm.dbg.value(metadata i32 %add55, metadata !55, metadata !DIExpression()), !dbg !152
  %indvars.iv.next295 = add nuw nsw i64 %indvars.iv294, 1, !dbg !157
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next295, metadata !56, metadata !DIExpression()), !dbg !151
  %exitcond296 = icmp eq i64 %indvars.iv.next295, 256, !dbg !158
  br i1 %exitcond296, label %for.cond60.preheader, label %for.body50, !dbg !132, !llvm.loop !159

for.cond83.preheader:                             ; preds = %for.body64, %for.cond60.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !67, metadata !DIExpression()), !dbg !161
  br i1 %cmp84269, label %for.body87.preheader, label %for.cond.cleanup86, !dbg !162

for.body87.preheader:                             ; preds = %for.cond83.preheader
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call, i8* nonnull align 4 %call5, i64 %6, i1 false), !dbg !163
  call void @llvm.dbg.value(metadata i32 undef, metadata !67, metadata !DIExpression()), !dbg !161
  br label %for.cond.cleanup86, !dbg !165

for.body64:                                       ; preds = %for.body64, %for.body64.lr.ph
  %indvars.iv297 = phi i64 [ 0, %for.body64.lr.ph ], [ %indvars.iv.next298, %for.body64 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv297, metadata !61, metadata !DIExpression()), !dbg !147
  %arrayidx67 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv297, !dbg !166
  %12 = load i32, i32* %arrayidx67, align 4, !dbg !166, !tbaa !123
  call void @llvm.dbg.value(metadata i32 %12, metadata !63, metadata !DIExpression()), !dbg !149
  %shr70 = lshr i32 %12, %mul69, !dbg !167
  %and71 = and i32 %shr70, 255, !dbg !168
  call void @llvm.dbg.value(metadata i32 %and71, metadata !66, metadata !DIExpression()), !dbg !149
  %idxprom74 = zext i32 %and71 to i64, !dbg !169
  %arrayidx75 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom74, !dbg !169
  %13 = load i32, i32* %arrayidx75, align 4, !dbg !170, !tbaa !123
  %inc76 = add nsw i32 %13, 1, !dbg !170
  store i32 %inc76, i32* %arrayidx75, align 4, !dbg !170, !tbaa !123
  %idxprom77 = sext i32 %13 to i64, !dbg !171
  %arrayidx78 = getelementptr inbounds i32, i32* %2, i64 %idxprom77, !dbg !171
  store i32 %12, i32* %arrayidx78, align 4, !dbg !172, !tbaa !123
  %indvars.iv.next298 = add nuw nsw i64 %indvars.iv297, 1, !dbg !173
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next298, metadata !61, metadata !DIExpression()), !dbg !147
  %exitcond300 = icmp eq i64 %indvars.iv.next298, %wide.trip.count299, !dbg !150
  br i1 %exitcond300, label %for.cond83.preheader, label %for.body64, !dbg !148, !llvm.loop !174

for.cond.cleanup86:                               ; preds = %for.body87.preheader, %for.cond83.preheader
  %inc96 = add nuw nsw i32 %byte.0271, 1, !dbg !165
  call void @llvm.dbg.value(metadata i32 %inc96, metadata !43, metadata !DIExpression()), !dbg !107
  %exitcond305 = icmp eq i32 %inc96, 4, !dbg !176
  br i1 %exitcond305, label %for.cond99.preheader, label %for.cond20.preheader, !dbg !112, !llvm.loop !177

for.body103:                                      ; preds = %for.inc110, %for.body103.preheader
  %indvars.iv283 = phi i64 [ 0, %for.body103.preheader ], [ %indvars.iv.next284, %for.inc110 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv283, metadata !70, metadata !DIExpression()), !dbg !133
  %arrayidx105 = getelementptr inbounds i32, i32* %1, i64 %indvars.iv283, !dbg !179
  %14 = load i32, i32* %arrayidx105, align 4, !dbg !179, !tbaa !123
  %cmp106 = icmp slt i32 %14, 0, !dbg !182
  %15 = trunc i64 %indvars.iv283 to i32, !dbg !183
  br i1 %cmp106, label %cleanup, label %for.inc110, !dbg !183

for.inc110:                                       ; preds = %for.body103
  %indvars.iv.next284 = add nuw nsw i64 %indvars.iv283, 1, !dbg !184
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next284, metadata !70, metadata !DIExpression()), !dbg !133
  %exitcond286 = icmp eq i64 %indvars.iv.next284, %wide.trip.count285, !dbg !134
  br i1 %exitcond286, label %cleanup, label %for.body103, !dbg !136, !llvm.loop !185

cleanup:                                          ; preds = %for.body103, %for.inc110, %for.cond99.preheader
  %first_neg.0 = phi i32 [ -1, %for.cond99.preheader ], [ -1, %for.inc110 ], [ %15, %for.body103 ], !dbg !81
  call void @llvm.dbg.value(metadata i32 %first_neg.0, metadata !69, metadata !DIExpression()), !dbg !81
  %cmp113 = icmp sgt i32 %first_neg.0, 0, !dbg !187
  br i1 %cmp113, label %for.cond117.preheader, label %if.end160, !dbg !188

for.cond117.preheader:                            ; preds = %cleanup
  call void @llvm.dbg.value(metadata i32 %first_neg.0, metadata !75, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i32 0, metadata !72, metadata !DIExpression()), !dbg !190
  %cmp118255 = icmp slt i32 %first_neg.0, %sub, !dbg !191
  br i1 %cmp118255, label %for.body121.preheader, label %for.cond132.preheader, !dbg !193

for.body121.preheader:                            ; preds = %for.cond117.preheader
  %16 = sext i32 %first_neg.0 to i64, !dbg !193
  %17 = xor i32 %first_neg.0, -1, !dbg !193
  %18 = add i32 %17, %argc, !dbg !193
  %wide.trip.count281 = zext i32 %18 to i64, !dbg !191
  %19 = shl nsw i64 %16, 2, !dbg !193
  %scevgep282 = getelementptr i8, i8* %call, i64 %19, !dbg !193
  %20 = add i32 %argc, -2, !dbg !193
  %21 = sub i32 %20, %first_neg.0, !dbg !193
  %22 = zext i32 %21 to i64, !dbg !193
  %23 = shl nuw nsw i64 %22, 2, !dbg !193
  %24 = add nuw nsw i64 %23, 4, !dbg !193
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call5, i8* nonnull align 4 dereferenceable(1) %scevgep282, i64 %24, i1 false), !dbg !194
  br label %for.body121, !dbg !193

for.cond132.preheader.loopexit:                   ; preds = %for.body121
  %phitmp = shl i64 %indvars.iv.next280, 2, !dbg !195
  %phitmp310 = and i64 %phitmp, 17179869180, !dbg !195
  br label %for.cond132.preheader, !dbg !195

for.cond132.preheader:                            ; preds = %for.cond132.preheader.loopexit, %for.cond117.preheader
  %idx.0.lcssa = phi i64 [ 0, %for.cond117.preheader ], [ %phitmp310, %for.cond132.preheader.loopexit ]
  call void @llvm.dbg.value(metadata i32 undef, metadata !72, metadata !DIExpression()), !dbg !190
  call void @llvm.dbg.value(metadata i32 0, metadata !77, metadata !DIExpression()), !dbg !197
  %cmp133252 = icmp sgt i32 %first_neg.0, 0, !dbg !195
  br i1 %cmp133252, label %for.body136.preheader, label %for.cond147.preheader, !dbg !198

for.body136.preheader:                            ; preds = %for.cond132.preheader
  %scevgep = getelementptr i8, i8* %call5, i64 %idx.0.lcssa, !dbg !198
  %25 = zext i32 %first_neg.0 to i64, !dbg !198
  %26 = shl nuw nsw i64 %25, 2, !dbg !198
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 4 %scevgep, i8* nonnull align 4 %call, i64 %26, i1 false), !dbg !199
  call void @llvm.dbg.value(metadata i32 undef, metadata !77, metadata !DIExpression()), !dbg !197
  call void @llvm.dbg.value(metadata i32 undef, metadata !72, metadata !DIExpression()), !dbg !190
  br label %for.cond147.preheader, !dbg !200

for.body121:                                      ; preds = %for.body121, %for.body121.preheader
  %indvars.iv279 = phi i64 [ 0, %for.body121.preheader ], [ %indvars.iv.next280, %for.body121 ]
  call void @llvm.dbg.value(metadata i64 undef, metadata !75, metadata !DIExpression()), !dbg !189
  call void @llvm.dbg.value(metadata i64 %indvars.iv279, metadata !72, metadata !DIExpression()), !dbg !190
  %indvars.iv.next280 = add nuw nsw i64 %indvars.iv279, 1, !dbg !202
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next280, metadata !72, metadata !DIExpression()), !dbg !190
  %exitcond = icmp eq i64 %indvars.iv.next280, %wide.trip.count281, !dbg !191
  br i1 %exitcond, label %for.cond132.preheader.loopexit, label %for.body121, !dbg !193, !llvm.loop !203

for.cond147.preheader:                            ; preds = %for.body136.preheader, %for.cond132.preheader
  call void @llvm.dbg.value(metadata i32 0, metadata !79, metadata !DIExpression()), !dbg !205
  %cmp148250 = icmp sgt i32 %argc, 1, !dbg !200
  br i1 %cmp148250, label %for.body151.preheader, label %if.end160, !dbg !206

for.body151.preheader:                            ; preds = %for.cond147.preheader
  %27 = add i32 %argc, -1, !dbg !206
  %28 = zext i32 %27 to i64, !dbg !206
  %29 = shl nuw nsw i64 %28, 2, !dbg !206
  call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 4 %call, i8* nonnull align 4 %call5, i64 %29, i1 false), !dbg !207
  call void @llvm.dbg.value(metadata i32 undef, metadata !79, metadata !DIExpression()), !dbg !205
  br label %if.end160, !dbg !208

if.end160:                                        ; preds = %for.body151.preheader, %for.cond147.preheader, %cleanup
  %30 = load i32, i32* %1, align 4, !dbg !208, !tbaa !123
  store i32 %30, i32* @result, align 4, !dbg !209, !tbaa !123
  call void @free(i8* %call5), !dbg !210
  call void @free(i8* %call), !dbg !211
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !212
  call void @llvm.lifetime.end.p0i8(i64 1024, i8* nonnull %0) #7, !dbg !213
  br label %return

return:                                           ; preds = %if.end, %if.end160, %if.then7, %entry
  %retval.2 = phi i32 [ 1, %entry ], [ 1, %if.end ], [ 0, %if.end160 ], [ 1, %if.then7 ], !dbg !81
  ret i32 %retval.2, !dbg !213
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
!105 = !DILocation(line: 45, column: 5, scope: !26)
!106 = !DILocation(line: 45, column: 9, scope: !26)
!107 = !DILocation(line: 0, scope: !44)
!108 = !DILocation(line: 0, scope: !53)
!109 = !DILocation(line: 0, scope: !65)
!110 = !DILocation(line: 0, scope: !111)
!111 = distinct !DILexicalBlock(scope: !68, file: !10, line: 68, column: 9)
!112 = !DILocation(line: 46, column: 5, scope: !44)
!113 = !DILocation(line: 42, column: 31, scope: !114)
!114 = distinct !DILexicalBlock(scope: !100, file: !10, line: 41, column: 33)
!115 = !DILocation(line: 42, column: 24, scope: !114)
!116 = !{!117, !117, i64 0}
!117 = !{!"any pointer", !118, i64 0}
!118 = !{!"omnipotent char", !119, i64 0}
!119 = !{!"Simple C/C++ TBAA"}
!120 = !DILocation(line: 42, column: 19, scope: !114)
!121 = !DILocation(line: 42, column: 9, scope: !114)
!122 = !DILocation(line: 42, column: 17, scope: !114)
!123 = !{!124, !124, i64 0}
!124 = !{!"int", !118, i64 0}
!125 = distinct !{!125, !101, !126}
!126 = !DILocation(line: 43, column: 5, scope: !38)
!127 = !DILocation(line: 0, scope: !46)
!128 = !DILocation(line: 47, column: 48, scope: !129)
!129 = distinct !DILexicalBlock(scope: !46, file: !10, line: 47, column: 9)
!130 = !DILocation(line: 0, scope: !50)
!131 = !DILocation(line: 49, column: 9, scope: !50)
!132 = !DILocation(line: 56, column: 9, scope: !57)
!133 = !DILocation(line: 0, scope: !71)
!134 = !DILocation(line: 74, column: 23, scope: !135)
!135 = distinct !DILexicalBlock(scope: !71, file: !10, line: 74, column: 5)
!136 = !DILocation(line: 74, column: 5, scope: !71)
!137 = !DILocation(line: 0, scope: !52)
!138 = !DILocation(line: 49, column: 27, scope: !53)
!139 = !DILocation(line: 50, column: 46, scope: !52)
!140 = !DILocation(line: 51, column: 39, scope: !52)
!141 = !DILocation(line: 51, column: 54, scope: !52)
!142 = !DILocation(line: 52, column: 13, scope: !52)
!143 = !DILocation(line: 52, column: 25, scope: !52)
!144 = !DILocation(line: 49, column: 32, scope: !53)
!145 = distinct !{!145, !131, !146}
!146 = !DILocation(line: 53, column: 9, scope: !50)
!147 = !DILocation(line: 0, scope: !62)
!148 = !DILocation(line: 62, column: 9, scope: !62)
!149 = !DILocation(line: 0, scope: !64)
!150 = !DILocation(line: 62, column: 27, scope: !65)
!151 = !DILocation(line: 0, scope: !57)
!152 = !DILocation(line: 0, scope: !47)
!153 = !DILocation(line: 57, column: 21, scope: !59)
!154 = !DILocation(line: 0, scope: !59)
!155 = !DILocation(line: 58, column: 22, scope: !59)
!156 = !DILocation(line: 59, column: 17, scope: !59)
!157 = !DILocation(line: 56, column: 34, scope: !60)
!158 = !DILocation(line: 56, column: 27, scope: !60)
!159 = distinct !{!159, !132, !160}
!160 = !DILocation(line: 60, column: 9, scope: !57)
!161 = !DILocation(line: 0, scope: !68)
!162 = !DILocation(line: 68, column: 9, scope: !68)
!163 = !DILocation(line: 69, column: 21, scope: !164)
!164 = distinct !DILexicalBlock(scope: !111, file: !10, line: 68, column: 37)
!165 = !DILocation(line: 46, column: 34, scope: !48)
!166 = !DILocation(line: 63, column: 46, scope: !64)
!167 = !DILocation(line: 64, column: 39, scope: !64)
!168 = !DILocation(line: 64, column: 54, scope: !64)
!169 = !DILocation(line: 65, column: 17, scope: !64)
!170 = !DILocation(line: 65, column: 29, scope: !64)
!171 = !DILocation(line: 65, column: 13, scope: !64)
!172 = !DILocation(line: 65, column: 33, scope: !64)
!173 = !DILocation(line: 62, column: 32, scope: !65)
!174 = distinct !{!174, !148, !175}
!175 = !DILocation(line: 66, column: 9, scope: !62)
!176 = !DILocation(line: 46, column: 29, scope: !48)
!177 = distinct !{!177, !112, !178}
!178 = !DILocation(line: 71, column: 5, scope: !44)
!179 = !DILocation(line: 75, column: 13, scope: !180)
!180 = distinct !DILexicalBlock(scope: !181, file: !10, line: 75, column: 13)
!181 = distinct !DILexicalBlock(scope: !135, file: !10, line: 74, column: 33)
!182 = !DILocation(line: 75, column: 21, scope: !180)
!183 = !DILocation(line: 75, column: 13, scope: !181)
!184 = !DILocation(line: 74, column: 28, scope: !135)
!185 = distinct !{!185, !136, !186}
!186 = !DILocation(line: 79, column: 5, scope: !71)
!187 = !DILocation(line: 81, column: 19, scope: !74)
!188 = !DILocation(line: 81, column: 9, scope: !26)
!189 = !DILocation(line: 0, scope: !76)
!190 = !DILocation(line: 0, scope: !73)
!191 = !DILocation(line: 83, column: 35, scope: !192)
!192 = distinct !DILexicalBlock(scope: !76, file: !10, line: 83, column: 9)
!193 = !DILocation(line: 83, column: 9, scope: !76)
!194 = !DILocation(line: 83, column: 56, scope: !192)
!195 = !DILocation(line: 84, column: 27, scope: !196)
!196 = distinct !DILexicalBlock(scope: !78, file: !10, line: 84, column: 9)
!197 = !DILocation(line: 0, scope: !78)
!198 = !DILocation(line: 84, column: 9, scope: !78)
!199 = !DILocation(line: 84, column: 56, scope: !196)
!200 = !DILocation(line: 85, column: 27, scope: !201)
!201 = distinct !DILexicalBlock(scope: !80, file: !10, line: 85, column: 9)
!202 = !DILocation(line: 83, column: 52, scope: !192)
!203 = distinct !{!203, !193, !204}
!204 = !DILocation(line: 83, column: 64, scope: !76)
!205 = !DILocation(line: 0, scope: !80)
!206 = !DILocation(line: 85, column: 9, scope: !80)
!207 = !DILocation(line: 85, column: 45, scope: !201)
!208 = !DILocation(line: 88, column: 14, scope: !26)
!209 = !DILocation(line: 88, column: 12, scope: !26)
!210 = !DILocation(line: 90, column: 5, scope: !26)
!211 = !DILocation(line: 91, column: 5, scope: !26)
!212 = !DILocation(line: 93, column: 5, scope: !26)
!213 = !DILocation(line: 95, column: 1, scope: !26)

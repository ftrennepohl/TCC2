; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @merge(i32* nocapture %data, i32* nocapture %temp, i32 %left, i32 %mid, i32 %right) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32* %data, metadata !29, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32* %temp, metadata !30, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %left, metadata !31, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %mid, metadata !32, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %right, metadata !33, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %left, metadata !34, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %mid, metadata !35, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %left, metadata !36, metadata !DIExpression()), !dbg !39
  %cmp84 = icmp slt i32 %left, %mid, !dbg !40
  %cmp185 = icmp slt i32 %mid, %right, !dbg !41
  %0 = and i1 %cmp84, %cmp185, !dbg !41
  br i1 %0, label %while.body.preheader, label %while.cond16.preheader, !dbg !42

while.body.preheader:                             ; preds = %entry
  %1 = sext i32 %left to i64, !dbg !42
  br label %while.body, !dbg !42

while.cond16.preheader.loopexit:                  ; preds = %while.body
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !39
  %2 = trunc i64 %indvars.iv.next108 to i32, !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !39
  br label %while.cond16.preheader, !dbg !43

while.cond16.preheader:                           ; preds = %while.cond16.preheader.loopexit, %entry
  %i.0.lcssa = phi i32 [ %left, %entry ], [ %i.1, %while.cond16.preheader.loopexit ], !dbg !39
  %j.0.lcssa = phi i32 [ %mid, %entry ], [ %j.1, %while.cond16.preheader.loopexit ], !dbg !44
  %k.0.lcssa = phi i32 [ %left, %entry ], [ %2, %while.cond16.preheader.loopexit ], !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.0.lcssa, metadata !34, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa, metadata !35, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %k.0.lcssa, metadata !36, metadata !DIExpression()), !dbg !39
  %cmp1781 = icmp slt i32 %i.0.lcssa, %mid, !dbg !43
  br i1 %cmp1781, label %while.body18.preheader, label %while.cond26.preheader, !dbg !45

while.body18.preheader:                           ; preds = %while.cond16.preheader
  %3 = sext i32 %k.0.lcssa to i64, !dbg !45
  %4 = sext i32 %i.0.lcssa to i64, !dbg !45
  %wide.trip.count104 = sext i32 %mid to i64, !dbg !43
  br label %while.body18, !dbg !45

while.body:                                       ; preds = %while.body.preheader, %while.body
  %indvars.iv107 = phi i64 [ %1, %while.body.preheader ], [ %indvars.iv.next108, %while.body ]
  %j.087 = phi i32 [ %mid, %while.body.preheader ], [ %j.1, %while.body ]
  %i.086 = phi i32 [ %left, %while.body.preheader ], [ %i.1, %while.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv107, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.087, metadata !35, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.086, metadata !34, metadata !DIExpression()), !dbg !39
  %idxprom = sext i32 %i.086 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %data, i64 %idxprom, !dbg !46
  %5 = load i32, i32* %arrayidx, align 4, !dbg !46, !tbaa !49
  %idxprom2 = sext i32 %j.087 to i64, !dbg !53
  %arrayidx3 = getelementptr inbounds i32, i32* %data, i64 %idxprom2, !dbg !53
  %6 = load i32, i32* %arrayidx3, align 4, !dbg !53, !tbaa !49
  %cmp4 = icmp sgt i32 %5, %6, !dbg !54
  %.sink = select i1 %cmp4, i32 %6, i32 %5, !dbg !55
  %not.cmp4 = xor i1 %cmp4, true, !dbg !55
  %inc = zext i1 %not.cmp4 to i32, !dbg !55
  %i.1 = add nsw i32 %i.086, %inc, !dbg !55
  %inc10 = zext i1 %cmp4 to i32, !dbg !55
  %j.1 = add nsw i32 %j.087, %inc10, !dbg !55
  %arrayidx15 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv107, !dbg !56
  store i32 %.sink, i32* %arrayidx15, align 4, !dbg !56, !tbaa !49
  %indvars.iv.next108 = add i64 %indvars.iv107, 1, !dbg !56
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next108, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.1, metadata !35, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %i.1, metadata !34, metadata !DIExpression()), !dbg !39
  %cmp = icmp slt i32 %i.1, %mid, !dbg !40
  %cmp1 = icmp slt i32 %j.1, %right, !dbg !41
  %7 = and i1 %cmp, %cmp1, !dbg !41
  br i1 %7, label %while.body, label %while.cond16.preheader.loopexit, !dbg !42, !llvm.loop !57

while.cond26.preheader.loopexit:                  ; preds = %while.body18
  %8 = trunc i64 %indvars.iv.next101 to i32, !dbg !59
  br label %while.cond26.preheader, !dbg !59

while.cond26.preheader:                           ; preds = %while.cond26.preheader.loopexit, %while.cond16.preheader
  %k.2.lcssa = phi i32 [ %k.0.lcssa, %while.cond16.preheader ], [ %8, %while.cond26.preheader.loopexit ], !dbg !39
  call void @llvm.dbg.value(metadata i32 %k.2.lcssa, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i32 %j.0.lcssa, metadata !35, metadata !DIExpression()), !dbg !39
  %cmp2778 = icmp slt i32 %j.0.lcssa, %right, !dbg !59
  br i1 %cmp2778, label %while.body28.preheader, label %for.cond.preheader, !dbg !60

while.body28.preheader:                           ; preds = %while.cond26.preheader
  %9 = sext i32 %k.2.lcssa to i64, !dbg !60
  %10 = sext i32 %j.0.lcssa to i64, !dbg !60
  %wide.trip.count97 = sext i32 %right to i64, !dbg !59
  br label %while.body28, !dbg !60

while.body18:                                     ; preds = %while.body18, %while.body18.preheader
  %indvars.iv102 = phi i64 [ %4, %while.body18.preheader ], [ %indvars.iv.next103, %while.body18 ]
  %indvars.iv100 = phi i64 [ %3, %while.body18.preheader ], [ %indvars.iv.next101, %while.body18 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv100, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i64 %indvars.iv102, metadata !34, metadata !DIExpression()), !dbg !39
  %indvars.iv.next103 = add nsw i64 %indvars.iv102, 1, !dbg !61
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103, metadata !34, metadata !DIExpression()), !dbg !39
  %arrayidx21 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv102, !dbg !63
  %11 = load i32, i32* %arrayidx21, align 4, !dbg !63, !tbaa !49
  %indvars.iv.next101 = add nsw i64 %indvars.iv100, 1, !dbg !64
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next101, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx24 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv100, !dbg !65
  store i32 %11, i32* %arrayidx24, align 4, !dbg !66, !tbaa !49
  %exitcond105 = icmp eq i64 %indvars.iv.next103, %wide.trip.count104, !dbg !43
  br i1 %exitcond105, label %while.cond26.preheader.loopexit, label %while.body18, !dbg !45, !llvm.loop !67

for.cond.preheader:                               ; preds = %while.body28, %while.cond26.preheader
  call void @llvm.dbg.value(metadata i32 %left, metadata !37, metadata !DIExpression()), !dbg !69
  %cmp3676 = icmp slt i32 %left, %right, !dbg !70
  br i1 %cmp3676, label %for.body.preheader, label %for.cond.cleanup, !dbg !72

for.body.preheader:                               ; preds = %for.cond.preheader
  %12 = sext i32 %left to i64, !dbg !72
  %wide.trip.count = sext i32 %right to i64, !dbg !70
  br label %for.body, !dbg !72

while.body28:                                     ; preds = %while.body28, %while.body28.preheader
  %indvars.iv95 = phi i64 [ %10, %while.body28.preheader ], [ %indvars.iv.next96, %while.body28 ]
  %indvars.iv93 = phi i64 [ %9, %while.body28.preheader ], [ %indvars.iv.next94, %while.body28 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv93, metadata !36, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata i64 %indvars.iv95, metadata !35, metadata !DIExpression()), !dbg !39
  %indvars.iv.next96 = add nsw i64 %indvars.iv95, 1, !dbg !73
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next96, metadata !35, metadata !DIExpression()), !dbg !39
  %arrayidx31 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv95, !dbg !75
  %13 = load i32, i32* %arrayidx31, align 4, !dbg !75, !tbaa !49
  %indvars.iv.next94 = add nsw i64 %indvars.iv93, 1, !dbg !76
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next94, metadata !36, metadata !DIExpression()), !dbg !39
  %arrayidx34 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv93, !dbg !77
  store i32 %13, i32* %arrayidx34, align 4, !dbg !78, !tbaa !49
  %exitcond98 = icmp eq i64 %indvars.iv.next96, %wide.trip.count97, !dbg !59
  br i1 %exitcond98, label %for.cond.preheader, label %while.body28, !dbg !60, !llvm.loop !79

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  ret void, !dbg !81

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ %12, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !37, metadata !DIExpression()), !dbg !69
  %arrayidx38 = getelementptr inbounds i32, i32* %temp, i64 %indvars.iv, !dbg !82
  %14 = load i32, i32* %arrayidx38, align 4, !dbg !82, !tbaa !49
  %arrayidx40 = getelementptr inbounds i32, i32* %data, i64 %indvars.iv, !dbg !84
  store i32 %14, i32* %arrayidx40, align 4, !dbg !85, !tbaa !49
  %indvars.iv.next = add nsw i64 %indvars.iv, 1, !dbg !86
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !37, metadata !DIExpression()), !dbg !69
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !70
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !72, !llvm.loop !87
}

; Function Attrs: nofree nounwind uwtable
define dso_local void @merge_sort(i32* %data, i32* %temp, i32 %left, i32 %right) local_unnamed_addr #1 !dbg !89 {
entry:
  call void @llvm.dbg.value(metadata i32* %data, metadata !93, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32* %temp, metadata !94, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %left, metadata !95, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %right, metadata !96, metadata !DIExpression()), !dbg !98
  %sub = sub nsw i32 %right, %left, !dbg !99
  %cmp = icmp slt i32 %sub, 2, !dbg !101
  br i1 %cmp, label %return, label %if.end, !dbg !102

if.end:                                           ; preds = %entry
  %add = add nsw i32 %right, %left, !dbg !103
  %div = sdiv i32 %add, 2, !dbg !104
  call void @llvm.dbg.value(metadata i32 %div, metadata !97, metadata !DIExpression()), !dbg !98
  call void @merge_sort(i32* %data, i32* %temp, i32 %left, i32 %div), !dbg !105
  call void @merge_sort(i32* %data, i32* %temp, i32 %div, i32 %right), !dbg !106
  call void @merge(i32* %data, i32* %temp, i32 %left, i32 %div, i32 %right), !dbg !107
  br label %return

return:                                           ; preds = %entry, %if.end
  ret void, !dbg !108
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #2 !dbg !109 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !115, metadata !DIExpression()), !dbg !122
  call void @llvm.dbg.value(metadata i8** %argv, metadata !116, metadata !DIExpression()), !dbg !122
  %cmp = icmp slt i32 %argc, 2, !dbg !123
  br i1 %cmp, label %return, label %if.end, !dbg !125

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !126
  call void @llvm.dbg.value(metadata i32 %sub, metadata !117, metadata !DIExpression()), !dbg !122
  %conv = sext i32 %sub to i64, !dbg !127
  %mul = shl nsw i64 %conv, 2, !dbg !128
  %call = call i8* @malloc(i64 %mul), !dbg !129
  %0 = bitcast i8* %call to i32*, !dbg !130
  call void @llvm.dbg.value(metadata i32* %0, metadata !118, metadata !DIExpression()), !dbg !122
  %tobool = icmp eq i8* %call, null, !dbg !131
  br i1 %tobool, label %return, label %if.end2, !dbg !133

if.end2:                                          ; preds = %if.end
  %call5 = call i8* @malloc(i64 %mul), !dbg !134
  %1 = bitcast i8* %call5 to i32*, !dbg !135
  call void @llvm.dbg.value(metadata i32* %1, metadata !119, metadata !DIExpression()), !dbg !122
  %tobool6 = icmp eq i8* %call5, null, !dbg !136
  br i1 %tobool6, label %if.then7, label %for.cond.preheader, !dbg !138

for.cond.preheader:                               ; preds = %if.end2
  call void @llvm.dbg.value(metadata i32 0, metadata !120, metadata !DIExpression()), !dbg !139
  %cmp937 = icmp sgt i32 %argc, 1, !dbg !140
  br i1 %cmp937, label %for.body.preheader, label %for.cond.cleanup, !dbg !142

for.body.preheader:                               ; preds = %for.cond.preheader
  %2 = add i32 %argc, -1, !dbg !142
  %wide.trip.count = zext i32 %2 to i64, !dbg !140
  br label %for.body, !dbg !142

if.then7:                                         ; preds = %if.end2
  call void @free(i8* %call), !dbg !143
  br label %return, !dbg !145

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  call void @merge_sort(i32* nonnull %0, i32* nonnull %1, i32 0, i32 %sub), !dbg !146
  %3 = load i32, i32* %0, align 4, !dbg !147, !tbaa !49
  store i32 %3, i32* @result, align 4, !dbg !148, !tbaa !49
  call void @free(i8* %call5), !dbg !149
  call void @free(i8* %call), !dbg !150
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !151
  br label %return, !dbg !152

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !120, metadata !DIExpression()), !dbg !139
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !153
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !155
  %4 = load i8*, i8** %arrayidx, align 8, !dbg !155, !tbaa !156
  %call11 = call i32 @atoi(i8* %4), !dbg !158
  %arrayidx13 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !159
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !160, !tbaa !49
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !120, metadata !DIExpression()), !dbg !139
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !140
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !142, !llvm.loop !161

return:                                           ; preds = %if.end, %for.cond.cleanup, %if.then7, %entry
  %retval.2 = phi i32 [ 1, %entry ], [ 1, %if.end ], [ 0, %for.cond.cleanup ], [ 1, %if.then7 ], !dbg !122
  ret i32 %retval.2, !dbg !163
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !9 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nofree nounwind readonly
declare !dbg !14 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !14}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "free", scope: !10, file: !10, line: 19, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{null, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!14 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 17, type: !15, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "merge", scope: !10, file: !10, line: 21, type: !26, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !6, !7, !7, !7}
!28 = !{!29, !30, !31, !32, !33, !34, !35, !36, !37}
!29 = !DILocalVariable(name: "data", arg: 1, scope: !25, file: !10, line: 21, type: !6)
!30 = !DILocalVariable(name: "temp", arg: 2, scope: !25, file: !10, line: 21, type: !6)
!31 = !DILocalVariable(name: "left", arg: 3, scope: !25, file: !10, line: 21, type: !7)
!32 = !DILocalVariable(name: "mid", arg: 4, scope: !25, file: !10, line: 21, type: !7)
!33 = !DILocalVariable(name: "right", arg: 5, scope: !25, file: !10, line: 21, type: !7)
!34 = !DILocalVariable(name: "i", scope: !25, file: !10, line: 22, type: !7)
!35 = !DILocalVariable(name: "j", scope: !25, file: !10, line: 23, type: !7)
!36 = !DILocalVariable(name: "k", scope: !25, file: !10, line: 24, type: !7)
!37 = !DILocalVariable(name: "l", scope: !38, file: !10, line: 42, type: !7)
!38 = distinct !DILexicalBlock(scope: !25, file: !10, line: 42, column: 5)
!39 = !DILocation(line: 0, scope: !25)
!40 = !DILocation(line: 26, column: 14, scope: !25)
!41 = !DILocation(line: 26, column: 20, scope: !25)
!42 = !DILocation(line: 26, column: 5, scope: !25)
!43 = !DILocation(line: 34, column: 14, scope: !25)
!44 = !DILocation(line: 23, column: 9, scope: !25)
!45 = !DILocation(line: 34, column: 5, scope: !25)
!46 = !DILocation(line: 27, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !48, file: !10, line: 27, column: 13)
!48 = distinct !DILexicalBlock(scope: !25, file: !10, line: 26, column: 34)
!49 = !{!50, !50, i64 0}
!50 = !{!"int", !51, i64 0}
!51 = !{!"omnipotent char", !52, i64 0}
!52 = !{!"Simple C/C++ TBAA"}
!53 = !DILocation(line: 27, column: 24, scope: !47)
!54 = !DILocation(line: 27, column: 21, scope: !47)
!55 = !DILocation(line: 27, column: 13, scope: !48)
!56 = !DILocation(line: 0, scope: !47)
!57 = distinct !{!57, !42, !58}
!58 = !DILocation(line: 32, column: 5, scope: !25)
!59 = !DILocation(line: 38, column: 14, scope: !25)
!60 = !DILocation(line: 38, column: 5, scope: !25)
!61 = !DILocation(line: 35, column: 27, scope: !62)
!62 = distinct !DILexicalBlock(scope: !25, file: !10, line: 34, column: 21)
!63 = !DILocation(line: 35, column: 21, scope: !62)
!64 = !DILocation(line: 35, column: 15, scope: !62)
!65 = !DILocation(line: 35, column: 9, scope: !62)
!66 = !DILocation(line: 35, column: 19, scope: !62)
!67 = distinct !{!67, !45, !68}
!68 = !DILocation(line: 36, column: 5, scope: !25)
!69 = !DILocation(line: 0, scope: !38)
!70 = !DILocation(line: 42, column: 26, scope: !71)
!71 = distinct !DILexicalBlock(scope: !38, file: !10, line: 42, column: 5)
!72 = !DILocation(line: 42, column: 5, scope: !38)
!73 = !DILocation(line: 39, column: 27, scope: !74)
!74 = distinct !DILexicalBlock(scope: !25, file: !10, line: 38, column: 23)
!75 = !DILocation(line: 39, column: 21, scope: !74)
!76 = !DILocation(line: 39, column: 15, scope: !74)
!77 = !DILocation(line: 39, column: 9, scope: !74)
!78 = !DILocation(line: 39, column: 19, scope: !74)
!79 = distinct !{!79, !60, !80}
!80 = !DILocation(line: 40, column: 5, scope: !25)
!81 = !DILocation(line: 45, column: 1, scope: !25)
!82 = !DILocation(line: 43, column: 19, scope: !83)
!83 = distinct !DILexicalBlock(scope: !71, file: !10, line: 42, column: 40)
!84 = !DILocation(line: 43, column: 9, scope: !83)
!85 = !DILocation(line: 43, column: 17, scope: !83)
!86 = !DILocation(line: 42, column: 35, scope: !71)
!87 = distinct !{!87, !72, !88}
!88 = !DILocation(line: 44, column: 5, scope: !38)
!89 = distinct !DISubprogram(name: "merge_sort", scope: !10, file: !10, line: 47, type: !90, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !92)
!90 = !DISubroutineType(types: !91)
!91 = !{null, !6, !6, !7, !7}
!92 = !{!93, !94, !95, !96, !97}
!93 = !DILocalVariable(name: "data", arg: 1, scope: !89, file: !10, line: 47, type: !6)
!94 = !DILocalVariable(name: "temp", arg: 2, scope: !89, file: !10, line: 47, type: !6)
!95 = !DILocalVariable(name: "left", arg: 3, scope: !89, file: !10, line: 47, type: !7)
!96 = !DILocalVariable(name: "right", arg: 4, scope: !89, file: !10, line: 47, type: !7)
!97 = !DILocalVariable(name: "mid", scope: !89, file: !10, line: 50, type: !7)
!98 = !DILocation(line: 0, scope: !89)
!99 = !DILocation(line: 48, column: 15, scope: !100)
!100 = distinct !DILexicalBlock(scope: !89, file: !10, line: 48, column: 9)
!101 = !DILocation(line: 48, column: 22, scope: !100)
!102 = !DILocation(line: 48, column: 9, scope: !89)
!103 = !DILocation(line: 50, column: 21, scope: !89)
!104 = !DILocation(line: 50, column: 30, scope: !89)
!105 = !DILocation(line: 51, column: 5, scope: !89)
!106 = !DILocation(line: 52, column: 5, scope: !89)
!107 = !DILocation(line: 53, column: 5, scope: !89)
!108 = !DILocation(line: 54, column: 1, scope: !89)
!109 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 56, type: !110, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !114)
!110 = !DISubroutineType(types: !111)
!111 = !{!7, !7, !112}
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!114 = !{!115, !116, !117, !118, !119, !120}
!115 = !DILocalVariable(name: "argc", arg: 1, scope: !109, file: !10, line: 56, type: !7)
!116 = !DILocalVariable(name: "argv", arg: 2, scope: !109, file: !10, line: 56, type: !112)
!117 = !DILocalVariable(name: "n", scope: !109, file: !10, line: 61, type: !7)
!118 = !DILocalVariable(name: "data", scope: !109, file: !10, line: 63, type: !6)
!119 = !DILocalVariable(name: "temp", scope: !109, file: !10, line: 66, type: !6)
!120 = !DILocalVariable(name: "i", scope: !121, file: !10, line: 72, type: !7)
!121 = distinct !DILexicalBlock(scope: !109, file: !10, line: 72, column: 5)
!122 = !DILocation(line: 0, scope: !109)
!123 = !DILocation(line: 57, column: 14, scope: !124)
!124 = distinct !DILexicalBlock(scope: !109, file: !10, line: 57, column: 9)
!125 = !DILocation(line: 57, column: 9, scope: !109)
!126 = !DILocation(line: 61, column: 18, scope: !109)
!127 = !DILocation(line: 63, column: 31, scope: !109)
!128 = !DILocation(line: 63, column: 48, scope: !109)
!129 = !DILocation(line: 63, column: 24, scope: !109)
!130 = !DILocation(line: 63, column: 17, scope: !109)
!131 = !DILocation(line: 64, column: 10, scope: !132)
!132 = distinct !DILexicalBlock(scope: !109, file: !10, line: 64, column: 9)
!133 = !DILocation(line: 64, column: 9, scope: !109)
!134 = !DILocation(line: 66, column: 24, scope: !109)
!135 = !DILocation(line: 66, column: 17, scope: !109)
!136 = !DILocation(line: 67, column: 10, scope: !137)
!137 = distinct !DILexicalBlock(scope: !109, file: !10, line: 67, column: 9)
!138 = !DILocation(line: 67, column: 9, scope: !109)
!139 = !DILocation(line: 0, scope: !121)
!140 = !DILocation(line: 72, column: 23, scope: !141)
!141 = distinct !DILexicalBlock(scope: !121, file: !10, line: 72, column: 5)
!142 = !DILocation(line: 72, column: 5, scope: !121)
!143 = !DILocation(line: 68, column: 9, scope: !144)
!144 = distinct !DILexicalBlock(scope: !137, file: !10, line: 67, column: 16)
!145 = !DILocation(line: 69, column: 9, scope: !144)
!146 = !DILocation(line: 76, column: 5, scope: !109)
!147 = !DILocation(line: 78, column: 14, scope: !109)
!148 = !DILocation(line: 78, column: 12, scope: !109)
!149 = !DILocation(line: 80, column: 5, scope: !109)
!150 = !DILocation(line: 81, column: 5, scope: !109)
!151 = !DILocation(line: 83, column: 5, scope: !109)
!152 = !DILocation(line: 84, column: 5, scope: !109)
!153 = !DILocation(line: 73, column: 31, scope: !154)
!154 = distinct !DILexicalBlock(scope: !141, file: !10, line: 72, column: 33)
!155 = !DILocation(line: 73, column: 24, scope: !154)
!156 = !{!157, !157, i64 0}
!157 = !{!"any pointer", !51, i64 0}
!158 = !DILocation(line: 73, column: 19, scope: !154)
!159 = !DILocation(line: 73, column: 9, scope: !154)
!160 = !DILocation(line: 73, column: 17, scope: !154)
!161 = distinct !{!161, !142, !162}
!162 = !DILocation(line: 74, column: 5, scope: !121)
!163 = !DILocation(line: 85, column: 1, scope: !109)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/iqr.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/iqr.c"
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

; Function Attrs: nofree nounwind uwtable
define dso_local void @quicksort(i32* %arr, i32 %left, i32 %right) local_unnamed_addr #1 !dbg !41 {
entry:
  br label %tailrecurse, !dbg !51

tailrecurse:                                      ; preds = %if.end25, %entry
  %left.tr = phi i32 [ %left, %entry ], [ %i.2, %if.end25 ]
  call void @llvm.dbg.value(metadata i32* %arr, metadata !45, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %left.tr, metadata !46, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %right, metadata !47, metadata !DIExpression()), !dbg !53
  %cmp = icmp slt i32 %left.tr, %right, !dbg !54
  br i1 %cmp, label %if.end, label %return, !dbg !56

if.end:                                           ; preds = %tailrecurse
  %add = add nsw i32 %left.tr, %right, !dbg !57
  %div = sdiv i32 %add, 2, !dbg !58
  %idxprom = sext i32 %div to i64, !dbg !59
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !59
  %0 = load i32, i32* %arrayidx, align 4, !dbg !59, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %0, metadata !48, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %left.tr, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %right, metadata !50, metadata !DIExpression()), !dbg !53
  br label %while.cond2.preheader, !dbg !60

while.cond2.preheader:                            ; preds = %if.end, %if.end21
  %j.064 = phi i32 [ %right, %if.end ], [ %j.2, %if.end21 ]
  %i.063 = phi i32 [ %left.tr, %if.end ], [ %i.2, %if.end21 ]
  call void @llvm.dbg.value(metadata i32 %j.064, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.063, metadata !49, metadata !DIExpression()), !dbg !53
  %1 = sext i32 %i.063 to i64, !dbg !61
  br label %while.cond2, !dbg !61

while.cond2:                                      ; preds = %while.cond2, %while.cond2.preheader
  %indvars.iv = phi i64 [ %indvars.iv.next, %while.cond2 ], [ %1, %while.cond2.preheader ], !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  %arrayidx4 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !63
  %2 = load i32, i32* %arrayidx4, align 4, !dbg !63, !tbaa !33
  %cmp5 = icmp slt i32 %2, %0, !dbg !64
  %indvars.iv.next = add i64 %indvars.iv, 1, !dbg !65
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !49, metadata !DIExpression()), !dbg !53
  br i1 %cmp5, label %while.cond2, label %while.cond7.preheader, !dbg !61, !llvm.loop !66

while.cond7.preheader:                            ; preds = %while.cond2
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  %arrayidx4.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !63
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !49, metadata !DIExpression()), !dbg !53
  %3 = trunc i64 %indvars.iv to i32, !dbg !53
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %3, metadata !49, metadata !DIExpression()), !dbg !53
  %4 = sext i32 %j.064 to i64, !dbg !67
  br label %while.cond7, !dbg !67

while.cond7:                                      ; preds = %while.cond7, %while.cond7.preheader
  %indvars.iv67 = phi i64 [ %indvars.iv.next68, %while.cond7 ], [ %4, %while.cond7.preheader ], !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  %arrayidx9 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv67, !dbg !68
  %5 = load i32, i32* %arrayidx9, align 4, !dbg !68, !tbaa !33
  %cmp10 = icmp sgt i32 %5, %0, !dbg !69
  %indvars.iv.next68 = add i64 %indvars.iv67, -1, !dbg !70
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next68, metadata !50, metadata !DIExpression()), !dbg !53
  br i1 %cmp10, label %while.cond7, label %while.end12, !dbg !67, !llvm.loop !71

while.end12:                                      ; preds = %while.cond7
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i64 %indvars.iv67, metadata !50, metadata !DIExpression()), !dbg !53
  %6 = trunc i64 %indvars.iv67 to i32, !dbg !53
  call void @llvm.dbg.value(metadata i32 %6, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %6, metadata !50, metadata !DIExpression()), !dbg !53
  %cmp13 = icmp sgt i32 %3, %6, !dbg !72
  br i1 %cmp13, label %if.end21, label %if.then14, !dbg !74

if.then14:                                        ; preds = %while.end12
  %arrayidx9.le = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv67, !dbg !68
  call void @llvm.dbg.value(metadata i32* %arrayidx4.le, metadata !28, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32* %arrayidx9.le, metadata !29, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i32 %2, metadata !30, metadata !DIExpression()), !dbg !75
  store i32 %5, i32* %arrayidx4.le, align 4, !dbg !78, !tbaa !33
  store i32 %2, i32* %arrayidx9.le, align 4, !dbg !79, !tbaa !33
  %inc19 = add nsw i32 %3, 1, !dbg !80
  call void @llvm.dbg.value(metadata i32 %inc19, metadata !49, metadata !DIExpression()), !dbg !53
  %dec20 = add nsw i32 %6, -1, !dbg !81
  call void @llvm.dbg.value(metadata i32 %dec20, metadata !50, metadata !DIExpression()), !dbg !53
  br label %if.end21, !dbg !82

if.end21:                                         ; preds = %while.end12, %if.then14
  %i.2 = phi i32 [ %inc19, %if.then14 ], [ %3, %while.end12 ], !dbg !53
  %j.2 = phi i32 [ %dec20, %if.then14 ], [ %6, %while.end12 ], !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  %cmp1 = icmp sgt i32 %i.2, %j.2, !dbg !83
  br i1 %cmp1, label %while.end22, label %while.cond2.preheader, !dbg !60, !llvm.loop !84

while.end22:                                      ; preds = %if.end21
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %i.2, metadata !49, metadata !DIExpression()), !dbg !53
  call void @llvm.dbg.value(metadata i32 %j.2, metadata !50, metadata !DIExpression()), !dbg !53
  %cmp23 = icmp sgt i32 %j.2, %left.tr, !dbg !86
  br i1 %cmp23, label %if.then24, label %if.end25, !dbg !88

if.then24:                                        ; preds = %while.end22
  tail call void @quicksort(i32* nonnull %arr, i32 %left.tr, i32 %j.2), !dbg !89
  br label %if.end25, !dbg !89

if.end25:                                         ; preds = %if.then24, %while.end22
  %cmp26 = icmp slt i32 %i.2, %right, !dbg !90
  br i1 %cmp26, label %tailrecurse, label %return, !dbg !91

return:                                           ; preds = %if.end25, %tailrecurse
  ret void, !dbg !92
}

; Function Attrs: norecurse nounwind readonly uwtable
define dso_local i32 @get_quartile(i32* nocapture readonly %sorted, i32 %n, i32 %quartile) local_unnamed_addr #2 !dbg !93 {
entry:
  call void @llvm.dbg.value(metadata i32* %sorted, metadata !97, metadata !DIExpression()), !dbg !101
  call void @llvm.dbg.value(metadata i32 %n, metadata !98, metadata !DIExpression()), !dbg !101
  call void @llvm.dbg.value(metadata i32 %quartile, metadata !99, metadata !DIExpression()), !dbg !101
  %sub = add nsw i32 %n, -1, !dbg !102
  %mul = mul nsw i32 %sub, %quartile, !dbg !103
  %div = sdiv i32 %mul, 4, !dbg !104
  call void @llvm.dbg.value(metadata i32 %div, metadata !100, metadata !DIExpression()), !dbg !101
  %idxprom = sext i32 %div to i64, !dbg !105
  %arrayidx = getelementptr inbounds i32, i32* %sorted, i64 %idxprom, !dbg !105
  %0 = load i32, i32* %arrayidx, align 4, !dbg !105, !tbaa !33
  ret i32 %0, !dbg !106
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #3 !dbg !107 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !113, metadata !DIExpression()), !dbg !122
  call void @llvm.dbg.value(metadata i8** %argv, metadata !114, metadata !DIExpression()), !dbg !122
  %cmp = icmp slt i32 %argc, 2, !dbg !123
  br i1 %cmp, label %return, label %if.end, !dbg !125

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !126
  call void @llvm.dbg.value(metadata i32 %sub, metadata !115, metadata !DIExpression()), !dbg !122
  %conv = sext i32 %sub to i64, !dbg !127
  %mul = shl nuw nsw i64 %conv, 2, !dbg !128
  %call = tail call i8* @malloc(i64 %mul), !dbg !129
  %0 = bitcast i8* %call to i32*, !dbg !130
  call void @llvm.dbg.value(metadata i32* %0, metadata !116, metadata !DIExpression()), !dbg !122
  %tobool = icmp eq i8* %call, null, !dbg !131
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !133

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !117, metadata !DIExpression()), !dbg !134
  %wide.trip.count = zext i32 %sub to i64, !dbg !135
  br label %for.body, !dbg !137

for.cond.cleanup:                                 ; preds = %for.body
  %sub8 = add nsw i32 %argc, -2, !dbg !138
  tail call void @quicksort(i32* nonnull %0, i32 0, i32 %sub8), !dbg !139
  call void @llvm.dbg.value(metadata i32* %0, metadata !97, metadata !DIExpression()), !dbg !140
  call void @llvm.dbg.value(metadata i32 %sub, metadata !98, metadata !DIExpression()), !dbg !140
  call void @llvm.dbg.value(metadata i32 1, metadata !99, metadata !DIExpression()), !dbg !140
  %div.i = sdiv i32 %sub8, 4, !dbg !142
  call void @llvm.dbg.value(metadata i32 %div.i, metadata !100, metadata !DIExpression()), !dbg !140
  %idxprom.i = sext i32 %div.i to i64, !dbg !143
  %arrayidx.i = getelementptr inbounds i32, i32* %0, i64 %idxprom.i, !dbg !143
  %1 = load i32, i32* %arrayidx.i, align 4, !dbg !143, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %1, metadata !119, metadata !DIExpression()), !dbg !122
  call void @llvm.dbg.value(metadata i32* %0, metadata !97, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.value(metadata i32 %sub, metadata !98, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.value(metadata i32 3, metadata !99, metadata !DIExpression()), !dbg !144
  %mul.i = mul nsw i32 %sub8, 3, !dbg !146
  %div.i34 = sdiv i32 %mul.i, 4, !dbg !147
  call void @llvm.dbg.value(metadata i32 %div.i34, metadata !100, metadata !DIExpression()), !dbg !144
  %idxprom.i35 = sext i32 %div.i34 to i64, !dbg !148
  %arrayidx.i36 = getelementptr inbounds i32, i32* %0, i64 %idxprom.i35, !dbg !148
  %2 = load i32, i32* %arrayidx.i36, align 4, !dbg !148, !tbaa !33
  call void @llvm.dbg.value(metadata i32 %2, metadata !120, metadata !DIExpression()), !dbg !122
  %sub11 = sub nsw i32 %2, %1, !dbg !149
  call void @llvm.dbg.value(metadata i32 %sub11, metadata !121, metadata !DIExpression()), !dbg !122
  store i32 %sub11, i32* @result, align 4, !dbg !150, !tbaa !33
  tail call void @free(i8* nonnull %call), !dbg !151
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !152
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !117, metadata !DIExpression()), !dbg !134
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !153
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !155
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !155, !tbaa !156
  %call5 = tail call i32 @atoi(i8* %3), !dbg !158
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !159
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !160, !tbaa !33
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !117, metadata !DIExpression()), !dbg !134
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !135
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !137, !llvm.loop !161

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !122
  ret i32 %retval.1, !dbg !163
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #4

; Function Attrs: nofree nounwind readonly
declare !dbg !8 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind
declare !dbg !15 dso_local void @free(i8* nocapture) local_unnamed_addr #6

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #7

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #8

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { norecurse nounwind readonly uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #7 = { nounwind readnone speculatable willreturn }
attributes #8 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !19, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/iqr.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !15}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DISubprogram(name: "atoi", scope: !9, file: !9, line: 18, type: !10, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/iqr.c", directory: "/CC-Artifact")
!10 = !DISubroutineType(types: !11)
!11 = !{!7, !12}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DISubprogram(name: "free", scope: !9, file: !9, line: 20, type: !16, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!19 = !{!0}
!20 = !{i32 7, !"Dwarf Version", i32 4}
!21 = !{i32 2, !"Debug Info Version", i32 3}
!22 = !{i32 1, !"wchar_size", i32 4}
!23 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!24 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !25, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !27)
!25 = !DISubroutineType(types: !26)
!26 = !{null, !6, !6}
!27 = !{!28, !29, !30}
!28 = !DILocalVariable(name: "a", arg: 1, scope: !24, file: !9, line: 25, type: !6)
!29 = !DILocalVariable(name: "b", arg: 2, scope: !24, file: !9, line: 25, type: !6)
!30 = !DILocalVariable(name: "tmp", scope: !24, file: !9, line: 26, type: !7)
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
!41 = distinct !DISubprogram(name: "quicksort", scope: !9, file: !9, line: 32, type: !42, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !44)
!42 = !DISubroutineType(types: !43)
!43 = !{null, !6, !7, !7}
!44 = !{!45, !46, !47, !48, !49, !50}
!45 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !9, line: 32, type: !6)
!46 = !DILocalVariable(name: "left", arg: 2, scope: !41, file: !9, line: 32, type: !7)
!47 = !DILocalVariable(name: "right", arg: 3, scope: !41, file: !9, line: 32, type: !7)
!48 = !DILocalVariable(name: "pivot", scope: !41, file: !9, line: 34, type: !7)
!49 = !DILocalVariable(name: "i", scope: !41, file: !9, line: 35, type: !7)
!50 = !DILocalVariable(name: "j", scope: !41, file: !9, line: 35, type: !7)
!51 = !DILocation(line: 46, column: 20, scope: !52)
!52 = distinct !DILexicalBlock(scope: !41, file: !9, line: 46, column: 9)
!53 = !DILocation(line: 0, scope: !41)
!54 = !DILocation(line: 33, column: 14, scope: !55)
!55 = distinct !DILexicalBlock(scope: !41, file: !9, line: 33, column: 9)
!56 = !DILocation(line: 33, column: 9, scope: !41)
!57 = !DILocation(line: 34, column: 27, scope: !41)
!58 = !DILocation(line: 34, column: 36, scope: !41)
!59 = !DILocation(line: 34, column: 17, scope: !41)
!60 = !DILocation(line: 36, column: 5, scope: !41)
!61 = !DILocation(line: 37, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !41, file: !9, line: 36, column: 20)
!63 = !DILocation(line: 37, column: 16, scope: !62)
!64 = !DILocation(line: 37, column: 23, scope: !62)
!65 = !DILocation(line: 37, column: 33, scope: !62)
!66 = distinct !{!66, !61, !65}
!67 = !DILocation(line: 38, column: 9, scope: !62)
!68 = !DILocation(line: 38, column: 16, scope: !62)
!69 = !DILocation(line: 38, column: 23, scope: !62)
!70 = !DILocation(line: 38, column: 33, scope: !62)
!71 = distinct !{!71, !67, !70}
!72 = !DILocation(line: 39, column: 15, scope: !73)
!73 = distinct !DILexicalBlock(scope: !62, file: !9, line: 39, column: 13)
!74 = !DILocation(line: 39, column: 13, scope: !62)
!75 = !DILocation(line: 0, scope: !24, inlinedAt: !76)
!76 = distinct !DILocation(line: 40, column: 13, scope: !77)
!77 = distinct !DILexicalBlock(scope: !73, file: !9, line: 39, column: 21)
!78 = !DILocation(line: 27, column: 8, scope: !24, inlinedAt: !76)
!79 = !DILocation(line: 28, column: 8, scope: !24, inlinedAt: !76)
!80 = !DILocation(line: 41, column: 14, scope: !77)
!81 = !DILocation(line: 42, column: 14, scope: !77)
!82 = !DILocation(line: 43, column: 9, scope: !77)
!83 = !DILocation(line: 36, column: 14, scope: !41)
!84 = distinct !{!84, !60, !85}
!85 = !DILocation(line: 44, column: 5, scope: !41)
!86 = !DILocation(line: 45, column: 14, scope: !87)
!87 = distinct !DILexicalBlock(scope: !41, file: !9, line: 45, column: 9)
!88 = !DILocation(line: 45, column: 9, scope: !41)
!89 = !DILocation(line: 45, column: 19, scope: !87)
!90 = !DILocation(line: 46, column: 11, scope: !52)
!91 = !DILocation(line: 46, column: 9, scope: !41)
!92 = !DILocation(line: 47, column: 1, scope: !41)
!93 = distinct !DISubprogram(name: "get_quartile", scope: !9, file: !9, line: 50, type: !94, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !96)
!94 = !DISubroutineType(types: !95)
!95 = !{!7, !6, !7, !7}
!96 = !{!97, !98, !99, !100}
!97 = !DILocalVariable(name: "sorted", arg: 1, scope: !93, file: !9, line: 50, type: !6)
!98 = !DILocalVariable(name: "n", arg: 2, scope: !93, file: !9, line: 50, type: !7)
!99 = !DILocalVariable(name: "quartile", arg: 3, scope: !93, file: !9, line: 50, type: !7)
!100 = !DILocalVariable(name: "index", scope: !93, file: !9, line: 51, type: !7)
!101 = !DILocation(line: 0, scope: !93)
!102 = !DILocation(line: 51, column: 32, scope: !93)
!103 = !DILocation(line: 51, column: 27, scope: !93)
!104 = !DILocation(line: 51, column: 38, scope: !93)
!105 = !DILocation(line: 52, column: 12, scope: !93)
!106 = !DILocation(line: 52, column: 5, scope: !93)
!107 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 55, type: !108, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !112)
!108 = !DISubroutineType(types: !109)
!109 = !{!7, !7, !110}
!110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 64)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!112 = !{!113, !114, !115, !116, !117, !119, !120, !121}
!113 = !DILocalVariable(name: "argc", arg: 1, scope: !107, file: !9, line: 55, type: !7)
!114 = !DILocalVariable(name: "argv", arg: 2, scope: !107, file: !9, line: 55, type: !110)
!115 = !DILocalVariable(name: "n", scope: !107, file: !9, line: 60, type: !7)
!116 = !DILocalVariable(name: "arr", scope: !107, file: !9, line: 61, type: !6)
!117 = !DILocalVariable(name: "i", scope: !118, file: !9, line: 66, type: !7)
!118 = distinct !DILexicalBlock(scope: !107, file: !9, line: 66, column: 5)
!119 = !DILocalVariable(name: "q1", scope: !107, file: !9, line: 73, type: !7)
!120 = !DILocalVariable(name: "q3", scope: !107, file: !9, line: 74, type: !7)
!121 = !DILocalVariable(name: "iqr", scope: !107, file: !9, line: 76, type: !7)
!122 = !DILocation(line: 0, scope: !107)
!123 = !DILocation(line: 56, column: 14, scope: !124)
!124 = distinct !DILexicalBlock(scope: !107, file: !9, line: 56, column: 9)
!125 = !DILocation(line: 56, column: 9, scope: !107)
!126 = !DILocation(line: 60, column: 18, scope: !107)
!127 = !DILocation(line: 61, column: 30, scope: !107)
!128 = !DILocation(line: 61, column: 32, scope: !107)
!129 = !DILocation(line: 61, column: 23, scope: !107)
!130 = !DILocation(line: 61, column: 16, scope: !107)
!131 = !DILocation(line: 62, column: 10, scope: !132)
!132 = distinct !DILexicalBlock(scope: !107, file: !9, line: 62, column: 9)
!133 = !DILocation(line: 62, column: 9, scope: !107)
!134 = !DILocation(line: 0, scope: !118)
!135 = !DILocation(line: 66, column: 23, scope: !136)
!136 = distinct !DILexicalBlock(scope: !118, file: !9, line: 66, column: 5)
!137 = !DILocation(line: 66, column: 5, scope: !118)
!138 = !DILocation(line: 71, column: 25, scope: !107)
!139 = !DILocation(line: 71, column: 5, scope: !107)
!140 = !DILocation(line: 0, scope: !93, inlinedAt: !141)
!141 = distinct !DILocation(line: 73, column: 14, scope: !107)
!142 = !DILocation(line: 51, column: 38, scope: !93, inlinedAt: !141)
!143 = !DILocation(line: 52, column: 12, scope: !93, inlinedAt: !141)
!144 = !DILocation(line: 0, scope: !93, inlinedAt: !145)
!145 = distinct !DILocation(line: 74, column: 14, scope: !107)
!146 = !DILocation(line: 51, column: 27, scope: !93, inlinedAt: !145)
!147 = !DILocation(line: 51, column: 38, scope: !93, inlinedAt: !145)
!148 = !DILocation(line: 52, column: 12, scope: !93, inlinedAt: !145)
!149 = !DILocation(line: 76, column: 18, scope: !107)
!150 = !DILocation(line: 77, column: 12, scope: !107)
!151 = !DILocation(line: 79, column: 5, scope: !107)
!152 = !DILocation(line: 81, column: 5, scope: !107)
!153 = !DILocation(line: 67, column: 30, scope: !154)
!154 = distinct !DILexicalBlock(scope: !136, file: !9, line: 66, column: 33)
!155 = !DILocation(line: 67, column: 23, scope: !154)
!156 = !{!157, !157, i64 0}
!157 = !{!"any pointer", !35, i64 0}
!158 = !DILocation(line: 67, column: 18, scope: !154)
!159 = !DILocation(line: 67, column: 9, scope: !154)
!160 = !DILocation(line: 67, column: 16, scope: !154)
!161 = distinct !{!161, !137, !162}
!162 = !DILocation(line: 68, column: 5, scope: !118)
!163 = !DILocation(line: 84, column: 1, scope: !107)

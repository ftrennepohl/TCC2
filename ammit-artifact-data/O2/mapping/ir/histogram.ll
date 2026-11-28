; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !28 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !34, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i8** %argv, metadata !35, metadata !DIExpression()), !dbg !49
  %cmp = icmp slt i32 %argc, 2, !dbg !50
  br i1 %cmp, label %return, label %if.end, !dbg !52

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !53
  %conv = sext i32 %sub to i64, !dbg !54
  %mul = shl nuw nsw i64 %conv, 3, !dbg !55
  %call = tail call i8* @malloc(i64 %mul), !dbg !56
  %0 = bitcast i8* %call to %struct.Pair*, !dbg !57
  call void @llvm.dbg.value(metadata %struct.Pair* %0, metadata !36, metadata !DIExpression()), !dbg !49
  %tobool = icmp eq i8* %call, null, !dbg !58
  br i1 %tobool, label %return, label %for.body.preheader, !dbg !60

for.body.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 1, metadata !38, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 0, metadata !37, metadata !DIExpression()), !dbg !49
  %wide.trip.count104 = zext i32 %argc to i64, !dbg !62
  br label %for.body, !dbg !63

for.cond36.preheader:                             ; preds = %if.end30
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata i32 0, metadata !47, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 0, metadata !46, metadata !DIExpression()), !dbg !49
  %cmp3787 = icmp sgt i32 %hist_size.1, 0, !dbg !65
  br i1 %cmp3787, label %for.body40.preheader, label %for.cond.cleanup39, !dbg !67

for.body40.preheader:                             ; preds = %for.cond36.preheader
  %wide.trip.count = zext i32 %hist_size.1 to i64, !dbg !65
  %1 = add nsw i64 %wide.trip.count, -1, !dbg !67
  %xtraiter = and i64 %wide.trip.count, 3, !dbg !67
  %2 = icmp ult i64 %1, 3, !dbg !67
  br i1 %2, label %for.cond.cleanup39.loopexit.unr-lcssa, label %for.body40.preheader.new, !dbg !67

for.body40.preheader.new:                         ; preds = %for.body40.preheader
  %unroll_iter = sub nsw i64 %wide.trip.count, %xtraiter, !dbg !67
  br label %for.body40, !dbg !67

for.body:                                         ; preds = %if.end30, %for.body.preheader
  %indvars.iv102 = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next103, %if.end30 ]
  %hist_size.093 = phi i32 [ 0, %for.body.preheader ], [ %hist_size.1, %if.end30 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv102, metadata !38, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 %hist_size.093, metadata !37, metadata !DIExpression()), !dbg !49
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv102, !dbg !68
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !68, !tbaa !69
  %call5 = tail call i32 @atoi(i8* %3), !dbg !73
  call void @llvm.dbg.value(metadata i32 %call5, metadata !40, metadata !DIExpression()), !dbg !74
  call void @llvm.dbg.value(metadata i32 0, metadata !43, metadata !DIExpression()), !dbg !74
  call void @llvm.dbg.value(metadata i32 0, metadata !44, metadata !DIExpression()), !dbg !75
  %cmp790 = icmp sgt i32 %hist_size.093, 0, !dbg !76
  br i1 %cmp790, label %for.body10.preheader, label %if.then22, !dbg !78

for.body10.preheader:                             ; preds = %for.body
  %wide.trip.count100 = zext i32 %hist_size.093 to i64, !dbg !76
  br label %for.body10, !dbg !78

for.cond6:                                        ; preds = %for.body10
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next99, metadata !44, metadata !DIExpression()), !dbg !75
  %exitcond101 = icmp eq i64 %indvars.iv.next99, %wide.trip.count100, !dbg !76
  br i1 %exitcond101, label %if.then22, label %for.body10, !dbg !78, !llvm.loop !79

for.body10:                                       ; preds = %for.cond6, %for.body10.preheader
  %indvars.iv98 = phi i64 [ 0, %for.body10.preheader ], [ %indvars.iv.next99, %for.cond6 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv98, metadata !44, metadata !DIExpression()), !dbg !75
  %value13 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv98, i32 0, !dbg !81
  %4 = load i32, i32* %value13, align 4, !dbg !81, !tbaa !84
  %cmp14 = icmp eq i32 %4, %call5, !dbg !87
  %indvars.iv.next99 = add nuw nsw i64 %indvars.iv98, 1, !dbg !88
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next99, metadata !44, metadata !DIExpression()), !dbg !75
  br i1 %cmp14, label %if.then16, label %for.cond6, !dbg !89

if.then16:                                        ; preds = %for.body10
  call void @llvm.dbg.value(metadata i64 %indvars.iv98, metadata !44, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i64 %indvars.iv98, metadata !44, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i64 %indvars.iv98, metadata !44, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i64 %indvars.iv98, metadata !44, metadata !DIExpression()), !dbg !75
  %idxprom11.le = and i64 %indvars.iv98, 4294967295, !dbg !90
  call void @llvm.dbg.value(metadata i64 %indvars.iv98, metadata !44, metadata !DIExpression()), !dbg !75
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom11.le, i32 1, !dbg !91
  %5 = load i32, i32* %count, align 4, !dbg !93, !tbaa !94
  %inc = add nsw i32 %5, 1, !dbg !93
  store i32 %inc, i32* %count, align 4, !dbg !93, !tbaa !94
  call void @llvm.dbg.value(metadata i32 undef, metadata !43, metadata !DIExpression()), !dbg !74
  br label %if.end30, !dbg !95

if.then22:                                        ; preds = %for.cond6, %for.body
  call void @llvm.dbg.value(metadata i32 undef, metadata !43, metadata !DIExpression()), !dbg !74
  %idxprom23 = sext i32 %hist_size.093 to i64, !dbg !96
  %value25 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom23, i32 0, !dbg !99
  store i32 %call5, i32* %value25, align 4, !dbg !100, !tbaa !84
  %count28 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom23, i32 1, !dbg !101
  store i32 1, i32* %count28, align 4, !dbg !102, !tbaa !94
  %inc29 = add nsw i32 %hist_size.093, 1, !dbg !103
  call void @llvm.dbg.value(metadata i32 %inc29, metadata !37, metadata !DIExpression()), !dbg !49
  br label %if.end30, !dbg !104

if.end30:                                         ; preds = %if.then16, %if.then22
  %hist_size.1 = phi i32 [ %inc29, %if.then22 ], [ %hist_size.093, %if.then16 ], !dbg !49
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  %indvars.iv.next103 = add nuw nsw i64 %indvars.iv102, 1, !dbg !105
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next103, metadata !38, metadata !DIExpression()), !dbg !61
  %exitcond105 = icmp eq i64 %indvars.iv.next103, %wide.trip.count104, !dbg !62
  br i1 %exitcond105, label %for.cond36.preheader, label %for.body, !dbg !63, !llvm.loop !106

for.cond.cleanup39.loopexit.unr-lcssa:            ; preds = %for.body40, %for.body40.preheader
  %add.lcssa.ph = phi i32 [ undef, %for.body40.preheader ], [ %add.3, %for.body40 ]
  %indvars.iv.unr = phi i64 [ 0, %for.body40.preheader ], [ %indvars.iv.next.3, %for.body40 ]
  %checksum.088.unr = phi i32 [ 0, %for.body40.preheader ], [ %add.3, %for.body40 ]
  %lcmp.mod = icmp eq i64 %xtraiter, 0, !dbg !67
  br i1 %lcmp.mod, label %for.cond.cleanup39, label %for.body40.epil, !dbg !67

for.body40.epil:                                  ; preds = %for.cond.cleanup39.loopexit.unr-lcssa, %for.body40.epil
  %indvars.iv.epil = phi i64 [ %indvars.iv.next.epil, %for.body40.epil ], [ %indvars.iv.unr, %for.cond.cleanup39.loopexit.unr-lcssa ]
  %checksum.088.epil = phi i32 [ %add.epil, %for.body40.epil ], [ %checksum.088.unr, %for.cond.cleanup39.loopexit.unr-lcssa ]
  %epil.iter = phi i64 [ %epil.iter.sub, %for.body40.epil ], [ %xtraiter, %for.cond.cleanup39.loopexit.unr-lcssa ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv.epil, metadata !47, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %checksum.088.epil, metadata !46, metadata !DIExpression()), !dbg !49
  %value43.epil = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv.epil, i32 0, !dbg !108
  %6 = load i32, i32* %value43.epil, align 4, !dbg !108, !tbaa !84
  %count46.epil = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv.epil, i32 1, !dbg !110
  %7 = load i32, i32* %count46.epil, align 4, !dbg !110, !tbaa !94
  %mul47.epil = mul nsw i32 %7, %6, !dbg !111
  %add.epil = add nsw i32 %mul47.epil, %checksum.088.epil, !dbg !112
  call void @llvm.dbg.value(metadata i32 %add.epil, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next.epil = add nuw nsw i64 %indvars.iv.epil, 1, !dbg !113
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.epil, metadata !47, metadata !DIExpression()), !dbg !64
  %epil.iter.sub = add i64 %epil.iter, -1, !dbg !67
  %epil.iter.cmp = icmp eq i64 %epil.iter.sub, 0, !dbg !67
  br i1 %epil.iter.cmp, label %for.cond.cleanup39, label %for.body40.epil, !dbg !67, !llvm.loop !114

for.cond.cleanup39:                               ; preds = %for.cond.cleanup39.loopexit.unr-lcssa, %for.body40.epil, %for.cond36.preheader
  %checksum.0.lcssa = phi i32 [ 0, %for.cond36.preheader ], [ %add.lcssa.ph, %for.cond.cleanup39.loopexit.unr-lcssa ], [ %add.epil, %for.body40.epil ], !dbg !49
  call void @llvm.dbg.value(metadata i32 %checksum.0.lcssa, metadata !46, metadata !DIExpression()), !dbg !49
  store i32 %checksum.0.lcssa, i32* @result, align 4, !dbg !116, !tbaa !117
  tail call void @free(i8* nonnull %call), !dbg !118
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !119
  br label %return

for.body40:                                       ; preds = %for.body40, %for.body40.preheader.new
  %indvars.iv = phi i64 [ 0, %for.body40.preheader.new ], [ %indvars.iv.next.3, %for.body40 ]
  %checksum.088 = phi i32 [ 0, %for.body40.preheader.new ], [ %add.3, %for.body40 ]
  %niter = phi i64 [ %unroll_iter, %for.body40.preheader.new ], [ %niter.nsub.3, %for.body40 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !47, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %checksum.088, metadata !46, metadata !DIExpression()), !dbg !49
  %value43 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv, i32 0, !dbg !108
  %8 = load i32, i32* %value43, align 4, !dbg !108, !tbaa !84
  %count46 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv, i32 1, !dbg !110
  %9 = load i32, i32* %count46, align 4, !dbg !110, !tbaa !94
  %mul47 = mul nsw i32 %9, %8, !dbg !111
  %add = add nsw i32 %mul47, %checksum.088, !dbg !112
  call void @llvm.dbg.value(metadata i32 %add, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next = or i64 %indvars.iv, 1, !dbg !113
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !47, metadata !DIExpression()), !dbg !64
  %value43.1 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv.next, i32 0, !dbg !108
  %10 = load i32, i32* %value43.1, align 4, !dbg !108, !tbaa !84
  %count46.1 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv.next, i32 1, !dbg !110
  %11 = load i32, i32* %count46.1, align 4, !dbg !110, !tbaa !94
  %mul47.1 = mul nsw i32 %11, %10, !dbg !111
  %add.1 = add nsw i32 %mul47.1, %add, !dbg !112
  call void @llvm.dbg.value(metadata i32 %add.1, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next.1 = or i64 %indvars.iv, 2, !dbg !113
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.1, metadata !47, metadata !DIExpression()), !dbg !64
  %value43.2 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv.next.1, i32 0, !dbg !108
  %12 = load i32, i32* %value43.2, align 4, !dbg !108, !tbaa !84
  %count46.2 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv.next.1, i32 1, !dbg !110
  %13 = load i32, i32* %count46.2, align 4, !dbg !110, !tbaa !94
  %mul47.2 = mul nsw i32 %13, %12, !dbg !111
  %add.2 = add nsw i32 %mul47.2, %add.1, !dbg !112
  call void @llvm.dbg.value(metadata i32 %add.2, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next.2 = or i64 %indvars.iv, 3, !dbg !113
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.2, metadata !47, metadata !DIExpression()), !dbg !64
  %value43.3 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv.next.2, i32 0, !dbg !108
  %14 = load i32, i32* %value43.3, align 4, !dbg !108, !tbaa !84
  %count46.3 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv.next.2, i32 1, !dbg !110
  %15 = load i32, i32* %count46.3, align 4, !dbg !110, !tbaa !94
  %mul47.3 = mul nsw i32 %15, %14, !dbg !111
  %add.3 = add nsw i32 %mul47.3, %add.2, !dbg !112
  call void @llvm.dbg.value(metadata i32 %add.3, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next.3 = add nuw nsw i64 %indvars.iv, 4, !dbg !113
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next.3, metadata !47, metadata !DIExpression()), !dbg !64
  %niter.nsub.3 = add i64 %niter, -4, !dbg !67
  %niter.ncmp.3 = icmp eq i64 %niter.nsub.3, 0, !dbg !67
  br i1 %niter.ncmp.3, label %for.cond.cleanup39.loopexit.unr-lcssa, label %for.body40, !dbg !67, !llvm.loop !120

return:                                           ; preds = %for.cond.cleanup39, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup39 ], [ 1, %if.end ], !dbg !49
  ret i32 %retval.1, !dbg !122
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #1

; Function Attrs: nofree nounwind readonly
declare !dbg !13 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind
declare !dbg !19 dso_local void @free(i8* nocapture) local_unnamed_addr #3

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
!llvm.module.flags = !{!24, !25, !26}
!llvm.ident = !{!27}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 21, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !23, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !13, !19}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 28, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/histogram.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 29, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 30, baseType: !11, size: 32, offset: 32)
!13 = !DISubprogram(name: "atoi", scope: !8, file: !8, line: 24, type: !14, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!14 = !DISubroutineType(types: !15)
!15 = !{!11, !16}
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!19 = !DISubprogram(name: "free", scope: !8, file: !8, line: 26, type: !20, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!20 = !DISubroutineType(types: !21)
!21 = !{null, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!23 = !{!0}
!24 = !{i32 7, !"Dwarf Version", i32 4}
!25 = !{i32 2, !"Debug Info Version", i32 3}
!26 = !{i32 1, !"wchar_size", i32 4}
!27 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!28 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 33, type: !29, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !33)
!29 = !DISubroutineType(types: !30)
!30 = !{!11, !11, !31}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!33 = !{!34, !35, !36, !37, !38, !40, !43, !44, !46, !47}
!34 = !DILocalVariable(name: "argc", arg: 1, scope: !28, file: !8, line: 33, type: !11)
!35 = !DILocalVariable(name: "argv", arg: 2, scope: !28, file: !8, line: 33, type: !31)
!36 = !DILocalVariable(name: "hist", scope: !28, file: !8, line: 39, type: !6)
!37 = !DILocalVariable(name: "hist_size", scope: !28, file: !8, line: 44, type: !11)
!38 = !DILocalVariable(name: "i", scope: !39, file: !8, line: 46, type: !11)
!39 = distinct !DILexicalBlock(scope: !28, file: !8, line: 46, column: 5)
!40 = !DILocalVariable(name: "value", scope: !41, file: !8, line: 47, type: !11)
!41 = distinct !DILexicalBlock(scope: !42, file: !8, line: 46, column: 36)
!42 = distinct !DILexicalBlock(scope: !39, file: !8, line: 46, column: 5)
!43 = !DILocalVariable(name: "found", scope: !41, file: !8, line: 48, type: !11)
!44 = !DILocalVariable(name: "j", scope: !45, file: !8, line: 49, type: !11)
!45 = distinct !DILexicalBlock(scope: !41, file: !8, line: 49, column: 9)
!46 = !DILocalVariable(name: "checksum", scope: !28, file: !8, line: 64, type: !11)
!47 = !DILocalVariable(name: "i", scope: !48, file: !8, line: 65, type: !11)
!48 = distinct !DILexicalBlock(scope: !28, file: !8, line: 65, column: 5)
!49 = !DILocation(line: 0, scope: !28)
!50 = !DILocation(line: 34, column: 14, scope: !51)
!51 = distinct !DILexicalBlock(scope: !28, file: !8, line: 34, column: 9)
!52 = !DILocation(line: 34, column: 9, scope: !28)
!53 = !DILocation(line: 39, column: 53, scope: !28)
!54 = !DILocation(line: 39, column: 47, scope: !28)
!55 = !DILocation(line: 39, column: 58, scope: !28)
!56 = !DILocation(line: 39, column: 40, scope: !28)
!57 = !DILocation(line: 39, column: 25, scope: !28)
!58 = !DILocation(line: 40, column: 10, scope: !59)
!59 = distinct !DILexicalBlock(scope: !28, file: !8, line: 40, column: 9)
!60 = !DILocation(line: 40, column: 9, scope: !28)
!61 = !DILocation(line: 0, scope: !39)
!62 = !DILocation(line: 46, column: 23, scope: !42)
!63 = !DILocation(line: 46, column: 5, scope: !39)
!64 = !DILocation(line: 0, scope: !48)
!65 = !DILocation(line: 65, column: 23, scope: !66)
!66 = distinct !DILexicalBlock(scope: !48, file: !8, line: 65, column: 5)
!67 = !DILocation(line: 65, column: 5, scope: !48)
!68 = !DILocation(line: 47, column: 26, scope: !41)
!69 = !{!70, !70, i64 0}
!70 = !{!"any pointer", !71, i64 0}
!71 = !{!"omnipotent char", !72, i64 0}
!72 = !{!"Simple C/C++ TBAA"}
!73 = !DILocation(line: 47, column: 21, scope: !41)
!74 = !DILocation(line: 0, scope: !41)
!75 = !DILocation(line: 0, scope: !45)
!76 = !DILocation(line: 49, column: 27, scope: !77)
!77 = distinct !DILexicalBlock(scope: !45, file: !8, line: 49, column: 9)
!78 = !DILocation(line: 49, column: 9, scope: !45)
!79 = distinct !{!79, !78, !80}
!80 = !DILocation(line: 55, column: 9, scope: !45)
!81 = !DILocation(line: 50, column: 25, scope: !82)
!82 = distinct !DILexicalBlock(scope: !83, file: !8, line: 50, column: 17)
!83 = distinct !DILexicalBlock(scope: !77, file: !8, line: 49, column: 45)
!84 = !{!85, !86, i64 0}
!85 = !{!"Pair", !86, i64 0, !86, i64 4}
!86 = !{!"int", !71, i64 0}
!87 = !DILocation(line: 50, column: 31, scope: !82)
!88 = !DILocation(line: 49, column: 40, scope: !77)
!89 = !DILocation(line: 50, column: 17, scope: !83)
!90 = !DILocation(line: 50, column: 17, scope: !82)
!91 = !DILocation(line: 51, column: 25, scope: !92)
!92 = distinct !DILexicalBlock(scope: !82, file: !8, line: 50, column: 41)
!93 = !DILocation(line: 51, column: 30, scope: !92)
!94 = !{!85, !86, i64 4}
!95 = !DILocation(line: 56, column: 13, scope: !41)
!96 = !DILocation(line: 57, column: 13, scope: !97)
!97 = distinct !DILexicalBlock(scope: !98, file: !8, line: 56, column: 21)
!98 = distinct !DILexicalBlock(scope: !41, file: !8, line: 56, column: 13)
!99 = !DILocation(line: 57, column: 29, scope: !97)
!100 = !DILocation(line: 57, column: 35, scope: !97)
!101 = !DILocation(line: 58, column: 29, scope: !97)
!102 = !DILocation(line: 58, column: 35, scope: !97)
!103 = !DILocation(line: 59, column: 22, scope: !97)
!104 = !DILocation(line: 60, column: 9, scope: !97)
!105 = !DILocation(line: 46, column: 31, scope: !42)
!106 = distinct !{!106, !63, !107}
!107 = !DILocation(line: 61, column: 5, scope: !39)
!108 = !DILocation(line: 66, column: 29, scope: !109)
!109 = distinct !DILexicalBlock(scope: !66, file: !8, line: 65, column: 41)
!110 = !DILocation(line: 66, column: 45, scope: !109)
!111 = !DILocation(line: 66, column: 35, scope: !109)
!112 = !DILocation(line: 66, column: 18, scope: !109)
!113 = !DILocation(line: 65, column: 36, scope: !66)
!114 = distinct !{!114, !115}
!115 = !{!"llvm.loop.unroll.disable"}
!116 = !DILocation(line: 69, column: 12, scope: !28)
!117 = !{!86, !86, i64 0}
!118 = !DILocation(line: 71, column: 5, scope: !28)
!119 = !DILocation(line: 73, column: 5, scope: !28)
!120 = distinct !{!120, !67, !121}
!121 = !DILocation(line: 67, column: 5, scope: !48)
!122 = !DILocation(line: 76, column: 1, scope: !28)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c"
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
  %wide.trip.count103 = zext i32 %argc to i64, !dbg !62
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
  %cmp3786 = icmp sgt i32 %hist_size.1, 0, !dbg !65
  br i1 %cmp3786, label %for.body40.preheader, label %for.cond.cleanup39, !dbg !67

for.body40.preheader:                             ; preds = %for.cond36.preheader
  %wide.trip.count = zext i32 %hist_size.1 to i64, !dbg !65
  %min.iters.check = icmp ult i32 %hist_size.1, 9, !dbg !67
  br i1 %min.iters.check, label %for.body40.preheader114, label %vector.ph, !dbg !67

for.body40.preheader114:                          ; preds = %middle.block, %for.body40.preheader
  %indvars.iv.ph = phi i64 [ 0, %for.body40.preheader ], [ %n.vec, %middle.block ]
  %count_div4.087.ph = phi i32 [ 0, %for.body40.preheader ], [ %17, %middle.block ]
  br label %for.body40, !dbg !67

vector.ph:                                        ; preds = %for.body40.preheader
  %n.mod.vf = and i64 %wide.trip.count, 7, !dbg !67
  %1 = icmp eq i64 %n.mod.vf, 0, !dbg !67
  %2 = select i1 %1, i64 8, i64 %n.mod.vf, !dbg !67
  %n.vec = sub nsw i64 %wide.trip.count, %2, !dbg !67
  br label %vector.body, !dbg !67

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ], !dbg !68
  %vec.phi = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %14, %vector.body ]
  %vec.phi108 = phi <4 x i32> [ zeroinitializer, %vector.ph ], [ %15, %vector.body ]
  %3 = or i64 %index, 4, !dbg !68
  %4 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %index, i32 1, !dbg !69
  %5 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %3, i32 1, !dbg !69
  %6 = bitcast i32* %4 to <8 x i32>*, !dbg !69
  %7 = bitcast i32* %5 to <8 x i32>*, !dbg !69
  %wide.vec = load <8 x i32>, <8 x i32>* %6, align 4, !dbg !69, !tbaa !72
  %wide.vec109 = load <8 x i32>, <8 x i32>* %7, align 4, !dbg !69, !tbaa !72
  %strided.vec = shufflevector <8 x i32> %wide.vec, <8 x i32> undef, <4 x i32> <i32 0, i32 2, i32 4, i32 6>, !dbg !69
  %strided.vec110 = shufflevector <8 x i32> %wide.vec109, <8 x i32> undef, <4 x i32> <i32 0, i32 2, i32 4, i32 6>, !dbg !69
  %8 = and <4 x i32> %strided.vec, <i32 3, i32 3, i32 3, i32 3>, !dbg !77
  %9 = and <4 x i32> %strided.vec110, <i32 3, i32 3, i32 3, i32 3>, !dbg !77
  %10 = icmp eq <4 x i32> %8, zeroinitializer, !dbg !77
  %11 = icmp eq <4 x i32> %9, zeroinitializer, !dbg !77
  %12 = zext <4 x i1> %10 to <4 x i32>, !dbg !78
  %13 = zext <4 x i1> %11 to <4 x i32>, !dbg !78
  %14 = add <4 x i32> %vec.phi, %12, !dbg !78
  %15 = add <4 x i32> %vec.phi108, %13, !dbg !78
  %index.next = add i64 %index, 8, !dbg !68
  %16 = icmp eq i64 %index.next, %n.vec, !dbg !68
  br i1 %16, label %middle.block, label %vector.body, !dbg !68, !llvm.loop !79

middle.block:                                     ; preds = %vector.body
  %bin.rdx = add <4 x i32> %15, %14, !dbg !67
  %rdx.shuf = shufflevector <4 x i32> %bin.rdx, <4 x i32> undef, <4 x i32> <i32 2, i32 3, i32 undef, i32 undef>, !dbg !67
  %bin.rdx111 = add <4 x i32> %bin.rdx, %rdx.shuf, !dbg !67
  %rdx.shuf112 = shufflevector <4 x i32> %bin.rdx111, <4 x i32> undef, <4 x i32> <i32 1, i32 undef, i32 undef, i32 undef>, !dbg !67
  %bin.rdx113 = add <4 x i32> %bin.rdx111, %rdx.shuf112, !dbg !67
  %17 = extractelement <4 x i32> %bin.rdx113, i32 0, !dbg !67
  br label %for.body40.preheader114, !dbg !67

for.body:                                         ; preds = %if.end30, %for.body.preheader
  %indvars.iv101 = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next102, %if.end30 ]
  %hist_size.092 = phi i32 [ 0, %for.body.preheader ], [ %hist_size.1, %if.end30 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv101, metadata !38, metadata !DIExpression()), !dbg !61
  call void @llvm.dbg.value(metadata i32 %hist_size.092, metadata !37, metadata !DIExpression()), !dbg !49
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv101, !dbg !82
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !82, !tbaa !83
  %call5 = tail call i32 @atoi(i8* %18), !dbg !85
  call void @llvm.dbg.value(metadata i32 %call5, metadata !40, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 0, metadata !43, metadata !DIExpression()), !dbg !86
  call void @llvm.dbg.value(metadata i32 0, metadata !44, metadata !DIExpression()), !dbg !87
  %cmp789 = icmp sgt i32 %hist_size.092, 0, !dbg !88
  br i1 %cmp789, label %for.body10.preheader, label %if.then22, !dbg !90

for.body10.preheader:                             ; preds = %for.body
  %wide.trip.count99 = zext i32 %hist_size.092 to i64, !dbg !88
  br label %for.body10, !dbg !90

for.cond6:                                        ; preds = %for.body10
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next98, metadata !44, metadata !DIExpression()), !dbg !87
  %exitcond100 = icmp eq i64 %indvars.iv.next98, %wide.trip.count99, !dbg !88
  br i1 %exitcond100, label %if.then22, label %for.body10, !dbg !90, !llvm.loop !91

for.body10:                                       ; preds = %for.cond6, %for.body10.preheader
  %indvars.iv97 = phi i64 [ 0, %for.body10.preheader ], [ %indvars.iv.next98, %for.cond6 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !87
  %value13 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv97, i32 0, !dbg !93
  %19 = load i32, i32* %value13, align 4, !dbg !93, !tbaa !96
  %cmp14 = icmp eq i32 %19, %call5, !dbg !97
  %indvars.iv.next98 = add nuw nsw i64 %indvars.iv97, 1, !dbg !98
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next98, metadata !44, metadata !DIExpression()), !dbg !87
  br i1 %cmp14, label %if.then16, label %for.cond6, !dbg !99

if.then16:                                        ; preds = %for.body10
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !87
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !87
  %idxprom11.le = and i64 %indvars.iv97, 4294967295, !dbg !100
  call void @llvm.dbg.value(metadata i64 %indvars.iv97, metadata !44, metadata !DIExpression()), !dbg !87
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom11.le, i32 1, !dbg !101
  %20 = load i32, i32* %count, align 4, !dbg !103, !tbaa !72
  %inc = add nsw i32 %20, 1, !dbg !103
  store i32 %inc, i32* %count, align 4, !dbg !103, !tbaa !72
  call void @llvm.dbg.value(metadata i32 undef, metadata !43, metadata !DIExpression()), !dbg !86
  br label %if.end30, !dbg !104

if.then22:                                        ; preds = %for.cond6, %for.body
  call void @llvm.dbg.value(metadata i32 undef, metadata !43, metadata !DIExpression()), !dbg !86
  %idxprom23 = sext i32 %hist_size.092 to i64, !dbg !105
  %value25 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom23, i32 0, !dbg !108
  store i32 %call5, i32* %value25, align 4, !dbg !109, !tbaa !96
  %count28 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %idxprom23, i32 1, !dbg !110
  store i32 1, i32* %count28, align 4, !dbg !111, !tbaa !72
  %inc29 = add nsw i32 %hist_size.092, 1, !dbg !112
  call void @llvm.dbg.value(metadata i32 %inc29, metadata !37, metadata !DIExpression()), !dbg !49
  br label %if.end30, !dbg !113

if.end30:                                         ; preds = %if.then16, %if.then22
  %hist_size.1 = phi i32 [ %inc29, %if.then22 ], [ %hist_size.092, %if.then16 ], !dbg !49
  call void @llvm.dbg.value(metadata i32 %hist_size.1, metadata !37, metadata !DIExpression()), !dbg !49
  %indvars.iv.next102 = add nuw nsw i64 %indvars.iv101, 1, !dbg !114
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next102, metadata !38, metadata !DIExpression()), !dbg !61
  %exitcond104 = icmp eq i64 %indvars.iv.next102, %wide.trip.count103, !dbg !62
  br i1 %exitcond104, label %for.cond36.preheader, label %for.body, !dbg !63, !llvm.loop !115

for.cond.cleanup39:                               ; preds = %for.body40, %for.cond36.preheader
  %count_div4.0.lcssa = phi i32 [ 0, %for.cond36.preheader ], [ %spec.select, %for.body40 ], !dbg !49
  call void @llvm.dbg.value(metadata i32 %count_div4.0.lcssa, metadata !46, metadata !DIExpression()), !dbg !49
  store i32 %count_div4.0.lcssa, i32* @result, align 4, !dbg !117, !tbaa !118
  tail call void @free(i8* nonnull %call), !dbg !119
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !120
  br label %return

for.body40:                                       ; preds = %for.body40.preheader114, %for.body40
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body40 ], [ %indvars.iv.ph, %for.body40.preheader114 ]
  %count_div4.087 = phi i32 [ %spec.select, %for.body40 ], [ %count_div4.087.ph, %for.body40.preheader114 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !47, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.value(metadata i32 %count_div4.087, metadata !46, metadata !DIExpression()), !dbg !49
  %count43 = getelementptr inbounds %struct.Pair, %struct.Pair* %0, i64 %indvars.iv, i32 1, !dbg !69
  %21 = load i32, i32* %count43, align 4, !dbg !69, !tbaa !72
  %22 = and i32 %21, 3, !dbg !77
  %cmp44 = icmp eq i32 %22, 0, !dbg !77
  %inc47 = zext i1 %cmp44 to i32, !dbg !78
  %spec.select = add nuw nsw i32 %count_div4.087, %inc47, !dbg !78
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !46, metadata !DIExpression()), !dbg !49
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !68
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !47, metadata !DIExpression()), !dbg !64
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !65
  br i1 %exitcond, label %for.cond.cleanup39, label %for.body40, !dbg !67, !llvm.loop !121

return:                                           ; preds = %for.cond.cleanup39, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup39 ], [ 1, %if.end ], !dbg !49
  ret i32 %retval.1, !dbg !123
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !23, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !13, !19}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_freq_div4.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !DISubprogram(name: "atoi", scope: !8, file: !8, line: 23, type: !14, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!14 = !DISubroutineType(types: !15)
!15 = !{!11, !16}
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!19 = !DISubprogram(name: "free", scope: !8, file: !8, line: 25, type: !20, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!20 = !DISubroutineType(types: !21)
!21 = !{null, !22}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!23 = !{!0}
!24 = !{i32 7, !"Dwarf Version", i32 4}
!25 = !{i32 2, !"Debug Info Version", i32 3}
!26 = !{i32 1, !"wchar_size", i32 4}
!27 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!28 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !29, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !33)
!29 = !DISubroutineType(types: !30)
!30 = !{!11, !11, !31}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!33 = !{!34, !35, !36, !37, !38, !40, !43, !44, !46, !47}
!34 = !DILocalVariable(name: "argc", arg: 1, scope: !28, file: !8, line: 32, type: !11)
!35 = !DILocalVariable(name: "argv", arg: 2, scope: !28, file: !8, line: 32, type: !31)
!36 = !DILocalVariable(name: "hist", scope: !28, file: !8, line: 38, type: !6)
!37 = !DILocalVariable(name: "hist_size", scope: !28, file: !8, line: 43, type: !11)
!38 = !DILocalVariable(name: "i", scope: !39, file: !8, line: 45, type: !11)
!39 = distinct !DILexicalBlock(scope: !28, file: !8, line: 45, column: 5)
!40 = !DILocalVariable(name: "value", scope: !41, file: !8, line: 46, type: !11)
!41 = distinct !DILexicalBlock(scope: !42, file: !8, line: 45, column: 36)
!42 = distinct !DILexicalBlock(scope: !39, file: !8, line: 45, column: 5)
!43 = !DILocalVariable(name: "found", scope: !41, file: !8, line: 47, type: !11)
!44 = !DILocalVariable(name: "j", scope: !45, file: !8, line: 48, type: !11)
!45 = distinct !DILexicalBlock(scope: !41, file: !8, line: 48, column: 9)
!46 = !DILocalVariable(name: "count_div4", scope: !28, file: !8, line: 63, type: !11)
!47 = !DILocalVariable(name: "i", scope: !48, file: !8, line: 64, type: !11)
!48 = distinct !DILexicalBlock(scope: !28, file: !8, line: 64, column: 5)
!49 = !DILocation(line: 0, scope: !28)
!50 = !DILocation(line: 33, column: 14, scope: !51)
!51 = distinct !DILexicalBlock(scope: !28, file: !8, line: 33, column: 9)
!52 = !DILocation(line: 33, column: 9, scope: !28)
!53 = !DILocation(line: 38, column: 53, scope: !28)
!54 = !DILocation(line: 38, column: 47, scope: !28)
!55 = !DILocation(line: 38, column: 58, scope: !28)
!56 = !DILocation(line: 38, column: 40, scope: !28)
!57 = !DILocation(line: 38, column: 25, scope: !28)
!58 = !DILocation(line: 39, column: 10, scope: !59)
!59 = distinct !DILexicalBlock(scope: !28, file: !8, line: 39, column: 9)
!60 = !DILocation(line: 39, column: 9, scope: !28)
!61 = !DILocation(line: 0, scope: !39)
!62 = !DILocation(line: 45, column: 23, scope: !42)
!63 = !DILocation(line: 45, column: 5, scope: !39)
!64 = !DILocation(line: 0, scope: !48)
!65 = !DILocation(line: 64, column: 23, scope: !66)
!66 = distinct !DILexicalBlock(scope: !48, file: !8, line: 64, column: 5)
!67 = !DILocation(line: 64, column: 5, scope: !48)
!68 = !DILocation(line: 64, column: 36, scope: !66)
!69 = !DILocation(line: 65, column: 21, scope: !70)
!70 = distinct !DILexicalBlock(scope: !71, file: !8, line: 65, column: 13)
!71 = distinct !DILexicalBlock(scope: !66, file: !8, line: 64, column: 41)
!72 = !{!73, !74, i64 4}
!73 = !{!"Pair", !74, i64 0, !74, i64 4}
!74 = !{!"int", !75, i64 0}
!75 = !{!"omnipotent char", !76, i64 0}
!76 = !{!"Simple C/C++ TBAA"}
!77 = !DILocation(line: 65, column: 31, scope: !70)
!78 = !DILocation(line: 65, column: 13, scope: !71)
!79 = distinct !{!79, !67, !80, !81}
!80 = !DILocation(line: 68, column: 5, scope: !48)
!81 = !{!"llvm.loop.isvectorized", i32 1}
!82 = !DILocation(line: 46, column: 26, scope: !41)
!83 = !{!84, !84, i64 0}
!84 = !{!"any pointer", !75, i64 0}
!85 = !DILocation(line: 46, column: 21, scope: !41)
!86 = !DILocation(line: 0, scope: !41)
!87 = !DILocation(line: 0, scope: !45)
!88 = !DILocation(line: 48, column: 27, scope: !89)
!89 = distinct !DILexicalBlock(scope: !45, file: !8, line: 48, column: 9)
!90 = !DILocation(line: 48, column: 9, scope: !45)
!91 = distinct !{!91, !90, !92}
!92 = !DILocation(line: 54, column: 9, scope: !45)
!93 = !DILocation(line: 49, column: 25, scope: !94)
!94 = distinct !DILexicalBlock(scope: !95, file: !8, line: 49, column: 17)
!95 = distinct !DILexicalBlock(scope: !89, file: !8, line: 48, column: 45)
!96 = !{!73, !74, i64 0}
!97 = !DILocation(line: 49, column: 31, scope: !94)
!98 = !DILocation(line: 48, column: 40, scope: !89)
!99 = !DILocation(line: 49, column: 17, scope: !95)
!100 = !DILocation(line: 49, column: 17, scope: !94)
!101 = !DILocation(line: 50, column: 25, scope: !102)
!102 = distinct !DILexicalBlock(scope: !94, file: !8, line: 49, column: 41)
!103 = !DILocation(line: 50, column: 30, scope: !102)
!104 = !DILocation(line: 55, column: 13, scope: !41)
!105 = !DILocation(line: 56, column: 13, scope: !106)
!106 = distinct !DILexicalBlock(scope: !107, file: !8, line: 55, column: 21)
!107 = distinct !DILexicalBlock(scope: !41, file: !8, line: 55, column: 13)
!108 = !DILocation(line: 56, column: 29, scope: !106)
!109 = !DILocation(line: 56, column: 35, scope: !106)
!110 = !DILocation(line: 57, column: 29, scope: !106)
!111 = !DILocation(line: 57, column: 35, scope: !106)
!112 = !DILocation(line: 58, column: 22, scope: !106)
!113 = !DILocation(line: 59, column: 9, scope: !106)
!114 = !DILocation(line: 45, column: 31, scope: !42)
!115 = distinct !{!115, !63, !116}
!116 = !DILocation(line: 60, column: 5, scope: !39)
!117 = !DILocation(line: 70, column: 12, scope: !28)
!118 = !{!74, !74, i64 0}
!119 = !DILocation(line: 72, column: 5, scope: !28)
!120 = !DILocation(line: 74, column: 5, scope: !28)
!121 = distinct !{!121, !67, !80, !122, !81}
!122 = !{!"llvm.loop.unroll.runtime.disable"}
!123 = !DILocation(line: 77, column: 1, scope: !28)

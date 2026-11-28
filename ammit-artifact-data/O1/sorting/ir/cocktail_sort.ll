; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @swap(i32* nocapture %a, i32* nocapture %b) local_unnamed_addr #0 !dbg !25 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !29, metadata !DIExpression()), !dbg !32
  call void @llvm.dbg.value(metadata i32* %b, metadata !30, metadata !DIExpression()), !dbg !32
  %0 = load i32, i32* %a, align 4, !dbg !33, !tbaa !34
  call void @llvm.dbg.value(metadata i32 %0, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %b, align 4, !dbg !38, !tbaa !34
  store i32 %1, i32* %a, align 4, !dbg !39, !tbaa !34
  store i32 %0, i32* %b, align 4, !dbg !40, !tbaa !34
  ret void, !dbg !41
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @cocktail_sort(i32* nocapture %arr, i32 %n) local_unnamed_addr #0 !dbg !42 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !46, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %n, metadata !47, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 0, metadata !48, metadata !DIExpression()), !dbg !56
  %sub = add nsw i32 %n, -1, !dbg !57
  call void @llvm.dbg.value(metadata i32 %sub, metadata !49, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 0, metadata !48, metadata !DIExpression()), !dbg !56
  %0 = add i32 %n, -2, !dbg !58
  br label %for.cond.preheader, !dbg !58

for.cond.preheader:                               ; preds = %entry, %for.cond.cleanup15
  %indvars.iv72 = phi i32 [ %0, %entry ], [ %indvars.iv.next73, %for.cond.cleanup15 ]
  %indvars.iv = phi i64 [ 0, %entry ], [ %indvars.iv.next, %for.cond.cleanup15 ]
  %end.069 = phi i32 [ %sub, %entry ], [ %dec, %for.cond.cleanup15 ]
  call void @llvm.dbg.value(metadata i32 %end.069, metadata !49, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !48, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !51, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !56
  %1 = sext i32 %indvars.iv72 to i64, !dbg !60
  %2 = sext i32 %end.069 to i64, !dbg !60
  %cmp61 = icmp slt i64 %indvars.iv, %2, !dbg !60
  br i1 %cmp61, label %for.body.preheader, label %for.cond.cleanup, !dbg !62

for.body.preheader:                               ; preds = %for.cond.preheader
  %wide.trip.count = zext i32 %end.069 to i64, !dbg !60
  br label %for.body, !dbg !62

for.cond.cleanup:                                 ; preds = %for.inc, %for.cond.preheader
  %swapped.1.lcssa = phi i32 [ 0, %for.cond.preheader ], [ %swapped.2, %for.inc ], !dbg !63
  call void @llvm.dbg.value(metadata i32 %swapped.1.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  %tobool9 = icmp eq i32 %swapped.1.lcssa, 0, !dbg !64
  br i1 %tobool9, label %while.end, label %if.end11, !dbg !66

for.body:                                         ; preds = %for.inc, %for.body.preheader
  %indvars.iv70 = phi i64 [ %indvars.iv, %for.body.preheader ], [ %indvars.iv.next71, %for.inc ]
  %swapped.162 = phi i32 [ 0, %for.body.preheader ], [ %swapped.2, %for.inc ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv70, metadata !51, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %swapped.162, metadata !50, metadata !DIExpression()), !dbg !56
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv70, !dbg !67
  %3 = load i32, i32* %arrayidx, align 4, !dbg !67, !tbaa !34
  %indvars.iv.next71 = add nuw i64 %indvars.iv70, 1, !dbg !70
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next71, !dbg !71
  %4 = load i32, i32* %arrayidx2, align 4, !dbg !71, !tbaa !34
  %cmp3 = icmp sgt i32 %3, %4, !dbg !72
  br i1 %cmp3, label %if.then, label %for.inc, !dbg !73

if.then:                                          ; preds = %for.body
  call void @swap(i32* nonnull %arrayidx, i32* nonnull %arrayidx2), !dbg !74
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  br label %for.inc, !dbg !76

for.inc:                                          ; preds = %for.body, %if.then
  %swapped.2 = phi i32 [ 1, %if.then ], [ %swapped.162, %for.body ], !dbg !63
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next71, metadata !51, metadata !DIExpression()), !dbg !59
  call void @llvm.dbg.value(metadata i32 %swapped.2, metadata !50, metadata !DIExpression()), !dbg !56
  %exitcond = icmp eq i64 %indvars.iv.next71, %wide.trip.count, !dbg !60
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !62, !llvm.loop !77

if.end11:                                         ; preds = %for.cond.cleanup
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !56
  %dec = add nsw i32 %end.069, -1, !dbg !79
  call void @llvm.dbg.value(metadata i32 %dec, metadata !49, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %dec, metadata !54, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 0, metadata !50, metadata !DIExpression()), !dbg !56
  %5 = sext i32 %dec to i64, !dbg !81
  %cmp1464 = icmp slt i64 %indvars.iv, %5, !dbg !81
  br i1 %cmp1464, label %for.body16, label %for.cond.cleanup15, !dbg !83

for.cond.cleanup15:                               ; preds = %for.inc30, %if.end11
  %swapped.3.lcssa = phi i32 [ 0, %if.end11 ], [ %swapped.4, %for.inc30 ], !dbg !63
  call void @llvm.dbg.value(metadata i32 %swapped.3.lcssa, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next = add nuw i64 %indvars.iv, 1, !dbg !84
  call void @llvm.dbg.value(metadata i32 %dec, metadata !49, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !48, metadata !DIExpression()), !dbg !56
  %tobool = icmp eq i32 %swapped.3.lcssa, 0, !dbg !58
  %indvars.iv.next73 = add i32 %indvars.iv72, -1, !dbg !58
  br i1 %tobool, label %while.end, label %for.cond.preheader, !dbg !58, !llvm.loop !85

for.body16:                                       ; preds = %if.end11, %for.inc30
  %indvars.iv74 = phi i64 [ %indvars.iv.next75, %for.inc30 ], [ %1, %if.end11 ]
  %swapped.365 = phi i32 [ %swapped.4, %for.inc30 ], [ 0, %if.end11 ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv74, metadata !54, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %swapped.365, metadata !50, metadata !DIExpression()), !dbg !56
  %indvars.iv.next75 = add nsw i64 %indvars.iv74, -1, !dbg !87
  %arrayidx19 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next75, !dbg !90
  %6 = load i32, i32* %arrayidx19, align 4, !dbg !90, !tbaa !34
  %arrayidx21 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv74, !dbg !91
  %7 = load i32, i32* %arrayidx21, align 4, !dbg !91, !tbaa !34
  %cmp22 = icmp sgt i32 %6, %7, !dbg !92
  br i1 %cmp22, label %if.then23, label %for.inc30, !dbg !93

if.then23:                                        ; preds = %for.body16
  call void @swap(i32* nonnull %arrayidx19, i32* nonnull %arrayidx21), !dbg !94
  call void @llvm.dbg.value(metadata i32 1, metadata !50, metadata !DIExpression()), !dbg !56
  br label %for.inc30, !dbg !96

for.inc30:                                        ; preds = %for.body16, %if.then23
  %swapped.4 = phi i32 [ 1, %if.then23 ], [ %swapped.365, %for.body16 ], !dbg !63
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next75, metadata !54, metadata !DIExpression()), !dbg !80
  call void @llvm.dbg.value(metadata i32 %swapped.4, metadata !50, metadata !DIExpression()), !dbg !56
  %cmp14 = icmp sgt i64 %indvars.iv.next75, %indvars.iv, !dbg !81
  br i1 %cmp14, label %for.body16, label %for.cond.cleanup15, !dbg !83, !llvm.loop !97

while.end:                                        ; preds = %for.cond.cleanup, %for.cond.cleanup15
  ret void, !dbg !99
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !100 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !106, metadata !DIExpression()), !dbg !112
  call void @llvm.dbg.value(metadata i8** %argv, metadata !107, metadata !DIExpression()), !dbg !112
  %cmp = icmp slt i32 %argc, 2, !dbg !113
  br i1 %cmp, label %return, label %if.end, !dbg !115

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !116
  call void @llvm.dbg.value(metadata i32 %sub, metadata !108, metadata !DIExpression()), !dbg !112
  %conv = sext i32 %sub to i64, !dbg !117
  %mul = shl nsw i64 %conv, 2, !dbg !118
  %call = call i8* @malloc(i64 %mul), !dbg !119
  %0 = bitcast i8* %call to i32*, !dbg !120
  call void @llvm.dbg.value(metadata i32* %0, metadata !109, metadata !DIExpression()), !dbg !112
  %tobool = icmp eq i8* %call, null, !dbg !121
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !123

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !110, metadata !DIExpression()), !dbg !124
  %cmp324 = icmp sgt i32 %argc, 1, !dbg !125
  br i1 %cmp324, label %for.body.preheader, label %for.cond.cleanup, !dbg !127

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !127
  %wide.trip.count = zext i32 %1 to i64, !dbg !125
  br label %for.body, !dbg !127

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  call void @cocktail_sort(i32* nonnull %0, i32 %sub), !dbg !128
  %2 = load i32, i32* %0, align 4, !dbg !129, !tbaa !34
  store i32 %2, i32* @result, align 4, !dbg !130, !tbaa !34
  call void @free(i8* %call), !dbg !131
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !132
  br label %return, !dbg !133

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !110, metadata !DIExpression()), !dbg !124
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !134
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !136
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !136, !tbaa !137
  %call5 = call i32 @atoi(i8* %3), !dbg !139
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !140
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !141, !tbaa !34
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !110, metadata !DIExpression()), !dbg !124
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !125
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !127, !llvm.loop !142

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !112
  ret i32 %retval.1, !dbg !144
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #2

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #3

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #5

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #6

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind readnone speculatable willreturn }
attributes #6 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!21, !22, !23}
!llvm.ident = !{!24}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 20, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/cocktail_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DISubprogram(name: "free", scope: !10, file: !10, line: 22, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 4}
!24 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!25 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 24, type: !26, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !28)
!26 = !DISubroutineType(types: !27)
!27 = !{null, !6, !6}
!28 = !{!29, !30, !31}
!29 = !DILocalVariable(name: "a", arg: 1, scope: !25, file: !10, line: 24, type: !6)
!30 = !DILocalVariable(name: "b", arg: 2, scope: !25, file: !10, line: 24, type: !6)
!31 = !DILocalVariable(name: "t", scope: !25, file: !10, line: 25, type: !7)
!32 = !DILocation(line: 0, scope: !25)
!33 = !DILocation(line: 25, column: 13, scope: !25)
!34 = !{!35, !35, i64 0}
!35 = !{!"int", !36, i64 0}
!36 = !{!"omnipotent char", !37, i64 0}
!37 = !{!"Simple C/C++ TBAA"}
!38 = !DILocation(line: 26, column: 10, scope: !25)
!39 = !DILocation(line: 26, column: 8, scope: !25)
!40 = !DILocation(line: 27, column: 8, scope: !25)
!41 = !DILocation(line: 28, column: 1, scope: !25)
!42 = distinct !DISubprogram(name: "cocktail_sort", scope: !10, file: !10, line: 30, type: !43, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !45)
!43 = !DISubroutineType(types: !44)
!44 = !{null, !6, !7}
!45 = !{!46, !47, !48, !49, !50, !51, !54}
!46 = !DILocalVariable(name: "arr", arg: 1, scope: !42, file: !10, line: 30, type: !6)
!47 = !DILocalVariable(name: "n", arg: 2, scope: !42, file: !10, line: 30, type: !7)
!48 = !DILocalVariable(name: "start", scope: !42, file: !10, line: 31, type: !7)
!49 = !DILocalVariable(name: "end", scope: !42, file: !10, line: 31, type: !7)
!50 = !DILocalVariable(name: "swapped", scope: !42, file: !10, line: 32, type: !7)
!51 = !DILocalVariable(name: "i", scope: !52, file: !10, line: 37, type: !7)
!52 = distinct !DILexicalBlock(scope: !53, file: !10, line: 37, column: 9)
!53 = distinct !DILexicalBlock(scope: !42, file: !10, line: 34, column: 21)
!54 = !DILocalVariable(name: "i", scope: !55, file: !10, line: 49, type: !7)
!55 = distinct !DILexicalBlock(scope: !53, file: !10, line: 49, column: 9)
!56 = !DILocation(line: 0, scope: !42)
!57 = !DILocation(line: 31, column: 28, scope: !42)
!58 = !DILocation(line: 34, column: 5, scope: !42)
!59 = !DILocation(line: 0, scope: !52)
!60 = !DILocation(line: 37, column: 31, scope: !61)
!61 = distinct !DILexicalBlock(scope: !52, file: !10, line: 37, column: 9)
!62 = !DILocation(line: 37, column: 9, scope: !52)
!63 = !DILocation(line: 0, scope: !53)
!64 = !DILocation(line: 44, column: 14, scope: !65)
!65 = distinct !DILexicalBlock(scope: !53, file: !10, line: 44, column: 13)
!66 = !DILocation(line: 44, column: 13, scope: !53)
!67 = !DILocation(line: 38, column: 17, scope: !68)
!68 = distinct !DILexicalBlock(scope: !69, file: !10, line: 38, column: 17)
!69 = distinct !DILexicalBlock(scope: !61, file: !10, line: 37, column: 43)
!70 = !DILocation(line: 38, column: 32, scope: !68)
!71 = !DILocation(line: 38, column: 26, scope: !68)
!72 = !DILocation(line: 38, column: 24, scope: !68)
!73 = !DILocation(line: 38, column: 17, scope: !69)
!74 = !DILocation(line: 39, column: 17, scope: !75)
!75 = distinct !DILexicalBlock(scope: !68, file: !10, line: 38, column: 38)
!76 = !DILocation(line: 41, column: 13, scope: !75)
!77 = distinct !{!77, !62, !78}
!78 = !DILocation(line: 42, column: 9, scope: !52)
!79 = !DILocation(line: 47, column: 9, scope: !53)
!80 = !DILocation(line: 0, scope: !55)
!81 = !DILocation(line: 49, column: 29, scope: !82)
!82 = distinct !DILexicalBlock(scope: !55, file: !10, line: 49, column: 9)
!83 = !DILocation(line: 49, column: 9, scope: !55)
!84 = !DILocation(line: 56, column: 9, scope: !53)
!85 = distinct !{!85, !58, !86}
!86 = !DILocation(line: 57, column: 5, scope: !42)
!87 = !DILocation(line: 50, column: 23, scope: !88)
!88 = distinct !DILexicalBlock(scope: !89, file: !10, line: 50, column: 17)
!89 = distinct !DILexicalBlock(scope: !82, file: !10, line: 49, column: 43)
!90 = !DILocation(line: 50, column: 17, scope: !88)
!91 = !DILocation(line: 50, column: 30, scope: !88)
!92 = !DILocation(line: 50, column: 28, scope: !88)
!93 = !DILocation(line: 50, column: 17, scope: !89)
!94 = !DILocation(line: 51, column: 17, scope: !95)
!95 = distinct !DILexicalBlock(scope: !88, file: !10, line: 50, column: 38)
!96 = !DILocation(line: 53, column: 13, scope: !95)
!97 = distinct !{!97, !83, !98}
!98 = !DILocation(line: 54, column: 9, scope: !55)
!99 = !DILocation(line: 58, column: 1, scope: !42)
!100 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 60, type: !101, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !105)
!101 = !DISubroutineType(types: !102)
!102 = !{!7, !7, !103}
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!105 = !{!106, !107, !108, !109, !110}
!106 = !DILocalVariable(name: "argc", arg: 1, scope: !100, file: !10, line: 60, type: !7)
!107 = !DILocalVariable(name: "argv", arg: 2, scope: !100, file: !10, line: 60, type: !103)
!108 = !DILocalVariable(name: "n", scope: !100, file: !10, line: 65, type: !7)
!109 = !DILocalVariable(name: "arr", scope: !100, file: !10, line: 66, type: !6)
!110 = !DILocalVariable(name: "i", scope: !111, file: !10, line: 69, type: !7)
!111 = distinct !DILexicalBlock(scope: !100, file: !10, line: 69, column: 5)
!112 = !DILocation(line: 0, scope: !100)
!113 = !DILocation(line: 61, column: 14, scope: !114)
!114 = distinct !DILexicalBlock(scope: !100, file: !10, line: 61, column: 9)
!115 = !DILocation(line: 61, column: 9, scope: !100)
!116 = !DILocation(line: 65, column: 18, scope: !100)
!117 = !DILocation(line: 66, column: 30, scope: !100)
!118 = !DILocation(line: 66, column: 47, scope: !100)
!119 = !DILocation(line: 66, column: 23, scope: !100)
!120 = !DILocation(line: 66, column: 16, scope: !100)
!121 = !DILocation(line: 67, column: 10, scope: !122)
!122 = distinct !DILexicalBlock(scope: !100, file: !10, line: 67, column: 9)
!123 = !DILocation(line: 67, column: 9, scope: !100)
!124 = !DILocation(line: 0, scope: !111)
!125 = !DILocation(line: 69, column: 23, scope: !126)
!126 = distinct !DILexicalBlock(scope: !111, file: !10, line: 69, column: 5)
!127 = !DILocation(line: 69, column: 5, scope: !111)
!128 = !DILocation(line: 73, column: 5, scope: !100)
!129 = !DILocation(line: 75, column: 14, scope: !100)
!130 = !DILocation(line: 75, column: 12, scope: !100)
!131 = !DILocation(line: 77, column: 5, scope: !100)
!132 = !DILocation(line: 79, column: 5, scope: !100)
!133 = !DILocation(line: 80, column: 5, scope: !100)
!134 = !DILocation(line: 70, column: 30, scope: !135)
!135 = distinct !DILexicalBlock(scope: !126, file: !10, line: 69, column: 33)
!136 = !DILocation(line: 70, column: 23, scope: !135)
!137 = !{!138, !138, i64 0}
!138 = !{!"any pointer", !36, i64 0}
!139 = !DILocation(line: 70, column: 18, scope: !135)
!140 = !DILocation(line: 70, column: 9, scope: !135)
!141 = !DILocation(line: 70, column: 16, scope: !135)
!142 = distinct !{!142, !127, !143}
!143 = !DILocation(line: 71, column: 5, scope: !111)
!144 = !DILocation(line: 81, column: 1, scope: !100)

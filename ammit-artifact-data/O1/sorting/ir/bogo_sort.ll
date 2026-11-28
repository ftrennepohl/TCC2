; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@rand_seed = dso_local local_unnamed_addr global i32 123456789, align 4, !dbg !22
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local i32 @simple_rand() local_unnamed_addr #0 !dbg !28 {
entry:
  %0 = load i32, i32* @rand_seed, align 4, !dbg !31, !tbaa !32
  %mul = mul i32 %0, 1103515245, !dbg !36
  %add = add i32 %mul, 12345, !dbg !37
  store i32 %add, i32* @rand_seed, align 4, !dbg !38, !tbaa !32
  %shr = lshr i32 %add, 16, !dbg !39
  %and = and i32 %shr, 32767, !dbg !40
  ret i32 %and, !dbg !41
}

; Function Attrs: nofree norecurse nounwind uwtable writeonly
define dso_local void @simple_srand(i32 %seed) local_unnamed_addr #1 !dbg !42 {
entry:
  call void @llvm.dbg.value(metadata i32 %seed, metadata !46, metadata !DIExpression()), !dbg !47
  store i32 %seed, i32* @rand_seed, align 4, !dbg !48, !tbaa !32
  ret void, !dbg !49
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @swap(i32* nocapture %a, i32* nocapture %b) local_unnamed_addr #0 !dbg !50 {
entry:
  call void @llvm.dbg.value(metadata i32* %a, metadata !54, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.value(metadata i32* %b, metadata !55, metadata !DIExpression()), !dbg !57
  %0 = load i32, i32* %a, align 4, !dbg !58, !tbaa !32
  call void @llvm.dbg.value(metadata i32 %0, metadata !56, metadata !DIExpression()), !dbg !57
  %1 = load i32, i32* %b, align 4, !dbg !59, !tbaa !32
  store i32 %1, i32* %a, align 4, !dbg !60, !tbaa !32
  store i32 %0, i32* %b, align 4, !dbg !61, !tbaa !32
  ret void, !dbg !62
}

; Function Attrs: norecurse nounwind readonly uwtable
define dso_local i32 @is_sorted(i32* nocapture readonly %arr, i32 %n) local_unnamed_addr #2 !dbg !63 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !67, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.value(metadata i32 %n, metadata !68, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.value(metadata i32 1, metadata !69, metadata !DIExpression()), !dbg !72
  %cmp10 = icmp sgt i32 %n, 1, !dbg !73
  br i1 %cmp10, label %for.body.preheader, label %cleanup, !dbg !75

for.body.preheader:                               ; preds = %entry
  %wide.trip.count = zext i32 %n to i64, !dbg !73
  br label %for.body, !dbg !75

for.cond:                                         ; preds = %for.body
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !69, metadata !DIExpression()), !dbg !72
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !73
  br i1 %exitcond, label %cleanup, label %for.body, !dbg !75, !llvm.loop !76

for.body:                                         ; preds = %for.cond, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.cond ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !69, metadata !DIExpression()), !dbg !72
  %0 = add nsw i64 %indvars.iv, -1, !dbg !78
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %0, !dbg !81
  %1 = load i32, i32* %arrayidx, align 4, !dbg !81, !tbaa !32
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv, !dbg !82
  %2 = load i32, i32* %arrayidx2, align 4, !dbg !82, !tbaa !32
  %cmp3 = icmp sgt i32 %1, %2, !dbg !83
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !84
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !69, metadata !DIExpression()), !dbg !72
  br i1 %cmp3, label %cleanup, label %for.cond, !dbg !85

cleanup:                                          ; preds = %for.body, %for.cond, %entry
  %cleanup.dest.slot.0 = phi i32 [ 1, %entry ], [ 1, %for.cond ], [ 0, %for.body ]
  ret i32 %cleanup.dest.slot.0, !dbg !86
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @shuffle(i32* nocapture %arr, i32 %n) local_unnamed_addr #0 !dbg !87 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !91, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %n, metadata !92, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.value(metadata i32 %n, metadata !93, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !99
  call void @llvm.dbg.value(metadata i32 %n, metadata !93, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !99
  %cmp10 = icmp sgt i32 %n, 1, !dbg !100
  br i1 %cmp10, label %for.body.preheader, label %for.cond.cleanup, !dbg !101

for.body.preheader:                               ; preds = %entry
  %0 = sext i32 %n to i64, !dbg !101
  br label %for.body, !dbg !101

for.cond.cleanup:                                 ; preds = %for.body, %entry
  ret void, !dbg !102

for.body:                                         ; preds = %for.body.preheader, %for.body
  %indvars.iv = phi i64 [ %0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %i.012.in = phi i32 [ %n, %for.body.preheader ], [ %i.012, %for.body ]
  %indvars.iv.next = add nsw i64 %indvars.iv, -1, !dbg !99
  %i.012 = add nsw i32 %i.012.in, -1, !dbg !99
  %call = call i32 @simple_rand(), !dbg !103
  %rem = srem i32 %call, %i.012.in, !dbg !104
  call void @llvm.dbg.value(metadata i32 %rem, metadata !95, metadata !DIExpression()), !dbg !105
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %indvars.iv.next, !dbg !106
  %idxprom1 = sext i32 %rem to i64, !dbg !107
  %arrayidx2 = getelementptr inbounds i32, i32* %arr, i64 %idxprom1, !dbg !107
  call void @swap(i32* %arrayidx, i32* %arrayidx2), !dbg !108
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !93, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !99
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !93, metadata !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value)), !dbg !99
  %cmp = icmp sgt i64 %indvars.iv, 2, !dbg !100
  br i1 %cmp, label %for.body, label %for.cond.cleanup, !dbg !101, !llvm.loop !109
}

; Function Attrs: nofree norecurse nounwind uwtable
define dso_local void @bogo_sort(i32* nocapture %arr, i32 %n) local_unnamed_addr #0 !dbg !111 {
entry:
  call void @llvm.dbg.value(metadata i32* %arr, metadata !113, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.value(metadata i32 %n, metadata !114, metadata !DIExpression()), !dbg !115
  %call3 = call i32 @is_sorted(i32* %arr, i32 %n), !dbg !116
  %tobool4 = icmp eq i32 %call3, 0, !dbg !117
  br i1 %tobool4, label %while.body, label %while.end, !dbg !118

while.body:                                       ; preds = %entry, %while.body
  call void @shuffle(i32* %arr, i32 %n), !dbg !119
  %call = call i32 @is_sorted(i32* %arr, i32 %n), !dbg !116
  %tobool = icmp eq i32 %call, 0, !dbg !117
  br i1 %tobool, label %while.body, label %while.end, !dbg !118, !llvm.loop !121

while.end:                                        ; preds = %while.body, %entry
  ret void, !dbg !123
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #3 !dbg !124 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !130, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.value(metadata i8** %argv, metadata !131, metadata !DIExpression()), !dbg !136
  %cmp = icmp slt i32 %argc, 2, !dbg !137
  br i1 %cmp, label %return, label %if.end, !dbg !139

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !140
  call void @llvm.dbg.value(metadata i32 %sub, metadata !132, metadata !DIExpression()), !dbg !136
  %conv = sext i32 %sub to i64, !dbg !141
  %mul = shl nsw i64 %conv, 2, !dbg !142
  %call = call i8* @malloc(i64 %mul), !dbg !143
  %0 = bitcast i8* %call to i32*, !dbg !144
  call void @llvm.dbg.value(metadata i32* %0, metadata !133, metadata !DIExpression()), !dbg !136
  %tobool = icmp eq i8* %call, null, !dbg !145
  br i1 %tobool, label %return, label %for.cond.preheader, !dbg !147

for.cond.preheader:                               ; preds = %if.end
  call void @llvm.dbg.value(metadata i32 0, metadata !134, metadata !DIExpression()), !dbg !148
  %cmp325 = icmp sgt i32 %argc, 1, !dbg !149
  br i1 %cmp325, label %for.body.preheader, label %for.cond.cleanup, !dbg !151

for.body.preheader:                               ; preds = %for.cond.preheader
  %1 = add i32 %argc, -1, !dbg !151
  %wide.trip.count = zext i32 %1 to i64, !dbg !149
  br label %for.body, !dbg !151

for.cond.cleanup:                                 ; preds = %for.body, %for.cond.preheader
  call void @simple_srand(i32 %sub), !dbg !152
  call void @bogo_sort(i32* nonnull %0, i32 %sub), !dbg !153
  %2 = load i32, i32* %0, align 4, !dbg !154, !tbaa !32
  store i32 %2, i32* @result, align 4, !dbg !155, !tbaa !32
  call void @free(i8* %call), !dbg !156
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !157
  br label %return, !dbg !158

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 0, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !134, metadata !DIExpression()), !dbg !148
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !159
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !161
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !161, !tbaa !162
  %call5 = call i32 @atoi(i8* %3), !dbg !164
  %arrayidx7 = getelementptr inbounds i32, i32* %0, i64 %indvars.iv, !dbg !165
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !166, !tbaa !32
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !134, metadata !DIExpression()), !dbg !148
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !149
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !151, !llvm.loop !167

return:                                           ; preds = %for.cond.cleanup, %if.end, %entry
  %retval.1 = phi i32 [ 1, %entry ], [ 0, %for.cond.cleanup ], [ 1, %if.end ], !dbg !136
  ret i32 %retval.1, !dbg !169
}

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #4

; Function Attrs: nofree nounwind readonly
declare !dbg !9 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind
declare !dbg !17 dso_local void @free(i8* nocapture) local_unnamed_addr #6

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #7

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #8

attributes #0 = { nofree norecurse nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree norecurse nounwind uwtable writeonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { norecurse nounwind readonly uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #7 = { nounwind readnone speculatable willreturn }
attributes #8 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!24, !25, !26}
!llvm.ident = !{!27}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !21, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9, !16, !17}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DISubprogram(name: "atoi", scope: !10, file: !10, line: 20, type: !11, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bogo_sort.c", directory: "/CC-Artifact")
!11 = !DISubroutineType(types: !12)
!12 = !{!7, !13}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !DISubprogram(name: "free", scope: !10, file: !10, line: 22, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!18 = !DISubroutineType(types: !19)
!19 = !{null, !20}
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!21 = !{!0, !22}
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(name: "rand_seed", scope: !2, file: !10, line: 25, type: !16, isLocal: false, isDefinition: true)
!24 = !{i32 7, !"Dwarf Version", i32 4}
!25 = !{i32 2, !"Debug Info Version", i32 3}
!26 = !{i32 1, !"wchar_size", i32 4}
!27 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!28 = distinct !DISubprogram(name: "simple_rand", scope: !10, file: !10, line: 27, type: !29, scopeLine: 27, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4)
!29 = !DISubroutineType(types: !30)
!30 = !{!7}
!31 = !DILocation(line: 28, column: 17, scope: !28)
!32 = !{!33, !33, i64 0}
!33 = !{!"int", !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C/C++ TBAA"}
!36 = !DILocation(line: 28, column: 27, scope: !28)
!37 = !DILocation(line: 28, column: 40, scope: !28)
!38 = !DILocation(line: 28, column: 15, scope: !28)
!39 = !DILocation(line: 29, column: 23, scope: !28)
!40 = !DILocation(line: 29, column: 30, scope: !28)
!41 = !DILocation(line: 29, column: 5, scope: !28)
!42 = distinct !DISubprogram(name: "simple_srand", scope: !10, file: !10, line: 32, type: !43, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !45)
!43 = !DISubroutineType(types: !44)
!44 = !{null, !16}
!45 = !{!46}
!46 = !DILocalVariable(name: "seed", arg: 1, scope: !42, file: !10, line: 32, type: !16)
!47 = !DILocation(line: 0, scope: !42)
!48 = !DILocation(line: 33, column: 15, scope: !42)
!49 = !DILocation(line: 34, column: 1, scope: !42)
!50 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 36, type: !51, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !53)
!51 = !DISubroutineType(types: !52)
!52 = !{null, !6, !6}
!53 = !{!54, !55, !56}
!54 = !DILocalVariable(name: "a", arg: 1, scope: !50, file: !10, line: 36, type: !6)
!55 = !DILocalVariable(name: "b", arg: 2, scope: !50, file: !10, line: 36, type: !6)
!56 = !DILocalVariable(name: "t", scope: !50, file: !10, line: 37, type: !7)
!57 = !DILocation(line: 0, scope: !50)
!58 = !DILocation(line: 37, column: 13, scope: !50)
!59 = !DILocation(line: 38, column: 10, scope: !50)
!60 = !DILocation(line: 38, column: 8, scope: !50)
!61 = !DILocation(line: 39, column: 8, scope: !50)
!62 = !DILocation(line: 40, column: 1, scope: !50)
!63 = distinct !DISubprogram(name: "is_sorted", scope: !10, file: !10, line: 42, type: !64, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !66)
!64 = !DISubroutineType(types: !65)
!65 = !{!7, !6, !7}
!66 = !{!67, !68, !69}
!67 = !DILocalVariable(name: "arr", arg: 1, scope: !63, file: !10, line: 42, type: !6)
!68 = !DILocalVariable(name: "n", arg: 2, scope: !63, file: !10, line: 42, type: !7)
!69 = !DILocalVariable(name: "i", scope: !70, file: !10, line: 43, type: !7)
!70 = distinct !DILexicalBlock(scope: !63, file: !10, line: 43, column: 5)
!71 = !DILocation(line: 0, scope: !63)
!72 = !DILocation(line: 0, scope: !70)
!73 = !DILocation(line: 43, column: 23, scope: !74)
!74 = distinct !DILexicalBlock(scope: !70, file: !10, line: 43, column: 5)
!75 = !DILocation(line: 43, column: 5, scope: !70)
!76 = distinct !{!76, !75, !77}
!77 = !DILocation(line: 45, column: 5, scope: !70)
!78 = !DILocation(line: 44, column: 19, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !10, line: 44, column: 13)
!80 = distinct !DILexicalBlock(scope: !74, file: !10, line: 43, column: 33)
!81 = !DILocation(line: 44, column: 13, scope: !79)
!82 = !DILocation(line: 44, column: 26, scope: !79)
!83 = !DILocation(line: 44, column: 24, scope: !79)
!84 = !DILocation(line: 43, column: 28, scope: !74)
!85 = !DILocation(line: 44, column: 13, scope: !80)
!86 = !DILocation(line: 47, column: 1, scope: !63)
!87 = distinct !DISubprogram(name: "shuffle", scope: !10, file: !10, line: 49, type: !88, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !90)
!88 = !DISubroutineType(types: !89)
!89 = !{null, !6, !7}
!90 = !{!91, !92, !93, !95}
!91 = !DILocalVariable(name: "arr", arg: 1, scope: !87, file: !10, line: 49, type: !6)
!92 = !DILocalVariable(name: "n", arg: 2, scope: !87, file: !10, line: 49, type: !7)
!93 = !DILocalVariable(name: "i", scope: !94, file: !10, line: 50, type: !7)
!94 = distinct !DILexicalBlock(scope: !87, file: !10, line: 50, column: 5)
!95 = !DILocalVariable(name: "j", scope: !96, file: !10, line: 51, type: !7)
!96 = distinct !DILexicalBlock(scope: !97, file: !10, line: 50, column: 37)
!97 = distinct !DILexicalBlock(scope: !94, file: !10, line: 50, column: 5)
!98 = !DILocation(line: 0, scope: !87)
!99 = !DILocation(line: 0, scope: !94)
!100 = !DILocation(line: 50, column: 27, scope: !97)
!101 = !DILocation(line: 50, column: 5, scope: !94)
!102 = !DILocation(line: 54, column: 1, scope: !87)
!103 = !DILocation(line: 51, column: 17, scope: !96)
!104 = !DILocation(line: 51, column: 31, scope: !96)
!105 = !DILocation(line: 0, scope: !96)
!106 = !DILocation(line: 52, column: 15, scope: !96)
!107 = !DILocation(line: 52, column: 24, scope: !96)
!108 = !DILocation(line: 52, column: 9, scope: !96)
!109 = distinct !{!109, !101, !110}
!110 = !DILocation(line: 53, column: 5, scope: !94)
!111 = distinct !DISubprogram(name: "bogo_sort", scope: !10, file: !10, line: 56, type: !88, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !112)
!112 = !{!113, !114}
!113 = !DILocalVariable(name: "arr", arg: 1, scope: !111, file: !10, line: 56, type: !6)
!114 = !DILocalVariable(name: "n", arg: 2, scope: !111, file: !10, line: 56, type: !7)
!115 = !DILocation(line: 0, scope: !111)
!116 = !DILocation(line: 57, column: 13, scope: !111)
!117 = !DILocation(line: 57, column: 12, scope: !111)
!118 = !DILocation(line: 57, column: 5, scope: !111)
!119 = !DILocation(line: 58, column: 9, scope: !120)
!120 = distinct !DILexicalBlock(scope: !111, file: !10, line: 57, column: 32)
!121 = distinct !{!121, !118, !122}
!122 = !DILocation(line: 59, column: 5, scope: !111)
!123 = !DILocation(line: 60, column: 1, scope: !111)
!124 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 62, type: !125, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !129)
!125 = !DISubroutineType(types: !126)
!126 = !{!7, !7, !127}
!127 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !128, size: 64)
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!129 = !{!130, !131, !132, !133, !134}
!130 = !DILocalVariable(name: "argc", arg: 1, scope: !124, file: !10, line: 62, type: !7)
!131 = !DILocalVariable(name: "argv", arg: 2, scope: !124, file: !10, line: 62, type: !127)
!132 = !DILocalVariable(name: "n", scope: !124, file: !10, line: 67, type: !7)
!133 = !DILocalVariable(name: "data", scope: !124, file: !10, line: 68, type: !6)
!134 = !DILocalVariable(name: "i", scope: !135, file: !10, line: 71, type: !7)
!135 = distinct !DILexicalBlock(scope: !124, file: !10, line: 71, column: 5)
!136 = !DILocation(line: 0, scope: !124)
!137 = !DILocation(line: 63, column: 14, scope: !138)
!138 = distinct !DILexicalBlock(scope: !124, file: !10, line: 63, column: 9)
!139 = !DILocation(line: 63, column: 9, scope: !124)
!140 = !DILocation(line: 67, column: 18, scope: !124)
!141 = !DILocation(line: 68, column: 31, scope: !124)
!142 = !DILocation(line: 68, column: 48, scope: !124)
!143 = !DILocation(line: 68, column: 24, scope: !124)
!144 = !DILocation(line: 68, column: 17, scope: !124)
!145 = !DILocation(line: 69, column: 10, scope: !146)
!146 = distinct !DILexicalBlock(scope: !124, file: !10, line: 69, column: 9)
!147 = !DILocation(line: 69, column: 9, scope: !124)
!148 = !DILocation(line: 0, scope: !135)
!149 = !DILocation(line: 71, column: 23, scope: !150)
!150 = distinct !DILexicalBlock(scope: !135, file: !10, line: 71, column: 5)
!151 = !DILocation(line: 71, column: 5, scope: !135)
!152 = !DILocation(line: 75, column: 5, scope: !124)
!153 = !DILocation(line: 77, column: 5, scope: !124)
!154 = !DILocation(line: 79, column: 14, scope: !124)
!155 = !DILocation(line: 79, column: 12, scope: !124)
!156 = !DILocation(line: 81, column: 5, scope: !124)
!157 = !DILocation(line: 83, column: 5, scope: !124)
!158 = !DILocation(line: 84, column: 5, scope: !124)
!159 = !DILocation(line: 72, column: 31, scope: !160)
!160 = distinct !DILexicalBlock(scope: !150, file: !10, line: 71, column: 33)
!161 = !DILocation(line: 72, column: 24, scope: !160)
!162 = !{!163, !163, i64 0}
!163 = !{!"any pointer", !34, i64 0}
!164 = !DILocation(line: 72, column: 19, scope: !160)
!165 = !DILocation(line: 72, column: 9, scope: !160)
!166 = !DILocation(line: 72, column: 17, scope: !160)
!167 = distinct !{!167, !151, !168}
!168 = !DILocation(line: 73, column: 5, scope: !135)
!169 = !DILocation(line: 85, column: 1, scope: !124)

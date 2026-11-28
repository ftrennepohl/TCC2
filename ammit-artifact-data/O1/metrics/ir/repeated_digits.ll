; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind readnone uwtable
define dso_local i32 @has_repeated_digits(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  %seen = alloca [10 x i32], align 16
  %0 = bitcast [10 x i32]* %seen to i8*
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !23, metadata !DIExpression()), !dbg !32
  call void @llvm.lifetime.start.p0i8(i64 40, i8* nonnull %0) #6, !dbg !33
  call void @llvm.dbg.declare(metadata [10 x i32]* %seen, metadata !24, metadata !DIExpression()), !dbg !34
  call void @llvm.dbg.value(metadata i32 0, metadata !28, metadata !DIExpression()), !dbg !35
  call void @llvm.memset.p0i8.i64(i8* nonnull align 16 dereferenceable(40) %0, i8 0, i64 40, i1 false), !dbg !36
  %sub = sub nsw i32 0, %n, !dbg !39
  call void @llvm.dbg.value(metadata i32 undef, metadata !28, metadata !DIExpression()), !dbg !35
  %cmp = icmp slt i32 %n, 0, !dbg !42
  %spec.select = select i1 %cmp, i32 %sub, i32 %n, !dbg !43
  br label %while.cond, !dbg !44

while.cond:                                       ; preds = %entry, %cleanup
  %n.addr.1 = phi i32 [ %n.addr.2, %cleanup ], [ %spec.select, %entry ], !dbg !45
  call void @llvm.dbg.value(metadata i32 %n.addr.1, metadata !23, metadata !DIExpression()), !dbg !32
  %cmp2 = icmp sgt i32 %n.addr.1, 0, !dbg !46
  br i1 %cmp2, label %while.body, label %cleanup9, !dbg !44

while.body:                                       ; preds = %while.cond
  %rem = srem i32 %n.addr.1, 10, !dbg !47
  %div = sdiv i32 %n.addr.1, 10, !dbg !48
  call void @llvm.dbg.value(metadata i32 %rem, metadata !30, metadata !DIExpression()), !dbg !49
  %idxprom3 = sext i32 %rem to i64, !dbg !50
  %arrayidx4 = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom3, !dbg !50
  %1 = load i32, i32* %arrayidx4, align 4, !dbg !50, !tbaa !52
  %tobool = icmp eq i32 %1, 0, !dbg !50
  br i1 %tobool, label %if.end6, label %cleanup, !dbg !56

if.end6:                                          ; preds = %while.body
  store i32 1, i32* %arrayidx4, align 4, !dbg !57, !tbaa !52
  call void @llvm.dbg.value(metadata i32 %div, metadata !23, metadata !DIExpression()), !dbg !32
  br label %cleanup, !dbg !58

cleanup:                                          ; preds = %while.body, %if.end6
  %n.addr.2 = phi i32 [ %div, %if.end6 ], [ %n.addr.1, %while.body ], !dbg !32
  %cleanup.dest.slot.0 = phi i1 [ true, %if.end6 ], [ false, %while.body ]
  call void @llvm.dbg.value(metadata i32 %n.addr.2, metadata !23, metadata !DIExpression()), !dbg !32
  br i1 %cleanup.dest.slot.0, label %while.cond, label %cleanup9, !llvm.loop !59

cleanup9:                                         ; preds = %while.cond, %cleanup
  %retval.2 = phi i32 [ 1, %cleanup ], [ 0, %while.cond ], !dbg !32
  call void @llvm.lifetime.end.p0i8(i64 40, i8* nonnull %0) #6, !dbg !60
  ret i32 %retval.2, !dbg !60
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #2

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #3 !dbg !61 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !67, metadata !DIExpression()), !dbg !75
  call void @llvm.dbg.value(metadata i8** %argv, metadata !68, metadata !DIExpression()), !dbg !75
  %cmp = icmp slt i32 %argc, 2, !dbg !76
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !78

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !70, metadata !DIExpression()), !dbg !79
  call void @llvm.dbg.value(metadata i32 0, metadata !69, metadata !DIExpression()), !dbg !75
  %wide.trip.count = zext i32 %argc to i64, !dbg !80
  br label %for.body, !dbg !81

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !69, metadata !DIExpression()), !dbg !75
  store i32 %spec.select, i32* @result, align 4, !dbg !82, !tbaa !52
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !83
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %count.015 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !70, metadata !DIExpression()), !dbg !79
  call void @llvm.dbg.value(metadata i32 %count.015, metadata !69, metadata !DIExpression()), !dbg !75
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !84
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !84, !tbaa !85
  %call = call i32 @atoi(i8* %0), !dbg !87
  call void @llvm.dbg.value(metadata i32 %call, metadata !72, metadata !DIExpression()), !dbg !88
  %call2 = call i32 @has_repeated_digits(i32 %call), !dbg !89
  %tobool = icmp ne i32 %call2, 0, !dbg !89
  %inc = zext i1 %tobool to i32, !dbg !91
  %spec.select = add nuw nsw i32 %count.015, %inc, !dbg !91
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !69, metadata !DIExpression()), !dbg !75
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !92
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !70, metadata !DIExpression()), !dbg !79
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !80
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !81, !llvm.loop !93

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !75
  ret i32 %retval.0, !dbg !95
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #4

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #5

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

attributes #0 = { nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { argmemonly nounwind willreturn }
attributes #3 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nofree nounwind }
attributes #6 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 17, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 20, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/repeated_digits.c", directory: "/CC-Artifact")
!8 = !DISubroutineType(types: !9)
!9 = !{!10, !11}
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!14 = !{!0}
!15 = !{i32 7, !"Dwarf Version", i32 4}
!16 = !{i32 2, !"Debug Info Version", i32 3}
!17 = !{i32 1, !"wchar_size", i32 4}
!18 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!19 = distinct !DISubprogram(name: "has_repeated_digits", scope: !7, file: !7, line: 22, type: !20, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24, !28, !30}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 22, type: !10)
!24 = !DILocalVariable(name: "seen", scope: !19, file: !7, line: 26, type: !25)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 320, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 10)
!28 = !DILocalVariable(name: "i", scope: !29, file: !7, line: 27, type: !10)
!29 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 5)
!30 = !DILocalVariable(name: "digit", scope: !31, file: !7, line: 31, type: !10)
!31 = distinct !DILexicalBlock(scope: !19, file: !7, line: 30, column: 19)
!32 = !DILocation(line: 0, scope: !19)
!33 = !DILocation(line: 26, column: 5, scope: !19)
!34 = !DILocation(line: 26, column: 9, scope: !19)
!35 = !DILocation(line: 0, scope: !29)
!36 = !DILocation(line: 28, column: 17, scope: !37)
!37 = distinct !DILexicalBlock(scope: !38, file: !7, line: 27, column: 34)
!38 = distinct !DILexicalBlock(scope: !29, file: !7, line: 27, column: 5)
!39 = !DILocation(line: 24, column: 13, scope: !40)
!40 = distinct !DILexicalBlock(scope: !41, file: !7, line: 23, column: 16)
!41 = distinct !DILexicalBlock(scope: !19, file: !7, line: 23, column: 9)
!42 = !DILocation(line: 23, column: 11, scope: !41)
!43 = !DILocation(line: 23, column: 9, scope: !19)
!44 = !DILocation(line: 30, column: 5, scope: !19)
!45 = !DILocation(line: 24, column: 11, scope: !40)
!46 = !DILocation(line: 30, column: 14, scope: !19)
!47 = !DILocation(line: 31, column: 23, scope: !31)
!48 = !DILocation(line: 36, column: 11, scope: !31)
!49 = !DILocation(line: 0, scope: !31)
!50 = !DILocation(line: 32, column: 13, scope: !51)
!51 = distinct !DILexicalBlock(scope: !31, file: !7, line: 32, column: 13)
!52 = !{!53, !53, i64 0}
!53 = !{!"int", !54, i64 0}
!54 = !{!"omnipotent char", !55, i64 0}
!55 = !{!"Simple C/C++ TBAA"}
!56 = !DILocation(line: 32, column: 13, scope: !31)
!57 = !DILocation(line: 35, column: 21, scope: !31)
!58 = !DILocation(line: 37, column: 5, scope: !19)
!59 = distinct !{!59, !44, !58}
!60 = !DILocation(line: 39, column: 1, scope: !19)
!61 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 41, type: !62, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !66)
!62 = !DISubroutineType(types: !63)
!63 = !{!10, !10, !64}
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!66 = !{!67, !68, !69, !70, !72}
!67 = !DILocalVariable(name: "argc", arg: 1, scope: !61, file: !7, line: 41, type: !10)
!68 = !DILocalVariable(name: "argv", arg: 2, scope: !61, file: !7, line: 41, type: !64)
!69 = !DILocalVariable(name: "count", scope: !61, file: !7, line: 46, type: !10)
!70 = !DILocalVariable(name: "i", scope: !71, file: !7, line: 48, type: !10)
!71 = distinct !DILexicalBlock(scope: !61, file: !7, line: 48, column: 5)
!72 = !DILocalVariable(name: "value", scope: !73, file: !7, line: 49, type: !10)
!73 = distinct !DILexicalBlock(scope: !74, file: !7, line: 48, column: 36)
!74 = distinct !DILexicalBlock(scope: !71, file: !7, line: 48, column: 5)
!75 = !DILocation(line: 0, scope: !61)
!76 = !DILocation(line: 42, column: 14, scope: !77)
!77 = distinct !DILexicalBlock(scope: !61, file: !7, line: 42, column: 9)
!78 = !DILocation(line: 42, column: 9, scope: !61)
!79 = !DILocation(line: 0, scope: !71)
!80 = !DILocation(line: 48, column: 23, scope: !74)
!81 = !DILocation(line: 48, column: 5, scope: !71)
!82 = !DILocation(line: 56, column: 12, scope: !61)
!83 = !DILocation(line: 58, column: 5, scope: !61)
!84 = !DILocation(line: 49, column: 26, scope: !73)
!85 = !{!86, !86, i64 0}
!86 = !{!"any pointer", !54, i64 0}
!87 = !DILocation(line: 49, column: 21, scope: !73)
!88 = !DILocation(line: 0, scope: !73)
!89 = !DILocation(line: 50, column: 13, scope: !90)
!90 = distinct !DILexicalBlock(scope: !73, file: !7, line: 50, column: 13)
!91 = !DILocation(line: 50, column: 13, scope: !73)
!92 = !DILocation(line: 48, column: 31, scope: !74)
!93 = distinct !{!93, !81, !94}
!94 = !DILocation(line: 53, column: 5, scope: !71)
!95 = !DILocation(line: 61, column: 1, scope: !61)

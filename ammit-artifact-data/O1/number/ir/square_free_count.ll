; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @is_square_free(i32 %n) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !23, metadata !DIExpression()), !dbg !29
  %cmp = icmp eq i32 %n, 0, !dbg !30
  br i1 %cmp, label %cleanup9, label %if.end, !dbg !32

if.end:                                           ; preds = %entry
  %cmp1 = icmp slt i32 %n, 0, !dbg !33
  %sub = sub nsw i32 0, %n, !dbg !35
  %spec.select = select i1 %cmp1, i32 %sub, i32 %n, !dbg !37
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !23, metadata !DIExpression()), !dbg !29
  call void @llvm.dbg.value(metadata i32 2, metadata !24, metadata !DIExpression()), !dbg !38
  %cmp424 = icmp slt i32 %spec.select, 4, !dbg !39
  br i1 %cmp424, label %cleanup9, label %for.body, !dbg !40

for.cond:                                         ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %inc, metadata !24, metadata !DIExpression()), !dbg !38
  %mul = mul nsw i32 %inc, %inc, !dbg !41
  %cmp4 = icmp sgt i32 %mul, %spec.select, !dbg !39
  br i1 %cmp4, label %cleanup9, label %for.body, !dbg !40, !llvm.loop !42

for.body:                                         ; preds = %if.end, %for.cond
  %mul26 = phi i32 [ %mul, %for.cond ], [ 4, %if.end ]
  %i.025 = phi i32 [ %inc, %for.cond ], [ 2, %if.end ]
  call void @llvm.dbg.value(metadata i32 %i.025, metadata !24, metadata !DIExpression()), !dbg !38
  call void @llvm.dbg.value(metadata i32 %mul26, metadata !26, metadata !DIExpression()), !dbg !44
  %rem = urem i32 %spec.select, %mul26, !dbg !45
  %cmp6 = icmp eq i32 %rem, 0, !dbg !47
  %inc = add nuw nsw i32 %i.025, 1, !dbg !48
  call void @llvm.dbg.value(metadata i32 %inc, metadata !24, metadata !DIExpression()), !dbg !38
  br i1 %cmp6, label %cleanup9, label %for.cond

cleanup9:                                         ; preds = %for.cond, %for.body, %entry, %if.end
  %cleanup.dest.slot.1 = phi i32 [ 1, %if.end ], [ 0, %entry ], [ 0, %for.body ], [ 1, %for.cond ]
  ret i32 %cleanup.dest.slot.1
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !49 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !55, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.value(metadata i8** %argv, metadata !56, metadata !DIExpression()), !dbg !63
  %cmp = icmp slt i32 %argc, 2, !dbg !64
  br i1 %cmp, label %return, label %for.body.preheader, !dbg !66

for.body.preheader:                               ; preds = %entry
  call void @llvm.dbg.value(metadata i32 1, metadata !58, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 0, metadata !57, metadata !DIExpression()), !dbg !63
  %wide.trip.count = zext i32 %argc to i64, !dbg !68
  br label %for.body, !dbg !69

for.cond.cleanup:                                 ; preds = %for.body
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !57, metadata !DIExpression()), !dbg !63
  store i32 %spec.select, i32* @result, align 4, !dbg !70, !tbaa !71
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !75
  br label %return

for.body:                                         ; preds = %for.body, %for.body.preheader
  %indvars.iv = phi i64 [ 1, %for.body.preheader ], [ %indvars.iv.next, %for.body ]
  %square_free_count.015 = phi i32 [ 0, %for.body.preheader ], [ %spec.select, %for.body ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !58, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %square_free_count.015, metadata !57, metadata !DIExpression()), !dbg !63
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !76
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !76, !tbaa !77
  %call = call i32 @atoi(i8* %0), !dbg !79
  call void @llvm.dbg.value(metadata i32 %call, metadata !60, metadata !DIExpression()), !dbg !80
  %call2 = call i32 @is_square_free(i32 %call), !dbg !81
  %tobool = icmp ne i32 %call2, 0, !dbg !81
  %inc = zext i1 %tobool to i32, !dbg !83
  %spec.select = add nuw nsw i32 %square_free_count.015, %inc, !dbg !83
  call void @llvm.dbg.value(metadata i32 %spec.select, metadata !57, metadata !DIExpression()), !dbg !63
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !84
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !58, metadata !DIExpression()), !dbg !67
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !68
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !69, !llvm.loop !85

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !63
  ret i32 %retval.0, !dbg !87
}

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #3

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #4

attributes #0 = { norecurse nounwind readnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nounwind readnone speculatable willreturn }
attributes #4 = { nofree nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!15, !16, !17}
!llvm.ident = !{!18}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 20, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 23, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/number/square_free_count.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "is_square_free", scope: !7, file: !7, line: 26, type: !20, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10}
!22 = !{!23, !24, !26}
!23 = !DILocalVariable(name: "n", arg: 1, scope: !19, file: !7, line: 26, type: !10)
!24 = !DILocalVariable(name: "i", scope: !25, file: !7, line: 33, type: !10)
!25 = distinct !DILexicalBlock(scope: !19, file: !7, line: 33, column: 5)
!26 = !DILocalVariable(name: "square", scope: !27, file: !7, line: 34, type: !10)
!27 = distinct !DILexicalBlock(scope: !28, file: !7, line: 33, column: 38)
!28 = distinct !DILexicalBlock(scope: !25, file: !7, line: 33, column: 5)
!29 = !DILocation(line: 0, scope: !19)
!30 = !DILocation(line: 27, column: 11, scope: !31)
!31 = distinct !DILexicalBlock(scope: !19, file: !7, line: 27, column: 9)
!32 = !DILocation(line: 27, column: 9, scope: !19)
!33 = !DILocation(line: 30, column: 11, scope: !34)
!34 = distinct !DILexicalBlock(scope: !19, file: !7, line: 30, column: 9)
!35 = !DILocation(line: 31, column: 13, scope: !36)
!36 = distinct !DILexicalBlock(scope: !34, file: !7, line: 30, column: 16)
!37 = !DILocation(line: 30, column: 9, scope: !19)
!38 = !DILocation(line: 0, scope: !25)
!39 = !DILocation(line: 33, column: 27, scope: !28)
!40 = !DILocation(line: 33, column: 5, scope: !25)
!41 = !DILocation(line: 33, column: 23, scope: !28)
!42 = distinct !{!42, !40, !43}
!43 = !DILocation(line: 38, column: 5, scope: !25)
!44 = !DILocation(line: 0, scope: !27)
!45 = !DILocation(line: 35, column: 15, scope: !46)
!46 = distinct !DILexicalBlock(scope: !27, file: !7, line: 35, column: 13)
!47 = !DILocation(line: 35, column: 24, scope: !46)
!48 = !DILocation(line: 33, column: 34, scope: !28)
!49 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 42, type: !50, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !54)
!50 = !DISubroutineType(types: !51)
!51 = !{!10, !10, !52}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!54 = !{!55, !56, !57, !58, !60}
!55 = !DILocalVariable(name: "argc", arg: 1, scope: !49, file: !7, line: 42, type: !10)
!56 = !DILocalVariable(name: "argv", arg: 2, scope: !49, file: !7, line: 42, type: !52)
!57 = !DILocalVariable(name: "square_free_count", scope: !49, file: !7, line: 47, type: !10)
!58 = !DILocalVariable(name: "i", scope: !59, file: !7, line: 49, type: !10)
!59 = distinct !DILexicalBlock(scope: !49, file: !7, line: 49, column: 5)
!60 = !DILocalVariable(name: "value", scope: !61, file: !7, line: 50, type: !10)
!61 = distinct !DILexicalBlock(scope: !62, file: !7, line: 49, column: 36)
!62 = distinct !DILexicalBlock(scope: !59, file: !7, line: 49, column: 5)
!63 = !DILocation(line: 0, scope: !49)
!64 = !DILocation(line: 43, column: 14, scope: !65)
!65 = distinct !DILexicalBlock(scope: !49, file: !7, line: 43, column: 9)
!66 = !DILocation(line: 43, column: 9, scope: !49)
!67 = !DILocation(line: 0, scope: !59)
!68 = !DILocation(line: 49, column: 23, scope: !62)
!69 = !DILocation(line: 49, column: 5, scope: !59)
!70 = !DILocation(line: 56, column: 12, scope: !49)
!71 = !{!72, !72, i64 0}
!72 = !{!"int", !73, i64 0}
!73 = !{!"omnipotent char", !74, i64 0}
!74 = !{!"Simple C/C++ TBAA"}
!75 = !DILocation(line: 58, column: 5, scope: !49)
!76 = !DILocation(line: 50, column: 26, scope: !61)
!77 = !{!78, !78, i64 0}
!78 = !{!"any pointer", !73, i64 0}
!79 = !DILocation(line: 50, column: 21, scope: !61)
!80 = !DILocation(line: 0, scope: !61)
!81 = !DILocation(line: 51, column: 13, scope: !82)
!82 = distinct !DILexicalBlock(scope: !61, file: !7, line: 51, column: 13)
!83 = !DILocation(line: 51, column: 13, scope: !61)
!84 = !DILocation(line: 49, column: 31, scope: !62)
!85 = distinct !{!85, !69, !86}
!86 = !DILocation(line: 54, column: 5, scope: !59)
!87 = !DILocation(line: 61, column: 1, scope: !49)

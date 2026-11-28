; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: norecurse nounwind readnone uwtable
define dso_local i32 @gcd(i32 %a, i32 %b) local_unnamed_addr #0 !dbg !19 {
entry:
  call void @llvm.dbg.value(metadata i32 %a, metadata !23, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.value(metadata i32 %b, metadata !24, metadata !DIExpression()), !dbg !27
  %cmp5 = icmp eq i32 %b, 0, !dbg !28
  br i1 %cmp5, label %while.end, label %while.body, !dbg !29

while.body:                                       ; preds = %entry, %while.body
  %a.addr.07 = phi i32 [ %b.addr.06, %while.body ], [ %a, %entry ]
  %b.addr.06 = phi i32 [ %rem, %while.body ], [ %b, %entry ]
  call void @llvm.dbg.value(metadata i32 %a.addr.07, metadata !23, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.value(metadata i32 %b.addr.06, metadata !24, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.value(metadata i32 %b.addr.06, metadata !25, metadata !DIExpression()), !dbg !30
  %rem = srem i32 %a.addr.07, %b.addr.06, !dbg !31
  call void @llvm.dbg.value(metadata i32 %b.addr.06, metadata !23, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.value(metadata i32 %rem, metadata !24, metadata !DIExpression()), !dbg !27
  %cmp = icmp eq i32 %rem, 0, !dbg !28
  br i1 %cmp, label %while.end, label %while.body, !dbg !29, !llvm.loop !32

while.end:                                        ; preds = %while.body, %entry
  %a.addr.0.lcssa = phi i32 [ %a, %entry ], [ %b.addr.06, %while.body ]
  call void @llvm.dbg.value(metadata i32 %a.addr.0.lcssa, metadata !23, metadata !DIExpression()), !dbg !27
  ret i32 %a.addr.0.lcssa, !dbg !34
}

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #1 !dbg !35 {
entry:
  call void @llvm.dbg.value(metadata i32 %argc, metadata !41, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i8** %argv, metadata !42, metadata !DIExpression()), !dbg !46
  %cmp = icmp slt i32 %argc, 2, !dbg !47
  br i1 %cmp, label %return, label %if.end, !dbg !49

if.end:                                           ; preds = %entry
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 1, !dbg !50
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !50, !tbaa !51
  %call = tail call i32 @atoi(i8* %0), !dbg !55
  call void @llvm.dbg.value(metadata i32 %call, metadata !43, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.value(metadata i32 2, metadata !44, metadata !DIExpression()), !dbg !56
  %cmp113 = icmp eq i32 %argc, 2, !dbg !57
  br i1 %cmp113, label %for.cond.cleanup, label %for.body.preheader, !dbg !59

for.body.preheader:                               ; preds = %if.end
  %wide.trip.count = zext i32 %argc to i64, !dbg !57
  br label %for.body, !dbg !59

for.cond.cleanup:                                 ; preds = %gcd.exit, %if.end
  %g.0.lcssa = phi i32 [ %call, %if.end ], [ %a.addr.0.lcssa.i, %gcd.exit ], !dbg !46
  call void @llvm.dbg.value(metadata i32 %g.0.lcssa, metadata !43, metadata !DIExpression()), !dbg !46
  store i32 %g.0.lcssa, i32* @result, align 4, !dbg !60, !tbaa !61
  %puts = tail call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !63
  br label %return

for.body:                                         ; preds = %gcd.exit, %for.body.preheader
  %indvars.iv = phi i64 [ 2, %for.body.preheader ], [ %indvars.iv.next, %gcd.exit ]
  %g.014 = phi i32 [ %call, %for.body.preheader ], [ %a.addr.0.lcssa.i, %gcd.exit ]
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !44, metadata !DIExpression()), !dbg !56
  call void @llvm.dbg.value(metadata i32 %g.014, metadata !43, metadata !DIExpression()), !dbg !46
  %arrayidx2 = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv, !dbg !64
  %1 = load i8*, i8** %arrayidx2, align 8, !dbg !64, !tbaa !51
  %call3 = tail call i32 @atoi(i8* %1), !dbg !66
  call void @llvm.dbg.value(metadata i32 %g.014, metadata !23, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %call3, metadata !24, metadata !DIExpression()), !dbg !67
  %cmp5.i = icmp eq i32 %call3, 0, !dbg !69
  br i1 %cmp5.i, label %gcd.exit, label %while.body.i, !dbg !70

while.body.i:                                     ; preds = %for.body, %while.body.i
  %a.addr.07.i = phi i32 [ %b.addr.06.i, %while.body.i ], [ %g.014, %for.body ]
  %b.addr.06.i = phi i32 [ %rem.i, %while.body.i ], [ %call3, %for.body ]
  call void @llvm.dbg.value(metadata i32 %a.addr.07.i, metadata !23, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %b.addr.06.i, metadata !24, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %b.addr.06.i, metadata !25, metadata !DIExpression()), !dbg !71
  %rem.i = srem i32 %a.addr.07.i, %b.addr.06.i, !dbg !72
  call void @llvm.dbg.value(metadata i32 %b.addr.06.i, metadata !23, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %rem.i, metadata !24, metadata !DIExpression()), !dbg !67
  %cmp.i = icmp eq i32 %rem.i, 0, !dbg !69
  br i1 %cmp.i, label %gcd.exit, label %while.body.i, !dbg !70, !llvm.loop !73

gcd.exit:                                         ; preds = %while.body.i, %for.body
  %a.addr.0.lcssa.i = phi i32 [ %g.014, %for.body ], [ %b.addr.06.i, %while.body.i ]
  call void @llvm.dbg.value(metadata i32 %a.addr.0.lcssa.i, metadata !23, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %a.addr.0.lcssa.i, metadata !43, metadata !DIExpression()), !dbg !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !75
  call void @llvm.dbg.value(metadata i64 %indvars.iv.next, metadata !44, metadata !DIExpression()), !dbg !56
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count, !dbg !57
  br i1 %exitcond, label %for.cond.cleanup, label %for.body, !dbg !59, !llvm.loop !76

return:                                           ; preds = %entry, %for.cond.cleanup
  %retval.0 = phi i32 [ 0, %for.cond.cleanup ], [ 1, %entry ], !dbg !46
  ret i32 %retval.0, !dbg !78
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 23, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/gcd.c", directory: "/CC-Artifact")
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
!19 = distinct !DISubprogram(name: "gcd", scope: !7, file: !7, line: 25, type: !20, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{!10, !10, !10}
!22 = !{!23, !24, !25}
!23 = !DILocalVariable(name: "a", arg: 1, scope: !19, file: !7, line: 25, type: !10)
!24 = !DILocalVariable(name: "b", arg: 2, scope: !19, file: !7, line: 25, type: !10)
!25 = !DILocalVariable(name: "t", scope: !26, file: !7, line: 27, type: !10)
!26 = distinct !DILexicalBlock(scope: !19, file: !7, line: 26, column: 20)
!27 = !DILocation(line: 0, scope: !19)
!28 = !DILocation(line: 26, column: 14, scope: !19)
!29 = !DILocation(line: 26, column: 5, scope: !19)
!30 = !DILocation(line: 0, scope: !26)
!31 = !DILocation(line: 28, column: 15, scope: !26)
!32 = distinct !{!32, !29, !33}
!33 = !DILocation(line: 30, column: 5, scope: !19)
!34 = !DILocation(line: 31, column: 5, scope: !19)
!35 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 34, type: !36, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !40)
!36 = !DISubroutineType(types: !37)
!37 = !{!10, !10, !38}
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!40 = !{!41, !42, !43, !44}
!41 = !DILocalVariable(name: "argc", arg: 1, scope: !35, file: !7, line: 34, type: !10)
!42 = !DILocalVariable(name: "argv", arg: 2, scope: !35, file: !7, line: 34, type: !38)
!43 = !DILocalVariable(name: "g", scope: !35, file: !7, line: 39, type: !10)
!44 = !DILocalVariable(name: "i", scope: !45, file: !7, line: 41, type: !10)
!45 = distinct !DILexicalBlock(scope: !35, file: !7, line: 41, column: 5)
!46 = !DILocation(line: 0, scope: !35)
!47 = !DILocation(line: 35, column: 14, scope: !48)
!48 = distinct !DILexicalBlock(scope: !35, file: !7, line: 35, column: 9)
!49 = !DILocation(line: 35, column: 9, scope: !35)
!50 = !DILocation(line: 39, column: 18, scope: !35)
!51 = !{!52, !52, i64 0}
!52 = !{!"any pointer", !53, i64 0}
!53 = !{!"omnipotent char", !54, i64 0}
!54 = !{!"Simple C/C++ TBAA"}
!55 = !DILocation(line: 39, column: 13, scope: !35)
!56 = !DILocation(line: 0, scope: !45)
!57 = !DILocation(line: 41, column: 23, scope: !58)
!58 = distinct !DILexicalBlock(scope: !45, file: !7, line: 41, column: 5)
!59 = !DILocation(line: 41, column: 5, scope: !45)
!60 = !DILocation(line: 45, column: 12, scope: !35)
!61 = !{!62, !62, i64 0}
!62 = !{!"int", !53, i64 0}
!63 = !DILocation(line: 47, column: 5, scope: !35)
!64 = !DILocation(line: 42, column: 25, scope: !65)
!65 = distinct !DILexicalBlock(scope: !58, file: !7, line: 41, column: 36)
!66 = !DILocation(line: 42, column: 20, scope: !65)
!67 = !DILocation(line: 0, scope: !19, inlinedAt: !68)
!68 = distinct !DILocation(line: 42, column: 13, scope: !65)
!69 = !DILocation(line: 26, column: 14, scope: !19, inlinedAt: !68)
!70 = !DILocation(line: 26, column: 5, scope: !19, inlinedAt: !68)
!71 = !DILocation(line: 0, scope: !26, inlinedAt: !68)
!72 = !DILocation(line: 28, column: 15, scope: !26, inlinedAt: !68)
!73 = distinct !{!73, !70, !74}
!74 = !DILocation(line: 30, column: 5, scope: !19, inlinedAt: !68)
!75 = !DILocation(line: 41, column: 31, scope: !58)
!76 = distinct !{!76, !59, !77}
!77 = !DILocation(line: 43, column: 5, scope: !45)
!78 = !DILocation(line: 50, column: 1, scope: !35)

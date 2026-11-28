; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @has_repeated_digits(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %seen = alloca [10 x i32], align 16
  %i = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 833755702, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar9 = load i32, i32* %switchVar
  switch i32 %switchVar9, label %switchDefault [
    i32 833755702, label %first
    i32 1720994980, label %if.then
    i32 -129533768, label %if.end
    i32 -1961016200, label %for.cond
    i32 -467010872, label %for.body
    i32 -353141193, label %for.inc
    i32 1941337170, label %for.end
    i32 -70890276, label %while.cond
    i32 921545111, label %while.body
    i32 -1674031566, label %if.then5
    i32 -597028028, label %if.end6
    i32 1063541859, label %while.end
    i32 2115608383, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 1720994980, i32 -129533768
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !20
  %sub = sub nsw i32 0, %2, !dbg !22
  store i32 %sub, i32* %n.addr, align 4, !dbg !23
  store i32 -129533768, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata [10 x i32]* %seen, metadata !24, metadata !DIExpression()), !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %i, align 4, !dbg !31
  store i32 -1961016200, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %3 = load i32, i32* %i, align 4, !dbg !32
  %cmp1 = icmp slt i32 %3, 10, !dbg !34
  %4 = select i1 %cmp1, i32 -467010872, i32 1941337170
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %5 = load i32, i32* %i, align 4, !dbg !35
  %idxprom = sext i32 %5 to i64, !dbg !37
  %arrayidx = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom, !dbg !37
  store i32 0, i32* %arrayidx, align 4, !dbg !38
  store i32 -353141193, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %6 = load i32, i32* %i, align 4, !dbg !39
  %inc = add nsw i32 %6, 1, !dbg !39
  store i32 %inc, i32* %i, align 4, !dbg !39
  store i32 -1961016200, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 -70890276, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %7 = load i32, i32* %n.addr, align 4, !dbg !40
  %cmp2 = icmp sgt i32 %7, 0, !dbg !41
  %8 = select i1 %cmp2, i32 921545111, i32 1063541859
  store i32 %8, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !42, metadata !DIExpression()), !dbg !44
  %9 = load i32, i32* %n.addr, align 4, !dbg !45
  %rem = srem i32 %9, 10, !dbg !46
  store i32 %rem, i32* %digit, align 4, !dbg !44
  %10 = load i32, i32* %digit, align 4, !dbg !47
  %idxprom3 = sext i32 %10 to i64, !dbg !49
  %arrayidx4 = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom3, !dbg !49
  %11 = load i32, i32* %arrayidx4, align 4, !dbg !49
  %tobool = icmp ne i32 %11, 0, !dbg !49
  %12 = select i1 %tobool, i32 -1674031566, i32 -597028028
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !50
  store i32 2115608383, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  %13 = load i32, i32* %digit, align 4, !dbg !52
  %idxprom7 = sext i32 %13 to i64, !dbg !53
  %arrayidx8 = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom7, !dbg !53
  store i32 1, i32* %arrayidx8, align 4, !dbg !54
  %14 = load i32, i32* %n.addr, align 4, !dbg !55
  %div = sdiv i32 %14, 10, !dbg !55
  store i32 %div, i32* %n.addr, align 4, !dbg !55
  store i32 -70890276, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !56
  store i32 2115608383, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %15 = load i32, i32* %retval, align 4, !dbg !57
  ret i32 %15, !dbg !57

loopEnd:                                          ; preds = %while.end, %if.end6, %if.then5, %while.body, %while.cond, %for.end, %for.inc, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !58 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !64, metadata !DIExpression()), !dbg !65
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !66, metadata !DIExpression()), !dbg !67
  %0 = load i32, i32* %argc.addr, align 4, !dbg !68
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1621478820, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 1621478820, label %first
    i32 1285616876, label %if.then
    i32 1993300149, label %if.end
    i32 1569578571, label %for.cond
    i32 1806682046, label %for.body
    i32 1431786407, label %if.then3
    i32 1139557323, label %if.end4
    i32 490313992, label %for.inc
    i32 -1217510051, label %for.end
    i32 -291786613, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !70
  %1 = select i1 %cmp, i32 1285616876, i32 1993300149
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !71
  store i32 -291786613, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !73, metadata !DIExpression()), !dbg !74
  store i32 0, i32* %count, align 4, !dbg !74
  call void @llvm.dbg.declare(metadata i32* %i, metadata !75, metadata !DIExpression()), !dbg !77
  store i32 1, i32* %i, align 4, !dbg !77
  store i32 1569578571, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !78
  %3 = load i32, i32* %argc.addr, align 4, !dbg !80
  %cmp1 = icmp slt i32 %2, %3, !dbg !81
  %4 = select i1 %cmp1, i32 1806682046, i32 -1217510051
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !82, metadata !DIExpression()), !dbg !84
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !85
  %6 = load i32, i32* %i, align 4, !dbg !86
  %idxprom = sext i32 %6 to i64, !dbg !85
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !85
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !85
  %call = call i32 @atoi(i8* %7), !dbg !87
  store i32 %call, i32* %value, align 4, !dbg !84
  %8 = load i32, i32* %value, align 4, !dbg !88
  %call2 = call i32 @has_repeated_digits(i32 %8), !dbg !90
  %tobool = icmp ne i32 %call2, 0, !dbg !90
  %9 = select i1 %tobool, i32 1431786407, i32 1139557323
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %count, align 4, !dbg !91
  %inc = add nsw i32 %10, 1, !dbg !91
  store i32 %inc, i32* %count, align 4, !dbg !91
  store i32 1139557323, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 490313992, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !93
  %inc5 = add nsw i32 %11, 1, !dbg !93
  store i32 %inc5, i32* %i, align 4, !dbg !93
  store i32 1569578571, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %count, align 4, !dbg !94
  store i32 %12, i32* @result, align 4, !dbg !95
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !96
  store i32 0, i32* %retval, align 4, !dbg !97
  store i32 -291786613, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !98
  ret i32 %13, !dbg !98

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/repeated_digits.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "has_repeated_digits", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 29, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 14, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!22 = !DILocation(line: 24, column: 13, scope: !21)
!23 = !DILocation(line: 24, column: 11, scope: !21)
!24 = !DILocalVariable(name: "seen", scope: !12, file: !6, line: 26, type: !25)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 320, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 10)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 27, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 5)
!31 = !DILocation(line: 27, column: 14, scope: !30)
!32 = !DILocation(line: 27, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 27, column: 5)
!34 = !DILocation(line: 27, column: 23, scope: !33)
!35 = !DILocation(line: 28, column: 14, scope: !36)
!36 = distinct !DILexicalBlock(scope: !33, file: !6, line: 27, column: 34)
!37 = !DILocation(line: 28, column: 9, scope: !36)
!38 = !DILocation(line: 28, column: 17, scope: !36)
!39 = !DILocation(line: 27, column: 30, scope: !33)
!40 = !DILocation(line: 30, column: 12, scope: !12)
!41 = !DILocation(line: 30, column: 14, scope: !12)
!42 = !DILocalVariable(name: "digit", scope: !43, file: !6, line: 31, type: !7)
!43 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 19)
!44 = !DILocation(line: 31, column: 13, scope: !43)
!45 = !DILocation(line: 31, column: 21, scope: !43)
!46 = !DILocation(line: 31, column: 23, scope: !43)
!47 = !DILocation(line: 32, column: 18, scope: !48)
!48 = distinct !DILexicalBlock(scope: !43, file: !6, line: 32, column: 13)
!49 = !DILocation(line: 32, column: 13, scope: !48)
!50 = !DILocation(line: 33, column: 13, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !6, line: 32, column: 26)
!52 = !DILocation(line: 35, column: 14, scope: !43)
!53 = !DILocation(line: 35, column: 9, scope: !43)
!54 = !DILocation(line: 35, column: 21, scope: !43)
!55 = !DILocation(line: 36, column: 11, scope: !43)
!56 = !DILocation(line: 38, column: 5, scope: !12)
!57 = !DILocation(line: 39, column: 1, scope: !12)
!58 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !59, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!59 = !DISubroutineType(types: !60)
!60 = !{!7, !7, !61}
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!64 = !DILocalVariable(name: "argc", arg: 1, scope: !58, file: !6, line: 41, type: !7)
!65 = !DILocation(line: 41, column: 14, scope: !58)
!66 = !DILocalVariable(name: "argv", arg: 2, scope: !58, file: !6, line: 41, type: !61)
!67 = !DILocation(line: 41, column: 26, scope: !58)
!68 = !DILocation(line: 42, column: 9, scope: !69)
!69 = distinct !DILexicalBlock(scope: !58, file: !6, line: 42, column: 9)
!70 = !DILocation(line: 42, column: 14, scope: !69)
!71 = !DILocation(line: 43, column: 9, scope: !72)
!72 = distinct !DILexicalBlock(scope: !69, file: !6, line: 42, column: 20)
!73 = !DILocalVariable(name: "count", scope: !58, file: !6, line: 46, type: !7)
!74 = !DILocation(line: 46, column: 9, scope: !58)
!75 = !DILocalVariable(name: "i", scope: !76, file: !6, line: 48, type: !7)
!76 = distinct !DILexicalBlock(scope: !58, file: !6, line: 48, column: 5)
!77 = !DILocation(line: 48, column: 14, scope: !76)
!78 = !DILocation(line: 48, column: 21, scope: !79)
!79 = distinct !DILexicalBlock(scope: !76, file: !6, line: 48, column: 5)
!80 = !DILocation(line: 48, column: 25, scope: !79)
!81 = !DILocation(line: 48, column: 23, scope: !79)
!82 = !DILocalVariable(name: "value", scope: !83, file: !6, line: 49, type: !7)
!83 = distinct !DILexicalBlock(scope: !79, file: !6, line: 48, column: 36)
!84 = !DILocation(line: 49, column: 13, scope: !83)
!85 = !DILocation(line: 49, column: 26, scope: !83)
!86 = !DILocation(line: 49, column: 31, scope: !83)
!87 = !DILocation(line: 49, column: 21, scope: !83)
!88 = !DILocation(line: 50, column: 33, scope: !89)
!89 = distinct !DILexicalBlock(scope: !83, file: !6, line: 50, column: 13)
!90 = !DILocation(line: 50, column: 13, scope: !89)
!91 = !DILocation(line: 51, column: 18, scope: !92)
!92 = distinct !DILexicalBlock(scope: !89, file: !6, line: 50, column: 41)
!93 = !DILocation(line: 48, column: 31, scope: !79)
!94 = !DILocation(line: 56, column: 14, scope: !58)
!95 = !DILocation(line: 56, column: 12, scope: !58)
!96 = !DILocation(line: 58, column: 5, scope: !58)
!97 = !DILocation(line: 60, column: 5, scope: !58)
!98 = !DILocation(line: 61, column: 1, scope: !58)

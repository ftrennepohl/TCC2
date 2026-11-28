; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/largest_prime.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/largest_prime.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -850635983, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar12 = load i32, i32* %switchVar
  switch i32 %switchVar12, label %switchDefault [
    i32 -850635983, label %first
    i32 -1399637247, label %if.then
    i32 -788861612, label %if.end
    i32 212226270, label %if.then2
    i32 -951415936, label %if.end3
    i32 824350849, label %if.then5
    i32 -1835428525, label %if.end6
    i32 -1942984665, label %for.cond
    i32 -866857668, label %for.body
    i32 -1918859304, label %if.then10
    i32 1648283015, label %if.end11
    i32 -965213640, label %for.inc
    i32 -1597439395, label %for.end
    i32 -740479713, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !19
  %1 = select i1 %cmp, i32 -1399637247, i32 -788861612
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 -740479713, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp eq i32 %2, 2, !dbg !24
  %3 = select i1 %cmp1, i32 212226270, i32 -951415936
  store i32 %3, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -740479713, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  %4 = load i32, i32* %n.addr, align 4, !dbg !27
  %rem = srem i32 %4, 2, !dbg !29
  %cmp4 = icmp eq i32 %rem, 0, !dbg !30
  %5 = select i1 %cmp4, i32 824350849, i32 -1835428525
  store i32 %5, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !31
  store i32 -740479713, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 3, i32* %i, align 4, !dbg !35
  store i32 -1942984665, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %6 = load i32, i32* %i, align 4, !dbg !36
  %7 = load i32, i32* %i, align 4, !dbg !38
  %mul = mul nsw i32 %6, %7, !dbg !39
  %8 = load i32, i32* %n.addr, align 4, !dbg !40
  %cmp7 = icmp sle i32 %mul, %8, !dbg !41
  %9 = select i1 %cmp7, i32 -866857668, i32 -1597439395
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i32, i32* %n.addr, align 4, !dbg !42
  %11 = load i32, i32* %i, align 4, !dbg !45
  %rem8 = srem i32 %10, %11, !dbg !46
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !47
  %12 = select i1 %cmp9, i32 -1918859304, i32 1648283015
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !48
  store i32 -740479713, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 -965213640, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %13 = load i32, i32* %i, align 4, !dbg !50
  %add = add nsw i32 %13, 2, !dbg !50
  store i32 %add, i32* %i, align 4, !dbg !50
  store i32 -1942984665, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  store i32 -740479713, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %14 = load i32, i32* %retval, align 4, !dbg !52
  ret i32 %14, !dbg !52

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end11, %if.then10, %for.body, %for.cond, %if.end6, %if.then5, %if.end3, %if.then2, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !53 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %largest_prime = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !59, metadata !DIExpression()), !dbg !60
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !61, metadata !DIExpression()), !dbg !62
  %0 = load i32, i32* %argc.addr, align 4, !dbg !63
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 962663581, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 962663581, label %first
    i32 -991676820, label %if.then
    i32 -559602047, label %if.end
    i32 938095951, label %for.cond
    i32 357184892, label %for.body
    i32 1986152371, label %land.lhs.true
    i32 -1494744583, label %if.then4
    i32 -264240553, label %if.end5
    i32 148565816, label %for.inc
    i32 -564302158, label %for.end
    i32 179040886, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !65
  %1 = select i1 %cmp, i32 -991676820, i32 -559602047
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !66
  store i32 179040886, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %largest_prime, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 -1, i32* %largest_prime, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %i, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 1, i32* %i, align 4, !dbg !72
  store i32 938095951, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !73
  %3 = load i32, i32* %argc.addr, align 4, !dbg !75
  %cmp1 = icmp slt i32 %2, %3, !dbg !76
  %4 = select i1 %cmp1, i32 357184892, i32 -564302158
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !77, metadata !DIExpression()), !dbg !79
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !80
  %6 = load i32, i32* %i, align 4, !dbg !81
  %idxprom = sext i32 %6 to i64, !dbg !80
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !80
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !80
  %call = call i32 @atoi(i8* %7), !dbg !82
  store i32 %call, i32* %value, align 4, !dbg !79
  %8 = load i32, i32* %value, align 4, !dbg !83
  %call2 = call i32 @is_prime(i32 %8), !dbg !85
  %tobool = icmp ne i32 %call2, 0, !dbg !85
  %9 = select i1 %tobool, i32 1986152371, i32 -264240553
  store i32 %9, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %10 = load i32, i32* %value, align 4, !dbg !86
  %11 = load i32, i32* %largest_prime, align 4, !dbg !87
  %cmp3 = icmp sgt i32 %10, %11, !dbg !88
  %12 = select i1 %cmp3, i32 -1494744583, i32 -264240553
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %13 = load i32, i32* %value, align 4, !dbg !89
  store i32 %13, i32* %largest_prime, align 4, !dbg !91
  store i32 -264240553, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 148565816, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %14 = load i32, i32* %i, align 4, !dbg !92
  %inc = add nsw i32 %14, 1, !dbg !92
  store i32 %inc, i32* %i, align 4, !dbg !92
  store i32 938095951, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %15 = load i32, i32* %largest_prime, align 4, !dbg !93
  store i32 %15, i32* @result, align 4, !dbg !94
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  store i32 179040886, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %16 = load i32, i32* %retval, align 4, !dbg !97
  ret i32 %16, !dbg !97

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end5, %if.then4, %land.lhs.true, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/largest_prime.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/largest_prime.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!16 = !DILocation(line: 24, column: 18, scope: !12)
!17 = !DILocation(line: 25, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!19 = !DILocation(line: 25, column: 11, scope: !18)
!20 = !DILocation(line: 26, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 25, column: 17)
!22 = !DILocation(line: 28, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 28, column: 9)
!24 = !DILocation(line: 28, column: 11, scope: !23)
!25 = !DILocation(line: 29, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 28, column: 17)
!27 = !DILocation(line: 31, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 9)
!29 = !DILocation(line: 31, column: 11, scope: !28)
!30 = !DILocation(line: 31, column: 15, scope: !28)
!31 = !DILocation(line: 32, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !28, file: !6, line: 31, column: 21)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 34, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!35 = !DILocation(line: 34, column: 14, scope: !34)
!36 = !DILocation(line: 34, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 34, column: 5)
!38 = !DILocation(line: 34, column: 25, scope: !37)
!39 = !DILocation(line: 34, column: 23, scope: !37)
!40 = !DILocation(line: 34, column: 30, scope: !37)
!41 = !DILocation(line: 34, column: 27, scope: !37)
!42 = !DILocation(line: 35, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !44, file: !6, line: 35, column: 13)
!44 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 41)
!45 = !DILocation(line: 35, column: 17, scope: !43)
!46 = !DILocation(line: 35, column: 15, scope: !43)
!47 = !DILocation(line: 35, column: 19, scope: !43)
!48 = !DILocation(line: 36, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 35, column: 25)
!50 = !DILocation(line: 34, column: 35, scope: !37)
!51 = !DILocation(line: 39, column: 5, scope: !12)
!52 = !DILocation(line: 40, column: 1, scope: !12)
!53 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !54, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!54 = !DISubroutineType(types: !55)
!55 = !{!7, !7, !56}
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!59 = !DILocalVariable(name: "argc", arg: 1, scope: !53, file: !6, line: 42, type: !7)
!60 = !DILocation(line: 42, column: 14, scope: !53)
!61 = !DILocalVariable(name: "argv", arg: 2, scope: !53, file: !6, line: 42, type: !56)
!62 = !DILocation(line: 42, column: 26, scope: !53)
!63 = !DILocation(line: 43, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !53, file: !6, line: 43, column: 9)
!65 = !DILocation(line: 43, column: 14, scope: !64)
!66 = !DILocation(line: 44, column: 9, scope: !67)
!67 = distinct !DILexicalBlock(scope: !64, file: !6, line: 43, column: 20)
!68 = !DILocalVariable(name: "largest_prime", scope: !53, file: !6, line: 47, type: !7)
!69 = !DILocation(line: 47, column: 9, scope: !53)
!70 = !DILocalVariable(name: "i", scope: !71, file: !6, line: 49, type: !7)
!71 = distinct !DILexicalBlock(scope: !53, file: !6, line: 49, column: 5)
!72 = !DILocation(line: 49, column: 14, scope: !71)
!73 = !DILocation(line: 49, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !71, file: !6, line: 49, column: 5)
!75 = !DILocation(line: 49, column: 25, scope: !74)
!76 = !DILocation(line: 49, column: 23, scope: !74)
!77 = !DILocalVariable(name: "value", scope: !78, file: !6, line: 50, type: !7)
!78 = distinct !DILexicalBlock(scope: !74, file: !6, line: 49, column: 36)
!79 = !DILocation(line: 50, column: 13, scope: !78)
!80 = !DILocation(line: 50, column: 26, scope: !78)
!81 = !DILocation(line: 50, column: 31, scope: !78)
!82 = !DILocation(line: 50, column: 21, scope: !78)
!83 = !DILocation(line: 51, column: 22, scope: !84)
!84 = distinct !DILexicalBlock(scope: !78, file: !6, line: 51, column: 13)
!85 = !DILocation(line: 51, column: 13, scope: !84)
!86 = !DILocation(line: 51, column: 32, scope: !84)
!87 = !DILocation(line: 51, column: 40, scope: !84)
!88 = !DILocation(line: 51, column: 38, scope: !84)
!89 = !DILocation(line: 52, column: 29, scope: !90)
!90 = distinct !DILexicalBlock(scope: !84, file: !6, line: 51, column: 55)
!91 = !DILocation(line: 52, column: 27, scope: !90)
!92 = !DILocation(line: 49, column: 31, scope: !74)
!93 = !DILocation(line: 56, column: 14, scope: !53)
!94 = !DILocation(line: 56, column: 12, scope: !53)
!95 = !DILocation(line: 58, column: 5, scope: !53)
!96 = !DILocation(line: 60, column: 5, scope: !53)
!97 = !DILocation(line: 61, column: 1, scope: !53)

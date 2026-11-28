; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c"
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
  store i32 1349733331, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar12 = load i32, i32* %switchVar
  switch i32 %switchVar12, label %switchDefault [
    i32 1349733331, label %first
    i32 -1885912310, label %if.then
    i32 -1393152231, label %if.end
    i32 -1444501411, label %if.then2
    i32 -1739589719, label %if.end3
    i32 876655095, label %if.then5
    i32 -1509551689, label %if.end6
    i32 -1678381097, label %for.cond
    i32 183800687, label %for.body
    i32 1282225541, label %if.then10
    i32 201165899, label %if.end11
    i32 848394469, label %for.inc
    i32 291309688, label %for.end
    i32 -1171277175, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !19
  %1 = select i1 %cmp, i32 -1885912310, i32 -1393152231
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 -1171277175, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp eq i32 %2, 2, !dbg !24
  %3 = select i1 %cmp1, i32 -1444501411, i32 -1739589719
  store i32 %3, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1171277175, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  %4 = load i32, i32* %n.addr, align 4, !dbg !27
  %rem = srem i32 %4, 2, !dbg !29
  %cmp4 = icmp eq i32 %rem, 0, !dbg !30
  %5 = select i1 %cmp4, i32 876655095, i32 -1509551689
  store i32 %5, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !31
  store i32 -1171277175, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 3, i32* %i, align 4, !dbg !35
  store i32 -1678381097, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %6 = load i32, i32* %i, align 4, !dbg !36
  %7 = load i32, i32* %i, align 4, !dbg !38
  %mul = mul nsw i32 %6, %7, !dbg !39
  %8 = load i32, i32* %n.addr, align 4, !dbg !40
  %cmp7 = icmp sle i32 %mul, %8, !dbg !41
  %9 = select i1 %cmp7, i32 183800687, i32 291309688
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i32, i32* %n.addr, align 4, !dbg !42
  %11 = load i32, i32* %i, align 4, !dbg !45
  %rem8 = srem i32 %10, %11, !dbg !46
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !47
  %12 = select i1 %cmp9, i32 1282225541, i32 201165899
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !48
  store i32 -1171277175, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 848394469, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %13 = load i32, i32* %i, align 4, !dbg !50
  %add = add nsw i32 %13, 2, !dbg !50
  store i32 %add, i32* %i, align 4, !dbg !50
  store i32 -1678381097, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  store i32 -1171277175, i32* %switchVar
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
  %smallest_prime = alloca i32, align 4
  %found = alloca i32, align 4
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
  store i32 -185917779, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar13 = load i32, i32* %switchVar
  switch i32 %switchVar13, label %switchDefault [
    i32 -185917779, label %first
    i32 1515212999, label %if.then
    i32 -1748256111, label %if.end
    i32 -1985860209, label %for.cond
    i32 -5577988, label %for.body
    i32 676883678, label %if.then3
    i32 638197127, label %lor.lhs.false
    i32 1354474710, label %if.then6
    i32 -675982859, label %if.end7
    i32 1343749860, label %if.end8
    i32 149915958, label %for.inc
    i32 -1235256223, label %for.end
    i32 -139904110, label %if.then10
    i32 1267362325, label %if.else
    i32 -1544264351, label %if.end11
    i32 -2086802965, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !65
  %1 = select i1 %cmp, i32 1515212999, i32 -1748256111
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !66
  store i32 -2086802965, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %smallest_prime, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 0, i32* %smallest_prime, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %found, metadata !70, metadata !DIExpression()), !dbg !71
  store i32 0, i32* %found, align 4, !dbg !71
  call void @llvm.dbg.declare(metadata i32* %i, metadata !72, metadata !DIExpression()), !dbg !74
  store i32 1, i32* %i, align 4, !dbg !74
  store i32 -1985860209, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !75
  %3 = load i32, i32* %argc.addr, align 4, !dbg !77
  %cmp1 = icmp slt i32 %2, %3, !dbg !78
  %4 = select i1 %cmp1, i32 -5577988, i32 -1235256223
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !79, metadata !DIExpression()), !dbg !81
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !82
  %6 = load i32, i32* %i, align 4, !dbg !83
  %idxprom = sext i32 %6 to i64, !dbg !82
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !82
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !82
  %call = call i32 @atoi(i8* %7), !dbg !84
  store i32 %call, i32* %value, align 4, !dbg !81
  %8 = load i32, i32* %value, align 4, !dbg !85
  %call2 = call i32 @is_prime(i32 %8), !dbg !87
  %tobool = icmp ne i32 %call2, 0, !dbg !87
  %9 = select i1 %tobool, i32 676883678, i32 1343749860
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %found, align 4, !dbg !88
  %tobool4 = icmp ne i32 %10, 0, !dbg !88
  %11 = select i1 %tobool4, i32 638197127, i32 1354474710
  store i32 %11, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %12 = load i32, i32* %value, align 4, !dbg !91
  %13 = load i32, i32* %smallest_prime, align 4, !dbg !92
  %cmp5 = icmp slt i32 %12, %13, !dbg !93
  %14 = select i1 %cmp5, i32 1354474710, i32 -675982859
  store i32 %14, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %15 = load i32, i32* %value, align 4, !dbg !94
  store i32 %15, i32* %smallest_prime, align 4, !dbg !96
  store i32 1, i32* %found, align 4, !dbg !97
  store i32 -675982859, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  store i32 1343749860, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 149915958, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %16 = load i32, i32* %i, align 4, !dbg !98
  %inc = add nsw i32 %16, 1, !dbg !98
  store i32 %inc, i32* %i, align 4, !dbg !98
  store i32 -1985860209, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %17 = load i32, i32* %found, align 4, !dbg !99
  %tobool9 = icmp ne i32 %17, 0, !dbg !99
  %18 = select i1 %tobool9, i32 -139904110, i32 1267362325
  store i32 %18, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %19 = load i32, i32* %smallest_prime, align 4, !dbg !101
  store i32 %19, i32* @result, align 4, !dbg !103
  store i32 -1544264351, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  store i32 -1, i32* @result, align 4, !dbg !104
  store i32 -1544264351, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  %call12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !106
  store i32 0, i32* %retval, align 4, !dbg !107
  store i32 -2086802965, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %20 = load i32, i32* %retval, align 4, !dbg !108
  ret i32 %20, !dbg !108

loopEnd:                                          ; preds = %if.end11, %if.else, %if.then10, %for.end, %for.inc, %if.end8, %if.end7, %if.then6, %lor.lhs.false, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 18, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 17)
!22 = !DILocation(line: 26, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!24 = !DILocation(line: 26, column: 11, scope: !23)
!25 = !DILocation(line: 27, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 26, column: 17)
!27 = !DILocation(line: 29, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!29 = !DILocation(line: 29, column: 11, scope: !28)
!30 = !DILocation(line: 29, column: 15, scope: !28)
!31 = !DILocation(line: 30, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !28, file: !6, line: 29, column: 21)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 32, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 5)
!35 = !DILocation(line: 32, column: 14, scope: !34)
!36 = !DILocation(line: 32, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 32, column: 5)
!38 = !DILocation(line: 32, column: 25, scope: !37)
!39 = !DILocation(line: 32, column: 23, scope: !37)
!40 = !DILocation(line: 32, column: 30, scope: !37)
!41 = !DILocation(line: 32, column: 27, scope: !37)
!42 = !DILocation(line: 33, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !44, file: !6, line: 33, column: 13)
!44 = distinct !DILexicalBlock(scope: !37, file: !6, line: 32, column: 41)
!45 = !DILocation(line: 33, column: 17, scope: !43)
!46 = !DILocation(line: 33, column: 15, scope: !43)
!47 = !DILocation(line: 33, column: 19, scope: !43)
!48 = !DILocation(line: 34, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 33, column: 25)
!50 = !DILocation(line: 32, column: 35, scope: !37)
!51 = !DILocation(line: 37, column: 5, scope: !12)
!52 = !DILocation(line: 38, column: 1, scope: !12)
!53 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 40, type: !54, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!54 = !DISubroutineType(types: !55)
!55 = !{!7, !7, !56}
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!59 = !DILocalVariable(name: "argc", arg: 1, scope: !53, file: !6, line: 40, type: !7)
!60 = !DILocation(line: 40, column: 14, scope: !53)
!61 = !DILocalVariable(name: "argv", arg: 2, scope: !53, file: !6, line: 40, type: !56)
!62 = !DILocation(line: 40, column: 26, scope: !53)
!63 = !DILocation(line: 41, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !53, file: !6, line: 41, column: 9)
!65 = !DILocation(line: 41, column: 14, scope: !64)
!66 = !DILocation(line: 42, column: 9, scope: !67)
!67 = distinct !DILexicalBlock(scope: !64, file: !6, line: 41, column: 20)
!68 = !DILocalVariable(name: "smallest_prime", scope: !53, file: !6, line: 45, type: !7)
!69 = !DILocation(line: 45, column: 9, scope: !53)
!70 = !DILocalVariable(name: "found", scope: !53, file: !6, line: 46, type: !7)
!71 = !DILocation(line: 46, column: 9, scope: !53)
!72 = !DILocalVariable(name: "i", scope: !73, file: !6, line: 48, type: !7)
!73 = distinct !DILexicalBlock(scope: !53, file: !6, line: 48, column: 5)
!74 = !DILocation(line: 48, column: 14, scope: !73)
!75 = !DILocation(line: 48, column: 21, scope: !76)
!76 = distinct !DILexicalBlock(scope: !73, file: !6, line: 48, column: 5)
!77 = !DILocation(line: 48, column: 25, scope: !76)
!78 = !DILocation(line: 48, column: 23, scope: !76)
!79 = !DILocalVariable(name: "value", scope: !80, file: !6, line: 49, type: !7)
!80 = distinct !DILexicalBlock(scope: !76, file: !6, line: 48, column: 36)
!81 = !DILocation(line: 49, column: 13, scope: !80)
!82 = !DILocation(line: 49, column: 26, scope: !80)
!83 = !DILocation(line: 49, column: 31, scope: !80)
!84 = !DILocation(line: 49, column: 21, scope: !80)
!85 = !DILocation(line: 50, column: 22, scope: !86)
!86 = distinct !DILexicalBlock(scope: !80, file: !6, line: 50, column: 13)
!87 = !DILocation(line: 50, column: 13, scope: !86)
!88 = !DILocation(line: 51, column: 18, scope: !89)
!89 = distinct !DILexicalBlock(scope: !90, file: !6, line: 51, column: 17)
!90 = distinct !DILexicalBlock(scope: !86, file: !6, line: 50, column: 30)
!91 = !DILocation(line: 51, column: 27, scope: !89)
!92 = !DILocation(line: 51, column: 35, scope: !89)
!93 = !DILocation(line: 51, column: 33, scope: !89)
!94 = !DILocation(line: 52, column: 34, scope: !95)
!95 = distinct !DILexicalBlock(scope: !89, file: !6, line: 51, column: 51)
!96 = !DILocation(line: 52, column: 32, scope: !95)
!97 = !DILocation(line: 53, column: 23, scope: !95)
!98 = !DILocation(line: 48, column: 31, scope: !76)
!99 = !DILocation(line: 58, column: 9, scope: !100)
!100 = distinct !DILexicalBlock(scope: !53, file: !6, line: 58, column: 9)
!101 = !DILocation(line: 59, column: 18, scope: !102)
!102 = distinct !DILexicalBlock(scope: !100, file: !6, line: 58, column: 16)
!103 = !DILocation(line: 59, column: 16, scope: !102)
!104 = !DILocation(line: 61, column: 16, scope: !105)
!105 = distinct !DILexicalBlock(scope: !100, file: !6, line: 60, column: 12)
!106 = !DILocation(line: 64, column: 5, scope: !53)
!107 = !DILocation(line: 66, column: 5, scope: !53)
!108 = !DILocation(line: 67, column: 1, scope: !53)

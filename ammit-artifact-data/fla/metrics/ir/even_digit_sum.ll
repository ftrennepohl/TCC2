; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_sum_is_even(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -103780481, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar4 = load i32, i32* %switchVar
  switch i32 %switchVar4, label %switchDefault [
    i32 -103780481, label %first
    i32 -2016767085, label %if.then
    i32 -58808337, label %if.end
    i32 1244331395, label %while.cond
    i32 1870582169, label %while.body
    i32 -1667287051, label %while.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 -2016767085, i32 -58808337
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !20
  %sub = sub nsw i32 0, %2, !dbg !22
  store i32 %sub, i32* %n.addr, align 4, !dbg !23
  store i32 -58808337, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !24, metadata !DIExpression()), !dbg !25
  store i32 0, i32* %sum, align 4, !dbg !25
  store i32 1244331395, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %3 = load i32, i32* %n.addr, align 4, !dbg !26
  %cmp1 = icmp sgt i32 %3, 0, !dbg !27
  %4 = select i1 %cmp1, i32 1870582169, i32 -1667287051
  store i32 %4, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %5 = load i32, i32* %n.addr, align 4, !dbg !28
  %rem = srem i32 %5, 10, !dbg !30
  %6 = load i32, i32* %sum, align 4, !dbg !31
  %add = add nsw i32 %6, %rem, !dbg !31
  store i32 %add, i32* %sum, align 4, !dbg !31
  %7 = load i32, i32* %n.addr, align 4, !dbg !32
  %div = sdiv i32 %7, 10, !dbg !32
  store i32 %div, i32* %n.addr, align 4, !dbg !32
  store i32 1244331395, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %8 = load i32, i32* %sum, align 4, !dbg !33
  %rem2 = srem i32 %8, 2, !dbg !34
  %cmp3 = icmp eq i32 %rem2, 0, !dbg !35
  %conv = zext i1 %cmp3 to i32, !dbg !35
  ret i32 %conv, !dbg !36

loopEnd:                                          ; preds = %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !37 {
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !43, metadata !DIExpression()), !dbg !44
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !45, metadata !DIExpression()), !dbg !46
  %0 = load i32, i32* %argc.addr, align 4, !dbg !47
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1914777843, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 1914777843, label %first
    i32 1408590837, label %if.then
    i32 1532252142, label %if.end
    i32 892328230, label %for.cond
    i32 -1852635865, label %for.body
    i32 896067777, label %if.then3
    i32 -1096203251, label %if.end4
    i32 -1317985406, label %for.inc
    i32 2011907618, label %for.end
    i32 -1940790044, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !49
  %1 = select i1 %cmp, i32 1408590837, i32 1532252142
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !50
  store i32 -1940790044, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !52, metadata !DIExpression()), !dbg !53
  store i32 0, i32* %count, align 4, !dbg !53
  call void @llvm.dbg.declare(metadata i32* %i, metadata !54, metadata !DIExpression()), !dbg !56
  store i32 1, i32* %i, align 4, !dbg !56
  store i32 892328230, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !57
  %3 = load i32, i32* %argc.addr, align 4, !dbg !59
  %cmp1 = icmp slt i32 %2, %3, !dbg !60
  %4 = select i1 %cmp1, i32 -1852635865, i32 2011907618
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !61, metadata !DIExpression()), !dbg !63
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !64
  %6 = load i32, i32* %i, align 4, !dbg !65
  %idxprom = sext i32 %6 to i64, !dbg !64
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !64
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !64
  %call = call i32 @atoi(i8* %7), !dbg !66
  store i32 %call, i32* %value, align 4, !dbg !63
  %8 = load i32, i32* %value, align 4, !dbg !67
  %call2 = call i32 @digit_sum_is_even(i32 %8), !dbg !69
  %tobool = icmp ne i32 %call2, 0, !dbg !69
  %9 = select i1 %tobool, i32 896067777, i32 -1096203251
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %count, align 4, !dbg !70
  %inc = add nsw i32 %10, 1, !dbg !70
  store i32 %inc, i32* %count, align 4, !dbg !70
  store i32 -1096203251, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -1317985406, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !72
  %inc5 = add nsw i32 %11, 1, !dbg !72
  store i32 %inc5, i32* %i, align 4, !dbg !72
  store i32 892328230, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %count, align 4, !dbg !73
  store i32 %12, i32* @result, align 4, !dbg !74
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !75
  store i32 0, i32* %retval, align 4, !dbg !76
  store i32 -1940790044, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !77
  ret i32 %13, !dbg !77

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/even_digit_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_sum_is_even", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 27, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 14, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!22 = !DILocation(line: 24, column: 13, scope: !21)
!23 = !DILocation(line: 24, column: 11, scope: !21)
!24 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 26, type: !7)
!25 = !DILocation(line: 26, column: 9, scope: !12)
!26 = !DILocation(line: 27, column: 12, scope: !12)
!27 = !DILocation(line: 27, column: 14, scope: !12)
!28 = !DILocation(line: 28, column: 16, scope: !29)
!29 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 19)
!30 = !DILocation(line: 28, column: 18, scope: !29)
!31 = !DILocation(line: 28, column: 13, scope: !29)
!32 = !DILocation(line: 29, column: 11, scope: !29)
!33 = !DILocation(line: 31, column: 13, scope: !12)
!34 = !DILocation(line: 31, column: 17, scope: !12)
!35 = !DILocation(line: 31, column: 21, scope: !12)
!36 = !DILocation(line: 31, column: 5, scope: !12)
!37 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !38, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!38 = !DISubroutineType(types: !39)
!39 = !{!7, !7, !40}
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!42 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!43 = !DILocalVariable(name: "argc", arg: 1, scope: !37, file: !6, line: 34, type: !7)
!44 = !DILocation(line: 34, column: 14, scope: !37)
!45 = !DILocalVariable(name: "argv", arg: 2, scope: !37, file: !6, line: 34, type: !40)
!46 = !DILocation(line: 34, column: 26, scope: !37)
!47 = !DILocation(line: 35, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !37, file: !6, line: 35, column: 9)
!49 = !DILocation(line: 35, column: 14, scope: !48)
!50 = !DILocation(line: 36, column: 9, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !6, line: 35, column: 20)
!52 = !DILocalVariable(name: "count", scope: !37, file: !6, line: 39, type: !7)
!53 = !DILocation(line: 39, column: 9, scope: !37)
!54 = !DILocalVariable(name: "i", scope: !55, file: !6, line: 41, type: !7)
!55 = distinct !DILexicalBlock(scope: !37, file: !6, line: 41, column: 5)
!56 = !DILocation(line: 41, column: 14, scope: !55)
!57 = !DILocation(line: 41, column: 21, scope: !58)
!58 = distinct !DILexicalBlock(scope: !55, file: !6, line: 41, column: 5)
!59 = !DILocation(line: 41, column: 25, scope: !58)
!60 = !DILocation(line: 41, column: 23, scope: !58)
!61 = !DILocalVariable(name: "value", scope: !62, file: !6, line: 42, type: !7)
!62 = distinct !DILexicalBlock(scope: !58, file: !6, line: 41, column: 36)
!63 = !DILocation(line: 42, column: 13, scope: !62)
!64 = !DILocation(line: 42, column: 26, scope: !62)
!65 = !DILocation(line: 42, column: 31, scope: !62)
!66 = !DILocation(line: 42, column: 21, scope: !62)
!67 = !DILocation(line: 43, column: 31, scope: !68)
!68 = distinct !DILexicalBlock(scope: !62, file: !6, line: 43, column: 13)
!69 = !DILocation(line: 43, column: 13, scope: !68)
!70 = !DILocation(line: 44, column: 18, scope: !71)
!71 = distinct !DILexicalBlock(scope: !68, file: !6, line: 43, column: 39)
!72 = !DILocation(line: 41, column: 31, scope: !58)
!73 = !DILocation(line: 49, column: 14, scope: !37)
!74 = !DILocation(line: 49, column: 12, scope: !37)
!75 = !DILocation(line: 51, column: 5, scope: !37)
!76 = !DILocation(line: 53, column: 5, scope: !37)
!77 = !DILocation(line: 54, column: 1, scope: !37)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_power_of_two(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1997135818, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar2 = load i32, i32* %switchVar
  switch i32 %switchVar2, label %switchDefault [
    i32 1997135818, label %first
    i32 577071781, label %if.then
    i32 -507261008, label %if.end
    i32 467936133, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 577071781, i32 -507261008
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 467936133, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !22
  %3 = load i32, i32* %n.addr, align 4, !dbg !23
  %sub = sub nsw i32 %3, 1, !dbg !24
  %and = and i32 %2, %sub, !dbg !25
  %cmp1 = icmp eq i32 %and, 0, !dbg !26
  %conv = zext i1 %cmp1 to i32, !dbg !26
  store i32 %conv, i32* %retval, align 4, !dbg !27
  store i32 467936133, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %4 = load i32, i32* %retval, align 4, !dbg !28
  ret i32 %4, !dbg !28

loopEnd:                                          ; preds = %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !29 {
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !35, metadata !DIExpression()), !dbg !36
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !37, metadata !DIExpression()), !dbg !38
  %0 = load i32, i32* %argc.addr, align 4, !dbg !39
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 930056074, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 930056074, label %first
    i32 -1336141147, label %if.then
    i32 -502407061, label %if.end
    i32 1883700862, label %for.cond
    i32 492733390, label %for.body
    i32 478585058, label %if.then3
    i32 834910906, label %if.end4
    i32 -1787939937, label %for.inc
    i32 -1602431457, label %for.end
    i32 -588517716, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !41
  %1 = select i1 %cmp, i32 -1336141147, i32 -502407061
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !42
  store i32 -588517716, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !44, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %count, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 1, i32* %i, align 4, !dbg !48
  store i32 1883700862, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !49
  %3 = load i32, i32* %argc.addr, align 4, !dbg !51
  %cmp1 = icmp slt i32 %2, %3, !dbg !52
  %4 = select i1 %cmp1, i32 492733390, i32 -1602431457
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !53, metadata !DIExpression()), !dbg !55
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !56
  %6 = load i32, i32* %i, align 4, !dbg !57
  %idxprom = sext i32 %6 to i64, !dbg !56
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !56
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !56
  %call = call i32 @atoi(i8* %7), !dbg !58
  store i32 %call, i32* %value, align 4, !dbg !55
  %8 = load i32, i32* %value, align 4, !dbg !59
  %call2 = call i32 @is_power_of_two(i32 %8), !dbg !61
  %tobool = icmp ne i32 %call2, 0, !dbg !61
  %9 = select i1 %tobool, i32 478585058, i32 834910906
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %count, align 4, !dbg !62
  %inc = add nsw i32 %10, 1, !dbg !62
  store i32 %inc, i32* %count, align 4, !dbg !62
  store i32 834910906, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -1787939937, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !64
  %inc5 = add nsw i32 %11, 1, !dbg !64
  store i32 %inc5, i32* %i, align 4, !dbg !64
  store i32 1883700862, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %count, align 4, !dbg !65
  store i32 %12, i32* @result, align 4, !dbg !66
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  store i32 0, i32* %retval, align 4, !dbg !68
  store i32 -588517716, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %13, !dbg !69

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/powers_of_two.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_power_of_two", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 25, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 17)
!22 = !DILocation(line: 27, column: 13, scope: !12)
!23 = !DILocation(line: 27, column: 18, scope: !12)
!24 = !DILocation(line: 27, column: 20, scope: !12)
!25 = !DILocation(line: 27, column: 15, scope: !12)
!26 = !DILocation(line: 27, column: 26, scope: !12)
!27 = !DILocation(line: 27, column: 5, scope: !12)
!28 = !DILocation(line: 28, column: 1, scope: !12)
!29 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 30, type: !30, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!30 = !DISubroutineType(types: !31)
!31 = !{!7, !7, !32}
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!34 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!35 = !DILocalVariable(name: "argc", arg: 1, scope: !29, file: !6, line: 30, type: !7)
!36 = !DILocation(line: 30, column: 14, scope: !29)
!37 = !DILocalVariable(name: "argv", arg: 2, scope: !29, file: !6, line: 30, type: !32)
!38 = !DILocation(line: 30, column: 26, scope: !29)
!39 = !DILocation(line: 31, column: 9, scope: !40)
!40 = distinct !DILexicalBlock(scope: !29, file: !6, line: 31, column: 9)
!41 = !DILocation(line: 31, column: 14, scope: !40)
!42 = !DILocation(line: 32, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !40, file: !6, line: 31, column: 20)
!44 = !DILocalVariable(name: "count", scope: !29, file: !6, line: 35, type: !7)
!45 = !DILocation(line: 35, column: 9, scope: !29)
!46 = !DILocalVariable(name: "i", scope: !47, file: !6, line: 37, type: !7)
!47 = distinct !DILexicalBlock(scope: !29, file: !6, line: 37, column: 5)
!48 = !DILocation(line: 37, column: 14, scope: !47)
!49 = !DILocation(line: 37, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !47, file: !6, line: 37, column: 5)
!51 = !DILocation(line: 37, column: 25, scope: !50)
!52 = !DILocation(line: 37, column: 23, scope: !50)
!53 = !DILocalVariable(name: "value", scope: !54, file: !6, line: 38, type: !7)
!54 = distinct !DILexicalBlock(scope: !50, file: !6, line: 37, column: 36)
!55 = !DILocation(line: 38, column: 13, scope: !54)
!56 = !DILocation(line: 38, column: 26, scope: !54)
!57 = !DILocation(line: 38, column: 31, scope: !54)
!58 = !DILocation(line: 38, column: 21, scope: !54)
!59 = !DILocation(line: 39, column: 29, scope: !60)
!60 = distinct !DILexicalBlock(scope: !54, file: !6, line: 39, column: 13)
!61 = !DILocation(line: 39, column: 13, scope: !60)
!62 = !DILocation(line: 40, column: 18, scope: !63)
!63 = distinct !DILexicalBlock(scope: !60, file: !6, line: 39, column: 37)
!64 = !DILocation(line: 37, column: 31, scope: !50)
!65 = !DILocation(line: 45, column: 14, scope: !29)
!66 = !DILocation(line: 45, column: 12, scope: !29)
!67 = !DILocation(line: 47, column: 5, scope: !29)
!68 = !DILocation(line: 49, column: 5, scope: !29)
!69 = !DILocation(line: 50, column: 1, scope: !29)

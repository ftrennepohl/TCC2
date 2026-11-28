; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_sum_is_odd(i32 %n) #0 !dbg !12 {
entry:
  %conv.reg2mem = alloca i32
  %.reg2mem = alloca i32
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -559013273, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar13 = load i32, i32* %switchVar
  switch i32 %switchVar13, label %switchDefault [
    i32 -559013273, label %first
    i32 1308257329, label %if.then
    i32 723018829, label %if.end
    i32 187062959, label %while.cond
    i32 -776805598, label %while.body
    i32 -323304955, label %while.end
    i32 1186473788, label %originalBB
    i32 -1106934407, label %originalBBpart2
    i32 -1476338088, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 1308257329, i32 723018829
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !20
  %3 = sub i32 0, %2
  %4 = add i32 0, %3
  %sub = sub nsw i32 0, %2, !dbg !22
  store i32 %4, i32* %n.addr, align 4, !dbg !23
  store i32 723018829, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !24, metadata !DIExpression()), !dbg !25
  store i32 0, i32* %sum, align 4, !dbg !25
  store i32 187062959, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %5 = load i32, i32* %n.addr, align 4, !dbg !26
  %cmp1 = icmp sgt i32 %5, 0, !dbg !27
  %6 = select i1 %cmp1, i32 -776805598, i32 -323304955
  store i32 %6, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %7 = load i32, i32* %n.addr, align 4, !dbg !28
  %rem = srem i32 %7, 10, !dbg !30
  %8 = load i32, i32* %sum, align 4, !dbg !31
  %9 = sub i32 %8, -77446115
  %10 = add i32 %9, %rem
  %11 = add i32 %10, -77446115
  %add = add nsw i32 %8, %rem, !dbg !31
  store i32 %11, i32* %sum, align 4, !dbg !31
  %12 = load i32, i32* %n.addr, align 4, !dbg !32
  %div = sdiv i32 %12, 10, !dbg !32
  store i32 %div, i32* %n.addr, align 4, !dbg !32
  store i32 187062959, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %13 = load i32, i32* @x
  %14 = load i32, i32* @y
  %15 = sub i32 %13, -1256657486
  %16 = sub i32 %15, 1
  %17 = add i32 %16, -1256657486
  %18 = sub i32 %13, 1
  %19 = mul i32 %13, %17
  %20 = urem i32 %19, 2
  %21 = icmp eq i32 %20, 0
  %22 = icmp slt i32 %14, 10
  %23 = xor i1 %21, true
  %24 = xor i1 %22, true
  %25 = xor i1 true, true
  %26 = and i1 %23, true
  %27 = and i1 %21, %25
  %28 = and i1 %24, true
  %29 = and i1 %22, %25
  %30 = or i1 %26, %27
  %31 = or i1 %28, %29
  %32 = xor i1 %30, %31
  %33 = or i1 %23, %24
  %34 = xor i1 %33, true
  %35 = or i1 true, %25
  %36 = and i1 %34, %35
  %37 = or i1 %32, %36
  %38 = or i1 %21, %22
  %39 = select i1 %37, i32 1186473788, i32 -1476338088
  store i32 %39, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %40 = load i32, i32* %sum, align 4, !dbg !33
  %rem2 = srem i32 %40, 2, !dbg !34
  %cmp3 = icmp eq i32 %rem2, 1, !dbg !35
  %conv = zext i1 %cmp3 to i32, !dbg !35
  store i32 %conv, i32* %conv.reg2mem
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 %41, 41786517
  %44 = sub i32 %43, 1
  %45 = add i32 %44, 41786517
  %46 = sub i32 %41, 1
  %47 = mul i32 %41, %45
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %42, 10
  %51 = and i1 %49, %50
  %52 = xor i1 %49, %50
  %53 = or i1 %51, %52
  %54 = or i1 %49, %50
  %55 = select i1 %53, i32 -1106934407, i32 -1476338088
  store i32 %55, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %conv.reload = load volatile i32, i32* %conv.reg2mem
  ret i32 %conv.reload, !dbg !36

originalBBalteredBB:                              ; preds = %loopEntry
  %56 = load i32, i32* %sum, align 4, !dbg !33
  %_ = shl i32 %56, 2
  %57 = sub i32 0, -458353153
  %58 = sub i32 %57, %56
  %59 = add i32 %58, -458353153
  %_4 = sub i32 0, %56
  %60 = sub i32 %59, -1065766760
  %61 = add i32 %60, 2
  %62 = add i32 %61, -1065766760
  %gen = add i32 %59, 2
  %_5 = shl i32 %56, 2
  %63 = sub i32 %56, -270607539
  %64 = sub i32 %63, 2
  %65 = add i32 %64, -270607539
  %_6 = sub i32 %56, 2
  %gen7 = mul i32 %65, 2
  %_8 = shl i32 %56, 2
  %66 = add i32 0, 1143716655
  %67 = sub i32 %66, %56
  %68 = sub i32 %67, 1143716655
  %_9 = sub i32 0, %56
  %69 = sub i32 0, 2
  %70 = sub i32 %68, %69
  %gen10 = add i32 %68, 2
  %71 = sub i32 0, -467762564
  %72 = sub i32 %71, %56
  %73 = add i32 %72, -467762564
  %_11 = sub i32 0, %56
  %74 = sub i32 0, %73
  %75 = sub i32 0, 2
  %76 = add i32 %74, %75
  %77 = sub i32 0, %76
  %gen12 = add i32 %73, 2
  %rem2alteredBB = srem i32 %56, 2, !dbg !34
  %cmp3alteredBB = icmp eq i32 %rem2alteredBB, 1, !dbg !35
  %convalteredBB = zext i1 %cmp3alteredBB to i32, !dbg !35
  store i32 1186473788, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBB, %while.end, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !37 {
entry:
  %tobool.reg2mem = alloca i1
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
  store i32 -1813548489, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 -1813548489, label %first
    i32 977207313, label %if.then
    i32 451430385, label %if.end
    i32 -1032731318, label %for.cond
    i32 523115150, label %for.body
    i32 -636538977, label %originalBB
    i32 1176937403, label %originalBBpart2
    i32 -554706340, label %if.then3
    i32 -1376161116, label %if.end4
    i32 -313771509, label %for.inc
    i32 1876449486, label %for.end
    i32 -1829861046, label %return
    i32 2026591653, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !49
  %1 = select i1 %cmp, i32 977207313, i32 451430385
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !50
  store i32 -1829861046, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !52, metadata !DIExpression()), !dbg !53
  store i32 0, i32* %count, align 4, !dbg !53
  call void @llvm.dbg.declare(metadata i32* %i, metadata !54, metadata !DIExpression()), !dbg !56
  store i32 1, i32* %i, align 4, !dbg !56
  store i32 -1032731318, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !57
  %3 = load i32, i32* %argc.addr, align 4, !dbg !59
  %cmp1 = icmp slt i32 %2, %3, !dbg !60
  %4 = select i1 %cmp1, i32 523115150, i32 1876449486
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !61, metadata !DIExpression()), !dbg !63
  %5 = load i32, i32* @x.1
  %6 = load i32, i32* @y.2
  %7 = sub i32 0, 1
  %8 = add i32 %5, %7
  %9 = sub i32 %5, 1
  %10 = mul i32 %5, %8
  %11 = urem i32 %10, 2
  %12 = icmp eq i32 %11, 0
  %13 = icmp slt i32 %6, 10
  %14 = xor i1 %12, true
  %15 = xor i1 %13, true
  %16 = xor i1 true, true
  %17 = and i1 %14, true
  %18 = and i1 %12, %16
  %19 = and i1 %15, true
  %20 = and i1 %13, %16
  %21 = or i1 %17, %18
  %22 = or i1 %19, %20
  %23 = xor i1 %21, %22
  %24 = or i1 %14, %15
  %25 = xor i1 %24, true
  %26 = or i1 true, %16
  %27 = and i1 %25, %26
  %28 = or i1 %23, %27
  %29 = or i1 %12, %13
  %30 = select i1 %28, i32 -636538977, i32 2026591653
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %31 = load i8**, i8*** %argv.addr, align 8, !dbg !64
  %32 = load i32, i32* %i, align 4, !dbg !65
  %idxprom = sext i32 %32 to i64, !dbg !64
  %arrayidx = getelementptr inbounds i8*, i8** %31, i64 %idxprom, !dbg !64
  %33 = load i8*, i8** %arrayidx, align 8, !dbg !64
  %call = call i32 @atoi(i8* %33), !dbg !66
  store i32 %call, i32* %value, align 4, !dbg !63
  %34 = load i32, i32* %value, align 4, !dbg !67
  %call2 = call i32 @digit_sum_is_odd(i32 %34), !dbg !69
  %tobool = icmp ne i32 %call2, 0, !dbg !69
  store i1 %tobool, i1* %tobool.reg2mem
  %35 = load i32, i32* @x.1
  %36 = load i32, i32* @y.2
  %37 = sub i32 %35, 248214991
  %38 = sub i32 %37, 1
  %39 = add i32 %38, 248214991
  %40 = sub i32 %35, 1
  %41 = mul i32 %35, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %36, 10
  %45 = and i1 %43, %44
  %46 = xor i1 %43, %44
  %47 = or i1 %45, %46
  %48 = or i1 %43, %44
  %49 = select i1 %47, i32 1176937403, i32 2026591653
  store i32 %49, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %50 = select i1 %tobool.reload, i32 -554706340, i32 -1376161116
  store i32 %50, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %51 = load i32, i32* %count, align 4, !dbg !70
  %52 = sub i32 %51, -1507494646
  %53 = add i32 %52, 1
  %54 = add i32 %53, -1507494646
  %inc = add nsw i32 %51, 1, !dbg !70
  store i32 %54, i32* %count, align 4, !dbg !70
  store i32 -1376161116, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -313771509, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %55 = load i32, i32* %i, align 4, !dbg !72
  %56 = sub i32 0, 1
  %57 = sub i32 %55, %56
  %inc5 = add nsw i32 %55, 1, !dbg !72
  store i32 %57, i32* %i, align 4, !dbg !72
  store i32 -1032731318, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %58 = load i32, i32* %count, align 4, !dbg !73
  store i32 %58, i32* @result, align 4, !dbg !74
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !75
  store i32 0, i32* %retval, align 4, !dbg !76
  store i32 -1829861046, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %59 = load i32, i32* %retval, align 4, !dbg !77
  ret i32 %59, !dbg !77

originalBBalteredBB:                              ; preds = %loopEntry
  %60 = load i8**, i8*** %argv.addr, align 8, !dbg !64
  %61 = load i32, i32* %i, align 4, !dbg !65
  %idxpromalteredBB = sext i32 %61 to i64, !dbg !64
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %60, i64 %idxpromalteredBB, !dbg !64
  %62 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !64
  %callalteredBB = call i32 @atoi(i8* %62), !dbg !66
  store i32 %callalteredBB, i32* %value, align 4, !dbg !63
  %63 = load i32, i32* %value, align 4, !dbg !67
  %call2alteredBB = call i32 @digit_sum_is_odd(i32 %63), !dbg !69
  %toboolalteredBB = icmp ne i32 %call2alteredBB, 0, !dbg !69
  store i32 -636538977, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %for.end, %for.inc, %if.end4, %if.then3, %originalBBpart2, %originalBB, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/odd_digit_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_sum_is_odd", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 26, scope: !12)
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
!67 = !DILocation(line: 43, column: 30, scope: !68)
!68 = distinct !DILexicalBlock(scope: !62, file: !6, line: 43, column: 13)
!69 = !DILocation(line: 43, column: 13, scope: !68)
!70 = !DILocation(line: 44, column: 18, scope: !71)
!71 = distinct !DILexicalBlock(scope: !68, file: !6, line: 43, column: 38)
!72 = !DILocation(line: 41, column: 31, scope: !58)
!73 = !DILocation(line: 49, column: 14, scope: !37)
!74 = !DILocation(line: 49, column: 12, scope: !37)
!75 = !DILocation(line: 51, column: 5, scope: !37)
!76 = !DILocation(line: 53, column: 5, scope: !37)
!77 = !DILocation(line: 54, column: 1, scope: !37)

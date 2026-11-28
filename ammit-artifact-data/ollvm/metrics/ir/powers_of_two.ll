; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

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
  store i32 -1344849576, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar12 = load i32, i32* %switchVar
  switch i32 %switchVar12, label %switchDefault [
    i32 -1344849576, label %first
    i32 -721468930, label %if.then
    i32 32739537, label %if.end
    i32 -2099074657, label %originalBB
    i32 -1710176472, label %originalBBpart2
    i32 -4160547, label %return
    i32 805562262, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 -721468930, i32 32739537
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 -4160547, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = and i1 %9, %10
  %12 = xor i1 %9, %10
  %13 = or i1 %11, %12
  %14 = or i1 %9, %10
  %15 = select i1 %13, i32 -2099074657, i32 805562262
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %16 = load i32, i32* %n.addr, align 4, !dbg !22
  %17 = load i32, i32* %n.addr, align 4, !dbg !23
  %18 = sub i32 0, 1
  %19 = add i32 %17, %18
  %sub = sub nsw i32 %17, 1, !dbg !24
  %20 = xor i32 %19, -1
  %21 = xor i32 %16, %20
  %22 = and i32 %21, %16
  %and = and i32 %16, %19, !dbg !25
  %cmp1 = icmp eq i32 %22, 0, !dbg !26
  %conv = zext i1 %cmp1 to i32, !dbg !26
  store i32 %conv, i32* %retval, align 4, !dbg !27
  %23 = load i32, i32* @x
  %24 = load i32, i32* @y
  %25 = add i32 %23, 2064295780
  %26 = sub i32 %25, 1
  %27 = sub i32 %26, 2064295780
  %28 = sub i32 %23, 1
  %29 = mul i32 %23, %27
  %30 = urem i32 %29, 2
  %31 = icmp eq i32 %30, 0
  %32 = icmp slt i32 %24, 10
  %33 = and i1 %31, %32
  %34 = xor i1 %31, %32
  %35 = or i1 %33, %34
  %36 = or i1 %31, %32
  %37 = select i1 %35, i32 -1710176472, i32 805562262
  store i32 %37, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -4160547, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %38 = load i32, i32* %retval, align 4, !dbg !28
  ret i32 %38, !dbg !28

originalBBalteredBB:                              ; preds = %loopEntry
  %39 = load i32, i32* %n.addr, align 4, !dbg !22
  %40 = load i32, i32* %n.addr, align 4, !dbg !23
  %41 = add i32 0, 1747739264
  %42 = sub i32 %41, %40
  %43 = sub i32 %42, 1747739264
  %_ = sub i32 0, %40
  %44 = sub i32 %43, 1675362804
  %45 = add i32 %44, 1
  %46 = add i32 %45, 1675362804
  %gen = add i32 %43, 1
  %47 = sub i32 %40, 754197046
  %48 = sub i32 %47, 1
  %49 = add i32 %48, 754197046
  %_2 = sub i32 %40, 1
  %gen3 = mul i32 %49, 1
  %_4 = shl i32 %40, 1
  %_5 = shl i32 %40, 1
  %50 = sub i32 0, %40
  %51 = add i32 0, %50
  %_6 = sub i32 0, %40
  %52 = add i32 %51, 2050850063
  %53 = add i32 %52, 1
  %54 = sub i32 %53, 2050850063
  %gen7 = add i32 %51, 1
  %55 = add i32 %40, -352047485
  %56 = sub i32 %55, 1
  %57 = sub i32 %56, -352047485
  %subalteredBB = sub nsw i32 %40, 1, !dbg !24
  %_8 = shl i32 %39, %57
  %_9 = shl i32 %39, %57
  %58 = sub i32 0, %57
  %59 = add i32 %39, %58
  %_10 = sub i32 %39, %57
  %gen11 = mul i32 %59, %57
  %60 = xor i32 %39, -1
  %61 = xor i32 %57, -1
  %62 = xor i32 -2097078237, -1
  %63 = or i32 %60, %61
  %64 = or i32 -2097078237, %62
  %65 = xor i32 %63, -1
  %66 = and i32 %65, %64
  %andalteredBB = and i32 %39, %57, !dbg !25
  %cmp1alteredBB = icmp eq i32 %66, 0, !dbg !26
  %convalteredBB = zext i1 %cmp1alteredBB to i32, !dbg !26
  store i32 %convalteredBB, i32* %retval, align 4, !dbg !27
  store i32 -2099074657, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
  store i32 222869414, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 222869414, label %first
    i32 231084190, label %if.then
    i32 -1462287124, label %if.end
    i32 1983783053, label %for.cond
    i32 -1187889598, label %for.body
    i32 -1994578479, label %if.then3
    i32 1742788805, label %if.end4
    i32 1667648071, label %for.inc
    i32 -1774937111, label %for.end
    i32 1436264488, label %originalBB
    i32 1504877264, label %originalBBpart2
    i32 566678322, label %return
    i32 2042436012, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !41
  %1 = select i1 %cmp, i32 231084190, i32 -1462287124
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !42
  store i32 566678322, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !44, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %count, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 1, i32* %i, align 4, !dbg !48
  store i32 1983783053, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !49
  %3 = load i32, i32* %argc.addr, align 4, !dbg !51
  %cmp1 = icmp slt i32 %2, %3, !dbg !52
  %4 = select i1 %cmp1, i32 -1187889598, i32 -1774937111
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
  %9 = select i1 %tobool, i32 -1994578479, i32 1742788805
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %count, align 4, !dbg !62
  %11 = sub i32 0, 1
  %12 = sub i32 %10, %11
  %inc = add nsw i32 %10, 1, !dbg !62
  store i32 %12, i32* %count, align 4, !dbg !62
  store i32 1742788805, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 1667648071, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %13 = load i32, i32* %i, align 4, !dbg !64
  %14 = sub i32 0, 1
  %15 = sub i32 %13, %14
  %inc5 = add nsw i32 %13, 1, !dbg !64
  store i32 %15, i32* %i, align 4, !dbg !64
  store i32 1983783053, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %16 = load i32, i32* @x.1
  %17 = load i32, i32* @y.2
  %18 = sub i32 %16, -312633224
  %19 = sub i32 %18, 1
  %20 = add i32 %19, -312633224
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = and i1 %24, %25
  %27 = xor i1 %24, %25
  %28 = or i1 %26, %27
  %29 = or i1 %24, %25
  %30 = select i1 %28, i32 1436264488, i32 2042436012
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %31 = load i32, i32* %count, align 4, !dbg !65
  store i32 %31, i32* @result, align 4, !dbg !66
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  store i32 0, i32* %retval, align 4, !dbg !68
  %32 = load i32, i32* @x.1
  %33 = load i32, i32* @y.2
  %34 = sub i32 0, 1
  %35 = add i32 %32, %34
  %36 = sub i32 %32, 1
  %37 = mul i32 %32, %35
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %33, 10
  %41 = xor i1 %39, true
  %42 = xor i1 %40, true
  %43 = xor i1 false, true
  %44 = and i1 %41, false
  %45 = and i1 %39, %43
  %46 = and i1 %42, false
  %47 = and i1 %40, %43
  %48 = or i1 %44, %45
  %49 = or i1 %46, %47
  %50 = xor i1 %48, %49
  %51 = or i1 %41, %42
  %52 = xor i1 %51, true
  %53 = or i1 false, %43
  %54 = and i1 %52, %53
  %55 = or i1 %50, %54
  %56 = or i1 %39, %40
  %57 = select i1 %55, i32 1504877264, i32 2042436012
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 566678322, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %58 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %58, !dbg !69

originalBBalteredBB:                              ; preds = %loopEntry
  %59 = load i32, i32* %count, align 4, !dbg !65
  store i32 %59, i32* @result, align 4, !dbg !66
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  store i32 0, i32* %retval, align 4, !dbg !68
  store i32 1436264488, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBBpart2, %originalBB, %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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

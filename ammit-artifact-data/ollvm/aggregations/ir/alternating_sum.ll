; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem12 = alloca i32
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %alt_sum = alloca i32, align 4
  %sign = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1561395591, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 1561395591, label %first
    i32 1162363270, label %if.then
    i32 1410026195, label %if.end
    i32 1814272384, label %originalBB
    i32 1317113828, label %originalBBpart2
    i32 1695138098, label %for.cond
    i32 1629019104, label %originalBB3
    i32 -2049552224, label %originalBBpart25
    i32 1739229166, label %for.body
    i32 1261128052, label %for.inc
    i32 1732186204, label %for.end
    i32 -695319370, label %return
    i32 -407992625, label %originalBB7
    i32 408658058, label %originalBBpart29
    i32 -764504334, label %originalBBalteredBB
    i32 -732310986, label %originalBB3alteredBB
    i32 -2095790067, label %originalBB7alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1162363270, i32 1410026195
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -695319370, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %alt_sum, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = xor i1 %9, true
  %12 = xor i1 %10, true
  %13 = xor i1 false, true
  %14 = and i1 %11, false
  %15 = and i1 %9, %13
  %16 = and i1 %12, false
  %17 = and i1 %10, %13
  %18 = or i1 %14, %15
  %19 = or i1 %16, %17
  %20 = xor i1 %18, %19
  %21 = or i1 %11, %12
  %22 = xor i1 %21, true
  %23 = or i1 false, %13
  %24 = and i1 %22, %23
  %25 = or i1 %20, %24
  %26 = or i1 %9, %10
  %27 = select i1 %25, i32 1814272384, i32 -764504334
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %alt_sum, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %sign, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 1, i32* %sign, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %i, align 4, !dbg !33
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, 1677588827
  %31 = sub i32 %30, 1
  %32 = add i32 %31, 1677588827
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = and i1 %36, %37
  %39 = xor i1 %36, %37
  %40 = or i1 %38, %39
  %41 = or i1 %36, %37
  %42 = select i1 %40, i32 1317113828, i32 -764504334
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1695138098, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1907447254
  %46 = sub i32 %45, 1
  %47 = add i32 %46, 1907447254
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = and i1 %51, %52
  %54 = xor i1 %51, %52
  %55 = or i1 %53, %54
  %56 = or i1 %51, %52
  %57 = select i1 %55, i32 1629019104, i32 -732310986
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB3:                                      ; preds = %loopEntry
  %58 = load i32, i32* %i, align 4, !dbg !34
  %59 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %58, %59, !dbg !37
  store i1 %cmp1, i1* %cmp1.reg2mem
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 %60, -2136099631
  %63 = sub i32 %62, 1
  %64 = add i32 %63, -2136099631
  %65 = sub i32 %60, 1
  %66 = mul i32 %60, %64
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %61, 10
  %70 = and i1 %68, %69
  %71 = xor i1 %68, %69
  %72 = or i1 %70, %71
  %73 = or i1 %68, %69
  %74 = select i1 %72, i32 -2049552224, i32 -732310986
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBBpart25:                                 ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %75 = select i1 %cmp1.reload, i32 1739229166, i32 1732186204
  store i32 %75, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %76 = load i32, i32* %sign, align 4, !dbg !38
  %77 = load i8**, i8*** %argv.addr, align 8, !dbg !40
  %78 = load i32, i32* %i, align 4, !dbg !41
  %idxprom = sext i32 %78 to i64, !dbg !40
  %arrayidx = getelementptr inbounds i8*, i8** %77, i64 %idxprom, !dbg !40
  %79 = load i8*, i8** %arrayidx, align 8, !dbg !40
  %call = call i32 @atoi(i8* %79), !dbg !42
  %mul = mul nsw i32 %76, %call, !dbg !43
  %80 = load i32, i32* %alt_sum, align 4, !dbg !44
  %81 = sub i32 0, %80
  %82 = sub i32 0, %mul
  %83 = add i32 %81, %82
  %84 = sub i32 0, %83
  %add = add nsw i32 %80, %mul, !dbg !44
  store i32 %84, i32* %alt_sum, align 4, !dbg !44
  %85 = load i32, i32* %sign, align 4, !dbg !45
  %86 = sub i32 0, 2105478901
  %87 = sub i32 %86, %85
  %88 = add i32 %87, 2105478901
  %sub = sub nsw i32 0, %85, !dbg !46
  store i32 %88, i32* %sign, align 4, !dbg !47
  store i32 1261128052, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %89 = load i32, i32* %i, align 4, !dbg !48
  %90 = add i32 %89, -1566969040
  %91 = add i32 %90, 1
  %92 = sub i32 %91, -1566969040
  %inc = add nsw i32 %89, 1, !dbg !48
  store i32 %92, i32* %i, align 4, !dbg !48
  store i32 1695138098, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %93 = load i32, i32* %alt_sum, align 4, !dbg !49
  store i32 %93, i32* @result, align 4, !dbg !50
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !51
  store i32 0, i32* %retval, align 4, !dbg !52
  store i32 -695319370, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %94 = load i32, i32* @x
  %95 = load i32, i32* @y
  %96 = sub i32 %94, -881156306
  %97 = sub i32 %96, 1
  %98 = add i32 %97, -881156306
  %99 = sub i32 %94, 1
  %100 = mul i32 %94, %98
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %95, 10
  %104 = and i1 %102, %103
  %105 = xor i1 %102, %103
  %106 = or i1 %104, %105
  %107 = or i1 %102, %103
  %108 = select i1 %106, i32 -407992625, i32 -2095790067
  store i32 %108, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %109 = load i32, i32* %retval, align 4, !dbg !53
  store i32 %109, i32* %.reg2mem12
  %110 = load i32, i32* @x
  %111 = load i32, i32* @y
  %112 = sub i32 0, 1
  %113 = add i32 %110, %112
  %114 = sub i32 %110, 1
  %115 = mul i32 %110, %113
  %116 = urem i32 %115, 2
  %117 = icmp eq i32 %116, 0
  %118 = icmp slt i32 %111, 10
  %119 = and i1 %117, %118
  %120 = xor i1 %117, %118
  %121 = or i1 %119, %120
  %122 = or i1 %117, %118
  %123 = select i1 %121, i32 408658058, i32 -2095790067
  store i32 %123, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  %.reload13 = load volatile i32, i32* %.reg2mem12
  ret i32 %.reload13, !dbg !53

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %alt_sum, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !54, metadata !DIExpression()), !dbg !30
  store i32 1, i32* %sign, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata !4, metadata !60, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %i, align 4, !dbg !33
  store i32 1814272384, i32* %switchVar
  br label %loopEnd

originalBB3alteredBB:                             ; preds = %loopEntry
  %124 = load i32, i32* %i, align 4, !dbg !34
  %125 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %124, %125, !dbg !37
  store i32 1629019104, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %126 = load i32, i32* %retval, align 4, !dbg !53
  store i32 -407992625, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB7alteredBB, %originalBB3alteredBB, %originalBBalteredBB, %originalBB7, %return, %for.end, %for.inc, %for.body, %originalBBpart25, %originalBB3, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/alternating_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!19 = !DILocation(line: 25, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 25, type: !15)
!21 = !DILocation(line: 25, column: 26, scope: !12)
!22 = !DILocation(line: 26, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!24 = !DILocation(line: 26, column: 14, scope: !23)
!25 = !DILocation(line: 27, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 26, column: 20)
!27 = !DILocalVariable(name: "alt_sum", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocalVariable(name: "sign", scope: !12, file: !6, line: 31, type: !7)
!30 = !DILocation(line: 31, column: 9, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 33, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!33 = !DILocation(line: 33, column: 14, scope: !32)
!34 = !DILocation(line: 33, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !6, line: 33, column: 5)
!36 = !DILocation(line: 33, column: 25, scope: !35)
!37 = !DILocation(line: 33, column: 23, scope: !35)
!38 = !DILocation(line: 34, column: 20, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 33, column: 36)
!40 = !DILocation(line: 34, column: 32, scope: !39)
!41 = !DILocation(line: 34, column: 37, scope: !39)
!42 = !DILocation(line: 34, column: 27, scope: !39)
!43 = !DILocation(line: 34, column: 25, scope: !39)
!44 = !DILocation(line: 34, column: 17, scope: !39)
!45 = !DILocation(line: 35, column: 17, scope: !39)
!46 = !DILocation(line: 35, column: 16, scope: !39)
!47 = !DILocation(line: 35, column: 14, scope: !39)
!48 = !DILocation(line: 33, column: 31, scope: !35)
!49 = !DILocation(line: 38, column: 14, scope: !12)
!50 = !DILocation(line: 38, column: 12, scope: !12)
!51 = !DILocation(line: 40, column: 5, scope: !12)
!52 = !DILocation(line: 42, column: 5, scope: !12)
!53 = !DILocation(line: 43, column: 1, scope: !12)
!54 = !DILocalVariable(name: "sign", scope: !55, file: !6, line: 31, type: !7)
!55 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !56, retainedNodes: !4)
!56 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !57, splitDebugInlining: false, nameTableKind: None)
!57 = !{!58}
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "result", scope: !56, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!60 = !DILocalVariable(name: "i", scope: !61, file: !6, line: 33, type: !7)
!61 = distinct !DILexicalBlock(scope: !55, file: !6, line: 33, column: 5)

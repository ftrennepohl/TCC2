; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @gcd(i32 %a, i32 %b) #0 !dbg !12 {
entry:
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  %t = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !15, metadata !DIExpression()), !dbg !16
  store i32 %b, i32* %b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %switchVar = alloca i32
  store i32 1790233461, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 1790233461, label %while.cond
    i32 -698959022, label %while.body
    i32 -1812883408, label %while.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %b.addr, align 4, !dbg !19
  %cmp = icmp ne i32 %0, 0, !dbg !20
  %1 = select i1 %cmp, i32 -698959022, i32 -1812883408
  store i32 %1, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %t, metadata !21, metadata !DIExpression()), !dbg !23
  %2 = load i32, i32* %b.addr, align 4, !dbg !24
  store i32 %2, i32* %t, align 4, !dbg !23
  %3 = load i32, i32* %a.addr, align 4, !dbg !25
  %4 = load i32, i32* %b.addr, align 4, !dbg !26
  %rem = srem i32 %3, %4, !dbg !27
  store i32 %rem, i32* %b.addr, align 4, !dbg !28
  %5 = load i32, i32* %t, align 4, !dbg !29
  store i32 %5, i32* %a.addr, align 4, !dbg !30
  store i32 1790233461, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %6 = load i32, i32* %a.addr, align 4, !dbg !31
  ret i32 %6, !dbg !32

loopEnd:                                          ; preds = %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !33 {
entry:
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %g = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !39, metadata !DIExpression()), !dbg !40
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !41, metadata !DIExpression()), !dbg !42
  %0 = load i32, i32* %argc.addr, align 4, !dbg !43
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 2094599246, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 2094599246, label %first
    i32 -161262138, label %if.then
    i32 1626538229, label %if.end
    i32 1653655508, label %for.cond
    i32 682637698, label %originalBB
    i32 1345932345, label %originalBBpart2
    i32 1038634066, label %for.body
    i32 700916019, label %for.inc
    i32 1592562503, label %originalBB6
    i32 699126971, label %originalBBpart216
    i32 -1397227517, label %for.end
    i32 -1397625434, label %return
    i32 1162902669, label %originalBBalteredBB
    i32 792413450, label %originalBB6alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !45
  %1 = select i1 %cmp, i32 -161262138, i32 1626538229
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !46
  store i32 -1397625434, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %g, metadata !48, metadata !DIExpression()), !dbg !49
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !50
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call = call i32 @atoi(i8* %3), !dbg !51
  store i32 %call, i32* %g, align 4, !dbg !49
  call void @llvm.dbg.declare(metadata i32* %i, metadata !52, metadata !DIExpression()), !dbg !54
  store i32 2, i32* %i, align 4, !dbg !54
  store i32 1653655508, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %4 = load i32, i32* @x.1
  %5 = load i32, i32* @y.2
  %6 = sub i32 0, 1
  %7 = add i32 %4, %6
  %8 = sub i32 %4, 1
  %9 = mul i32 %4, %7
  %10 = urem i32 %9, 2
  %11 = icmp eq i32 %10, 0
  %12 = icmp slt i32 %5, 10
  %13 = xor i1 %11, true
  %14 = xor i1 %12, true
  %15 = xor i1 false, true
  %16 = and i1 %13, false
  %17 = and i1 %11, %15
  %18 = and i1 %14, false
  %19 = and i1 %12, %15
  %20 = or i1 %16, %17
  %21 = or i1 %18, %19
  %22 = xor i1 %20, %21
  %23 = or i1 %13, %14
  %24 = xor i1 %23, true
  %25 = or i1 false, %15
  %26 = and i1 %24, %25
  %27 = or i1 %22, %26
  %28 = or i1 %11, %12
  %29 = select i1 %27, i32 682637698, i32 1162902669
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %30 = load i32, i32* %i, align 4, !dbg !55
  %31 = load i32, i32* %argc.addr, align 4, !dbg !57
  %cmp1 = icmp slt i32 %30, %31, !dbg !58
  store i1 %cmp1, i1* %cmp1.reg2mem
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
  %57 = select i1 %55, i32 1345932345, i32 1162902669
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %58 = select i1 %cmp1.reload, i32 1038634066, i32 -1397227517
  store i32 %58, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %59 = load i32, i32* %g, align 4, !dbg !59
  %60 = load i8**, i8*** %argv.addr, align 8, !dbg !61
  %61 = load i32, i32* %i, align 4, !dbg !62
  %idxprom = sext i32 %61 to i64, !dbg !61
  %arrayidx2 = getelementptr inbounds i8*, i8** %60, i64 %idxprom, !dbg !61
  %62 = load i8*, i8** %arrayidx2, align 8, !dbg !61
  %call3 = call i32 @atoi(i8* %62), !dbg !63
  %call4 = call i32 @gcd(i32 %59, i32 %call3), !dbg !64
  store i32 %call4, i32* %g, align 4, !dbg !65
  store i32 700916019, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %63 = load i32, i32* @x.1
  %64 = load i32, i32* @y.2
  %65 = sub i32 0, 1
  %66 = add i32 %63, %65
  %67 = sub i32 %63, 1
  %68 = mul i32 %63, %66
  %69 = urem i32 %68, 2
  %70 = icmp eq i32 %69, 0
  %71 = icmp slt i32 %64, 10
  %72 = xor i1 %70, true
  %73 = xor i1 %71, true
  %74 = xor i1 false, true
  %75 = and i1 %72, false
  %76 = and i1 %70, %74
  %77 = and i1 %73, false
  %78 = and i1 %71, %74
  %79 = or i1 %75, %76
  %80 = or i1 %77, %78
  %81 = xor i1 %79, %80
  %82 = or i1 %72, %73
  %83 = xor i1 %82, true
  %84 = or i1 false, %74
  %85 = and i1 %83, %84
  %86 = or i1 %81, %85
  %87 = or i1 %70, %71
  %88 = select i1 %86, i32 1592562503, i32 792413450
  store i32 %88, i32* %switchVar
  br label %loopEnd

originalBB6:                                      ; preds = %loopEntry
  %89 = load i32, i32* %i, align 4, !dbg !66
  %90 = sub i32 0, 1
  %91 = sub i32 %89, %90
  %inc = add nsw i32 %89, 1, !dbg !66
  store i32 %91, i32* %i, align 4, !dbg !66
  %92 = load i32, i32* @x.1
  %93 = load i32, i32* @y.2
  %94 = add i32 %92, -1221261058
  %95 = sub i32 %94, 1
  %96 = sub i32 %95, -1221261058
  %97 = sub i32 %92, 1
  %98 = mul i32 %92, %96
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %93, 10
  %102 = xor i1 %100, true
  %103 = xor i1 %101, true
  %104 = xor i1 false, true
  %105 = and i1 %102, false
  %106 = and i1 %100, %104
  %107 = and i1 %103, false
  %108 = and i1 %101, %104
  %109 = or i1 %105, %106
  %110 = or i1 %107, %108
  %111 = xor i1 %109, %110
  %112 = or i1 %102, %103
  %113 = xor i1 %112, true
  %114 = or i1 false, %104
  %115 = and i1 %113, %114
  %116 = or i1 %111, %115
  %117 = or i1 %100, %101
  %118 = select i1 %116, i32 699126971, i32 792413450
  store i32 %118, i32* %switchVar
  br label %loopEnd

originalBBpart216:                                ; preds = %loopEntry
  store i32 1653655508, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %119 = load i32, i32* %g, align 4, !dbg !67
  store i32 %119, i32* @result, align 4, !dbg !68
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !69
  store i32 0, i32* %retval, align 4, !dbg !70
  store i32 -1397625434, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %120 = load i32, i32* %retval, align 4, !dbg !71
  ret i32 %120, !dbg !71

originalBBalteredBB:                              ; preds = %loopEntry
  %121 = load i32, i32* %i, align 4, !dbg !55
  %122 = load i32, i32* %argc.addr, align 4, !dbg !57
  %cmp1alteredBB = icmp slt i32 %121, %122, !dbg !58
  store i32 682637698, i32* %switchVar
  br label %loopEnd

originalBB6alteredBB:                             ; preds = %loopEntry
  %123 = load i32, i32* %i, align 4, !dbg !66
  %124 = sub i32 %123, -1302028490
  %125 = sub i32 %124, 1
  %126 = add i32 %125, -1302028490
  %_ = sub i32 %123, 1
  %gen = mul i32 %126, 1
  %127 = add i32 0, 1486414345
  %128 = sub i32 %127, %123
  %129 = sub i32 %128, 1486414345
  %_7 = sub i32 0, %123
  %130 = add i32 %129, 1075852452
  %131 = add i32 %130, 1
  %132 = sub i32 %131, 1075852452
  %gen8 = add i32 %129, 1
  %133 = add i32 0, -1606415532
  %134 = sub i32 %133, %123
  %135 = sub i32 %134, -1606415532
  %_9 = sub i32 0, %123
  %136 = sub i32 %135, 1409478892
  %137 = add i32 %136, 1
  %138 = add i32 %137, 1409478892
  %gen10 = add i32 %135, 1
  %139 = sub i32 0, %123
  %140 = add i32 0, %139
  %_11 = sub i32 0, %123
  %141 = add i32 %140, -721662274
  %142 = add i32 %141, 1
  %143 = sub i32 %142, -721662274
  %gen12 = add i32 %140, 1
  %144 = add i32 0, 422646936
  %145 = sub i32 %144, %123
  %146 = sub i32 %145, 422646936
  %_13 = sub i32 0, %123
  %147 = sub i32 0, %146
  %148 = sub i32 0, 1
  %149 = add i32 %147, %148
  %150 = sub i32 0, %149
  %gen14 = add i32 %146, 1
  %151 = sub i32 0, 1
  %152 = sub i32 %123, %151
  %incalteredBB = add nsw i32 %123, 1, !dbg !66
  store i32 %152, i32* %i, align 4, !dbg !66
  store i32 1592562503, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB6alteredBB, %originalBBalteredBB, %for.end, %originalBBpart216, %originalBB6, %for.inc, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/gcd.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "gcd", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !7}
!15 = !DILocalVariable(name: "a", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!16 = !DILocation(line: 25, column: 13, scope: !12)
!17 = !DILocalVariable(name: "b", arg: 2, scope: !12, file: !6, line: 25, type: !7)
!18 = !DILocation(line: 25, column: 20, scope: !12)
!19 = !DILocation(line: 26, column: 12, scope: !12)
!20 = !DILocation(line: 26, column: 14, scope: !12)
!21 = !DILocalVariable(name: "t", scope: !22, file: !6, line: 27, type: !7)
!22 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 20)
!23 = !DILocation(line: 27, column: 13, scope: !22)
!24 = !DILocation(line: 27, column: 17, scope: !22)
!25 = !DILocation(line: 28, column: 13, scope: !22)
!26 = !DILocation(line: 28, column: 17, scope: !22)
!27 = !DILocation(line: 28, column: 15, scope: !22)
!28 = !DILocation(line: 28, column: 11, scope: !22)
!29 = !DILocation(line: 29, column: 13, scope: !22)
!30 = !DILocation(line: 29, column: 11, scope: !22)
!31 = !DILocation(line: 31, column: 12, scope: !12)
!32 = !DILocation(line: 31, column: 5, scope: !12)
!33 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !34, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{!7, !7, !36}
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!38 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!39 = !DILocalVariable(name: "argc", arg: 1, scope: !33, file: !6, line: 34, type: !7)
!40 = !DILocation(line: 34, column: 14, scope: !33)
!41 = !DILocalVariable(name: "argv", arg: 2, scope: !33, file: !6, line: 34, type: !36)
!42 = !DILocation(line: 34, column: 26, scope: !33)
!43 = !DILocation(line: 35, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !33, file: !6, line: 35, column: 9)
!45 = !DILocation(line: 35, column: 14, scope: !44)
!46 = !DILocation(line: 36, column: 9, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !6, line: 35, column: 20)
!48 = !DILocalVariable(name: "g", scope: !33, file: !6, line: 39, type: !7)
!49 = !DILocation(line: 39, column: 9, scope: !33)
!50 = !DILocation(line: 39, column: 18, scope: !33)
!51 = !DILocation(line: 39, column: 13, scope: !33)
!52 = !DILocalVariable(name: "i", scope: !53, file: !6, line: 41, type: !7)
!53 = distinct !DILexicalBlock(scope: !33, file: !6, line: 41, column: 5)
!54 = !DILocation(line: 41, column: 14, scope: !53)
!55 = !DILocation(line: 41, column: 21, scope: !56)
!56 = distinct !DILexicalBlock(scope: !53, file: !6, line: 41, column: 5)
!57 = !DILocation(line: 41, column: 25, scope: !56)
!58 = !DILocation(line: 41, column: 23, scope: !56)
!59 = !DILocation(line: 42, column: 17, scope: !60)
!60 = distinct !DILexicalBlock(scope: !56, file: !6, line: 41, column: 36)
!61 = !DILocation(line: 42, column: 25, scope: !60)
!62 = !DILocation(line: 42, column: 30, scope: !60)
!63 = !DILocation(line: 42, column: 20, scope: !60)
!64 = !DILocation(line: 42, column: 13, scope: !60)
!65 = !DILocation(line: 42, column: 11, scope: !60)
!66 = !DILocation(line: 41, column: 31, scope: !56)
!67 = !DILocation(line: 45, column: 14, scope: !33)
!68 = !DILocation(line: 45, column: 12, scope: !33)
!69 = !DILocation(line: 47, column: 5, scope: !33)
!70 = !DILocation(line: 49, column: 5, scope: !33)
!71 = !DILocation(line: 50, column: 1, scope: !33)

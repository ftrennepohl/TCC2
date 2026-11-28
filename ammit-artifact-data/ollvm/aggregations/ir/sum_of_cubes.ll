; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_cubes.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_cubes.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %sum_cb = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1868437703, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar16 = load i32, i32* %switchVar
  switch i32 %switchVar16, label %switchDefault [
    i32 1868437703, label %first
    i32 -668202704, label %if.then
    i32 778109235, label %originalBB
    i32 -1707068507, label %originalBBpart2
    i32 -1485952561, label %if.end
    i32 1385386800, label %for.cond
    i32 66104181, label %for.body
    i32 -684319014, label %for.inc
    i32 2112217105, label %originalBB4
    i32 -494910194, label %originalBBpart214
    i32 -1764399093, label %for.end
    i32 -186487765, label %return
    i32 1727224180, label %originalBBalteredBB
    i32 817720798, label %originalBB4alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -668202704, i32 -1485952561
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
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
  %15 = select i1 %13, i32 778109235, i32 1727224180
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = add i32 %16, 362932526
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, 362932526
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = xor i1 %24, true
  %27 = xor i1 %25, true
  %28 = xor i1 true, true
  %29 = and i1 %26, true
  %30 = and i1 %24, %28
  %31 = and i1 %27, true
  %32 = and i1 %25, %28
  %33 = or i1 %29, %30
  %34 = or i1 %31, %32
  %35 = xor i1 %33, %34
  %36 = or i1 %26, %27
  %37 = xor i1 %36, true
  %38 = or i1 true, %28
  %39 = and i1 %37, %38
  %40 = or i1 %35, %39
  %41 = or i1 %24, %25
  %42 = select i1 %40, i32 -1707068507, i32 1727224180
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -186487765, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum_cb, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %sum_cb, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 1385386800, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %43 = load i32, i32* %i, align 4, !dbg !32
  %44 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %43, %44, !dbg !35
  %45 = select i1 %cmp1, i32 66104181, i32 -1764399093
  store i32 %45, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %46 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %47 = load i32, i32* %i, align 4, !dbg !40
  %idxprom = sext i32 %47 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %46, i64 %idxprom, !dbg !39
  %48 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %48), !dbg !41
  store i32 %call, i32* %value, align 4, !dbg !38
  %49 = load i32, i32* %value, align 4, !dbg !42
  %50 = load i32, i32* %value, align 4, !dbg !43
  %mul = mul nsw i32 %49, %50, !dbg !44
  %51 = load i32, i32* %value, align 4, !dbg !45
  %mul2 = mul nsw i32 %mul, %51, !dbg !46
  %52 = load i32, i32* %sum_cb, align 4, !dbg !47
  %53 = sub i32 0, %mul2
  %54 = sub i32 %52, %53
  %add = add nsw i32 %52, %mul2, !dbg !47
  store i32 %54, i32* %sum_cb, align 4, !dbg !47
  store i32 -684319014, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = add i32 %55, -1369210658
  %58 = sub i32 %57, 1
  %59 = sub i32 %58, -1369210658
  %60 = sub i32 %55, 1
  %61 = mul i32 %55, %59
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %56, 10
  %65 = and i1 %63, %64
  %66 = xor i1 %63, %64
  %67 = or i1 %65, %66
  %68 = or i1 %63, %64
  %69 = select i1 %67, i32 2112217105, i32 817720798
  store i32 %69, i32* %switchVar
  br label %loopEnd

originalBB4:                                      ; preds = %loopEntry
  %70 = load i32, i32* %i, align 4, !dbg !48
  %71 = sub i32 %70, -1093234147
  %72 = add i32 %71, 1
  %73 = add i32 %72, -1093234147
  %inc = add nsw i32 %70, 1, !dbg !48
  store i32 %73, i32* %i, align 4, !dbg !48
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 0, 1
  %77 = add i32 %74, %76
  %78 = sub i32 %74, 1
  %79 = mul i32 %74, %77
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %75, 10
  %83 = and i1 %81, %82
  %84 = xor i1 %81, %82
  %85 = or i1 %83, %84
  %86 = or i1 %81, %82
  %87 = select i1 %85, i32 -494910194, i32 817720798
  store i32 %87, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  store i32 1385386800, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %88 = load i32, i32* %sum_cb, align 4, !dbg !49
  store i32 %88, i32* @result, align 4, !dbg !50
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !51
  store i32 0, i32* %retval, align 4, !dbg !52
  store i32 -186487765, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %89 = load i32, i32* %retval, align 4, !dbg !53
  ret i32 %89, !dbg !53

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 778109235, i32* %switchVar
  br label %loopEnd

originalBB4alteredBB:                             ; preds = %loopEntry
  %90 = load i32, i32* %i, align 4, !dbg !48
  %_ = shl i32 %90, 1
  %91 = sub i32 0, 1
  %92 = add i32 %90, %91
  %_5 = sub i32 %90, 1
  %gen = mul i32 %92, 1
  %93 = sub i32 %90, 752949979
  %94 = sub i32 %93, 1
  %95 = add i32 %94, 752949979
  %_6 = sub i32 %90, 1
  %gen7 = mul i32 %95, 1
  %96 = add i32 0, 84438192
  %97 = sub i32 %96, %90
  %98 = sub i32 %97, 84438192
  %_8 = sub i32 0, %90
  %99 = sub i32 %98, -1862598563
  %100 = add i32 %99, 1
  %101 = add i32 %100, -1862598563
  %gen9 = add i32 %98, 1
  %_10 = shl i32 %90, 1
  %102 = sub i32 0, 1
  %103 = add i32 %90, %102
  %_11 = sub i32 %90, 1
  %gen12 = mul i32 %103, 1
  %104 = sub i32 0, 1
  %105 = sub i32 %90, %104
  %incalteredBB = add nsw i32 %90, 1, !dbg !48
  store i32 %105, i32* %i, align 4, !dbg !48
  store i32 2112217105, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB4alteredBB, %originalBBalteredBB, %for.end, %originalBBpart214, %originalBB4, %for.inc, %for.body, %for.cond, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_cubes.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/sum_of_cubes.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!19 = !DILocation(line: 24, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 24, type: !15)
!21 = !DILocation(line: 24, column: 26, scope: !12)
!22 = !DILocation(line: 25, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!24 = !DILocation(line: 25, column: 14, scope: !23)
!25 = !DILocation(line: 26, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 25, column: 20)
!27 = !DILocalVariable(name: "sum_cb", scope: !12, file: !6, line: 29, type: !7)
!28 = !DILocation(line: 29, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 31, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 5)
!31 = !DILocation(line: 31, column: 14, scope: !30)
!32 = !DILocation(line: 31, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 31, column: 5)
!34 = !DILocation(line: 31, column: 25, scope: !33)
!35 = !DILocation(line: 31, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 32, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 31, column: 36)
!38 = !DILocation(line: 32, column: 13, scope: !37)
!39 = !DILocation(line: 32, column: 26, scope: !37)
!40 = !DILocation(line: 32, column: 31, scope: !37)
!41 = !DILocation(line: 32, column: 21, scope: !37)
!42 = !DILocation(line: 33, column: 19, scope: !37)
!43 = !DILocation(line: 33, column: 27, scope: !37)
!44 = !DILocation(line: 33, column: 25, scope: !37)
!45 = !DILocation(line: 33, column: 35, scope: !37)
!46 = !DILocation(line: 33, column: 33, scope: !37)
!47 = !DILocation(line: 33, column: 16, scope: !37)
!48 = !DILocation(line: 31, column: 31, scope: !33)
!49 = !DILocation(line: 36, column: 14, scope: !12)
!50 = !DILocation(line: 36, column: 12, scope: !12)
!51 = !DILocation(line: 38, column: 5, scope: !12)
!52 = !DILocation(line: 40, column: 5, scope: !12)
!53 = !DILocation(line: 41, column: 1, scope: !12)

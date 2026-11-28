; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/count_100.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/count_100.c"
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
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count_equal = alloca i32, align 4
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
  store i32 -1743320745, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 -1743320745, label %first
    i32 -2078076451, label %if.then
    i32 597277849, label %if.end
    i32 1669027304, label %originalBB
    i32 -1910242764, label %originalBBpart2
    i32 -1815137257, label %for.cond
    i32 -1336535479, label %for.body
    i32 -550004839, label %if.then3
    i32 -90689063, label %if.end4
    i32 1541812980, label %for.inc
    i32 -299888416, label %for.end
    i32 -1756338662, label %return
    i32 859720328, label %originalBB7
    i32 2145297340, label %originalBBpart29
    i32 67507335, label %originalBBalteredBB
    i32 -1030482049, label %originalBB7alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -2078076451, i32 597277849
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1756338662, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count_equal, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, -1872161508
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, -1872161508
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 1669027304, i32 67507335
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %count_equal, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, -60835051
  %20 = sub i32 %19, 1
  %21 = add i32 %20, -60835051
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = xor i1 %25, true
  %28 = xor i1 %26, true
  %29 = xor i1 true, true
  %30 = and i1 %27, true
  %31 = and i1 %25, %29
  %32 = and i1 %28, true
  %33 = and i1 %26, %29
  %34 = or i1 %30, %31
  %35 = or i1 %32, %33
  %36 = xor i1 %34, %35
  %37 = or i1 %27, %28
  %38 = xor i1 %37, true
  %39 = or i1 true, %29
  %40 = and i1 %38, %39
  %41 = or i1 %36, %40
  %42 = or i1 %25, %26
  %43 = select i1 %41, i32 -1910242764, i32 67507335
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1815137257, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %44 = load i32, i32* %i, align 4, !dbg !32
  %45 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %44, %45, !dbg !35
  %46 = select i1 %cmp1, i32 -1336535479, i32 -299888416
  store i32 %46, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %47 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %48 = load i32, i32* %i, align 4, !dbg !40
  %idxprom = sext i32 %48 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %47, i64 %idxprom, !dbg !39
  %49 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %49), !dbg !41
  store i32 %call, i32* %value, align 4, !dbg !38
  %50 = load i32, i32* %value, align 4, !dbg !42
  %cmp2 = icmp eq i32 %50, 100, !dbg !44
  %51 = select i1 %cmp2, i32 -550004839, i32 -90689063
  store i32 %51, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %52 = load i32, i32* %count_equal, align 4, !dbg !45
  %53 = sub i32 0, 1
  %54 = sub i32 %52, %53
  %inc = add nsw i32 %52, 1, !dbg !45
  store i32 %54, i32* %count_equal, align 4, !dbg !45
  store i32 -90689063, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 1541812980, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %55 = load i32, i32* %i, align 4, !dbg !47
  %56 = sub i32 %55, -1104533106
  %57 = add i32 %56, 1
  %58 = add i32 %57, -1104533106
  %inc5 = add nsw i32 %55, 1, !dbg !47
  store i32 %58, i32* %i, align 4, !dbg !47
  store i32 -1815137257, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %59 = load i32, i32* %count_equal, align 4, !dbg !48
  store i32 %59, i32* @result, align 4, !dbg !49
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !50
  store i32 0, i32* %retval, align 4, !dbg !51
  store i32 -1756338662, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = add i32 %60, -2042207213
  %63 = sub i32 %62, 1
  %64 = sub i32 %63, -2042207213
  %65 = sub i32 %60, 1
  %66 = mul i32 %60, %64
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %61, 10
  %70 = and i1 %68, %69
  %71 = xor i1 %68, %69
  %72 = or i1 %70, %71
  %73 = or i1 %68, %69
  %74 = select i1 %72, i32 859720328, i32 -1030482049
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %75 = load i32, i32* %retval, align 4, !dbg !52
  store i32 %75, i32* %.reg2mem12
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = add i32 %76, -1396683149
  %79 = sub i32 %78, 1
  %80 = sub i32 %79, -1396683149
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = and i1 %84, %85
  %87 = xor i1 %84, %85
  %88 = or i1 %86, %87
  %89 = or i1 %84, %85
  %90 = select i1 %88, i32 2145297340, i32 -1030482049
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  %.reload13 = load volatile i32, i32* %.reg2mem12
  ret i32 %.reload13, !dbg !52

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %count_equal, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !53, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 1669027304, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %91 = load i32, i32* %retval, align 4, !dbg !52
  store i32 859720328, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB7alteredBB, %originalBBalteredBB, %originalBB7, %return, %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/count_100.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/count_100.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "count_equal", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 32, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 5)
!31 = !DILocation(line: 32, column: 14, scope: !30)
!32 = !DILocation(line: 32, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 32, column: 5)
!34 = !DILocation(line: 32, column: 25, scope: !33)
!35 = !DILocation(line: 32, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 33, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 32, column: 36)
!38 = !DILocation(line: 33, column: 13, scope: !37)
!39 = !DILocation(line: 33, column: 26, scope: !37)
!40 = !DILocation(line: 33, column: 31, scope: !37)
!41 = !DILocation(line: 33, column: 21, scope: !37)
!42 = !DILocation(line: 34, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 13)
!44 = !DILocation(line: 34, column: 19, scope: !43)
!45 = !DILocation(line: 35, column: 24, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !6, line: 34, column: 27)
!47 = !DILocation(line: 32, column: 31, scope: !33)
!48 = !DILocation(line: 40, column: 14, scope: !12)
!49 = !DILocation(line: 40, column: 12, scope: !12)
!50 = !DILocation(line: 42, column: 5, scope: !12)
!51 = !DILocation(line: 44, column: 5, scope: !12)
!52 = !DILocation(line: 45, column: 1, scope: !12)
!53 = !DILocalVariable(name: "i", scope: !54, file: !6, line: 32, type: !7)
!54 = distinct !DILexicalBlock(scope: !55, file: !6, line: 32, column: 5)
!55 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !56, retainedNodes: !4)
!56 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !57, splitDebugInlining: false, nameTableKind: None)
!57 = !{!58}
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "result", scope: !56, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)

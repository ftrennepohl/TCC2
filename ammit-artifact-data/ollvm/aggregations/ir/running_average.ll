; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %sum = alloca i32, align 4
  %total_running_average = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -749212357, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 -749212357, label %first
    i32 -962088611, label %if.then
    i32 1871118330, label %if.end
    i32 1818664833, label %originalBB
    i32 1080672203, label %originalBBpart2
    i32 -803552178, label %for.cond
    i32 -1212233977, label %originalBB4
    i32 -1959762928, label %originalBBpart26
    i32 -1653048296, label %for.body
    i32 1820353615, label %for.inc
    i32 1480834411, label %for.end
    i32 895029510, label %return
    i32 -924272775, label %originalBBalteredBB
    i32 -1247427100, label %originalBB4alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -962088611, i32 1871118330
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 895029510, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, -1327916612
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -1327916612
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 1818664833, i32 -924272775
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %sum, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %total_running_average, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 0, i32* %total_running_average, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %i, align 4, !dbg !33
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, -236967344
  %20 = sub i32 %19, 1
  %21 = add i32 %20, -236967344
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = and i1 %25, %26
  %28 = xor i1 %25, %26
  %29 = or i1 %27, %28
  %30 = or i1 %25, %26
  %31 = select i1 %29, i32 1080672203, i32 -924272775
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -803552178, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %32 = load i32, i32* @x
  %33 = load i32, i32* @y
  %34 = sub i32 0, 1
  %35 = add i32 %32, %34
  %36 = sub i32 %32, 1
  %37 = mul i32 %32, %35
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %33, 10
  %41 = xor i1 %39, true
  %42 = xor i1 %40, true
  %43 = xor i1 true, true
  %44 = and i1 %41, true
  %45 = and i1 %39, %43
  %46 = and i1 %42, true
  %47 = and i1 %40, %43
  %48 = or i1 %44, %45
  %49 = or i1 %46, %47
  %50 = xor i1 %48, %49
  %51 = or i1 %41, %42
  %52 = xor i1 %51, true
  %53 = or i1 true, %43
  %54 = and i1 %52, %53
  %55 = or i1 %50, %54
  %56 = or i1 %39, %40
  %57 = select i1 %55, i32 -1212233977, i32 -1247427100
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB4:                                      ; preds = %loopEntry
  %58 = load i32, i32* %i, align 4, !dbg !34
  %59 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %58, %59, !dbg !37
  store i1 %cmp1, i1* %cmp1.reg2mem
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 %60, 140433671
  %63 = sub i32 %62, 1
  %64 = add i32 %63, 140433671
  %65 = sub i32 %60, 1
  %66 = mul i32 %60, %64
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %61, 10
  %70 = xor i1 %68, true
  %71 = xor i1 %69, true
  %72 = xor i1 true, true
  %73 = and i1 %70, true
  %74 = and i1 %68, %72
  %75 = and i1 %71, true
  %76 = and i1 %69, %72
  %77 = or i1 %73, %74
  %78 = or i1 %75, %76
  %79 = xor i1 %77, %78
  %80 = or i1 %70, %71
  %81 = xor i1 %80, true
  %82 = or i1 true, %72
  %83 = and i1 %81, %82
  %84 = or i1 %79, %83
  %85 = or i1 %68, %69
  %86 = select i1 %84, i32 -1959762928, i32 -1247427100
  store i32 %86, i32* %switchVar
  br label %loopEnd

originalBBpart26:                                 ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %87 = select i1 %cmp1.reload, i32 -1653048296, i32 1480834411
  store i32 %87, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %88 = load i8**, i8*** %argv.addr, align 8, !dbg !38
  %89 = load i32, i32* %i, align 4, !dbg !40
  %idxprom = sext i32 %89 to i64, !dbg !38
  %arrayidx = getelementptr inbounds i8*, i8** %88, i64 %idxprom, !dbg !38
  %90 = load i8*, i8** %arrayidx, align 8, !dbg !38
  %call = call i32 @atoi(i8* %90), !dbg !41
  %91 = load i32, i32* %sum, align 4, !dbg !42
  %92 = sub i32 0, %call
  %93 = sub i32 %91, %92
  %add = add nsw i32 %91, %call, !dbg !42
  store i32 %93, i32* %sum, align 4, !dbg !42
  %94 = load i32, i32* %sum, align 4, !dbg !43
  %95 = load i32, i32* %i, align 4, !dbg !44
  %div = sdiv i32 %94, %95, !dbg !45
  %96 = load i32, i32* %total_running_average, align 4, !dbg !46
  %97 = add i32 %96, 665132860
  %98 = add i32 %97, %div
  %99 = sub i32 %98, 665132860
  %add2 = add nsw i32 %96, %div, !dbg !46
  store i32 %99, i32* %total_running_average, align 4, !dbg !46
  store i32 1820353615, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %100 = load i32, i32* %i, align 4, !dbg !47
  %101 = sub i32 0, %100
  %102 = sub i32 0, 1
  %103 = add i32 %101, %102
  %104 = sub i32 0, %103
  %inc = add nsw i32 %100, 1, !dbg !47
  store i32 %104, i32* %i, align 4, !dbg !47
  store i32 -803552178, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %105 = load i32, i32* %total_running_average, align 4, !dbg !48
  store i32 %105, i32* @result, align 4, !dbg !49
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !50
  store i32 0, i32* %retval, align 4, !dbg !51
  store i32 895029510, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %106 = load i32, i32* %retval, align 4, !dbg !52
  ret i32 %106, !dbg !52

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %sum, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !53, metadata !DIExpression()), !dbg !30
  store i32 0, i32* %total_running_average, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata !4, metadata !59, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %i, align 4, !dbg !33
  store i32 1818664833, i32* %switchVar
  br label %loopEnd

originalBB4alteredBB:                             ; preds = %loopEntry
  %107 = load i32, i32* %i, align 4, !dbg !34
  %108 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %107, %108, !dbg !37
  store i32 -1212233977, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB4alteredBB, %originalBBalteredBB, %for.end, %for.inc, %for.body, %originalBBpart26, %originalBB4, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/running_average.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!27 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "total_running_average", scope: !12, file: !6, line: 32, type: !7)
!30 = !DILocation(line: 32, column: 9, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 34, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!33 = !DILocation(line: 34, column: 14, scope: !32)
!34 = !DILocation(line: 34, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !6, line: 34, column: 5)
!36 = !DILocation(line: 34, column: 25, scope: !35)
!37 = !DILocation(line: 34, column: 23, scope: !35)
!38 = !DILocation(line: 35, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 34, column: 36)
!40 = !DILocation(line: 35, column: 26, scope: !39)
!41 = !DILocation(line: 35, column: 16, scope: !39)
!42 = !DILocation(line: 35, column: 13, scope: !39)
!43 = !DILocation(line: 36, column: 34, scope: !39)
!44 = !DILocation(line: 36, column: 40, scope: !39)
!45 = !DILocation(line: 36, column: 38, scope: !39)
!46 = !DILocation(line: 36, column: 31, scope: !39)
!47 = !DILocation(line: 34, column: 31, scope: !35)
!48 = !DILocation(line: 39, column: 14, scope: !12)
!49 = !DILocation(line: 39, column: 12, scope: !12)
!50 = !DILocation(line: 41, column: 5, scope: !12)
!51 = !DILocation(line: 43, column: 5, scope: !12)
!52 = !DILocation(line: 44, column: 1, scope: !12)
!53 = !DILocalVariable(name: "total_running_average", scope: !54, file: !6, line: 32, type: !7)
!54 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !55, retainedNodes: !4)
!55 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !56, splitDebugInlining: false, nameTableKind: None)
!56 = !{!57}
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(name: "result", scope: !55, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!59 = !DILocalVariable(name: "i", scope: !60, file: !6, line: 34, type: !7)
!60 = distinct !DILexicalBlock(scope: !54, file: !6, line: 34, column: 5)

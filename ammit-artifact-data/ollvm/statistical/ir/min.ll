; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/min.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/min.c"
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
  %min = alloca i32, align 4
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
  store i32 453528321, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 453528321, label %first
    i32 -397049571, label %if.then
    i32 1036166396, label %if.end
    i32 -649395737, label %for.cond
    i32 58289182, label %originalBB
    i32 -906398797, label %originalBBpart2
    i32 -1165914997, label %for.body
    i32 -152299645, label %if.then5
    i32 -1941028136, label %if.end6
    i32 1441595637, label %for.inc
    i32 -1219476838, label %for.end
    i32 -1227110584, label %return
    i32 1322337210, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -397049571, i32 1036166396
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1227110584, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !29
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %3), !dbg !30
  store i32 %call, i32* %min, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 2, i32* %i, align 4, !dbg !33
  store i32 -649395737, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %4 = load i32, i32* @x
  %5 = load i32, i32* @y
  %6 = sub i32 %4, 1940763405
  %7 = sub i32 %6, 1
  %8 = add i32 %7, 1940763405
  %9 = sub i32 %4, 1
  %10 = mul i32 %4, %8
  %11 = urem i32 %10, 2
  %12 = icmp eq i32 %11, 0
  %13 = icmp slt i32 %5, 10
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
  %30 = select i1 %28, i32 58289182, i32 1322337210
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %31 = load i32, i32* %i, align 4, !dbg !34
  %32 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %31, %32, !dbg !37
  store i1 %cmp1, i1* %cmp1.reg2mem
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = add i32 %33, 449258304
  %36 = sub i32 %35, 1
  %37 = sub i32 %36, 449258304
  %38 = sub i32 %33, 1
  %39 = mul i32 %33, %37
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %34, 10
  %43 = xor i1 %41, true
  %44 = xor i1 %42, true
  %45 = xor i1 false, true
  %46 = and i1 %43, false
  %47 = and i1 %41, %45
  %48 = and i1 %44, false
  %49 = and i1 %42, %45
  %50 = or i1 %46, %47
  %51 = or i1 %48, %49
  %52 = xor i1 %50, %51
  %53 = or i1 %43, %44
  %54 = xor i1 %53, true
  %55 = or i1 false, %45
  %56 = and i1 %54, %55
  %57 = or i1 %52, %56
  %58 = or i1 %41, %42
  %59 = select i1 %57, i32 -906398797, i32 1322337210
  store i32 %59, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %60 = select i1 %cmp1.reload, i32 -1165914997, i32 -1219476838
  store i32 %60, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !38, metadata !DIExpression()), !dbg !40
  %61 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %62 = load i32, i32* %i, align 4, !dbg !42
  %idxprom = sext i32 %62 to i64, !dbg !41
  %arrayidx2 = getelementptr inbounds i8*, i8** %61, i64 %idxprom, !dbg !41
  %63 = load i8*, i8** %arrayidx2, align 8, !dbg !41
  %call3 = call i32 @atoi(i8* %63), !dbg !43
  store i32 %call3, i32* %value, align 4, !dbg !40
  %64 = load i32, i32* %value, align 4, !dbg !44
  %65 = load i32, i32* %min, align 4, !dbg !46
  %cmp4 = icmp slt i32 %64, %65, !dbg !47
  %66 = select i1 %cmp4, i32 -152299645, i32 -1941028136
  store i32 %66, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %67 = load i32, i32* %value, align 4, !dbg !48
  store i32 %67, i32* %min, align 4, !dbg !50
  store i32 -1941028136, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  store i32 1441595637, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %68 = load i32, i32* %i, align 4, !dbg !51
  %69 = sub i32 0, 1
  %70 = sub i32 %68, %69
  %inc = add nsw i32 %68, 1, !dbg !51
  store i32 %70, i32* %i, align 4, !dbg !51
  store i32 -649395737, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %71 = load i32, i32* %min, align 4, !dbg !52
  store i32 %71, i32* @result, align 4, !dbg !53
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !54
  store i32 0, i32* %retval, align 4, !dbg !55
  store i32 -1227110584, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %72 = load i32, i32* %retval, align 4, !dbg !56
  ret i32 %72, !dbg !56

originalBBalteredBB:                              ; preds = %loopEntry
  %73 = load i32, i32* %i, align 4, !dbg !34
  %74 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %73, %74, !dbg !37
  store i32 58289182, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %for.end, %for.inc, %if.end6, %if.then5, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/min.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/min.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!19 = !DILocation(line: 22, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 22, type: !15)
!21 = !DILocation(line: 22, column: 26, scope: !12)
!22 = !DILocation(line: 23, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!24 = !DILocation(line: 23, column: 14, scope: !23)
!25 = !DILocation(line: 24, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 23, column: 20)
!27 = !DILocalVariable(name: "min", scope: !12, file: !6, line: 27, type: !7)
!28 = !DILocation(line: 27, column: 9, scope: !12)
!29 = !DILocation(line: 27, column: 20, scope: !12)
!30 = !DILocation(line: 27, column: 15, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 29, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!33 = !DILocation(line: 29, column: 14, scope: !32)
!34 = !DILocation(line: 29, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !6, line: 29, column: 5)
!36 = !DILocation(line: 29, column: 25, scope: !35)
!37 = !DILocation(line: 29, column: 23, scope: !35)
!38 = !DILocalVariable(name: "value", scope: !39, file: !6, line: 30, type: !7)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 29, column: 36)
!40 = !DILocation(line: 30, column: 13, scope: !39)
!41 = !DILocation(line: 30, column: 26, scope: !39)
!42 = !DILocation(line: 30, column: 31, scope: !39)
!43 = !DILocation(line: 30, column: 21, scope: !39)
!44 = !DILocation(line: 31, column: 13, scope: !45)
!45 = distinct !DILexicalBlock(scope: !39, file: !6, line: 31, column: 13)
!46 = !DILocation(line: 31, column: 21, scope: !45)
!47 = !DILocation(line: 31, column: 19, scope: !45)
!48 = !DILocation(line: 32, column: 19, scope: !49)
!49 = distinct !DILexicalBlock(scope: !45, file: !6, line: 31, column: 26)
!50 = !DILocation(line: 32, column: 17, scope: !49)
!51 = !DILocation(line: 29, column: 31, scope: !35)
!52 = !DILocation(line: 36, column: 14, scope: !12)
!53 = !DILocation(line: 36, column: 12, scope: !12)
!54 = !DILocation(line: 38, column: 5, scope: !12)
!55 = !DILocation(line: 40, column: 5, scope: !12)
!56 = !DILocation(line: 41, column: 1, scope: !12)

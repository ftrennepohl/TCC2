; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/max.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/max.c"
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
  %max = alloca i32, align 4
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
  store i32 1931489891, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar12 = load i32, i32* %switchVar
  switch i32 %switchVar12, label %switchDefault [
    i32 1931489891, label %first
    i32 1667848294, label %if.then
    i32 681030150, label %originalBB
    i32 1277278138, label %originalBBpart2
    i32 826201215, label %if.end
    i32 1834571116, label %for.cond
    i32 857556134, label %for.body
    i32 -111198328, label %if.then5
    i32 2002089547, label %originalBB8
    i32 75265730, label %originalBBpart210
    i32 1092429416, label %if.end6
    i32 -1649984728, label %for.inc
    i32 -1872608708, label %for.end
    i32 1434642308, label %return
    i32 2142294188, label %originalBBalteredBB
    i32 1270798126, label %originalBB8alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1667848294, i32 826201215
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
  %11 = xor i1 %9, true
  %12 = xor i1 %10, true
  %13 = xor i1 true, true
  %14 = and i1 %11, true
  %15 = and i1 %9, %13
  %16 = and i1 %12, true
  %17 = and i1 %10, %13
  %18 = or i1 %14, %15
  %19 = or i1 %16, %17
  %20 = xor i1 %18, %19
  %21 = or i1 %11, %12
  %22 = xor i1 %21, true
  %23 = or i1 true, %13
  %24 = and i1 %22, %23
  %25 = or i1 %20, %24
  %26 = or i1 %9, %10
  %27 = select i1 %25, i32 681030150, i32 2142294188
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 0, 1
  %31 = add i32 %28, %30
  %32 = sub i32 %28, 1
  %33 = mul i32 %28, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %29, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 1277278138, i32 2142294188
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1434642308, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max, metadata !27, metadata !DIExpression()), !dbg !28
  %42 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %42, i64 1, !dbg !29
  %43 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %43), !dbg !30
  store i32 %call, i32* %max, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 2, i32* %i, align 4, !dbg !33
  store i32 1834571116, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %44 = load i32, i32* %i, align 4, !dbg !34
  %45 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %44, %45, !dbg !37
  %46 = select i1 %cmp1, i32 857556134, i32 -1872608708
  store i32 %46, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !38, metadata !DIExpression()), !dbg !40
  %47 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %48 = load i32, i32* %i, align 4, !dbg !42
  %idxprom = sext i32 %48 to i64, !dbg !41
  %arrayidx2 = getelementptr inbounds i8*, i8** %47, i64 %idxprom, !dbg !41
  %49 = load i8*, i8** %arrayidx2, align 8, !dbg !41
  %call3 = call i32 @atoi(i8* %49), !dbg !43
  store i32 %call3, i32* %value, align 4, !dbg !40
  %50 = load i32, i32* %value, align 4, !dbg !44
  %51 = load i32, i32* %max, align 4, !dbg !46
  %cmp4 = icmp sgt i32 %50, %51, !dbg !47
  %52 = select i1 %cmp4, i32 -111198328, i32 1092429416
  store i32 %52, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = add i32 %53, -1420634182
  %56 = sub i32 %55, 1
  %57 = sub i32 %56, -1420634182
  %58 = sub i32 %53, 1
  %59 = mul i32 %53, %57
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %54, 10
  %63 = xor i1 %61, true
  %64 = xor i1 %62, true
  %65 = xor i1 false, true
  %66 = and i1 %63, false
  %67 = and i1 %61, %65
  %68 = and i1 %64, false
  %69 = and i1 %62, %65
  %70 = or i1 %66, %67
  %71 = or i1 %68, %69
  %72 = xor i1 %70, %71
  %73 = or i1 %63, %64
  %74 = xor i1 %73, true
  %75 = or i1 false, %65
  %76 = and i1 %74, %75
  %77 = or i1 %72, %76
  %78 = or i1 %61, %62
  %79 = select i1 %77, i32 2002089547, i32 1270798126
  store i32 %79, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %80 = load i32, i32* %value, align 4, !dbg !48
  store i32 %80, i32* %max, align 4, !dbg !50
  %81 = load i32, i32* @x
  %82 = load i32, i32* @y
  %83 = sub i32 0, 1
  %84 = add i32 %81, %83
  %85 = sub i32 %81, 1
  %86 = mul i32 %81, %84
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %82, 10
  %90 = xor i1 %88, true
  %91 = xor i1 %89, true
  %92 = xor i1 false, true
  %93 = and i1 %90, false
  %94 = and i1 %88, %92
  %95 = and i1 %91, false
  %96 = and i1 %89, %92
  %97 = or i1 %93, %94
  %98 = or i1 %95, %96
  %99 = xor i1 %97, %98
  %100 = or i1 %90, %91
  %101 = xor i1 %100, true
  %102 = or i1 false, %92
  %103 = and i1 %101, %102
  %104 = or i1 %99, %103
  %105 = or i1 %88, %89
  %106 = select i1 %104, i32 75265730, i32 1270798126
  store i32 %106, i32* %switchVar
  br label %loopEnd

originalBBpart210:                                ; preds = %loopEntry
  store i32 1092429416, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  store i32 -1649984728, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %107 = load i32, i32* %i, align 4, !dbg !51
  %108 = sub i32 0, %107
  %109 = sub i32 0, 1
  %110 = add i32 %108, %109
  %111 = sub i32 0, %110
  %inc = add nsw i32 %107, 1, !dbg !51
  store i32 %111, i32* %i, align 4, !dbg !51
  store i32 1834571116, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %112 = load i32, i32* %max, align 4, !dbg !52
  store i32 %112, i32* @result, align 4, !dbg !53
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !54
  store i32 0, i32* %retval, align 4, !dbg !55
  store i32 1434642308, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %113 = load i32, i32* %retval, align 4, !dbg !56
  ret i32 %113, !dbg !56

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 681030150, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %114 = load i32, i32* %value, align 4, !dbg !48
  store i32 %114, i32* %max, align 4, !dbg !50
  store i32 2002089547, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB8alteredBB, %originalBBalteredBB, %for.end, %for.inc, %if.end6, %originalBBpart210, %originalBB8, %if.then5, %for.body, %for.cond, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/max.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/max.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "max", scope: !12, file: !6, line: 27, type: !7)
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

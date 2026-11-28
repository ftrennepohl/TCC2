; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/index_largest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/index_largest.c"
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
  %index = alloca i32, align 4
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
  store i32 -1443494883, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 -1443494883, label %first
    i32 1061919852, label %if.then
    i32 1648603089, label %originalBB
    i32 1563672990, label %originalBBpart2
    i32 -1877516163, label %if.end
    i32 838794002, label %for.cond
    i32 245763308, label %for.body
    i32 -671302207, label %if.then5
    i32 1164925524, label %if.end6
    i32 -1608714003, label %for.inc
    i32 -2095081580, label %for.end
    i32 236777127, label %return
    i32 348169403, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1061919852, i32 -1877516163
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, 1920285658
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, 1920285658
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = xor i1 %10, true
  %13 = xor i1 %11, true
  %14 = xor i1 true, true
  %15 = and i1 %12, true
  %16 = and i1 %10, %14
  %17 = and i1 %13, true
  %18 = and i1 %11, %14
  %19 = or i1 %15, %16
  %20 = or i1 %17, %18
  %21 = xor i1 %19, %20
  %22 = or i1 %12, %13
  %23 = xor i1 %22, true
  %24 = or i1 true, %14
  %25 = and i1 %23, %24
  %26 = or i1 %21, %25
  %27 = or i1 %10, %11
  %28 = select i1 %26, i32 1648603089, i32 348169403
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = add i32 %29, 402108843
  %32 = sub i32 %31, 1
  %33 = sub i32 %32, 402108843
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = and i1 %37, %38
  %40 = xor i1 %37, %38
  %41 = or i1 %39, %40
  %42 = or i1 %37, %38
  %43 = select i1 %41, i32 1563672990, i32 348169403
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 236777127, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max, metadata !27, metadata !DIExpression()), !dbg !28
  %44 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %44, i64 1, !dbg !29
  %45 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %45), !dbg !30
  store i32 %call, i32* %max, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %index, metadata !31, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %index, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 2, i32* %i, align 4, !dbg !35
  store i32 838794002, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %46 = load i32, i32* %i, align 4, !dbg !36
  %47 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %46, %47, !dbg !39
  %48 = select i1 %cmp1, i32 245763308, i32 -2095081580
  store i32 %48, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !40, metadata !DIExpression()), !dbg !42
  %49 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %50 = load i32, i32* %i, align 4, !dbg !44
  %idxprom = sext i32 %50 to i64, !dbg !43
  %arrayidx2 = getelementptr inbounds i8*, i8** %49, i64 %idxprom, !dbg !43
  %51 = load i8*, i8** %arrayidx2, align 8, !dbg !43
  %call3 = call i32 @atoi(i8* %51), !dbg !45
  store i32 %call3, i32* %value, align 4, !dbg !42
  %52 = load i32, i32* %value, align 4, !dbg !46
  %53 = load i32, i32* %max, align 4, !dbg !48
  %cmp4 = icmp sgt i32 %52, %53, !dbg !49
  %54 = select i1 %cmp4, i32 -671302207, i32 1164925524
  store i32 %54, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %55 = load i32, i32* %value, align 4, !dbg !50
  store i32 %55, i32* %max, align 4, !dbg !52
  %56 = load i32, i32* %i, align 4, !dbg !53
  store i32 %56, i32* %index, align 4, !dbg !54
  store i32 1164925524, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  store i32 -1608714003, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %57 = load i32, i32* %i, align 4, !dbg !55
  %58 = add i32 %57, 319772452
  %59 = add i32 %58, 1
  %60 = sub i32 %59, 319772452
  %inc = add nsw i32 %57, 1, !dbg !55
  store i32 %60, i32* %i, align 4, !dbg !55
  store i32 838794002, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %61 = load i32, i32* %index, align 4, !dbg !56
  store i32 %61, i32* @result, align 4, !dbg !57
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !58
  store i32 0, i32* %retval, align 4, !dbg !59
  store i32 236777127, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %62 = load i32, i32* %retval, align 4, !dbg !60
  ret i32 %62, !dbg !60

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 1648603089, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %for.end, %for.inc, %if.end6, %if.then5, %for.body, %for.cond, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/index_largest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/index_largest.c", directory: "/CC-Artifact")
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
!31 = !DILocalVariable(name: "index", scope: !12, file: !6, line: 28, type: !7)
!32 = !DILocation(line: 28, column: 9, scope: !12)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 30, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 5)
!35 = !DILocation(line: 30, column: 14, scope: !34)
!36 = !DILocation(line: 30, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 30, column: 5)
!38 = !DILocation(line: 30, column: 25, scope: !37)
!39 = !DILocation(line: 30, column: 23, scope: !37)
!40 = !DILocalVariable(name: "value", scope: !41, file: !6, line: 31, type: !7)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 30, column: 36)
!42 = !DILocation(line: 31, column: 13, scope: !41)
!43 = !DILocation(line: 31, column: 26, scope: !41)
!44 = !DILocation(line: 31, column: 31, scope: !41)
!45 = !DILocation(line: 31, column: 21, scope: !41)
!46 = !DILocation(line: 32, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !41, file: !6, line: 32, column: 13)
!48 = !DILocation(line: 32, column: 21, scope: !47)
!49 = !DILocation(line: 32, column: 19, scope: !47)
!50 = !DILocation(line: 33, column: 19, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !6, line: 32, column: 26)
!52 = !DILocation(line: 33, column: 17, scope: !51)
!53 = !DILocation(line: 34, column: 21, scope: !51)
!54 = !DILocation(line: 34, column: 19, scope: !51)
!55 = !DILocation(line: 30, column: 31, scope: !37)
!56 = !DILocation(line: 39, column: 14, scope: !12)
!57 = !DILocation(line: 39, column: 12, scope: !12)
!58 = !DILocation(line: 41, column: 5, scope: !12)
!59 = !DILocation(line: 43, column: 5, scope: !12)
!60 = !DILocation(line: 44, column: 1, scope: !12)

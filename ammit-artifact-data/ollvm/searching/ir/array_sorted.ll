; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c"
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
  %is_sorted = alloca i32, align 4
  %i = alloca i32, align 4
  %prev = alloca i32, align 4
  %curr = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1420902145, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar13 = load i32, i32* %switchVar
  switch i32 %switchVar13, label %switchDefault [
    i32 -1420902145, label %first
    i32 1181957358, label %if.then
    i32 2067837940, label %if.end
    i32 -1784893507, label %for.cond
    i32 -1398460107, label %for.body
    i32 -708277908, label %if.then6
    i32 589531540, label %originalBB
    i32 906395571, label %originalBBpart2
    i32 1187602364, label %if.end7
    i32 1659462797, label %for.inc
    i32 -1064509820, label %for.end
    i32 -1843074820, label %originalBB9
    i32 1222969045, label %originalBBpart211
    i32 223560681, label %return
    i32 1032524355, label %originalBBalteredBB
    i32 1260862281, label %originalBB9alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1181957358, i32 2067837940
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 223560681, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %is_sorted, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 1, i32* %is_sorted, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %i, align 4, !dbg !31
  store i32 -1784893507, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !32
  %3 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %2, %3, !dbg !35
  %4 = select i1 %cmp1, i32 -1398460107, i32 -1064509820
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !36, metadata !DIExpression()), !dbg !38
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %6 = load i32, i32* %i, align 4, !dbg !40
  %7 = sub i32 0, 1
  %8 = add i32 %6, %7
  %sub = sub nsw i32 %6, 1, !dbg !41
  %idxprom = sext i32 %8 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !39
  %9 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %9), !dbg !42
  store i32 %call, i32* %prev, align 4, !dbg !38
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !43, metadata !DIExpression()), !dbg !44
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %11 = load i32, i32* %i, align 4, !dbg !46
  %idxprom2 = sext i32 %11 to i64, !dbg !45
  %arrayidx3 = getelementptr inbounds i8*, i8** %10, i64 %idxprom2, !dbg !45
  %12 = load i8*, i8** %arrayidx3, align 8, !dbg !45
  %call4 = call i32 @atoi(i8* %12), !dbg !47
  store i32 %call4, i32* %curr, align 4, !dbg !44
  %13 = load i32, i32* %curr, align 4, !dbg !48
  %14 = load i32, i32* %prev, align 4, !dbg !50
  %cmp5 = icmp slt i32 %13, %14, !dbg !51
  %15 = select i1 %cmp5, i32 -708277908, i32 1187602364
  store i32 %15, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = add i32 %16, -969055030
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, -969055030
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = xor i1 %24, true
  %27 = xor i1 %25, true
  %28 = xor i1 false, true
  %29 = and i1 %26, false
  %30 = and i1 %24, %28
  %31 = and i1 %27, false
  %32 = and i1 %25, %28
  %33 = or i1 %29, %30
  %34 = or i1 %31, %32
  %35 = xor i1 %33, %34
  %36 = or i1 %26, %27
  %37 = xor i1 %36, true
  %38 = or i1 false, %28
  %39 = and i1 %37, %38
  %40 = or i1 %35, %39
  %41 = or i1 %24, %25
  %42 = select i1 %40, i32 589531540, i32 1032524355
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %is_sorted, align 4, !dbg !52
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 0, 1
  %46 = add i32 %43, %45
  %47 = sub i32 %43, 1
  %48 = mul i32 %43, %46
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %44, 10
  %52 = and i1 %50, %51
  %53 = xor i1 %50, %51
  %54 = or i1 %52, %53
  %55 = or i1 %50, %51
  %56 = select i1 %54, i32 906395571, i32 1032524355
  store i32 %56, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1064509820, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  store i32 1659462797, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %57 = load i32, i32* %i, align 4, !dbg !54
  %58 = add i32 %57, -1802009267
  %59 = add i32 %58, 1
  %60 = sub i32 %59, -1802009267
  %inc = add nsw i32 %57, 1, !dbg !54
  store i32 %60, i32* %i, align 4, !dbg !54
  store i32 -1784893507, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
  %63 = sub i32 0, 1
  %64 = add i32 %61, %63
  %65 = sub i32 %61, 1
  %66 = mul i32 %61, %64
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %62, 10
  %70 = xor i1 %68, true
  %71 = xor i1 %69, true
  %72 = xor i1 false, true
  %73 = and i1 %70, false
  %74 = and i1 %68, %72
  %75 = and i1 %71, false
  %76 = and i1 %69, %72
  %77 = or i1 %73, %74
  %78 = or i1 %75, %76
  %79 = xor i1 %77, %78
  %80 = or i1 %70, %71
  %81 = xor i1 %80, true
  %82 = or i1 false, %72
  %83 = and i1 %81, %82
  %84 = or i1 %79, %83
  %85 = or i1 %68, %69
  %86 = select i1 %84, i32 -1843074820, i32 1260862281
  store i32 %86, i32* %switchVar
  br label %loopEnd

originalBB9:                                      ; preds = %loopEntry
  %87 = load i32, i32* %is_sorted, align 4, !dbg !55
  store i32 %87, i32* @result, align 4, !dbg !56
  %call8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !57
  store i32 0, i32* %retval, align 4, !dbg !58
  %88 = load i32, i32* @x
  %89 = load i32, i32* @y
  %90 = sub i32 0, 1
  %91 = add i32 %88, %90
  %92 = sub i32 %88, 1
  %93 = mul i32 %88, %91
  %94 = urem i32 %93, 2
  %95 = icmp eq i32 %94, 0
  %96 = icmp slt i32 %89, 10
  %97 = xor i1 %95, true
  %98 = xor i1 %96, true
  %99 = xor i1 false, true
  %100 = and i1 %97, false
  %101 = and i1 %95, %99
  %102 = and i1 %98, false
  %103 = and i1 %96, %99
  %104 = or i1 %100, %101
  %105 = or i1 %102, %103
  %106 = xor i1 %104, %105
  %107 = or i1 %97, %98
  %108 = xor i1 %107, true
  %109 = or i1 false, %99
  %110 = and i1 %108, %109
  %111 = or i1 %106, %110
  %112 = or i1 %95, %96
  %113 = select i1 %111, i32 1222969045, i32 1260862281
  store i32 %113, i32* %switchVar
  br label %loopEnd

originalBBpart211:                                ; preds = %loopEntry
  store i32 223560681, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %114 = load i32, i32* %retval, align 4, !dbg !59
  ret i32 %114, !dbg !59

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %is_sorted, align 4, !dbg !52
  store i32 589531540, i32* %switchVar
  br label %loopEnd

originalBB9alteredBB:                             ; preds = %loopEntry
  %115 = load i32, i32* %is_sorted, align 4, !dbg !55
  store i32 %115, i32* @result, align 4, !dbg !56
  %call8alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !57
  store i32 0, i32* %retval, align 4, !dbg !58
  store i32 -1843074820, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB9alteredBB, %originalBBalteredBB, %originalBBpart211, %originalBB9, %for.end, %for.inc, %if.end7, %originalBBpart2, %originalBB, %if.then6, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_sorted.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "is_sorted", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 33, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!31 = !DILocation(line: 33, column: 14, scope: !30)
!32 = !DILocation(line: 33, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 25, scope: !33)
!35 = !DILocation(line: 33, column: 23, scope: !33)
!36 = !DILocalVariable(name: "prev", scope: !37, file: !6, line: 34, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 36)
!38 = !DILocation(line: 34, column: 13, scope: !37)
!39 = !DILocation(line: 34, column: 25, scope: !37)
!40 = !DILocation(line: 34, column: 30, scope: !37)
!41 = !DILocation(line: 34, column: 32, scope: !37)
!42 = !DILocation(line: 34, column: 20, scope: !37)
!43 = !DILocalVariable(name: "curr", scope: !37, file: !6, line: 35, type: !7)
!44 = !DILocation(line: 35, column: 13, scope: !37)
!45 = !DILocation(line: 35, column: 25, scope: !37)
!46 = !DILocation(line: 35, column: 30, scope: !37)
!47 = !DILocation(line: 35, column: 20, scope: !37)
!48 = !DILocation(line: 36, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !37, file: !6, line: 36, column: 13)
!50 = !DILocation(line: 36, column: 20, scope: !49)
!51 = !DILocation(line: 36, column: 18, scope: !49)
!52 = !DILocation(line: 37, column: 23, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 36, column: 26)
!54 = !DILocation(line: 33, column: 31, scope: !33)
!55 = !DILocation(line: 43, column: 14, scope: !12)
!56 = !DILocation(line: 43, column: 12, scope: !12)
!57 = !DILocation(line: 45, column: 5, scope: !12)
!58 = !DILocation(line: 47, column: 5, scope: !12)
!59 = !DILocation(line: 48, column: 1, scope: !12)

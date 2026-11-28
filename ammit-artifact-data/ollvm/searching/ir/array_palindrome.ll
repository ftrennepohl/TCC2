; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp5.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %is_palindrome = alloca i32, align 4
  %lval = alloca i32, align 4
  %rval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -715173216, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar17 = load i32, i32* %switchVar
  switch i32 %switchVar17, label %switchDefault [
    i32 -715173216, label %first
    i32 -2127103373, label %if.then
    i32 205507930, label %originalBB
    i32 -1620208735, label %originalBBpart2
    i32 -1381591762, label %if.end
    i32 1358847985, label %originalBB9
    i32 -904064776, label %originalBBpart211
    i32 -1407362579, label %while.cond
    i32 -491942386, label %while.body
    i32 1538006559, label %originalBB13
    i32 -2097186520, label %originalBBpart215
    i32 22753492, label %if.then6
    i32 -282857306, label %if.end7
    i32 1010428384, label %while.end
    i32 1588855141, label %return
    i32 -1924143253, label %originalBBalteredBB
    i32 1939300846, label %originalBB9alteredBB
    i32 1028660124, label %originalBB13alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -2127103373, i32 -1381591762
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
  %15 = select i1 %13, i32 205507930, i32 -1924143253
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = sub i32 %16, -1143208927
  %19 = sub i32 %18, 1
  %20 = add i32 %19, -1143208927
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = and i1 %24, %25
  %27 = xor i1 %24, %25
  %28 = or i1 %26, %27
  %29 = or i1 %24, %25
  %30 = select i1 %28, i32 -1620208735, i32 -1924143253
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1588855141, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %left, metadata !27, metadata !DIExpression()), !dbg !28
  %31 = load i32, i32* @x
  %32 = load i32, i32* @y
  %33 = sub i32 %31, 624223918
  %34 = sub i32 %33, 1
  %35 = add i32 %34, 624223918
  %36 = sub i32 %31, 1
  %37 = mul i32 %31, %35
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %32, 10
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
  %57 = select i1 %55, i32 1358847985, i32 1939300846
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB9:                                      ; preds = %loopEntry
  store i32 1, i32* %left, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %right, metadata !29, metadata !DIExpression()), !dbg !30
  %58 = load i32, i32* %argc.addr, align 4, !dbg !31
  %59 = sub i32 0, 1
  %60 = add i32 %58, %59
  %sub = sub nsw i32 %58, 1, !dbg !32
  store i32 %60, i32* %right, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %is_palindrome, metadata !33, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %is_palindrome, align 4, !dbg !34
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
  %63 = add i32 %61, 324169272
  %64 = sub i32 %63, 1
  %65 = sub i32 %64, 324169272
  %66 = sub i32 %61, 1
  %67 = mul i32 %61, %65
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %62, 10
  %71 = xor i1 %69, true
  %72 = xor i1 %70, true
  %73 = xor i1 false, true
  %74 = and i1 %71, false
  %75 = and i1 %69, %73
  %76 = and i1 %72, false
  %77 = and i1 %70, %73
  %78 = or i1 %74, %75
  %79 = or i1 %76, %77
  %80 = xor i1 %78, %79
  %81 = or i1 %71, %72
  %82 = xor i1 %81, true
  %83 = or i1 false, %73
  %84 = and i1 %82, %83
  %85 = or i1 %80, %84
  %86 = or i1 %69, %70
  %87 = select i1 %85, i32 -904064776, i32 1939300846
  store i32 %87, i32* %switchVar
  br label %loopEnd

originalBBpart211:                                ; preds = %loopEntry
  store i32 -1407362579, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %88 = load i32, i32* %left, align 4, !dbg !35
  %89 = load i32, i32* %right, align 4, !dbg !36
  %cmp1 = icmp slt i32 %88, %89, !dbg !37
  %90 = select i1 %cmp1, i32 -491942386, i32 1010428384
  store i32 %90, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %lval, metadata !38, metadata !DIExpression()), !dbg !40
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = sub i32 0, 1
  %94 = add i32 %91, %93
  %95 = sub i32 %91, 1
  %96 = mul i32 %91, %94
  %97 = urem i32 %96, 2
  %98 = icmp eq i32 %97, 0
  %99 = icmp slt i32 %92, 10
  %100 = and i1 %98, %99
  %101 = xor i1 %98, %99
  %102 = or i1 %100, %101
  %103 = or i1 %98, %99
  %104 = select i1 %102, i32 1538006559, i32 1028660124
  store i32 %104, i32* %switchVar
  br label %loopEnd

originalBB13:                                     ; preds = %loopEntry
  %105 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %106 = load i32, i32* %left, align 4, !dbg !42
  %idxprom = sext i32 %106 to i64, !dbg !41
  %arrayidx = getelementptr inbounds i8*, i8** %105, i64 %idxprom, !dbg !41
  %107 = load i8*, i8** %arrayidx, align 8, !dbg !41
  %call = call i32 @atoi(i8* %107), !dbg !43
  store i32 %call, i32* %lval, align 4, !dbg !40
  call void @llvm.dbg.declare(metadata i32* %rval, metadata !44, metadata !DIExpression()), !dbg !45
  %108 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %109 = load i32, i32* %right, align 4, !dbg !47
  %idxprom2 = sext i32 %109 to i64, !dbg !46
  %arrayidx3 = getelementptr inbounds i8*, i8** %108, i64 %idxprom2, !dbg !46
  %110 = load i8*, i8** %arrayidx3, align 8, !dbg !46
  %call4 = call i32 @atoi(i8* %110), !dbg !48
  store i32 %call4, i32* %rval, align 4, !dbg !45
  %111 = load i32, i32* %lval, align 4, !dbg !49
  %112 = load i32, i32* %rval, align 4, !dbg !51
  %cmp5 = icmp ne i32 %111, %112, !dbg !52
  store i1 %cmp5, i1* %cmp5.reg2mem
  %113 = load i32, i32* @x
  %114 = load i32, i32* @y
  %115 = sub i32 %113, 1129980655
  %116 = sub i32 %115, 1
  %117 = add i32 %116, 1129980655
  %118 = sub i32 %113, 1
  %119 = mul i32 %113, %117
  %120 = urem i32 %119, 2
  %121 = icmp eq i32 %120, 0
  %122 = icmp slt i32 %114, 10
  %123 = and i1 %121, %122
  %124 = xor i1 %121, %122
  %125 = or i1 %123, %124
  %126 = or i1 %121, %122
  %127 = select i1 %125, i32 -2097186520, i32 1028660124
  store i32 %127, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  %cmp5.reload = load volatile i1, i1* %cmp5.reg2mem
  %128 = select i1 %cmp5.reload, i32 22753492, i32 -282857306
  store i32 %128, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  store i32 0, i32* %is_palindrome, align 4, !dbg !53
  store i32 1010428384, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  %129 = load i32, i32* %left, align 4, !dbg !55
  %130 = add i32 %129, 1371503310
  %131 = add i32 %130, 1
  %132 = sub i32 %131, 1371503310
  %inc = add nsw i32 %129, 1, !dbg !55
  store i32 %132, i32* %left, align 4, !dbg !55
  %133 = load i32, i32* %right, align 4, !dbg !56
  %134 = sub i32 %133, -2085555237
  %135 = add i32 %134, -1
  %136 = add i32 %135, -2085555237
  %dec = add nsw i32 %133, -1, !dbg !56
  store i32 %136, i32* %right, align 4, !dbg !56
  store i32 -1407362579, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %137 = load i32, i32* %is_palindrome, align 4, !dbg !57
  store i32 %137, i32* @result, align 4, !dbg !58
  %call8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !59
  store i32 0, i32* %retval, align 4, !dbg !60
  store i32 1588855141, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %138 = load i32, i32* %retval, align 4, !dbg !61
  ret i32 %138, !dbg !61

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 205507930, i32* %switchVar
  br label %loopEnd

originalBB9alteredBB:                             ; preds = %loopEntry
  store i32 1, i32* %left, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !62, metadata !DIExpression()), !dbg !30
  %139 = load i32, i32* %argc.addr, align 4, !dbg !31
  %140 = sub i32 0, %139
  %141 = add i32 0, %140
  %_ = sub i32 0, %139
  %142 = sub i32 %141, 1255718729
  %143 = add i32 %142, 1
  %144 = add i32 %143, 1255718729
  %gen = add i32 %141, 1
  %145 = add i32 %139, 1816677003
  %146 = sub i32 %145, 1
  %147 = sub i32 %146, 1816677003
  %subalteredBB = sub nsw i32 %139, 1, !dbg !32
  store i32 %147, i32* %right, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata !4, metadata !68, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %is_palindrome, align 4, !dbg !34
  store i32 1358847985, i32* %switchVar
  br label %loopEnd

originalBB13alteredBB:                            ; preds = %loopEntry
  %148 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %149 = load i32, i32* %left, align 4, !dbg !42
  %idxpromalteredBB = sext i32 %149 to i64, !dbg !41
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %148, i64 %idxpromalteredBB, !dbg !41
  %150 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !41
  %callalteredBB = call i32 @atoi(i8* %150), !dbg !43
  store i32 %callalteredBB, i32* %lval, align 4, !dbg !40
  call void @llvm.dbg.declare(metadata !4, metadata !69, metadata !DIExpression()), !dbg !45
  %151 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %152 = load i32, i32* %right, align 4, !dbg !47
  %idxprom2alteredBB = sext i32 %152 to i64, !dbg !46
  %arrayidx3alteredBB = getelementptr inbounds i8*, i8** %151, i64 %idxprom2alteredBB, !dbg !46
  %153 = load i8*, i8** %arrayidx3alteredBB, align 8, !dbg !46
  %call4alteredBB = call i32 @atoi(i8* %153), !dbg !48
  store i32 %call4alteredBB, i32* %rval, align 4, !dbg !45
  %154 = load i32, i32* %lval, align 4, !dbg !49
  %155 = load i32, i32* %rval, align 4, !dbg !51
  %cmp5alteredBB = icmp ne i32 %154, %155, !dbg !52
  store i32 1538006559, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB13alteredBB, %originalBB9alteredBB, %originalBBalteredBB, %while.end, %if.end7, %if.then6, %originalBBpart215, %originalBB13, %while.body, %while.cond, %originalBBpart211, %originalBB9, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_palindrome.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 29, type: !7)
!19 = !DILocation(line: 29, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 29, type: !15)
!21 = !DILocation(line: 29, column: 26, scope: !12)
!22 = !DILocation(line: 30, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!24 = !DILocation(line: 30, column: 14, scope: !23)
!25 = !DILocation(line: 31, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 30, column: 20)
!27 = !DILocalVariable(name: "left", scope: !12, file: !6, line: 34, type: !7)
!28 = !DILocation(line: 34, column: 9, scope: !12)
!29 = !DILocalVariable(name: "right", scope: !12, file: !6, line: 35, type: !7)
!30 = !DILocation(line: 35, column: 9, scope: !12)
!31 = !DILocation(line: 35, column: 17, scope: !12)
!32 = !DILocation(line: 35, column: 22, scope: !12)
!33 = !DILocalVariable(name: "is_palindrome", scope: !12, file: !6, line: 36, type: !7)
!34 = !DILocation(line: 36, column: 9, scope: !12)
!35 = !DILocation(line: 38, column: 12, scope: !12)
!36 = !DILocation(line: 38, column: 19, scope: !12)
!37 = !DILocation(line: 38, column: 17, scope: !12)
!38 = !DILocalVariable(name: "lval", scope: !39, file: !6, line: 39, type: !7)
!39 = distinct !DILexicalBlock(scope: !12, file: !6, line: 38, column: 26)
!40 = !DILocation(line: 39, column: 13, scope: !39)
!41 = !DILocation(line: 39, column: 25, scope: !39)
!42 = !DILocation(line: 39, column: 30, scope: !39)
!43 = !DILocation(line: 39, column: 20, scope: !39)
!44 = !DILocalVariable(name: "rval", scope: !39, file: !6, line: 40, type: !7)
!45 = !DILocation(line: 40, column: 13, scope: !39)
!46 = !DILocation(line: 40, column: 25, scope: !39)
!47 = !DILocation(line: 40, column: 30, scope: !39)
!48 = !DILocation(line: 40, column: 20, scope: !39)
!49 = !DILocation(line: 41, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !39, file: !6, line: 41, column: 13)
!51 = !DILocation(line: 41, column: 21, scope: !50)
!52 = !DILocation(line: 41, column: 18, scope: !50)
!53 = !DILocation(line: 42, column: 27, scope: !54)
!54 = distinct !DILexicalBlock(scope: !50, file: !6, line: 41, column: 27)
!55 = !DILocation(line: 45, column: 13, scope: !39)
!56 = !DILocation(line: 46, column: 14, scope: !39)
!57 = !DILocation(line: 50, column: 14, scope: !12)
!58 = !DILocation(line: 50, column: 12, scope: !12)
!59 = !DILocation(line: 52, column: 5, scope: !12)
!60 = !DILocation(line: 54, column: 5, scope: !12)
!61 = !DILocation(line: 55, column: 1, scope: !12)
!62 = !DILocalVariable(name: "right", scope: !63, file: !6, line: 35, type: !7)
!63 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !64, retainedNodes: !4)
!64 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !65, splitDebugInlining: false, nameTableKind: None)
!65 = !{!66}
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "result", scope: !64, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!68 = !DILocalVariable(name: "is_palindrome", scope: !63, file: !6, line: 36, type: !7)
!69 = !DILocalVariable(name: "rval", scope: !70, file: !6, line: 40, type: !7)
!70 = distinct !DILexicalBlock(scope: !71, file: !6, line: 38, column: 26)
!71 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !72, retainedNodes: !4)
!72 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !73, splitDebugInlining: false, nameTableKind: None)
!73 = !{!74}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "result", scope: !72, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)

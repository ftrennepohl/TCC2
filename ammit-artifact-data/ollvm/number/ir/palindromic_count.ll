; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_palindromic(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %original = alloca i32, align 4
  %reversed = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 2008621846, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar3 = load i32, i32* %switchVar
  switch i32 %switchVar3, label %switchDefault [
    i32 2008621846, label %first
    i32 -313887513, label %if.then
    i32 1327021548, label %if.end
    i32 498826427, label %while.cond
    i32 -1907032029, label %while.body
    i32 -414287344, label %while.end
    i32 1707023588, label %originalBB
    i32 -1570869000, label %originalBBpart2
    i32 -1043757295, label %return
    i32 1759401792, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 -313887513, i32 1327021548
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 -1043757295, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %original, metadata !22, metadata !DIExpression()), !dbg !23
  %2 = load i32, i32* %n.addr, align 4, !dbg !24
  store i32 %2, i32* %original, align 4, !dbg !23
  call void @llvm.dbg.declare(metadata i32* %reversed, metadata !25, metadata !DIExpression()), !dbg !26
  store i32 0, i32* %reversed, align 4, !dbg !26
  store i32 498826427, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %3 = load i32, i32* %n.addr, align 4, !dbg !27
  %cmp1 = icmp sgt i32 %3, 0, !dbg !28
  %4 = select i1 %cmp1, i32 -1907032029, i32 -414287344
  store i32 %4, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !29, metadata !DIExpression()), !dbg !31
  %5 = load i32, i32* %n.addr, align 4, !dbg !32
  %rem = srem i32 %5, 10, !dbg !33
  store i32 %rem, i32* %digit, align 4, !dbg !31
  %6 = load i32, i32* %reversed, align 4, !dbg !34
  %mul = mul nsw i32 %6, 10, !dbg !35
  %7 = load i32, i32* %digit, align 4, !dbg !36
  %8 = sub i32 0, %7
  %9 = sub i32 %mul, %8
  %add = add nsw i32 %mul, %7, !dbg !37
  store i32 %9, i32* %reversed, align 4, !dbg !38
  %10 = load i32, i32* %n.addr, align 4, !dbg !39
  %div = sdiv i32 %10, 10, !dbg !40
  store i32 %div, i32* %n.addr, align 4, !dbg !41
  store i32 498826427, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %11 = load i32, i32* @x
  %12 = load i32, i32* @y
  %13 = sub i32 0, 1
  %14 = add i32 %11, %13
  %15 = sub i32 %11, 1
  %16 = mul i32 %11, %14
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %12, 10
  %20 = and i1 %18, %19
  %21 = xor i1 %18, %19
  %22 = or i1 %20, %21
  %23 = or i1 %18, %19
  %24 = select i1 %22, i32 1707023588, i32 1759401792
  store i32 %24, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %25 = load i32, i32* %original, align 4, !dbg !42
  %26 = load i32, i32* %reversed, align 4, !dbg !43
  %cmp2 = icmp eq i32 %25, %26, !dbg !44
  %conv = zext i1 %cmp2 to i32, !dbg !44
  store i32 %conv, i32* %retval, align 4, !dbg !45
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = sub i32 0, 1
  %30 = add i32 %27, %29
  %31 = sub i32 %27, 1
  %32 = mul i32 %27, %30
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %28, 10
  %36 = and i1 %34, %35
  %37 = xor i1 %34, %35
  %38 = or i1 %36, %37
  %39 = or i1 %34, %35
  %40 = select i1 %38, i32 -1570869000, i32 1759401792
  store i32 %40, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1043757295, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %41 = load i32, i32* %retval, align 4, !dbg !46
  ret i32 %41, !dbg !46

originalBBalteredBB:                              ; preds = %loopEntry
  %42 = load i32, i32* %original, align 4, !dbg !42
  %43 = load i32, i32* %reversed, align 4, !dbg !43
  %cmp2alteredBB = icmp eq i32 %42, %43, !dbg !44
  %convalteredBB = zext i1 %cmp2alteredBB to i32, !dbg !44
  store i32 %convalteredBB, i32* %retval, align 4, !dbg !45
  store i32 1707023588, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBBpart2, %originalBB, %while.end, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !47 {
entry:
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %palindromic_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !53, metadata !DIExpression()), !dbg !54
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !55, metadata !DIExpression()), !dbg !56
  %0 = load i32, i32* %argc.addr, align 4, !dbg !57
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1250344320, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar22 = load i32, i32* %switchVar
  switch i32 %switchVar22, label %switchDefault [
    i32 -1250344320, label %first
    i32 1597981072, label %if.then
    i32 -2019655832, label %if.end
    i32 499708195, label %for.cond
    i32 -866555887, label %originalBB
    i32 -1738273930, label %originalBBpart2
    i32 872677726, label %for.body
    i32 -638503266, label %if.then3
    i32 -646747404, label %originalBB7
    i32 -719181840, label %originalBBpart220
    i32 -201792892, label %if.end4
    i32 1600309087, label %for.inc
    i32 -877437903, label %for.end
    i32 -168952229, label %return
    i32 1258071244, label %originalBBalteredBB
    i32 92984404, label %originalBB7alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !59
  %1 = select i1 %cmp, i32 1597981072, i32 -2019655832
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !60
  store i32 -168952229, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %palindromic_count, metadata !62, metadata !DIExpression()), !dbg !63
  store i32 0, i32* %palindromic_count, align 4, !dbg !63
  call void @llvm.dbg.declare(metadata i32* %i, metadata !64, metadata !DIExpression()), !dbg !66
  store i32 1, i32* %i, align 4, !dbg !66
  store i32 499708195, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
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
  %15 = select i1 %13, i32 -866555887, i32 1258071244
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %16 = load i32, i32* %i, align 4, !dbg !67
  %17 = load i32, i32* %argc.addr, align 4, !dbg !69
  %cmp1 = icmp slt i32 %16, %17, !dbg !70
  store i1 %cmp1, i1* %cmp1.reg2mem
  %18 = load i32, i32* @x.1
  %19 = load i32, i32* @y.2
  %20 = sub i32 0, 1
  %21 = add i32 %18, %20
  %22 = sub i32 %18, 1
  %23 = mul i32 %18, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %19, 10
  %27 = and i1 %25, %26
  %28 = xor i1 %25, %26
  %29 = or i1 %27, %28
  %30 = or i1 %25, %26
  %31 = select i1 %29, i32 -1738273930, i32 1258071244
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %32 = select i1 %cmp1.reload, i32 872677726, i32 -877437903
  store i32 %32, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !71, metadata !DIExpression()), !dbg !73
  %33 = load i8**, i8*** %argv.addr, align 8, !dbg !74
  %34 = load i32, i32* %i, align 4, !dbg !75
  %idxprom = sext i32 %34 to i64, !dbg !74
  %arrayidx = getelementptr inbounds i8*, i8** %33, i64 %idxprom, !dbg !74
  %35 = load i8*, i8** %arrayidx, align 8, !dbg !74
  %call = call i32 @atoi(i8* %35), !dbg !76
  store i32 %call, i32* %value, align 4, !dbg !73
  %36 = load i32, i32* %value, align 4, !dbg !77
  %call2 = call i32 @is_palindromic(i32 %36), !dbg !79
  %tobool = icmp ne i32 %call2, 0, !dbg !79
  %37 = select i1 %tobool, i32 -638503266, i32 -201792892
  store i32 %37, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %38 = load i32, i32* @x.1
  %39 = load i32, i32* @y.2
  %40 = sub i32 %38, 751689933
  %41 = sub i32 %40, 1
  %42 = add i32 %41, 751689933
  %43 = sub i32 %38, 1
  %44 = mul i32 %38, %42
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %39, 10
  %48 = and i1 %46, %47
  %49 = xor i1 %46, %47
  %50 = or i1 %48, %49
  %51 = or i1 %46, %47
  %52 = select i1 %50, i32 -646747404, i32 92984404
  store i32 %52, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %53 = load i32, i32* %palindromic_count, align 4, !dbg !80
  %54 = sub i32 0, %53
  %55 = sub i32 0, 1
  %56 = add i32 %54, %55
  %57 = sub i32 0, %56
  %inc = add nsw i32 %53, 1, !dbg !80
  store i32 %57, i32* %palindromic_count, align 4, !dbg !80
  %58 = load i32, i32* @x.1
  %59 = load i32, i32* @y.2
  %60 = sub i32 %58, -1251970937
  %61 = sub i32 %60, 1
  %62 = add i32 %61, -1251970937
  %63 = sub i32 %58, 1
  %64 = mul i32 %58, %62
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %59, 10
  %68 = and i1 %66, %67
  %69 = xor i1 %66, %67
  %70 = or i1 %68, %69
  %71 = or i1 %66, %67
  %72 = select i1 %70, i32 -719181840, i32 92984404
  store i32 %72, i32* %switchVar
  br label %loopEnd

originalBBpart220:                                ; preds = %loopEntry
  store i32 -201792892, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 1600309087, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %73 = load i32, i32* %i, align 4, !dbg !82
  %74 = sub i32 0, 1
  %75 = sub i32 %73, %74
  %inc5 = add nsw i32 %73, 1, !dbg !82
  store i32 %75, i32* %i, align 4, !dbg !82
  store i32 499708195, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %76 = load i32, i32* %palindromic_count, align 4, !dbg !83
  store i32 %76, i32* @result, align 4, !dbg !84
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !85
  store i32 0, i32* %retval, align 4, !dbg !86
  store i32 -168952229, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %77 = load i32, i32* %retval, align 4, !dbg !87
  ret i32 %77, !dbg !87

originalBBalteredBB:                              ; preds = %loopEntry
  %78 = load i32, i32* %i, align 4, !dbg !67
  %79 = load i32, i32* %argc.addr, align 4, !dbg !69
  %cmp1alteredBB = icmp slt i32 %78, %79, !dbg !70
  store i32 -866555887, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %80 = load i32, i32* %palindromic_count, align 4, !dbg !80
  %_ = shl i32 %80, 1
  %81 = sub i32 %80, -912614281
  %82 = sub i32 %81, 1
  %83 = add i32 %82, -912614281
  %_8 = sub i32 %80, 1
  %gen = mul i32 %83, 1
  %84 = sub i32 0, 2009062882
  %85 = sub i32 %84, %80
  %86 = add i32 %85, 2009062882
  %_9 = sub i32 0, %80
  %87 = sub i32 0, %86
  %88 = sub i32 0, 1
  %89 = add i32 %87, %88
  %90 = sub i32 0, %89
  %gen10 = add i32 %86, 1
  %91 = add i32 %80, -1003209449
  %92 = sub i32 %91, 1
  %93 = sub i32 %92, -1003209449
  %_11 = sub i32 %80, 1
  %gen12 = mul i32 %93, 1
  %94 = sub i32 0, %80
  %95 = add i32 0, %94
  %_13 = sub i32 0, %80
  %96 = sub i32 %95, -212244000
  %97 = add i32 %96, 1
  %98 = add i32 %97, -212244000
  %gen14 = add i32 %95, 1
  %99 = sub i32 0, 1
  %100 = add i32 %80, %99
  %_15 = sub i32 %80, 1
  %gen16 = mul i32 %100, 1
  %101 = sub i32 0, 1
  %102 = add i32 %80, %101
  %_17 = sub i32 %80, 1
  %gen18 = mul i32 %102, 1
  %103 = sub i32 %80, -1411928271
  %104 = add i32 %103, 1
  %105 = add i32 %104, -1411928271
  %incalteredBB = add nsw i32 %80, 1, !dbg !80
  store i32 %105, i32* %palindromic_count, align 4, !dbg !80
  store i32 -646747404, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB7alteredBB, %originalBBalteredBB, %for.end, %for.inc, %if.end4, %originalBBpart220, %originalBB7, %if.then3, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/palindromic_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_palindromic", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 24, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 28, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 16)
!22 = !DILocalVariable(name: "original", scope: !12, file: !6, line: 30, type: !7)
!23 = !DILocation(line: 30, column: 9, scope: !12)
!24 = !DILocation(line: 30, column: 20, scope: !12)
!25 = !DILocalVariable(name: "reversed", scope: !12, file: !6, line: 31, type: !7)
!26 = !DILocation(line: 31, column: 9, scope: !12)
!27 = !DILocation(line: 33, column: 12, scope: !12)
!28 = !DILocation(line: 33, column: 14, scope: !12)
!29 = !DILocalVariable(name: "digit", scope: !30, file: !6, line: 34, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 19)
!31 = !DILocation(line: 34, column: 13, scope: !30)
!32 = !DILocation(line: 34, column: 21, scope: !30)
!33 = !DILocation(line: 34, column: 23, scope: !30)
!34 = !DILocation(line: 35, column: 20, scope: !30)
!35 = !DILocation(line: 35, column: 29, scope: !30)
!36 = !DILocation(line: 35, column: 36, scope: !30)
!37 = !DILocation(line: 35, column: 34, scope: !30)
!38 = !DILocation(line: 35, column: 18, scope: !30)
!39 = !DILocation(line: 36, column: 13, scope: !30)
!40 = !DILocation(line: 36, column: 15, scope: !30)
!41 = !DILocation(line: 36, column: 11, scope: !30)
!42 = !DILocation(line: 39, column: 12, scope: !12)
!43 = !DILocation(line: 39, column: 24, scope: !12)
!44 = !DILocation(line: 39, column: 21, scope: !12)
!45 = !DILocation(line: 39, column: 5, scope: !12)
!46 = !DILocation(line: 40, column: 1, scope: !12)
!47 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !48, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!48 = !DISubroutineType(types: !49)
!49 = !{!7, !7, !50}
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!53 = !DILocalVariable(name: "argc", arg: 1, scope: !47, file: !6, line: 42, type: !7)
!54 = !DILocation(line: 42, column: 14, scope: !47)
!55 = !DILocalVariable(name: "argv", arg: 2, scope: !47, file: !6, line: 42, type: !50)
!56 = !DILocation(line: 42, column: 26, scope: !47)
!57 = !DILocation(line: 43, column: 9, scope: !58)
!58 = distinct !DILexicalBlock(scope: !47, file: !6, line: 43, column: 9)
!59 = !DILocation(line: 43, column: 14, scope: !58)
!60 = !DILocation(line: 44, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !58, file: !6, line: 43, column: 20)
!62 = !DILocalVariable(name: "palindromic_count", scope: !47, file: !6, line: 47, type: !7)
!63 = !DILocation(line: 47, column: 9, scope: !47)
!64 = !DILocalVariable(name: "i", scope: !65, file: !6, line: 49, type: !7)
!65 = distinct !DILexicalBlock(scope: !47, file: !6, line: 49, column: 5)
!66 = !DILocation(line: 49, column: 14, scope: !65)
!67 = !DILocation(line: 49, column: 21, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !6, line: 49, column: 5)
!69 = !DILocation(line: 49, column: 25, scope: !68)
!70 = !DILocation(line: 49, column: 23, scope: !68)
!71 = !DILocalVariable(name: "value", scope: !72, file: !6, line: 50, type: !7)
!72 = distinct !DILexicalBlock(scope: !68, file: !6, line: 49, column: 36)
!73 = !DILocation(line: 50, column: 13, scope: !72)
!74 = !DILocation(line: 50, column: 26, scope: !72)
!75 = !DILocation(line: 50, column: 31, scope: !72)
!76 = !DILocation(line: 50, column: 21, scope: !72)
!77 = !DILocation(line: 51, column: 28, scope: !78)
!78 = distinct !DILexicalBlock(scope: !72, file: !6, line: 51, column: 13)
!79 = !DILocation(line: 51, column: 13, scope: !78)
!80 = !DILocation(line: 52, column: 30, scope: !81)
!81 = distinct !DILexicalBlock(scope: !78, file: !6, line: 51, column: 36)
!82 = !DILocation(line: 49, column: 31, scope: !68)
!83 = !DILocation(line: 56, column: 14, scope: !47)
!84 = !DILocation(line: 56, column: 12, scope: !47)
!85 = !DILocation(line: 58, column: 5, scope: !47)
!86 = !DILocation(line: 60, column: 5, scope: !47)
!87 = !DILocation(line: 61, column: 1, scope: !47)

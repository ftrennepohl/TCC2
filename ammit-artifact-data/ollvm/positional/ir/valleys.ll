; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/valleys.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/valleys.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem44 = alloca i32
  %cmp.reg2mem = alloca i1
  %right.reg2mem = alloca i32*
  %current.reg2mem = alloca i32*
  %left.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %count.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem20 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, 1727776836
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 1727776836
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem20
  %switchVar = alloca i32
  store i32 536616436, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar19 = load i32, i32* %switchVar
  switch i32 %switchVar19, label %switchDefault [
    i32 536616436, label %first
    i32 895434017, label %originalBB
    i32 -1083120465, label %originalBBpart2
    i32 787930432, label %if.then
    i32 954532909, label %if.end
    i32 106728337, label %for.cond
    i32 2033364241, label %for.body
    i32 -470012293, label %land.lhs.true
    i32 -227453835, label %if.then11
    i32 -1839943242, label %if.end12
    i32 -1424143667, label %for.inc
    i32 -551084427, label %for.end
    i32 -583483467, label %return
    i32 -1592784988, label %originalBB15
    i32 812601774, label %originalBBpart217
    i32 1299375639, label %originalBBalteredBB
    i32 1444155319, label %originalBB15alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload21 = load volatile i1, i1* %.reg2mem20
  %10 = and i1 %.reload, %.reload21
  %11 = xor i1 %.reload, %.reload21
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload21
  %14 = select i1 %12, i32 895434017, i32 1299375639
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %count = alloca i32, align 4
  store i32* %count, i32** %count.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %left = alloca i32, align 4
  store i32* %left, i32** %left.reg2mem
  %current = alloca i32, align 4
  store i32* %current, i32** %current.reg2mem
  %right = alloca i32, align 4
  store i32* %right, i32** %right.reg2mem
  %retval.reload25 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload25, align 4
  %argc.addr.reload27 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload27, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload30 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload30, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload26 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload26, align 4, !dbg !22
  %cmp = icmp sle i32 %15, 3, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = sub i32 %16, 91935488
  %19 = sub i32 %18, 1
  %20 = add i32 %19, 91935488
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
  %42 = select i1 %40, i32 -1083120465, i32 1299375639
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 787930432, i32 954532909
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload24 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload24, align 4, !dbg !25
  store i32 -583483467, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !27, metadata !DIExpression()), !dbg !28
  %count.reload33 = load volatile i32*, i32** %count.reg2mem
  store i32 0, i32* %count.reload33, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %i.reload39 = load volatile i32*, i32** %i.reg2mem
  store i32 2, i32* %i.reload39, align 4, !dbg !31
  store i32 106728337, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload38 = load volatile i32*, i32** %i.reg2mem
  %44 = load i32, i32* %i.reload38, align 4, !dbg !32
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %45 = load i32, i32* %argc.addr.reload, align 4, !dbg !34
  %46 = add i32 %45, -311500192
  %47 = sub i32 %46, 1
  %48 = sub i32 %47, -311500192
  %sub = sub nsw i32 %45, 1, !dbg !35
  %cmp1 = icmp slt i32 %44, %48, !dbg !36
  %49 = select i1 %cmp1, i32 2033364241, i32 -551084427
  store i32 %49, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %left, metadata !37, metadata !DIExpression()), !dbg !39
  %argv.addr.reload29 = load volatile i8***, i8**** %argv.addr.reg2mem
  %50 = load i8**, i8*** %argv.addr.reload29, align 8, !dbg !40
  %i.reload37 = load volatile i32*, i32** %i.reg2mem
  %51 = load i32, i32* %i.reload37, align 4, !dbg !41
  %52 = sub i32 %51, 1642617877
  %53 = sub i32 %52, 1
  %54 = add i32 %53, 1642617877
  %sub2 = sub nsw i32 %51, 1, !dbg !42
  %idxprom = sext i32 %54 to i64, !dbg !40
  %arrayidx = getelementptr inbounds i8*, i8** %50, i64 %idxprom, !dbg !40
  %55 = load i8*, i8** %arrayidx, align 8, !dbg !40
  %call = call i32 @atoi(i8* %55), !dbg !43
  %left.reload40 = load volatile i32*, i32** %left.reg2mem
  store i32 %call, i32* %left.reload40, align 4, !dbg !39
  call void @llvm.dbg.declare(metadata i32* %current, metadata !44, metadata !DIExpression()), !dbg !45
  %argv.addr.reload28 = load volatile i8***, i8**** %argv.addr.reg2mem
  %56 = load i8**, i8*** %argv.addr.reload28, align 8, !dbg !46
  %i.reload36 = load volatile i32*, i32** %i.reg2mem
  %57 = load i32, i32* %i.reload36, align 4, !dbg !47
  %idxprom3 = sext i32 %57 to i64, !dbg !46
  %arrayidx4 = getelementptr inbounds i8*, i8** %56, i64 %idxprom3, !dbg !46
  %58 = load i8*, i8** %arrayidx4, align 8, !dbg !46
  %call5 = call i32 @atoi(i8* %58), !dbg !48
  %current.reload42 = load volatile i32*, i32** %current.reg2mem
  store i32 %call5, i32* %current.reload42, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %right, metadata !49, metadata !DIExpression()), !dbg !50
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %59 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !51
  %i.reload35 = load volatile i32*, i32** %i.reg2mem
  %60 = load i32, i32* %i.reload35, align 4, !dbg !52
  %61 = sub i32 %60, 400660692
  %62 = add i32 %61, 1
  %63 = add i32 %62, 400660692
  %add = add nsw i32 %60, 1, !dbg !53
  %idxprom6 = sext i32 %63 to i64, !dbg !51
  %arrayidx7 = getelementptr inbounds i8*, i8** %59, i64 %idxprom6, !dbg !51
  %64 = load i8*, i8** %arrayidx7, align 8, !dbg !51
  %call8 = call i32 @atoi(i8* %64), !dbg !54
  %right.reload43 = load volatile i32*, i32** %right.reg2mem
  store i32 %call8, i32* %right.reload43, align 4, !dbg !50
  %current.reload41 = load volatile i32*, i32** %current.reg2mem
  %65 = load i32, i32* %current.reload41, align 4, !dbg !55
  %left.reload = load volatile i32*, i32** %left.reg2mem
  %66 = load i32, i32* %left.reload, align 4, !dbg !57
  %cmp9 = icmp slt i32 %65, %66, !dbg !58
  %67 = select i1 %cmp9, i32 -470012293, i32 -1839943242
  store i32 %67, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %current.reload = load volatile i32*, i32** %current.reg2mem
  %68 = load i32, i32* %current.reload, align 4, !dbg !59
  %right.reload = load volatile i32*, i32** %right.reg2mem
  %69 = load i32, i32* %right.reload, align 4, !dbg !60
  %cmp10 = icmp slt i32 %68, %69, !dbg !61
  %70 = select i1 %cmp10, i32 -227453835, i32 -1839943242
  store i32 %70, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  %count.reload32 = load volatile i32*, i32** %count.reg2mem
  %71 = load i32, i32* %count.reload32, align 4, !dbg !62
  %72 = sub i32 0, 1
  %73 = sub i32 %71, %72
  %inc = add nsw i32 %71, 1, !dbg !62
  %count.reload31 = load volatile i32*, i32** %count.reg2mem
  store i32 %73, i32* %count.reload31, align 4, !dbg !62
  store i32 -1839943242, i32* %switchVar
  br label %loopEnd

if.end12:                                         ; preds = %loopEntry
  store i32 -1424143667, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload34 = load volatile i32*, i32** %i.reg2mem
  %74 = load i32, i32* %i.reload34, align 4, !dbg !64
  %75 = sub i32 0, 1
  %76 = sub i32 %74, %75
  %inc13 = add nsw i32 %74, 1, !dbg !64
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %76, i32* %i.reload, align 4, !dbg !64
  store i32 106728337, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %count.reload = load volatile i32*, i32** %count.reg2mem
  %77 = load i32, i32* %count.reload, align 4, !dbg !65
  store i32 %77, i32* @result, align 4, !dbg !66
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  %retval.reload23 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload23, align 4, !dbg !68
  store i32 -583483467, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %78 = load i32, i32* @x
  %79 = load i32, i32* @y
  %80 = sub i32 0, 1
  %81 = add i32 %78, %80
  %82 = sub i32 %78, 1
  %83 = mul i32 %78, %81
  %84 = urem i32 %83, 2
  %85 = icmp eq i32 %84, 0
  %86 = icmp slt i32 %79, 10
  %87 = xor i1 %85, true
  %88 = xor i1 %86, true
  %89 = xor i1 true, true
  %90 = and i1 %87, true
  %91 = and i1 %85, %89
  %92 = and i1 %88, true
  %93 = and i1 %86, %89
  %94 = or i1 %90, %91
  %95 = or i1 %92, %93
  %96 = xor i1 %94, %95
  %97 = or i1 %87, %88
  %98 = xor i1 %97, true
  %99 = or i1 true, %89
  %100 = and i1 %98, %99
  %101 = or i1 %96, %100
  %102 = or i1 %85, %86
  %103 = select i1 %101, i32 -1592784988, i32 1444155319
  store i32 %103, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %retval.reload22 = load volatile i32*, i32** %retval.reg2mem
  %104 = load i32, i32* %retval.reload22, align 4, !dbg !69
  store i32 %104, i32* %.reg2mem44
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = sub i32 0, 1
  %108 = add i32 %105, %107
  %109 = sub i32 %105, 1
  %110 = mul i32 %105, %108
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %106, 10
  %114 = xor i1 %112, true
  %115 = xor i1 %113, true
  %116 = xor i1 true, true
  %117 = and i1 %114, true
  %118 = and i1 %112, %116
  %119 = and i1 %115, true
  %120 = and i1 %113, %116
  %121 = or i1 %117, %118
  %122 = or i1 %119, %120
  %123 = xor i1 %121, %122
  %124 = or i1 %114, %115
  %125 = xor i1 %124, true
  %126 = or i1 true, %116
  %127 = and i1 %125, %126
  %128 = or i1 %123, %127
  %129 = or i1 %112, %113
  %130 = select i1 %128, i32 812601774, i32 1444155319
  store i32 %130, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  %.reload45 = load volatile i32, i32* %.reg2mem44
  ret i32 %.reload45, !dbg !69

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %leftalteredBB = alloca i32, align 4
  %currentalteredBB = alloca i32, align 4
  %rightalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !70, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !76, metadata !DIExpression()), !dbg !21
  %131 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %131, 3, !dbg !24
  store i32 895434017, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %132 = load i32, i32* %retval.reload, align 4, !dbg !69
  store i32 -1592784988, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB15alteredBB, %originalBBalteredBB, %originalBB15, %return, %for.end, %for.inc, %if.end12, %if.then11, %land.lhs.true, %for.body, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/valleys.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/valleys.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 33, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!31 = !DILocation(line: 33, column: 14, scope: !30)
!32 = !DILocation(line: 33, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 25, scope: !33)
!35 = !DILocation(line: 33, column: 30, scope: !33)
!36 = !DILocation(line: 33, column: 23, scope: !33)
!37 = !DILocalVariable(name: "left", scope: !38, file: !6, line: 34, type: !7)
!38 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 40)
!39 = !DILocation(line: 34, column: 13, scope: !38)
!40 = !DILocation(line: 34, column: 25, scope: !38)
!41 = !DILocation(line: 34, column: 30, scope: !38)
!42 = !DILocation(line: 34, column: 32, scope: !38)
!43 = !DILocation(line: 34, column: 20, scope: !38)
!44 = !DILocalVariable(name: "current", scope: !38, file: !6, line: 35, type: !7)
!45 = !DILocation(line: 35, column: 13, scope: !38)
!46 = !DILocation(line: 35, column: 28, scope: !38)
!47 = !DILocation(line: 35, column: 33, scope: !38)
!48 = !DILocation(line: 35, column: 23, scope: !38)
!49 = !DILocalVariable(name: "right", scope: !38, file: !6, line: 36, type: !7)
!50 = !DILocation(line: 36, column: 13, scope: !38)
!51 = !DILocation(line: 36, column: 26, scope: !38)
!52 = !DILocation(line: 36, column: 31, scope: !38)
!53 = !DILocation(line: 36, column: 33, scope: !38)
!54 = !DILocation(line: 36, column: 21, scope: !38)
!55 = !DILocation(line: 38, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !38, file: !6, line: 38, column: 13)
!57 = !DILocation(line: 38, column: 23, scope: !56)
!58 = !DILocation(line: 38, column: 21, scope: !56)
!59 = !DILocation(line: 38, column: 31, scope: !56)
!60 = !DILocation(line: 38, column: 41, scope: !56)
!61 = !DILocation(line: 38, column: 39, scope: !56)
!62 = !DILocation(line: 39, column: 18, scope: !63)
!63 = distinct !DILexicalBlock(scope: !56, file: !6, line: 38, column: 48)
!64 = !DILocation(line: 33, column: 35, scope: !33)
!65 = !DILocation(line: 43, column: 14, scope: !12)
!66 = !DILocation(line: 43, column: 12, scope: !12)
!67 = !DILocation(line: 45, column: 5, scope: !12)
!68 = !DILocation(line: 47, column: 5, scope: !12)
!69 = !DILocation(line: 48, column: 1, scope: !12)
!70 = !DILocalVariable(name: "argc", arg: 1, scope: !71, file: !6, line: 26, type: !7)
!71 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !72, retainedNodes: !4)
!72 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !73, splitDebugInlining: false, nameTableKind: None)
!73 = !{!74}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "result", scope: !72, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!76 = !DILocalVariable(name: "argv", arg: 2, scope: !71, file: !6, line: 26, type: !15)

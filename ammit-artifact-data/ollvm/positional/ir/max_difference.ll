; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp9.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %min_val = alloca i32, align 4
  %max_val = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %diff = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -967529452, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar21 = load i32, i32* %switchVar
  switch i32 %switchVar21, label %switchDefault [
    i32 -967529452, label %first
    i32 -2121533541, label %if.then
    i32 -1372853299, label %if.end
    i32 -249958472, label %originalBB
    i32 980154789, label %originalBBpart2
    i32 -471499947, label %for.cond
    i32 1024722492, label %for.body
    i32 1806798732, label %if.then7
    i32 -544399334, label %originalBB13
    i32 1324284749, label %originalBBpart215
    i32 -1556263896, label %if.end8
    i32 1596800138, label %originalBB17
    i32 -58862995, label %originalBBpart219
    i32 1643429577, label %if.then10
    i32 -527369407, label %if.end11
    i32 -1986017637, label %for.inc
    i32 2046860832, label %for.end
    i32 -1478533811, label %return
    i32 1387696360, label %originalBBalteredBB
    i32 -1656171998, label %originalBB13alteredBB
    i32 -2050635683, label %originalBB17alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -2121533541, i32 -1372853299
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1478533811, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min_val, metadata !27, metadata !DIExpression()), !dbg !28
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
  %15 = select i1 %13, i32 -249958472, i32 1387696360
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %16 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %16, i64 1, !dbg !29
  %17 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %17), !dbg !30
  store i32 %call, i32* %min_val, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %max_val, metadata !31, metadata !DIExpression()), !dbg !32
  %18 = load i8**, i8*** %argv.addr, align 8, !dbg !33
  %arrayidx1 = getelementptr inbounds i8*, i8** %18, i64 1, !dbg !33
  %19 = load i8*, i8** %arrayidx1, align 8, !dbg !33
  %call2 = call i32 @atoi(i8* %19), !dbg !34
  store i32 %call2, i32* %max_val, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  %20 = load i32, i32* @x
  %21 = load i32, i32* @y
  %22 = sub i32 %20, 985072492
  %23 = sub i32 %22, 1
  %24 = add i32 %23, 985072492
  %25 = sub i32 %20, 1
  %26 = mul i32 %20, %24
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %21, 10
  %30 = xor i1 %28, true
  %31 = xor i1 %29, true
  %32 = xor i1 false, true
  %33 = and i1 %30, false
  %34 = and i1 %28, %32
  %35 = and i1 %31, false
  %36 = and i1 %29, %32
  %37 = or i1 %33, %34
  %38 = or i1 %35, %36
  %39 = xor i1 %37, %38
  %40 = or i1 %30, %31
  %41 = xor i1 %40, true
  %42 = or i1 false, %32
  %43 = and i1 %41, %42
  %44 = or i1 %39, %43
  %45 = or i1 %28, %29
  %46 = select i1 %44, i32 980154789, i32 1387696360
  store i32 %46, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -471499947, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %47 = load i32, i32* %i, align 4, !dbg !38
  %48 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp3 = icmp slt i32 %47, %48, !dbg !41
  %49 = select i1 %cmp3, i32 1024722492, i32 2046860832
  store i32 %49, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !42, metadata !DIExpression()), !dbg !44
  %50 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %51 = load i32, i32* %i, align 4, !dbg !46
  %idxprom = sext i32 %51 to i64, !dbg !45
  %arrayidx4 = getelementptr inbounds i8*, i8** %50, i64 %idxprom, !dbg !45
  %52 = load i8*, i8** %arrayidx4, align 8, !dbg !45
  %call5 = call i32 @atoi(i8* %52), !dbg !47
  store i32 %call5, i32* %value, align 4, !dbg !44
  %53 = load i32, i32* %value, align 4, !dbg !48
  %54 = load i32, i32* %min_val, align 4, !dbg !50
  %cmp6 = icmp slt i32 %53, %54, !dbg !51
  %55 = select i1 %cmp6, i32 1806798732, i32 -1556263896
  store i32 %55, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %56 = load i32, i32* @x
  %57 = load i32, i32* @y
  %58 = sub i32 %56, -188355050
  %59 = sub i32 %58, 1
  %60 = add i32 %59, -188355050
  %61 = sub i32 %56, 1
  %62 = mul i32 %56, %60
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %57, 10
  %66 = xor i1 %64, true
  %67 = xor i1 %65, true
  %68 = xor i1 false, true
  %69 = and i1 %66, false
  %70 = and i1 %64, %68
  %71 = and i1 %67, false
  %72 = and i1 %65, %68
  %73 = or i1 %69, %70
  %74 = or i1 %71, %72
  %75 = xor i1 %73, %74
  %76 = or i1 %66, %67
  %77 = xor i1 %76, true
  %78 = or i1 false, %68
  %79 = and i1 %77, %78
  %80 = or i1 %75, %79
  %81 = or i1 %64, %65
  %82 = select i1 %80, i32 -544399334, i32 -1656171998
  store i32 %82, i32* %switchVar
  br label %loopEnd

originalBB13:                                     ; preds = %loopEntry
  %83 = load i32, i32* %value, align 4, !dbg !52
  store i32 %83, i32* %min_val, align 4, !dbg !54
  %84 = load i32, i32* @x
  %85 = load i32, i32* @y
  %86 = sub i32 %84, 915375129
  %87 = sub i32 %86, 1
  %88 = add i32 %87, 915375129
  %89 = sub i32 %84, 1
  %90 = mul i32 %84, %88
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %85, 10
  %94 = and i1 %92, %93
  %95 = xor i1 %92, %93
  %96 = or i1 %94, %95
  %97 = or i1 %92, %93
  %98 = select i1 %96, i32 1324284749, i32 -1656171998
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  store i32 -1556263896, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  %99 = load i32, i32* @x
  %100 = load i32, i32* @y
  %101 = add i32 %99, 886055734
  %102 = sub i32 %101, 1
  %103 = sub i32 %102, 886055734
  %104 = sub i32 %99, 1
  %105 = mul i32 %99, %103
  %106 = urem i32 %105, 2
  %107 = icmp eq i32 %106, 0
  %108 = icmp slt i32 %100, 10
  %109 = and i1 %107, %108
  %110 = xor i1 %107, %108
  %111 = or i1 %109, %110
  %112 = or i1 %107, %108
  %113 = select i1 %111, i32 1596800138, i32 -2050635683
  store i32 %113, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %114 = load i32, i32* %value, align 4, !dbg !55
  %115 = load i32, i32* %max_val, align 4, !dbg !57
  %cmp9 = icmp sgt i32 %114, %115, !dbg !58
  store i1 %cmp9, i1* %cmp9.reg2mem
  %116 = load i32, i32* @x
  %117 = load i32, i32* @y
  %118 = sub i32 0, 1
  %119 = add i32 %116, %118
  %120 = sub i32 %116, 1
  %121 = mul i32 %116, %119
  %122 = urem i32 %121, 2
  %123 = icmp eq i32 %122, 0
  %124 = icmp slt i32 %117, 10
  %125 = and i1 %123, %124
  %126 = xor i1 %123, %124
  %127 = or i1 %125, %126
  %128 = or i1 %123, %124
  %129 = select i1 %127, i32 -58862995, i32 -2050635683
  store i32 %129, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  %cmp9.reload = load volatile i1, i1* %cmp9.reg2mem
  %130 = select i1 %cmp9.reload, i32 1643429577, i32 -527369407
  store i32 %130, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %131 = load i32, i32* %value, align 4, !dbg !59
  store i32 %131, i32* %max_val, align 4, !dbg !61
  store i32 -527369407, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 -1986017637, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %132 = load i32, i32* %i, align 4, !dbg !62
  %133 = add i32 %132, 1888436017
  %134 = add i32 %133, 1
  %135 = sub i32 %134, 1888436017
  %inc = add nsw i32 %132, 1, !dbg !62
  store i32 %135, i32* %i, align 4, !dbg !62
  store i32 -471499947, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !63, metadata !DIExpression()), !dbg !64
  %136 = load i32, i32* %max_val, align 4, !dbg !65
  %137 = load i32, i32* %min_val, align 4, !dbg !66
  %138 = sub i32 %136, 334918873
  %139 = sub i32 %138, %137
  %140 = add i32 %139, 334918873
  %sub = sub nsw i32 %136, %137, !dbg !67
  store i32 %140, i32* %diff, align 4, !dbg !64
  %141 = load i32, i32* %diff, align 4, !dbg !68
  store i32 %141, i32* @result, align 4, !dbg !69
  %call12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !70
  store i32 0, i32* %retval, align 4, !dbg !71
  store i32 -1478533811, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %142 = load i32, i32* %retval, align 4, !dbg !72
  ret i32 %142, !dbg !72

originalBBalteredBB:                              ; preds = %loopEntry
  %143 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %143, i64 1, !dbg !29
  %144 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !29
  %callalteredBB = call i32 @atoi(i8* %144), !dbg !30
  store i32 %callalteredBB, i32* %min_val, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !73, metadata !DIExpression()), !dbg !32
  %145 = load i8**, i8*** %argv.addr, align 8, !dbg !33
  %arrayidx1alteredBB = getelementptr inbounds i8*, i8** %145, i64 1, !dbg !33
  %146 = load i8*, i8** %arrayidx1alteredBB, align 8, !dbg !33
  %call2alteredBB = call i32 @atoi(i8* %146), !dbg !34
  store i32 %call2alteredBB, i32* %max_val, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !79, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  store i32 -249958472, i32* %switchVar
  br label %loopEnd

originalBB13alteredBB:                            ; preds = %loopEntry
  %147 = load i32, i32* %value, align 4, !dbg !52
  store i32 %147, i32* %min_val, align 4, !dbg !54
  store i32 -544399334, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %148 = load i32, i32* %value, align 4, !dbg !55
  %149 = load i32, i32* %max_val, align 4, !dbg !57
  %cmp9alteredBB = icmp sgt i32 %148, %149, !dbg !58
  store i32 1596800138, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB17alteredBB, %originalBB13alteredBB, %originalBBalteredBB, %for.end, %for.inc, %if.end11, %if.then10, %originalBBpart219, %originalBB17, %if.end8, %originalBBpart215, %originalBB13, %if.then7, %for.body, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/max_difference.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "min_val", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocation(line: 30, column: 24, scope: !12)
!30 = !DILocation(line: 30, column: 19, scope: !12)
!31 = !DILocalVariable(name: "max_val", scope: !12, file: !6, line: 31, type: !7)
!32 = !DILocation(line: 31, column: 9, scope: !12)
!33 = !DILocation(line: 31, column: 24, scope: !12)
!34 = !DILocation(line: 31, column: 19, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 33, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!37 = !DILocation(line: 33, column: 14, scope: !36)
!38 = !DILocation(line: 33, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 33, column: 5)
!40 = !DILocation(line: 33, column: 25, scope: !39)
!41 = !DILocation(line: 33, column: 23, scope: !39)
!42 = !DILocalVariable(name: "value", scope: !43, file: !6, line: 34, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 33, column: 36)
!44 = !DILocation(line: 34, column: 13, scope: !43)
!45 = !DILocation(line: 34, column: 26, scope: !43)
!46 = !DILocation(line: 34, column: 31, scope: !43)
!47 = !DILocation(line: 34, column: 21, scope: !43)
!48 = !DILocation(line: 35, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 35, column: 13)
!50 = !DILocation(line: 35, column: 21, scope: !49)
!51 = !DILocation(line: 35, column: 19, scope: !49)
!52 = !DILocation(line: 36, column: 23, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 35, column: 30)
!54 = !DILocation(line: 36, column: 21, scope: !53)
!55 = !DILocation(line: 38, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !43, file: !6, line: 38, column: 13)
!57 = !DILocation(line: 38, column: 21, scope: !56)
!58 = !DILocation(line: 38, column: 19, scope: !56)
!59 = !DILocation(line: 39, column: 23, scope: !60)
!60 = distinct !DILexicalBlock(scope: !56, file: !6, line: 38, column: 30)
!61 = !DILocation(line: 39, column: 21, scope: !60)
!62 = !DILocation(line: 33, column: 31, scope: !39)
!63 = !DILocalVariable(name: "diff", scope: !12, file: !6, line: 43, type: !7)
!64 = !DILocation(line: 43, column: 9, scope: !12)
!65 = !DILocation(line: 43, column: 16, scope: !12)
!66 = !DILocation(line: 43, column: 26, scope: !12)
!67 = !DILocation(line: 43, column: 24, scope: !12)
!68 = !DILocation(line: 45, column: 14, scope: !12)
!69 = !DILocation(line: 45, column: 12, scope: !12)
!70 = !DILocation(line: 47, column: 5, scope: !12)
!71 = !DILocation(line: 49, column: 5, scope: !12)
!72 = !DILocation(line: 50, column: 1, scope: !12)
!73 = !DILocalVariable(name: "max_val", scope: !74, file: !6, line: 31, type: !7)
!74 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !75, retainedNodes: !4)
!75 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !76, splitDebugInlining: false, nameTableKind: None)
!76 = !{!77}
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "result", scope: !75, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!79 = !DILocalVariable(name: "i", scope: !80, file: !6, line: 33, type: !7)
!80 = distinct !DILexicalBlock(scope: !74, file: !6, line: 33, column: 5)

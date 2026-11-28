; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c"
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
  %count_breaks = alloca i32, align 4
  %i = alloca i32, align 4
  %prev = alloca i32, align 4
  %curr = alloca i32, align 4
  %first = alloca i32, align 4
  %last = alloca i32, align 4
  %is_rotated_sorted = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 557160214, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar37 = load i32, i32* %switchVar
  switch i32 %switchVar37, label %switchDefault [
    i32 557160214, label %first36
    i32 -697370249, label %if.then
    i32 894578423, label %if.end
    i32 1063602670, label %for.cond
    i32 -451858934, label %originalBB
    i32 1902799297, label %originalBBpart2
    i32 915012901, label %for.body
    i32 -2074624690, label %if.then6
    i32 -1321049578, label %if.end7
    i32 -1370673768, label %originalBB21
    i32 -548829987, label %originalBBpart223
    i32 1736881181, label %for.inc
    i32 -1270222679, label %originalBB25
    i32 63996241, label %originalBBpart234
    i32 1297339653, label %for.end
    i32 -300389830, label %if.then16
    i32 -733997086, label %if.end18
    i32 1622536440, label %return
    i32 -213446384, label %originalBBalteredBB
    i32 -433309023, label %originalBB21alteredBB
    i32 -2061424688, label %originalBB25alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first36:                                          ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -697370249, i32 894578423
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 1622536440, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count_breaks, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %count_breaks, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %i, align 4, !dbg !31
  store i32 1063602670, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, -358431276
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -358431276
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -451858934, i32 -213446384
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %17 = load i32, i32* %i, align 4, !dbg !32
  %18 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %17, %18, !dbg !35
  store i1 %cmp1, i1* %cmp1.reg2mem
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 0, 1
  %22 = add i32 %19, %21
  %23 = sub i32 %19, 1
  %24 = mul i32 %19, %22
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %20, 10
  %28 = xor i1 %26, true
  %29 = xor i1 %27, true
  %30 = xor i1 true, true
  %31 = and i1 %28, true
  %32 = and i1 %26, %30
  %33 = and i1 %29, true
  %34 = and i1 %27, %30
  %35 = or i1 %31, %32
  %36 = or i1 %33, %34
  %37 = xor i1 %35, %36
  %38 = or i1 %28, %29
  %39 = xor i1 %38, true
  %40 = or i1 true, %30
  %41 = and i1 %39, %40
  %42 = or i1 %37, %41
  %43 = or i1 %26, %27
  %44 = select i1 %42, i32 1902799297, i32 -213446384
  store i32 %44, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %45 = select i1 %cmp1.reload, i32 915012901, i32 1297339653
  store i32 %45, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !36, metadata !DIExpression()), !dbg !38
  %46 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %47 = load i32, i32* %i, align 4, !dbg !40
  %48 = sub i32 0, 1
  %49 = add i32 %47, %48
  %sub = sub nsw i32 %47, 1, !dbg !41
  %idxprom = sext i32 %49 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %46, i64 %idxprom, !dbg !39
  %50 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %50), !dbg !42
  store i32 %call, i32* %prev, align 4, !dbg !38
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !43, metadata !DIExpression()), !dbg !44
  %51 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %52 = load i32, i32* %i, align 4, !dbg !46
  %idxprom2 = sext i32 %52 to i64, !dbg !45
  %arrayidx3 = getelementptr inbounds i8*, i8** %51, i64 %idxprom2, !dbg !45
  %53 = load i8*, i8** %arrayidx3, align 8, !dbg !45
  %call4 = call i32 @atoi(i8* %53), !dbg !47
  store i32 %call4, i32* %curr, align 4, !dbg !44
  %54 = load i32, i32* %curr, align 4, !dbg !48
  %55 = load i32, i32* %prev, align 4, !dbg !50
  %cmp5 = icmp slt i32 %54, %55, !dbg !51
  %56 = select i1 %cmp5, i32 -2074624690, i32 -1321049578
  store i32 %56, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %57 = load i32, i32* %count_breaks, align 4, !dbg !52
  %58 = sub i32 %57, 205298682
  %59 = add i32 %58, 1
  %60 = add i32 %59, 205298682
  %inc = add nsw i32 %57, 1, !dbg !52
  store i32 %60, i32* %count_breaks, align 4, !dbg !52
  store i32 -1321049578, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
  %63 = add i32 %61, -1114574246
  %64 = sub i32 %63, 1
  %65 = sub i32 %64, -1114574246
  %66 = sub i32 %61, 1
  %67 = mul i32 %61, %65
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %62, 10
  %71 = and i1 %69, %70
  %72 = xor i1 %69, %70
  %73 = or i1 %71, %72
  %74 = or i1 %69, %70
  %75 = select i1 %73, i32 -1370673768, i32 -433309023
  store i32 %75, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = add i32 %76, 1579119721
  %79 = sub i32 %78, 1
  %80 = sub i32 %79, 1579119721
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = and i1 %84, %85
  %87 = xor i1 %84, %85
  %88 = or i1 %86, %87
  %89 = or i1 %84, %85
  %90 = select i1 %88, i32 -548829987, i32 -433309023
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 1736881181, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = add i32 %91, -1269146408
  %94 = sub i32 %93, 1
  %95 = sub i32 %94, -1269146408
  %96 = sub i32 %91, 1
  %97 = mul i32 %91, %95
  %98 = urem i32 %97, 2
  %99 = icmp eq i32 %98, 0
  %100 = icmp slt i32 %92, 10
  %101 = and i1 %99, %100
  %102 = xor i1 %99, %100
  %103 = or i1 %101, %102
  %104 = or i1 %99, %100
  %105 = select i1 %103, i32 -1270222679, i32 -2061424688
  store i32 %105, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %106 = load i32, i32* %i, align 4, !dbg !54
  %107 = sub i32 0, 1
  %108 = sub i32 %106, %107
  %inc8 = add nsw i32 %106, 1, !dbg !54
  store i32 %108, i32* %i, align 4, !dbg !54
  %109 = load i32, i32* @x
  %110 = load i32, i32* @y
  %111 = sub i32 0, 1
  %112 = add i32 %109, %111
  %113 = sub i32 %109, 1
  %114 = mul i32 %109, %112
  %115 = urem i32 %114, 2
  %116 = icmp eq i32 %115, 0
  %117 = icmp slt i32 %110, 10
  %118 = and i1 %116, %117
  %119 = xor i1 %116, %117
  %120 = or i1 %118, %119
  %121 = or i1 %116, %117
  %122 = select i1 %120, i32 63996241, i32 -2061424688
  store i32 %122, i32* %switchVar
  br label %loopEnd

originalBBpart234:                                ; preds = %loopEntry
  store i32 1063602670, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %first, metadata !55, metadata !DIExpression()), !dbg !56
  %123 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %arrayidx9 = getelementptr inbounds i8*, i8** %123, i64 1, !dbg !57
  %124 = load i8*, i8** %arrayidx9, align 8, !dbg !57
  %call10 = call i32 @atoi(i8* %124), !dbg !58
  store i32 %call10, i32* %first, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %last, metadata !59, metadata !DIExpression()), !dbg !60
  %125 = load i8**, i8*** %argv.addr, align 8, !dbg !61
  %126 = load i32, i32* %argc.addr, align 4, !dbg !62
  %127 = add i32 %126, 926070247
  %128 = sub i32 %127, 1
  %129 = sub i32 %128, 926070247
  %sub11 = sub nsw i32 %126, 1, !dbg !63
  %idxprom12 = sext i32 %129 to i64, !dbg !61
  %arrayidx13 = getelementptr inbounds i8*, i8** %125, i64 %idxprom12, !dbg !61
  %130 = load i8*, i8** %arrayidx13, align 8, !dbg !61
  %call14 = call i32 @atoi(i8* %130), !dbg !64
  store i32 %call14, i32* %last, align 4, !dbg !60
  %131 = load i32, i32* %first, align 4, !dbg !65
  %132 = load i32, i32* %last, align 4, !dbg !67
  %cmp15 = icmp slt i32 %131, %132, !dbg !68
  %133 = select i1 %cmp15, i32 -300389830, i32 -733997086
  store i32 %133, i32* %switchVar
  br label %loopEnd

if.then16:                                        ; preds = %loopEntry
  %134 = load i32, i32* %count_breaks, align 4, !dbg !69
  %135 = sub i32 0, 1
  %136 = sub i32 %134, %135
  %inc17 = add nsw i32 %134, 1, !dbg !69
  store i32 %136, i32* %count_breaks, align 4, !dbg !69
  store i32 -733997086, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %is_rotated_sorted, metadata !71, metadata !DIExpression()), !dbg !72
  %137 = load i32, i32* %count_breaks, align 4, !dbg !73
  %cmp19 = icmp sle i32 %137, 1, !dbg !74
  %conv = zext i1 %cmp19 to i32, !dbg !74
  store i32 %conv, i32* %is_rotated_sorted, align 4, !dbg !72
  %138 = load i32, i32* %is_rotated_sorted, align 4, !dbg !75
  store i32 %138, i32* @result, align 4, !dbg !76
  %call20 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  store i32 1622536440, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %139 = load i32, i32* %retval, align 4, !dbg !79
  ret i32 %139, !dbg !79

originalBBalteredBB:                              ; preds = %loopEntry
  %140 = load i32, i32* %i, align 4, !dbg !32
  %141 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1alteredBB = icmp slt i32 %140, %141, !dbg !35
  store i32 -451858934, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  store i32 -1370673768, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %142 = load i32, i32* %i, align 4, !dbg !54
  %143 = sub i32 0, %142
  %144 = add i32 0, %143
  %_ = sub i32 0, %142
  %145 = sub i32 0, %144
  %146 = sub i32 0, 1
  %147 = add i32 %145, %146
  %148 = sub i32 0, %147
  %gen = add i32 %144, 1
  %_26 = shl i32 %142, 1
  %149 = add i32 %142, 1251530361
  %150 = sub i32 %149, 1
  %151 = sub i32 %150, 1251530361
  %_27 = sub i32 %142, 1
  %gen28 = mul i32 %151, 1
  %152 = add i32 %142, 1667409639
  %153 = sub i32 %152, 1
  %154 = sub i32 %153, 1667409639
  %_29 = sub i32 %142, 1
  %gen30 = mul i32 %154, 1
  %155 = add i32 0, 222494012
  %156 = sub i32 %155, %142
  %157 = sub i32 %156, 222494012
  %_31 = sub i32 0, %142
  %158 = sub i32 %157, -1182477097
  %159 = add i32 %158, 1
  %160 = add i32 %159, -1182477097
  %gen32 = add i32 %157, 1
  %161 = sub i32 0, 1
  %162 = sub i32 %142, %161
  %inc8alteredBB = add nsw i32 %142, 1, !dbg !54
  store i32 %162, i32* %i, align 4, !dbg !54
  store i32 -1270222679, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB25alteredBB, %originalBB21alteredBB, %originalBBalteredBB, %if.end18, %if.then16, %for.end, %originalBBpart234, %originalBB25, %for.inc, %originalBBpart223, %originalBB21, %if.end7, %if.then6, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first36, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_rotated_sorted.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "count_breaks", scope: !12, file: !6, line: 34, type: !7)
!28 = !DILocation(line: 34, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 36, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!31 = !DILocation(line: 36, column: 14, scope: !30)
!32 = !DILocation(line: 36, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 36, column: 5)
!34 = !DILocation(line: 36, column: 25, scope: !33)
!35 = !DILocation(line: 36, column: 23, scope: !33)
!36 = !DILocalVariable(name: "prev", scope: !37, file: !6, line: 37, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 36, column: 36)
!38 = !DILocation(line: 37, column: 13, scope: !37)
!39 = !DILocation(line: 37, column: 25, scope: !37)
!40 = !DILocation(line: 37, column: 30, scope: !37)
!41 = !DILocation(line: 37, column: 32, scope: !37)
!42 = !DILocation(line: 37, column: 20, scope: !37)
!43 = !DILocalVariable(name: "curr", scope: !37, file: !6, line: 38, type: !7)
!44 = !DILocation(line: 38, column: 13, scope: !37)
!45 = !DILocation(line: 38, column: 25, scope: !37)
!46 = !DILocation(line: 38, column: 30, scope: !37)
!47 = !DILocation(line: 38, column: 20, scope: !37)
!48 = !DILocation(line: 39, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !37, file: !6, line: 39, column: 13)
!50 = !DILocation(line: 39, column: 20, scope: !49)
!51 = !DILocation(line: 39, column: 18, scope: !49)
!52 = !DILocation(line: 40, column: 25, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 39, column: 26)
!54 = !DILocation(line: 36, column: 31, scope: !33)
!55 = !DILocalVariable(name: "first", scope: !12, file: !6, line: 45, type: !7)
!56 = !DILocation(line: 45, column: 9, scope: !12)
!57 = !DILocation(line: 45, column: 22, scope: !12)
!58 = !DILocation(line: 45, column: 17, scope: !12)
!59 = !DILocalVariable(name: "last", scope: !12, file: !6, line: 46, type: !7)
!60 = !DILocation(line: 46, column: 9, scope: !12)
!61 = !DILocation(line: 46, column: 21, scope: !12)
!62 = !DILocation(line: 46, column: 26, scope: !12)
!63 = !DILocation(line: 46, column: 31, scope: !12)
!64 = !DILocation(line: 46, column: 16, scope: !12)
!65 = !DILocation(line: 47, column: 9, scope: !66)
!66 = distinct !DILexicalBlock(scope: !12, file: !6, line: 47, column: 9)
!67 = !DILocation(line: 47, column: 17, scope: !66)
!68 = !DILocation(line: 47, column: 15, scope: !66)
!69 = !DILocation(line: 48, column: 21, scope: !70)
!70 = distinct !DILexicalBlock(scope: !66, file: !6, line: 47, column: 23)
!71 = !DILocalVariable(name: "is_rotated_sorted", scope: !12, file: !6, line: 52, type: !7)
!72 = !DILocation(line: 52, column: 9, scope: !12)
!73 = !DILocation(line: 52, column: 30, scope: !12)
!74 = !DILocation(line: 52, column: 43, scope: !12)
!75 = !DILocation(line: 55, column: 14, scope: !12)
!76 = !DILocation(line: 55, column: 12, scope: !12)
!77 = !DILocation(line: 57, column: 5, scope: !12)
!78 = !DILocation(line: 59, column: 5, scope: !12)
!79 = !DILocation(line: 60, column: 1, scope: !12)

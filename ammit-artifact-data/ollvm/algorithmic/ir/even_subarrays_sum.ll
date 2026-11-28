; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c"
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
  %even_count = alloca i32, align 4
  %odd_count = alloca i32, align 4
  %prefix_sum = alloca i32, align 4
  %total = alloca i32, align 4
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
  store i32 1956585650, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar17 = load i32, i32* %switchVar
  switch i32 %switchVar17, label %switchDefault [
    i32 1956585650, label %first
    i32 -140849529, label %if.then
    i32 796975297, label %if.end
    i32 1759310623, label %for.cond
    i32 -1701911182, label %originalBB
    i32 -1000843973, label %originalBBpart2
    i32 -608800498, label %for.body
    i32 975815418, label %if.then3
    i32 767769018, label %if.else
    i32 368916176, label %originalBB10
    i32 -156130431, label %originalBBpart215
    i32 -343634682, label %if.end7
    i32 829845998, label %for.inc
    i32 -43981326, label %for.end
    i32 1607282000, label %return
    i32 1185332752, label %originalBBalteredBB
    i32 1127089304, label %originalBB10alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -140849529, i32 796975297
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 1607282000, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %even_count, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 1, i32* %even_count, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %odd_count, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 0, i32* %odd_count, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %prefix_sum, metadata !31, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %prefix_sum, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %total, metadata !33, metadata !DIExpression()), !dbg !34
  store i32 0, i32* %total, align 4, !dbg !34
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 1, i32* %i, align 4, !dbg !37
  store i32 1759310623, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, 1592691187
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, 1592691187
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
  %28 = select i1 %26, i32 -1701911182, i32 1185332752
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %29 = load i32, i32* %i, align 4, !dbg !38
  %30 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp1 = icmp slt i32 %29, %30, !dbg !41
  store i1 %cmp1, i1* %cmp1.reg2mem
  %31 = load i32, i32* @x
  %32 = load i32, i32* @y
  %33 = sub i32 0, 1
  %34 = add i32 %31, %33
  %35 = sub i32 %31, 1
  %36 = mul i32 %31, %34
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %32, 10
  %40 = xor i1 %38, true
  %41 = xor i1 %39, true
  %42 = xor i1 true, true
  %43 = and i1 %40, true
  %44 = and i1 %38, %42
  %45 = and i1 %41, true
  %46 = and i1 %39, %42
  %47 = or i1 %43, %44
  %48 = or i1 %45, %46
  %49 = xor i1 %47, %48
  %50 = or i1 %40, %41
  %51 = xor i1 %50, true
  %52 = or i1 true, %42
  %53 = and i1 %51, %52
  %54 = or i1 %49, %53
  %55 = or i1 %38, %39
  %56 = select i1 %54, i32 -1000843973, i32 1185332752
  store i32 %56, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %57 = select i1 %cmp1.reload, i32 -608800498, i32 -43981326
  store i32 %57, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !42, metadata !DIExpression()), !dbg !44
  %58 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %59 = load i32, i32* %i, align 4, !dbg !46
  %idxprom = sext i32 %59 to i64, !dbg !45
  %arrayidx = getelementptr inbounds i8*, i8** %58, i64 %idxprom, !dbg !45
  %60 = load i8*, i8** %arrayidx, align 8, !dbg !45
  %call = call i32 @atoi(i8* %60), !dbg !47
  store i32 %call, i32* %value, align 4, !dbg !44
  %61 = load i32, i32* %value, align 4, !dbg !48
  %62 = load i32, i32* %prefix_sum, align 4, !dbg !49
  %63 = sub i32 0, %62
  %64 = sub i32 0, %61
  %65 = add i32 %63, %64
  %66 = sub i32 0, %65
  %add = add nsw i32 %62, %61, !dbg !49
  store i32 %66, i32* %prefix_sum, align 4, !dbg !49
  %67 = load i32, i32* %prefix_sum, align 4, !dbg !50
  %68 = xor i32 %67, -1
  %69 = xor i32 1, -1
  %70 = xor i32 1701486186, -1
  %71 = or i32 %68, %69
  %72 = or i32 1701486186, %70
  %73 = xor i32 %71, -1
  %74 = and i32 %73, %72
  %and = and i32 %67, 1, !dbg !52
  %cmp2 = icmp eq i32 %74, 0, !dbg !53
  %75 = select i1 %cmp2, i32 975815418, i32 767769018
  store i32 %75, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %76 = load i32, i32* %even_count, align 4, !dbg !54
  %77 = load i32, i32* %total, align 4, !dbg !56
  %78 = sub i32 %77, -441358618
  %79 = add i32 %78, %76
  %80 = add i32 %79, -441358618
  %add4 = add nsw i32 %77, %76, !dbg !56
  store i32 %80, i32* %total, align 4, !dbg !56
  %81 = load i32, i32* %even_count, align 4, !dbg !57
  %82 = add i32 %81, -597185125
  %83 = add i32 %82, 1
  %84 = sub i32 %83, -597185125
  %inc = add nsw i32 %81, 1, !dbg !57
  store i32 %84, i32* %even_count, align 4, !dbg !57
  store i32 -343634682, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 0, 1
  %88 = add i32 %85, %87
  %89 = sub i32 %85, 1
  %90 = mul i32 %85, %88
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %86, 10
  %94 = and i1 %92, %93
  %95 = xor i1 %92, %93
  %96 = or i1 %94, %95
  %97 = or i1 %92, %93
  %98 = select i1 %96, i32 368916176, i32 1127089304
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %99 = load i32, i32* %odd_count, align 4, !dbg !58
  %100 = load i32, i32* %total, align 4, !dbg !60
  %101 = sub i32 0, %100
  %102 = sub i32 0, %99
  %103 = add i32 %101, %102
  %104 = sub i32 0, %103
  %add5 = add nsw i32 %100, %99, !dbg !60
  store i32 %104, i32* %total, align 4, !dbg !60
  %105 = load i32, i32* %odd_count, align 4, !dbg !61
  %106 = sub i32 0, %105
  %107 = sub i32 0, 1
  %108 = add i32 %106, %107
  %109 = sub i32 0, %108
  %inc6 = add nsw i32 %105, 1, !dbg !61
  store i32 %109, i32* %odd_count, align 4, !dbg !61
  %110 = load i32, i32* @x
  %111 = load i32, i32* @y
  %112 = sub i32 %110, -621042119
  %113 = sub i32 %112, 1
  %114 = add i32 %113, -621042119
  %115 = sub i32 %110, 1
  %116 = mul i32 %110, %114
  %117 = urem i32 %116, 2
  %118 = icmp eq i32 %117, 0
  %119 = icmp slt i32 %111, 10
  %120 = xor i1 %118, true
  %121 = xor i1 %119, true
  %122 = xor i1 false, true
  %123 = and i1 %120, false
  %124 = and i1 %118, %122
  %125 = and i1 %121, false
  %126 = and i1 %119, %122
  %127 = or i1 %123, %124
  %128 = or i1 %125, %126
  %129 = xor i1 %127, %128
  %130 = or i1 %120, %121
  %131 = xor i1 %130, true
  %132 = or i1 false, %122
  %133 = and i1 %131, %132
  %134 = or i1 %129, %133
  %135 = or i1 %118, %119
  %136 = select i1 %134, i32 -156130431, i32 1127089304
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  store i32 -343634682, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  store i32 829845998, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %137 = load i32, i32* %i, align 4, !dbg !62
  %138 = sub i32 0, 1
  %139 = sub i32 %137, %138
  %inc8 = add nsw i32 %137, 1, !dbg !62
  store i32 %139, i32* %i, align 4, !dbg !62
  store i32 1759310623, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %140 = load i32, i32* %total, align 4, !dbg !63
  store i32 %140, i32* @result, align 4, !dbg !64
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !65
  store i32 0, i32* %retval, align 4, !dbg !66
  store i32 1607282000, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %141 = load i32, i32* %retval, align 4, !dbg !67
  ret i32 %141, !dbg !67

originalBBalteredBB:                              ; preds = %loopEntry
  %142 = load i32, i32* %i, align 4, !dbg !38
  %143 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp1alteredBB = icmp slt i32 %142, %143, !dbg !41
  store i32 -1701911182, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  %144 = load i32, i32* %odd_count, align 4, !dbg !58
  %145 = load i32, i32* %total, align 4, !dbg !60
  %_ = shl i32 %145, %144
  %146 = sub i32 %145, 1727221440
  %147 = sub i32 %146, %144
  %148 = add i32 %147, 1727221440
  %_11 = sub i32 %145, %144
  %gen = mul i32 %148, %144
  %149 = sub i32 0, %144
  %150 = sub i32 %145, %149
  %add5alteredBB = add nsw i32 %145, %144, !dbg !60
  store i32 %150, i32* %total, align 4, !dbg !60
  %151 = load i32, i32* %odd_count, align 4, !dbg !61
  %152 = sub i32 0, -1241355493
  %153 = sub i32 %152, %151
  %154 = add i32 %153, -1241355493
  %_12 = sub i32 0, %151
  %155 = sub i32 %154, -571764303
  %156 = add i32 %155, 1
  %157 = add i32 %156, -571764303
  %gen13 = add i32 %154, 1
  %158 = sub i32 0, %151
  %159 = sub i32 0, 1
  %160 = add i32 %158, %159
  %161 = sub i32 0, %160
  %inc6alteredBB = add nsw i32 %151, 1, !dbg !61
  store i32 %161, i32* %odd_count, align 4, !dbg !61
  store i32 368916176, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB10alteredBB, %originalBBalteredBB, %for.end, %for.inc, %if.end7, %originalBBpart215, %originalBB10, %if.else, %if.then3, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "even_count", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "odd_count", scope: !12, file: !6, line: 32, type: !7)
!30 = !DILocation(line: 32, column: 9, scope: !12)
!31 = !DILocalVariable(name: "prefix_sum", scope: !12, file: !6, line: 33, type: !7)
!32 = !DILocation(line: 33, column: 9, scope: !12)
!33 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 34, type: !7)
!34 = !DILocation(line: 34, column: 9, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 36, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!37 = !DILocation(line: 36, column: 14, scope: !36)
!38 = !DILocation(line: 36, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 36, column: 5)
!40 = !DILocation(line: 36, column: 25, scope: !39)
!41 = !DILocation(line: 36, column: 23, scope: !39)
!42 = !DILocalVariable(name: "value", scope: !43, file: !6, line: 37, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 36, column: 36)
!44 = !DILocation(line: 37, column: 13, scope: !43)
!45 = !DILocation(line: 37, column: 26, scope: !43)
!46 = !DILocation(line: 37, column: 31, scope: !43)
!47 = !DILocation(line: 37, column: 21, scope: !43)
!48 = !DILocation(line: 38, column: 23, scope: !43)
!49 = !DILocation(line: 38, column: 20, scope: !43)
!50 = !DILocation(line: 40, column: 14, scope: !51)
!51 = distinct !DILexicalBlock(scope: !43, file: !6, line: 40, column: 13)
!52 = !DILocation(line: 40, column: 25, scope: !51)
!53 = !DILocation(line: 40, column: 30, scope: !51)
!54 = !DILocation(line: 42, column: 22, scope: !55)
!55 = distinct !DILexicalBlock(scope: !51, file: !6, line: 40, column: 36)
!56 = !DILocation(line: 42, column: 19, scope: !55)
!57 = !DILocation(line: 43, column: 23, scope: !55)
!58 = !DILocation(line: 46, column: 22, scope: !59)
!59 = distinct !DILexicalBlock(scope: !51, file: !6, line: 44, column: 16)
!60 = !DILocation(line: 46, column: 19, scope: !59)
!61 = !DILocation(line: 47, column: 22, scope: !59)
!62 = !DILocation(line: 36, column: 31, scope: !39)
!63 = !DILocation(line: 51, column: 14, scope: !12)
!64 = !DILocation(line: 51, column: 12, scope: !12)
!65 = !DILocation(line: 53, column: 5, scope: !12)
!66 = !DILocation(line: 55, column: 5, scope: !12)
!67 = !DILocation(line: 56, column: 1, scope: !12)

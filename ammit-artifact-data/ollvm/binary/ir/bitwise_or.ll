; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/bitwise_or.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/bitwise_or.c"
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
  %or_result = alloca i32, align 4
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
  store i32 -659687557, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 -659687557, label %first
    i32 1367682696, label %if.then
    i32 -1174207435, label %if.end
    i32 2011025215, label %for.cond
    i32 1650221714, label %for.body
    i32 -117138408, label %for.inc
    i32 367980207, label %originalBB
    i32 84622722, label %originalBBpart2
    i32 189315639, label %for.end
    i32 -373313225, label %return
    i32 326253745, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1367682696, i32 -1174207435
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -373313225, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %or_result, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %or_result, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 2011025215, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !32
  %3 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %2, %3, !dbg !35
  %4 = select i1 %cmp1, i32 1650221714, i32 189315639
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %6 = load i32, i32* %i, align 4, !dbg !40
  %idxprom = sext i32 %6 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !39
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %7), !dbg !41
  store i32 %call, i32* %value, align 4, !dbg !38
  %8 = load i32, i32* %value, align 4, !dbg !42
  %9 = load i32, i32* %or_result, align 4, !dbg !43
  %10 = xor i32 %9, -1
  %11 = xor i32 %8, -1
  %12 = xor i32 435379389, -1
  %13 = and i32 %10, 435379389
  %14 = and i32 %9, %12
  %15 = and i32 %11, 435379389
  %16 = and i32 %8, %12
  %17 = or i32 %13, %14
  %18 = or i32 %15, %16
  %19 = xor i32 %17, %18
  %20 = or i32 %10, %11
  %21 = xor i32 %20, -1
  %22 = or i32 435379389, %12
  %23 = and i32 %21, %22
  %24 = or i32 %19, %23
  %or = or i32 %9, %8, !dbg !43
  store i32 %24, i32* %or_result, align 4, !dbg !43
  store i32 -117138408, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = add i32 %25, 999982296
  %28 = sub i32 %27, 1
  %29 = sub i32 %28, 999982296
  %30 = sub i32 %25, 1
  %31 = mul i32 %25, %29
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %26, 10
  %35 = and i1 %33, %34
  %36 = xor i1 %33, %34
  %37 = or i1 %35, %36
  %38 = or i1 %33, %34
  %39 = select i1 %37, i32 367980207, i32 326253745
  store i32 %39, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %40 = load i32, i32* %i, align 4, !dbg !44
  %41 = add i32 %40, -217094989
  %42 = add i32 %41, 1
  %43 = sub i32 %42, -217094989
  %inc = add nsw i32 %40, 1, !dbg !44
  store i32 %43, i32* %i, align 4, !dbg !44
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 0, 1
  %47 = add i32 %44, %46
  %48 = sub i32 %44, 1
  %49 = mul i32 %44, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %45, 10
  %53 = and i1 %51, %52
  %54 = xor i1 %51, %52
  %55 = or i1 %53, %54
  %56 = or i1 %51, %52
  %57 = select i1 %55, i32 84622722, i32 326253745
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 2011025215, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %58 = load i32, i32* %or_result, align 4, !dbg !45
  store i32 %58, i32* @result, align 4, !dbg !46
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !47
  store i32 0, i32* %retval, align 4, !dbg !48
  store i32 -373313225, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %59 = load i32, i32* %retval, align 4, !dbg !49
  ret i32 %59, !dbg !49

originalBBalteredBB:                              ; preds = %loopEntry
  %60 = load i32, i32* %i, align 4, !dbg !44
  %61 = add i32 %60, -1315156589
  %62 = sub i32 %61, 1
  %63 = sub i32 %62, -1315156589
  %_ = sub i32 %60, 1
  %gen = mul i32 %63, 1
  %64 = sub i32 0, %60
  %65 = add i32 0, %64
  %_3 = sub i32 0, %60
  %66 = add i32 %65, 642492714
  %67 = add i32 %66, 1
  %68 = sub i32 %67, 642492714
  %gen4 = add i32 %65, 1
  %69 = add i32 0, 343813700
  %70 = sub i32 %69, %60
  %71 = sub i32 %70, 343813700
  %_5 = sub i32 0, %60
  %72 = sub i32 %71, -1626486502
  %73 = add i32 %72, 1
  %74 = add i32 %73, -1626486502
  %gen6 = add i32 %71, 1
  %75 = sub i32 %60, 1812713642
  %76 = sub i32 %75, 1
  %77 = add i32 %76, 1812713642
  %_7 = sub i32 %60, 1
  %gen8 = mul i32 %77, 1
  %78 = sub i32 0, 1
  %79 = add i32 %60, %78
  %_9 = sub i32 %60, 1
  %gen10 = mul i32 %79, 1
  %_11 = shl i32 %60, 1
  %80 = sub i32 0, 441692727
  %81 = sub i32 %80, %60
  %82 = add i32 %81, 441692727
  %_12 = sub i32 0, %60
  %83 = sub i32 0, %82
  %84 = sub i32 0, 1
  %85 = add i32 %83, %84
  %86 = sub i32 0, %85
  %gen13 = add i32 %82, 1
  %_14 = shl i32 %60, 1
  %87 = sub i32 %60, 257562081
  %88 = add i32 %87, 1
  %89 = add i32 %88, 257562081
  %incalteredBB = add nsw i32 %60, 1, !dbg !44
  store i32 %89, i32* %i, align 4, !dbg !44
  store i32 367980207, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %for.end, %originalBBpart2, %originalBB, %for.inc, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/bitwise_or.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/bitwise_or.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "or_result", scope: !12, file: !6, line: 27, type: !7)
!28 = !DILocation(line: 27, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 29, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!31 = !DILocation(line: 29, column: 14, scope: !30)
!32 = !DILocation(line: 29, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 29, column: 5)
!34 = !DILocation(line: 29, column: 25, scope: !33)
!35 = !DILocation(line: 29, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 30, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 29, column: 36)
!38 = !DILocation(line: 30, column: 13, scope: !37)
!39 = !DILocation(line: 30, column: 26, scope: !37)
!40 = !DILocation(line: 30, column: 31, scope: !37)
!41 = !DILocation(line: 30, column: 21, scope: !37)
!42 = !DILocation(line: 31, column: 22, scope: !37)
!43 = !DILocation(line: 31, column: 19, scope: !37)
!44 = !DILocation(line: 29, column: 31, scope: !33)
!45 = !DILocation(line: 35, column: 14, scope: !12)
!46 = !DILocation(line: 35, column: 12, scope: !12)
!47 = !DILocation(line: 37, column: 5, scope: !12)
!48 = !DILocation(line: 39, column: 5, scope: !12)
!49 = !DILocation(line: 40, column: 1, scope: !12)

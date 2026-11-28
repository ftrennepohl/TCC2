; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/leading_bit_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/leading_bit_count.c"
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
  %count = alloca i32, align 4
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
  store i32 783586325, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar6 = load i32, i32* %switchVar
  switch i32 %switchVar6, label %switchDefault [
    i32 783586325, label %first
    i32 -1331096270, label %if.then
    i32 90397587, label %if.end
    i32 -886483025, label %for.cond
    i32 1555635848, label %for.body
    i32 1562683104, label %if.then2
    i32 -1485080771, label %if.end3
    i32 1095738800, label %for.inc
    i32 -1361465467, label %for.end
    i32 72877911, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -1331096270, i32 90397587
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 72877911, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %count, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 -886483025, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !32
  %3 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %2, %3, !dbg !35
  %4 = select i1 %cmp1, i32 1555635848, i32 -1361465467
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
  %9 = xor i32 %8, -1
  %10 = xor i32 -2147483648, -1
  %11 = xor i32 -1753951023, -1
  %12 = or i32 %9, %10
  %13 = or i32 -1753951023, %11
  %14 = xor i32 %12, -1
  %15 = and i32 %14, %13
  %and = and i32 %8, -2147483648, !dbg !44
  %tobool = icmp ne i32 %15, 0, !dbg !44
  %16 = select i1 %tobool, i32 1562683104, i32 -1485080771
  store i32 %16, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %17 = load i32, i32* %count, align 4, !dbg !45
  %18 = add i32 %17, -1601890568
  %19 = add i32 %18, 1
  %20 = sub i32 %19, -1601890568
  %inc = add nsw i32 %17, 1, !dbg !45
  store i32 %20, i32* %count, align 4, !dbg !45
  store i32 -1485080771, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  store i32 1095738800, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %21 = load i32, i32* %i, align 4, !dbg !47
  %22 = add i32 %21, 625998261
  %23 = add i32 %22, 1
  %24 = sub i32 %23, 625998261
  %inc4 = add nsw i32 %21, 1, !dbg !47
  store i32 %24, i32* %i, align 4, !dbg !47
  store i32 -886483025, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %25 = load i32, i32* %count, align 4, !dbg !48
  store i32 %25, i32* @result, align 4, !dbg !49
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !50
  store i32 0, i32* %retval, align 4, !dbg !51
  store i32 72877911, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %26 = load i32, i32* %retval, align 4, !dbg !52
  ret i32 %26, !dbg !52

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end3, %if.then2, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/leading_bit_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/leading_bit_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!19 = !DILocation(line: 23, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 23, type: !15)
!21 = !DILocation(line: 23, column: 26, scope: !12)
!22 = !DILocation(line: 24, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!24 = !DILocation(line: 24, column: 14, scope: !23)
!25 = !DILocation(line: 25, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 24, column: 20)
!27 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 28, type: !7)
!28 = !DILocation(line: 28, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 30, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 5)
!31 = !DILocation(line: 30, column: 14, scope: !30)
!32 = !DILocation(line: 30, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 30, column: 5)
!34 = !DILocation(line: 30, column: 25, scope: !33)
!35 = !DILocation(line: 30, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 31, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 30, column: 36)
!38 = !DILocation(line: 31, column: 13, scope: !37)
!39 = !DILocation(line: 31, column: 26, scope: !37)
!40 = !DILocation(line: 31, column: 31, scope: !37)
!41 = !DILocation(line: 31, column: 21, scope: !37)
!42 = !DILocation(line: 33, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !37, file: !6, line: 33, column: 13)
!44 = !DILocation(line: 33, column: 19, scope: !43)
!45 = !DILocation(line: 34, column: 18, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !6, line: 33, column: 32)
!47 = !DILocation(line: 30, column: 31, scope: !33)
!48 = !DILocation(line: 39, column: 14, scope: !12)
!49 = !DILocation(line: 39, column: 12, scope: !12)
!50 = !DILocation(line: 41, column: 5, scope: !12)
!51 = !DILocation(line: 43, column: 5, scope: !12)
!52 = !DILocation(line: 44, column: 1, scope: !12)

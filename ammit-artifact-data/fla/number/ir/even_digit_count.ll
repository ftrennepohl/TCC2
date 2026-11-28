; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_count(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 2093955590, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar5 = load i32, i32* %switchVar
  switch i32 %switchVar5, label %switchDefault [
    i32 2093955590, label %first
    i32 670557854, label %if.then
    i32 -1035112768, label %if.end
    i32 778655149, label %if.then2
    i32 1961273085, label %if.end3
    i32 1066441618, label %while.cond
    i32 2143638308, label %while.body
    i32 -225514441, label %while.end
    i32 2056094629, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp eq i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 670557854, i32 -1035112768
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !20
  store i32 2056094629, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp slt i32 %2, 0, !dbg !24
  %3 = select i1 %cmp1, i32 778655149, i32 1961273085
  store i32 %3, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %4 = load i32, i32* %n.addr, align 4, !dbg !25
  %sub = sub nsw i32 0, %4, !dbg !27
  store i32 %sub, i32* %n.addr, align 4, !dbg !28
  store i32 1961273085, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 0, i32* %count, align 4, !dbg !30
  store i32 1066441618, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %5 = load i32, i32* %n.addr, align 4, !dbg !31
  %cmp4 = icmp sgt i32 %5, 0, !dbg !32
  %6 = select i1 %cmp4, i32 2143638308, i32 -225514441
  store i32 %6, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %7 = load i32, i32* %n.addr, align 4, !dbg !33
  %div = sdiv i32 %7, 10, !dbg !35
  store i32 %div, i32* %n.addr, align 4, !dbg !36
  %8 = load i32, i32* %count, align 4, !dbg !37
  %inc = add nsw i32 %8, 1, !dbg !37
  store i32 %inc, i32* %count, align 4, !dbg !37
  store i32 1066441618, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %9 = load i32, i32* %count, align 4, !dbg !38
  store i32 %9, i32* %retval, align 4, !dbg !39
  store i32 2056094629, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %10 = load i32, i32* %retval, align 4, !dbg !40
  ret i32 %10, !dbg !40

loopEnd:                                          ; preds = %while.end, %while.body, %while.cond, %if.end3, %if.then2, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !41 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %even_digit_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %digits = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !47, metadata !DIExpression()), !dbg !48
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !49, metadata !DIExpression()), !dbg !50
  %0 = load i32, i32* %argc.addr, align 4, !dbg !51
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1310949168, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 -1310949168, label %first
    i32 509502388, label %if.then
    i32 1789346646, label %if.end
    i32 1921845041, label %for.cond
    i32 -1958916391, label %for.body
    i32 553527463, label %if.then4
    i32 -707144810, label %if.end5
    i32 -1272686142, label %for.inc
    i32 -1417833869, label %for.end
    i32 -910611801, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !53
  %1 = select i1 %cmp, i32 509502388, i32 1789346646
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !54
  store i32 -910611801, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %even_digit_count, metadata !56, metadata !DIExpression()), !dbg !57
  store i32 0, i32* %even_digit_count, align 4, !dbg !57
  call void @llvm.dbg.declare(metadata i32* %i, metadata !58, metadata !DIExpression()), !dbg !60
  store i32 1, i32* %i, align 4, !dbg !60
  store i32 1921845041, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !61
  %3 = load i32, i32* %argc.addr, align 4, !dbg !63
  %cmp1 = icmp slt i32 %2, %3, !dbg !64
  %4 = select i1 %cmp1, i32 -1958916391, i32 -1417833869
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !65, metadata !DIExpression()), !dbg !67
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !68
  %6 = load i32, i32* %i, align 4, !dbg !69
  %idxprom = sext i32 %6 to i64, !dbg !68
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !68
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !68
  %call = call i32 @atoi(i8* %7), !dbg !70
  store i32 %call, i32* %value, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata i32* %digits, metadata !71, metadata !DIExpression()), !dbg !72
  %8 = load i32, i32* %value, align 4, !dbg !73
  %call2 = call i32 @digit_count(i32 %8), !dbg !74
  store i32 %call2, i32* %digits, align 4, !dbg !72
  %9 = load i32, i32* %digits, align 4, !dbg !75
  %rem = srem i32 %9, 2, !dbg !77
  %cmp3 = icmp eq i32 %rem, 0, !dbg !78
  %10 = select i1 %cmp3, i32 553527463, i32 -707144810
  store i32 %10, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %11 = load i32, i32* %even_digit_count, align 4, !dbg !79
  %inc = add nsw i32 %11, 1, !dbg !79
  store i32 %inc, i32* %even_digit_count, align 4, !dbg !79
  store i32 -707144810, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 -1272686142, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %12 = load i32, i32* %i, align 4, !dbg !81
  %inc6 = add nsw i32 %12, 1, !dbg !81
  store i32 %inc6, i32* %i, align 4, !dbg !81
  store i32 1921845041, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %13 = load i32, i32* %even_digit_count, align 4, !dbg !82
  store i32 %13, i32* @result, align 4, !dbg !83
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !84
  store i32 0, i32* %retval, align 4, !dbg !85
  store i32 -910611801, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %14 = load i32, i32* %retval, align 4, !dbg !86
  ret i32 %14, !dbg !86

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end5, %if.then4, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/even_digit_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_count", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!16 = !DILocation(line: 23, column: 21, scope: !12)
!17 = !DILocation(line: 24, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!19 = !DILocation(line: 24, column: 11, scope: !18)
!20 = !DILocation(line: 25, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 24, column: 17)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 11, scope: !23)
!25 = !DILocation(line: 28, column: 14, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 16)
!27 = !DILocation(line: 28, column: 13, scope: !26)
!28 = !DILocation(line: 28, column: 11, scope: !26)
!29 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 30, type: !7)
!30 = !DILocation(line: 30, column: 9, scope: !12)
!31 = !DILocation(line: 31, column: 12, scope: !12)
!32 = !DILocation(line: 31, column: 14, scope: !12)
!33 = !DILocation(line: 32, column: 13, scope: !34)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 19)
!35 = !DILocation(line: 32, column: 15, scope: !34)
!36 = !DILocation(line: 32, column: 11, scope: !34)
!37 = !DILocation(line: 33, column: 14, scope: !34)
!38 = !DILocation(line: 35, column: 12, scope: !12)
!39 = !DILocation(line: 35, column: 5, scope: !12)
!40 = !DILocation(line: 36, column: 1, scope: !12)
!41 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 38, type: !42, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{!7, !7, !44}
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!46 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!47 = !DILocalVariable(name: "argc", arg: 1, scope: !41, file: !6, line: 38, type: !7)
!48 = !DILocation(line: 38, column: 14, scope: !41)
!49 = !DILocalVariable(name: "argv", arg: 2, scope: !41, file: !6, line: 38, type: !44)
!50 = !DILocation(line: 38, column: 26, scope: !41)
!51 = !DILocation(line: 39, column: 9, scope: !52)
!52 = distinct !DILexicalBlock(scope: !41, file: !6, line: 39, column: 9)
!53 = !DILocation(line: 39, column: 14, scope: !52)
!54 = !DILocation(line: 40, column: 9, scope: !55)
!55 = distinct !DILexicalBlock(scope: !52, file: !6, line: 39, column: 20)
!56 = !DILocalVariable(name: "even_digit_count", scope: !41, file: !6, line: 43, type: !7)
!57 = !DILocation(line: 43, column: 9, scope: !41)
!58 = !DILocalVariable(name: "i", scope: !59, file: !6, line: 45, type: !7)
!59 = distinct !DILexicalBlock(scope: !41, file: !6, line: 45, column: 5)
!60 = !DILocation(line: 45, column: 14, scope: !59)
!61 = !DILocation(line: 45, column: 21, scope: !62)
!62 = distinct !DILexicalBlock(scope: !59, file: !6, line: 45, column: 5)
!63 = !DILocation(line: 45, column: 25, scope: !62)
!64 = !DILocation(line: 45, column: 23, scope: !62)
!65 = !DILocalVariable(name: "value", scope: !66, file: !6, line: 46, type: !7)
!66 = distinct !DILexicalBlock(scope: !62, file: !6, line: 45, column: 36)
!67 = !DILocation(line: 46, column: 13, scope: !66)
!68 = !DILocation(line: 46, column: 26, scope: !66)
!69 = !DILocation(line: 46, column: 31, scope: !66)
!70 = !DILocation(line: 46, column: 21, scope: !66)
!71 = !DILocalVariable(name: "digits", scope: !66, file: !6, line: 47, type: !7)
!72 = !DILocation(line: 47, column: 13, scope: !66)
!73 = !DILocation(line: 47, column: 34, scope: !66)
!74 = !DILocation(line: 47, column: 22, scope: !66)
!75 = !DILocation(line: 48, column: 13, scope: !76)
!76 = distinct !DILexicalBlock(scope: !66, file: !6, line: 48, column: 13)
!77 = !DILocation(line: 48, column: 20, scope: !76)
!78 = !DILocation(line: 48, column: 24, scope: !76)
!79 = !DILocation(line: 49, column: 29, scope: !80)
!80 = distinct !DILexicalBlock(scope: !76, file: !6, line: 48, column: 30)
!81 = !DILocation(line: 45, column: 31, scope: !62)
!82 = !DILocation(line: 53, column: 14, scope: !41)
!83 = !DILocation(line: 53, column: 12, scope: !41)
!84 = !DILocation(line: 55, column: 5, scope: !41)
!85 = !DILocation(line: 57, column: 5, scope: !41)
!86 = !DILocation(line: 58, column: 1, scope: !41)

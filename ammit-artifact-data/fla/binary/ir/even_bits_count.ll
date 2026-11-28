; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/even_bits_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/even_bits_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %even_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %bits = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1018978601, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 1018978601, label %first
    i32 2026956421, label %if.then
    i32 -591657374, label %if.end
    i32 -556359558, label %for.cond
    i32 425670216, label %for.body
    i32 -1128838341, label %if.then4
    i32 -1644439952, label %if.end5
    i32 -1822651517, label %for.inc
    i32 -1469159544, label %for.end
    i32 869652785, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 2026956421, i32 -591657374
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 869652785, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %even_count, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %even_count, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 -556359558, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !32
  %3 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %2, %3, !dbg !35
  %4 = select i1 %cmp1, i32 425670216, i32 -1469159544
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
  call void @llvm.dbg.declare(metadata i32* %bits, metadata !42, metadata !DIExpression()), !dbg !43
  %8 = load i32, i32* %value, align 4, !dbg !44
  %call2 = call i32 @bitcount(i32 %8), !dbg !45
  store i32 %call2, i32* %bits, align 4, !dbg !43
  %9 = load i32, i32* %bits, align 4, !dbg !46
  %rem = srem i32 %9, 2, !dbg !48
  %cmp3 = icmp eq i32 %rem, 0, !dbg !49
  %10 = select i1 %cmp3, i32 -1128838341, i32 -1644439952
  store i32 %10, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %11 = load i32, i32* %even_count, align 4, !dbg !50
  %inc = add nsw i32 %11, 1, !dbg !50
  store i32 %inc, i32* %even_count, align 4, !dbg !50
  store i32 -1644439952, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 -1822651517, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %12 = load i32, i32* %i, align 4, !dbg !52
  %inc6 = add nsw i32 %12, 1, !dbg !52
  store i32 %inc6, i32* %i, align 4, !dbg !52
  store i32 -556359558, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %13 = load i32, i32* %even_count, align 4, !dbg !53
  store i32 %13, i32* @result, align 4, !dbg !54
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !55
  store i32 0, i32* %retval, align 4, !dbg !56
  store i32 869652785, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %14 = load i32, i32* %retval, align 4, !dbg !57
  ret i32 %14, !dbg !57

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end5, %if.then4, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @bitcount(i32 %n) #0 !dbg !58 {
entry:
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !61, metadata !DIExpression()), !dbg !62
  call void @llvm.dbg.declare(metadata i32* %count, metadata !63, metadata !DIExpression()), !dbg !64
  store i32 0, i32* %count, align 4, !dbg !64
  %switchVar = alloca i32
  store i32 -1724618533, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1724618533, label %while.cond
    i32 1216272014, label %while.body
    i32 1613165147, label %while.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %n.addr, align 4, !dbg !65
  %tobool = icmp ne i32 %0, 0, !dbg !66
  %1 = select i1 %tobool, i32 1216272014, i32 1613165147
  store i32 %1, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !67
  %and = and i32 %2, 1, !dbg !69
  %3 = load i32, i32* %count, align 4, !dbg !70
  %add = add nsw i32 %3, %and, !dbg !70
  store i32 %add, i32* %count, align 4, !dbg !70
  %4 = load i32, i32* %n.addr, align 4, !dbg !71
  %shr = ashr i32 %4, 1, !dbg !71
  store i32 %shr, i32* %n.addr, align 4, !dbg !71
  store i32 -1724618533, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %5 = load i32, i32* %count, align 4, !dbg !72
  ret i32 %5, !dbg !73

loopEnd:                                          ; preds = %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/even_bits_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/even_bits_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 31, type: !13, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 31, type: !7)
!19 = !DILocation(line: 31, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 31, type: !15)
!21 = !DILocation(line: 31, column: 26, scope: !12)
!22 = !DILocation(line: 32, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 9)
!24 = !DILocation(line: 32, column: 14, scope: !23)
!25 = !DILocation(line: 33, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 32, column: 20)
!27 = !DILocalVariable(name: "even_count", scope: !12, file: !6, line: 36, type: !7)
!28 = !DILocation(line: 36, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 38, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 38, column: 5)
!31 = !DILocation(line: 38, column: 14, scope: !30)
!32 = !DILocation(line: 38, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 38, column: 5)
!34 = !DILocation(line: 38, column: 25, scope: !33)
!35 = !DILocation(line: 38, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 39, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 38, column: 36)
!38 = !DILocation(line: 39, column: 13, scope: !37)
!39 = !DILocation(line: 39, column: 26, scope: !37)
!40 = !DILocation(line: 39, column: 31, scope: !37)
!41 = !DILocation(line: 39, column: 21, scope: !37)
!42 = !DILocalVariable(name: "bits", scope: !37, file: !6, line: 40, type: !7)
!43 = !DILocation(line: 40, column: 13, scope: !37)
!44 = !DILocation(line: 40, column: 29, scope: !37)
!45 = !DILocation(line: 40, column: 20, scope: !37)
!46 = !DILocation(line: 41, column: 14, scope: !47)
!47 = distinct !DILexicalBlock(scope: !37, file: !6, line: 41, column: 13)
!48 = !DILocation(line: 41, column: 19, scope: !47)
!49 = !DILocation(line: 41, column: 24, scope: !47)
!50 = !DILocation(line: 42, column: 23, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !6, line: 41, column: 30)
!52 = !DILocation(line: 38, column: 31, scope: !33)
!53 = !DILocation(line: 47, column: 14, scope: !12)
!54 = !DILocation(line: 47, column: 12, scope: !12)
!55 = !DILocation(line: 49, column: 5, scope: !12)
!56 = !DILocation(line: 51, column: 5, scope: !12)
!57 = !DILocation(line: 52, column: 1, scope: !12)
!58 = distinct !DISubprogram(name: "bitcount", scope: !6, file: !6, line: 22, type: !59, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!59 = !DISubroutineType(types: !60)
!60 = !{!7, !7}
!61 = !DILocalVariable(name: "n", arg: 1, scope: !58, file: !6, line: 22, type: !7)
!62 = !DILocation(line: 22, column: 25, scope: !58)
!63 = !DILocalVariable(name: "count", scope: !58, file: !6, line: 23, type: !7)
!64 = !DILocation(line: 23, column: 9, scope: !58)
!65 = !DILocation(line: 24, column: 12, scope: !58)
!66 = !DILocation(line: 24, column: 5, scope: !58)
!67 = !DILocation(line: 25, column: 19, scope: !68)
!68 = distinct !DILexicalBlock(scope: !58, file: !6, line: 24, column: 15)
!69 = !DILocation(line: 25, column: 21, scope: !68)
!70 = !DILocation(line: 25, column: 15, scope: !68)
!71 = !DILocation(line: 26, column: 11, scope: !68)
!72 = !DILocation(line: 28, column: 12, scope: !58)
!73 = !DILocation(line: 28, column: 5, scope: !58)

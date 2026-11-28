; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c"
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
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %hamming = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1032594686, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar4 = load i32, i32* %switchVar
  switch i32 %switchVar4, label %switchDefault [
    i32 1032594686, label %first
    i32 618000563, label %if.then
    i32 -1724133922, label %if.end
    i32 -1335080886, label %for.cond
    i32 -1360707798, label %for.body
    i32 -338108909, label %for.inc
    i32 -1487785820, label %for.end
    i32 1866169518, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 618000563, i32 -1724133922
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 1866169518, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %sum, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 -1335080886, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !32
  %3 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %2, %3, !dbg !35
  %4 = select i1 %cmp1, i32 -1360707798, i32 -1487785820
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
  %9 = load i32, i32* %sum, align 4, !dbg !43
  %add = add nsw i32 %9, %8, !dbg !43
  store i32 %add, i32* %sum, align 4, !dbg !43
  store i32 -338108909, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %10 = load i32, i32* %i, align 4, !dbg !44
  %inc = add nsw i32 %10, 1, !dbg !44
  store i32 %inc, i32* %i, align 4, !dbg !44
  store i32 -1335080886, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hamming, metadata !45, metadata !DIExpression()), !dbg !46
  %11 = load i32, i32* %sum, align 4, !dbg !47
  %call2 = call i32 @bitcount(i32 %11), !dbg !48
  store i32 %call2, i32* %hamming, align 4, !dbg !46
  %12 = load i32, i32* %hamming, align 4, !dbg !49
  store i32 %12, i32* @result, align 4, !dbg !50
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !51
  store i32 0, i32* %retval, align 4, !dbg !52
  store i32 1866169518, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !53
  ret i32 %13, !dbg !53

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @bitcount(i32 %n) #0 !dbg !54 {
entry:
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !57, metadata !DIExpression()), !dbg !58
  call void @llvm.dbg.declare(metadata i32* %count, metadata !59, metadata !DIExpression()), !dbg !60
  store i32 0, i32* %count, align 4, !dbg !60
  %switchVar = alloca i32
  store i32 -1345307594, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1345307594, label %while.cond
    i32 -1030511290, label %while.body
    i32 -1448886813, label %while.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %n.addr, align 4, !dbg !61
  %tobool = icmp ne i32 %0, 0, !dbg !62
  %1 = select i1 %tobool, i32 -1030511290, i32 -1448886813
  store i32 %1, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !63
  %and = and i32 %2, 1, !dbg !65
  %3 = load i32, i32* %count, align 4, !dbg !66
  %add = add nsw i32 %3, %and, !dbg !66
  store i32 %add, i32* %count, align 4, !dbg !66
  %4 = load i32, i32* %n.addr, align 4, !dbg !67
  %shr = ashr i32 %4, 1, !dbg !67
  store i32 %shr, i32* %n.addr, align 4, !dbg !67
  store i32 -1345307594, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %5 = load i32, i32* %count, align 4, !dbg !68
  ret i32 %5, !dbg !69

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/hamming_weight_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 32, type: !13, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 32, type: !7)
!19 = !DILocation(line: 32, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 32, type: !15)
!21 = !DILocation(line: 32, column: 26, scope: !12)
!22 = !DILocation(line: 33, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 9)
!24 = !DILocation(line: 33, column: 14, scope: !23)
!25 = !DILocation(line: 34, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 33, column: 20)
!27 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 37, type: !7)
!28 = !DILocation(line: 37, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 39, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 39, column: 5)
!31 = !DILocation(line: 39, column: 14, scope: !30)
!32 = !DILocation(line: 39, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 39, column: 5)
!34 = !DILocation(line: 39, column: 25, scope: !33)
!35 = !DILocation(line: 39, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 40, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 39, column: 36)
!38 = !DILocation(line: 40, column: 13, scope: !37)
!39 = !DILocation(line: 40, column: 26, scope: !37)
!40 = !DILocation(line: 40, column: 31, scope: !37)
!41 = !DILocation(line: 40, column: 21, scope: !37)
!42 = !DILocation(line: 41, column: 16, scope: !37)
!43 = !DILocation(line: 41, column: 13, scope: !37)
!44 = !DILocation(line: 39, column: 31, scope: !33)
!45 = !DILocalVariable(name: "hamming", scope: !12, file: !6, line: 44, type: !7)
!46 = !DILocation(line: 44, column: 9, scope: !12)
!47 = !DILocation(line: 44, column: 28, scope: !12)
!48 = !DILocation(line: 44, column: 19, scope: !12)
!49 = !DILocation(line: 47, column: 14, scope: !12)
!50 = !DILocation(line: 47, column: 12, scope: !12)
!51 = !DILocation(line: 49, column: 5, scope: !12)
!52 = !DILocation(line: 51, column: 5, scope: !12)
!53 = !DILocation(line: 52, column: 1, scope: !12)
!54 = distinct !DISubprogram(name: "bitcount", scope: !6, file: !6, line: 23, type: !55, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!55 = !DISubroutineType(types: !56)
!56 = !{!7, !7}
!57 = !DILocalVariable(name: "n", arg: 1, scope: !54, file: !6, line: 23, type: !7)
!58 = !DILocation(line: 23, column: 25, scope: !54)
!59 = !DILocalVariable(name: "count", scope: !54, file: !6, line: 24, type: !7)
!60 = !DILocation(line: 24, column: 9, scope: !54)
!61 = !DILocation(line: 25, column: 12, scope: !54)
!62 = !DILocation(line: 25, column: 5, scope: !54)
!63 = !DILocation(line: 26, column: 19, scope: !64)
!64 = distinct !DILexicalBlock(scope: !54, file: !6, line: 25, column: 15)
!65 = !DILocation(line: 26, column: 21, scope: !64)
!66 = !DILocation(line: 26, column: 15, scope: !64)
!67 = !DILocation(line: 27, column: 11, scope: !64)
!68 = !DILocation(line: 29, column: 12, scope: !54)
!69 = !DILocation(line: 29, column: 5, scope: !54)

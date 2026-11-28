; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -285701214, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 -285701214, label %first
    i32 41550184, label %if.then
    i32 -1783132750, label %if.end
    i32 -641084617, label %for.cond
    i32 -868426410, label %for.body
    i32 1787474042, label %if.then3
    i32 368526920, label %if.then5
    i32 -1454258546, label %if.end8
    i32 1672543931, label %if.end9
    i32 483513589, label %for.inc
    i32 -70362792, label %for.end
    i32 1165164616, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !19
  %1 = select i1 %cmp, i32 41550184, i32 -1783132750
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 1165164616, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !22, metadata !DIExpression()), !dbg !23
  store i32 1, i32* %sum, align 4, !dbg !23
  call void @llvm.dbg.declare(metadata i32* %i, metadata !24, metadata !DIExpression()), !dbg !26
  store i32 2, i32* %i, align 4, !dbg !26
  store i32 -641084617, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !27
  %3 = load i32, i32* %i, align 4, !dbg !29
  %mul = mul nsw i32 %2, %3, !dbg !30
  %4 = load i32, i32* %n.addr, align 4, !dbg !31
  %cmp1 = icmp sle i32 %mul, %4, !dbg !32
  %5 = select i1 %cmp1, i32 -868426410, i32 -70362792
  store i32 %5, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %6 = load i32, i32* %n.addr, align 4, !dbg !33
  %7 = load i32, i32* %i, align 4, !dbg !36
  %rem = srem i32 %6, %7, !dbg !37
  %cmp2 = icmp eq i32 %rem, 0, !dbg !38
  %8 = select i1 %cmp2, i32 1787474042, i32 1672543931
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %9 = load i32, i32* %i, align 4, !dbg !39
  %10 = load i32, i32* %sum, align 4, !dbg !41
  %add = add nsw i32 %10, %9, !dbg !41
  store i32 %add, i32* %sum, align 4, !dbg !41
  %11 = load i32, i32* %i, align 4, !dbg !42
  %12 = load i32, i32* %n.addr, align 4, !dbg !44
  %13 = load i32, i32* %i, align 4, !dbg !45
  %div = sdiv i32 %12, %13, !dbg !46
  %cmp4 = icmp ne i32 %11, %div, !dbg !47
  %14 = select i1 %cmp4, i32 368526920, i32 -1454258546
  store i32 %14, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %15 = load i32, i32* %n.addr, align 4, !dbg !48
  %16 = load i32, i32* %i, align 4, !dbg !50
  %div6 = sdiv i32 %15, %16, !dbg !51
  %17 = load i32, i32* %sum, align 4, !dbg !52
  %add7 = add nsw i32 %17, %div6, !dbg !52
  store i32 %add7, i32* %sum, align 4, !dbg !52
  store i32 -1454258546, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 1672543931, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  store i32 483513589, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %18 = load i32, i32* %i, align 4, !dbg !53
  %inc = add nsw i32 %18, 1, !dbg !53
  store i32 %inc, i32* %i, align 4, !dbg !53
  store i32 -641084617, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %19 = load i32, i32* %sum, align 4, !dbg !54
  %20 = load i32, i32* %n.addr, align 4, !dbg !55
  %cmp10 = icmp eq i32 %19, %20, !dbg !56
  %conv = zext i1 %cmp10 to i32, !dbg !56
  store i32 %conv, i32* %retval, align 4, !dbg !57
  store i32 1165164616, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %21 = load i32, i32* %retval, align 4, !dbg !58
  ret i32 %21, !dbg !58

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end9, %if.end8, %if.then5, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !59 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %perfect_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !65, metadata !DIExpression()), !dbg !66
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !67, metadata !DIExpression()), !dbg !68
  %0 = load i32, i32* %argc.addr, align 4, !dbg !69
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 711812604, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 711812604, label %first
    i32 1446724929, label %if.then
    i32 803780363, label %if.end
    i32 -560171390, label %for.cond
    i32 -292846175, label %for.body
    i32 1641585953, label %if.then3
    i32 -460533534, label %if.end4
    i32 -911780720, label %for.inc
    i32 -235397770, label %for.end
    i32 -982363681, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !71
  %1 = select i1 %cmp, i32 1446724929, i32 803780363
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !72
  store i32 -982363681, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %perfect_count, metadata !74, metadata !DIExpression()), !dbg !75
  store i32 0, i32* %perfect_count, align 4, !dbg !75
  call void @llvm.dbg.declare(metadata i32* %i, metadata !76, metadata !DIExpression()), !dbg !78
  store i32 1, i32* %i, align 4, !dbg !78
  store i32 -560171390, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !79
  %3 = load i32, i32* %argc.addr, align 4, !dbg !81
  %cmp1 = icmp slt i32 %2, %3, !dbg !82
  %4 = select i1 %cmp1, i32 -292846175, i32 -235397770
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !83, metadata !DIExpression()), !dbg !85
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !86
  %6 = load i32, i32* %i, align 4, !dbg !87
  %idxprom = sext i32 %6 to i64, !dbg !86
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !86
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !86
  %call = call i32 @atoi(i8* %7), !dbg !88
  store i32 %call, i32* %value, align 4, !dbg !85
  %8 = load i32, i32* %value, align 4, !dbg !89
  %call2 = call i32 @is_perfect(i32 %8), !dbg !91
  %tobool = icmp ne i32 %call2, 0, !dbg !91
  %9 = select i1 %tobool, i32 1641585953, i32 -460533534
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %perfect_count, align 4, !dbg !92
  %inc = add nsw i32 %10, 1, !dbg !92
  store i32 %inc, i32* %perfect_count, align 4, !dbg !92
  store i32 -460533534, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -911780720, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !94
  %inc5 = add nsw i32 %11, 1, !dbg !94
  store i32 %inc5, i32* %i, align 4, !dbg !94
  store i32 -560171390, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %perfect_count, align 4, !dbg !95
  store i32 %12, i32* @result, align 4, !dbg !96
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !97
  store i32 0, i32* %retval, align 4, !dbg !98
  store i32 -982363681, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !99
  ret i32 %13, !dbg !99

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 20, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 28, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 17)
!22 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 30, type: !7)
!23 = !DILocation(line: 30, column: 9, scope: !12)
!24 = !DILocalVariable(name: "i", scope: !25, file: !6, line: 31, type: !7)
!25 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 5)
!26 = !DILocation(line: 31, column: 14, scope: !25)
!27 = !DILocation(line: 31, column: 21, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !6, line: 31, column: 5)
!29 = !DILocation(line: 31, column: 25, scope: !28)
!30 = !DILocation(line: 31, column: 23, scope: !28)
!31 = !DILocation(line: 31, column: 30, scope: !28)
!32 = !DILocation(line: 31, column: 27, scope: !28)
!33 = !DILocation(line: 32, column: 13, scope: !34)
!34 = distinct !DILexicalBlock(scope: !35, file: !6, line: 32, column: 13)
!35 = distinct !DILexicalBlock(scope: !28, file: !6, line: 31, column: 38)
!36 = !DILocation(line: 32, column: 17, scope: !34)
!37 = !DILocation(line: 32, column: 15, scope: !34)
!38 = !DILocation(line: 32, column: 19, scope: !34)
!39 = !DILocation(line: 33, column: 20, scope: !40)
!40 = distinct !DILexicalBlock(scope: !34, file: !6, line: 32, column: 25)
!41 = !DILocation(line: 33, column: 17, scope: !40)
!42 = !DILocation(line: 34, column: 17, scope: !43)
!43 = distinct !DILexicalBlock(scope: !40, file: !6, line: 34, column: 17)
!44 = !DILocation(line: 34, column: 22, scope: !43)
!45 = !DILocation(line: 34, column: 26, scope: !43)
!46 = !DILocation(line: 34, column: 24, scope: !43)
!47 = !DILocation(line: 34, column: 19, scope: !43)
!48 = !DILocation(line: 35, column: 24, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 34, column: 29)
!50 = !DILocation(line: 35, column: 28, scope: !49)
!51 = !DILocation(line: 35, column: 26, scope: !49)
!52 = !DILocation(line: 35, column: 21, scope: !49)
!53 = !DILocation(line: 31, column: 34, scope: !28)
!54 = !DILocation(line: 39, column: 12, scope: !12)
!55 = !DILocation(line: 39, column: 19, scope: !12)
!56 = !DILocation(line: 39, column: 16, scope: !12)
!57 = !DILocation(line: 39, column: 5, scope: !12)
!58 = !DILocation(line: 40, column: 1, scope: !12)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !60, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!60 = !DISubroutineType(types: !61)
!61 = !{!7, !7, !62}
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!65 = !DILocalVariable(name: "argc", arg: 1, scope: !59, file: !6, line: 42, type: !7)
!66 = !DILocation(line: 42, column: 14, scope: !59)
!67 = !DILocalVariable(name: "argv", arg: 2, scope: !59, file: !6, line: 42, type: !62)
!68 = !DILocation(line: 42, column: 26, scope: !59)
!69 = !DILocation(line: 43, column: 9, scope: !70)
!70 = distinct !DILexicalBlock(scope: !59, file: !6, line: 43, column: 9)
!71 = !DILocation(line: 43, column: 14, scope: !70)
!72 = !DILocation(line: 44, column: 9, scope: !73)
!73 = distinct !DILexicalBlock(scope: !70, file: !6, line: 43, column: 20)
!74 = !DILocalVariable(name: "perfect_count", scope: !59, file: !6, line: 47, type: !7)
!75 = !DILocation(line: 47, column: 9, scope: !59)
!76 = !DILocalVariable(name: "i", scope: !77, file: !6, line: 49, type: !7)
!77 = distinct !DILexicalBlock(scope: !59, file: !6, line: 49, column: 5)
!78 = !DILocation(line: 49, column: 14, scope: !77)
!79 = !DILocation(line: 49, column: 21, scope: !80)
!80 = distinct !DILexicalBlock(scope: !77, file: !6, line: 49, column: 5)
!81 = !DILocation(line: 49, column: 25, scope: !80)
!82 = !DILocation(line: 49, column: 23, scope: !80)
!83 = !DILocalVariable(name: "value", scope: !84, file: !6, line: 50, type: !7)
!84 = distinct !DILexicalBlock(scope: !80, file: !6, line: 49, column: 36)
!85 = !DILocation(line: 50, column: 13, scope: !84)
!86 = !DILocation(line: 50, column: 26, scope: !84)
!87 = !DILocation(line: 50, column: 31, scope: !84)
!88 = !DILocation(line: 50, column: 21, scope: !84)
!89 = !DILocation(line: 51, column: 24, scope: !90)
!90 = distinct !DILexicalBlock(scope: !84, file: !6, line: 51, column: 13)
!91 = !DILocation(line: 51, column: 13, scope: !90)
!92 = !DILocation(line: 52, column: 26, scope: !93)
!93 = distinct !DILexicalBlock(scope: !90, file: !6, line: 51, column: 32)
!94 = !DILocation(line: 49, column: 31, scope: !80)
!95 = !DILocation(line: 56, column: 14, scope: !59)
!96 = !DILocation(line: 56, column: 12, scope: !59)
!97 = !DILocation(line: 58, column: 5, scope: !59)
!98 = !DILocation(line: 60, column: 5, scope: !59)
!99 = !DILocation(line: 61, column: 1, scope: !59)

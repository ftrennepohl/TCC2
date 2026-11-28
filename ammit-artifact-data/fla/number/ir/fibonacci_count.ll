; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect_square(i32 %n) #0 !dbg !14 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %0 = load i32, i32* %n.addr, align 4, !dbg !19
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1843627614, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar6 = load i32, i32* %switchVar
  switch i32 %switchVar6, label %switchDefault [
    i32 1843627614, label %first
    i32 176615303, label %if.then
    i32 -2098556047, label %if.end
    i32 -472869165, label %for.cond
    i32 1272256183, label %for.body
    i32 15226857, label %if.then4
    i32 331681703, label %if.end5
    i32 -1916659090, label %for.inc
    i32 -1058307309, label %for.end
    i32 -682755816, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !21
  %1 = select i1 %cmp, i32 176615303, i32 -2098556047
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !22
  store i32 -682755816, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !24, metadata !DIExpression()), !dbg !26
  store i32 0, i32* %i, align 4, !dbg !26
  store i32 -472869165, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !27
  %3 = load i32, i32* %i, align 4, !dbg !29
  %mul = mul nsw i32 %2, %3, !dbg !30
  %4 = load i32, i32* %n.addr, align 4, !dbg !31
  %cmp1 = icmp sle i32 %mul, %4, !dbg !32
  %5 = select i1 %cmp1, i32 1272256183, i32 -1058307309
  store i32 %5, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %6 = load i32, i32* %i, align 4, !dbg !33
  %7 = load i32, i32* %i, align 4, !dbg !36
  %mul2 = mul nsw i32 %6, %7, !dbg !37
  %8 = load i32, i32* %n.addr, align 4, !dbg !38
  %cmp3 = icmp eq i32 %mul2, %8, !dbg !39
  %9 = select i1 %cmp3, i32 15226857, i32 331681703
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !40
  store i32 -682755816, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 -1916659090, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %10 = load i32, i32* %i, align 4, !dbg !42
  %inc = add nsw i32 %10, 1, !dbg !42
  store i32 %inc, i32* %i, align 4, !dbg !42
  store i32 -472869165, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !43
  store i32 -682755816, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %11 = load i32, i32* %retval, align 4, !dbg !44
  ret i32 %11, !dbg !44

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end5, %if.then4, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_fibonacci(i32 %n) #0 !dbg !45 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i64, align 8
  %test1 = alloca i64, align 8
  %test2 = alloca i64, align 8
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !46, metadata !DIExpression()), !dbg !47
  %0 = load i32, i32* %n.addr, align 4, !dbg !48
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1621466931, i32* %switchVar
  %.reg2mem9 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 -1621466931, label %first
    i32 -408221626, label %if.then
    i32 -215309503, label %if.end
    i32 -1657237767, label %lor.rhs
    i32 -1252634219, label %lor.end
    i32 681885552, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !50
  %1 = select i1 %cmp, i32 -408221626, i32 -215309503
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !51
  store i32 681885552, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %x, metadata !53, metadata !DIExpression()), !dbg !54
  %2 = load i32, i32* %n.addr, align 4, !dbg !55
  %conv = sext i32 %2 to i64, !dbg !56
  store i64 %conv, i64* %x, align 8, !dbg !54
  call void @llvm.dbg.declare(metadata i64* %test1, metadata !57, metadata !DIExpression()), !dbg !58
  %3 = load i64, i64* %x, align 8, !dbg !59
  %mul = mul nsw i64 5, %3, !dbg !60
  %4 = load i64, i64* %x, align 8, !dbg !61
  %mul1 = mul nsw i64 %mul, %4, !dbg !62
  %add = add nsw i64 %mul1, 4, !dbg !63
  store i64 %add, i64* %test1, align 8, !dbg !58
  call void @llvm.dbg.declare(metadata i64* %test2, metadata !64, metadata !DIExpression()), !dbg !65
  %5 = load i64, i64* %x, align 8, !dbg !66
  %mul2 = mul nsw i64 5, %5, !dbg !67
  %6 = load i64, i64* %x, align 8, !dbg !68
  %mul3 = mul nsw i64 %mul2, %6, !dbg !69
  %sub = sub nsw i64 %mul3, 4, !dbg !70
  store i64 %sub, i64* %test2, align 8, !dbg !65
  %7 = load i64, i64* %test1, align 8, !dbg !71
  %conv4 = trunc i64 %7 to i32, !dbg !72
  %call = call i32 @is_perfect_square(i32 %conv4), !dbg !73
  %tobool = icmp ne i32 %call, 0, !dbg !73
  %8 = select i1 %tobool, i32 -1252634219, i32 -1657237767
  store i32 %8, i32* %switchVar
  store i1 true, i1* %.reg2mem9
  br label %loopEnd

lor.rhs:                                          ; preds = %loopEntry
  %9 = load i64, i64* %test2, align 8, !dbg !74
  %conv5 = trunc i64 %9 to i32, !dbg !75
  %call6 = call i32 @is_perfect_square(i32 %conv5), !dbg !76
  %tobool7 = icmp ne i32 %call6, 0, !dbg !77
  store i32 -1252634219, i32* %switchVar
  store i1 %tobool7, i1* %.reg2mem9
  br label %loopEnd

lor.end:                                          ; preds = %loopEntry
  %.reload10 = load i1, i1* %.reg2mem9
  %lor.ext = zext i1 %.reload10 to i32, !dbg !77
  store i32 %lor.ext, i32* %retval, align 4, !dbg !78
  store i32 681885552, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %10 = load i32, i32* %retval, align 4, !dbg !79
  ret i32 %10, !dbg !79

loopEnd:                                          ; preds = %lor.end, %lor.rhs, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !80 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %fibonacci_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !86, metadata !DIExpression()), !dbg !87
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !88, metadata !DIExpression()), !dbg !89
  %0 = load i32, i32* %argc.addr, align 4, !dbg !90
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 872418676, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 872418676, label %first
    i32 -1569241869, label %if.then
    i32 -362324774, label %if.end
    i32 -761780002, label %for.cond
    i32 -423170826, label %for.body
    i32 -1512544857, label %if.then3
    i32 -413793561, label %if.end4
    i32 1915173400, label %for.inc
    i32 -25307039, label %for.end
    i32 -2076558987, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !92
  %1 = select i1 %cmp, i32 -1569241869, i32 -362324774
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !93
  store i32 -2076558987, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %fibonacci_count, metadata !95, metadata !DIExpression()), !dbg !96
  store i32 0, i32* %fibonacci_count, align 4, !dbg !96
  call void @llvm.dbg.declare(metadata i32* %i, metadata !97, metadata !DIExpression()), !dbg !99
  store i32 1, i32* %i, align 4, !dbg !99
  store i32 -761780002, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !100
  %3 = load i32, i32* %argc.addr, align 4, !dbg !102
  %cmp1 = icmp slt i32 %2, %3, !dbg !103
  %4 = select i1 %cmp1, i32 -423170826, i32 -25307039
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !104, metadata !DIExpression()), !dbg !106
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !107
  %6 = load i32, i32* %i, align 4, !dbg !108
  %idxprom = sext i32 %6 to i64, !dbg !107
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !107
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !107
  %call = call i32 @atoi(i8* %7), !dbg !109
  store i32 %call, i32* %value, align 4, !dbg !106
  %8 = load i32, i32* %value, align 4, !dbg !110
  %call2 = call i32 @is_fibonacci(i32 %8), !dbg !112
  %tobool = icmp ne i32 %call2, 0, !dbg !112
  %9 = select i1 %tobool, i32 -1512544857, i32 -413793561
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %fibonacci_count, align 4, !dbg !113
  %inc = add nsw i32 %10, 1, !dbg !113
  store i32 %inc, i32* %fibonacci_count, align 4, !dbg !113
  store i32 -413793561, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 1915173400, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !115
  %inc5 = add nsw i32 %11, 1, !dbg !115
  store i32 %inc5, i32* %i, align 4, !dbg !115
  store i32 -761780002, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %fibonacci_count, align 4, !dbg !116
  store i32 %12, i32* @result, align 4, !dbg !117
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !118
  store i32 0, i32* %retval, align 4, !dbg !119
  store i32 -2076558987, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !120
  ret i32 %13, !dbg !120

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/number/fibonacci_count.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "is_perfect_square", scope: !9, file: !9, line: 26, type: !15, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7}
!17 = !DILocalVariable(name: "n", arg: 1, scope: !14, file: !9, line: 26, type: !7)
!18 = !DILocation(line: 26, column: 27, scope: !14)
!19 = !DILocation(line: 27, column: 9, scope: !20)
!20 = distinct !DILexicalBlock(scope: !14, file: !9, line: 27, column: 9)
!21 = !DILocation(line: 27, column: 11, scope: !20)
!22 = !DILocation(line: 28, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !20, file: !9, line: 27, column: 16)
!24 = !DILocalVariable(name: "i", scope: !25, file: !9, line: 30, type: !7)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 30, column: 5)
!26 = !DILocation(line: 30, column: 14, scope: !25)
!27 = !DILocation(line: 30, column: 21, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 30, column: 5)
!29 = !DILocation(line: 30, column: 25, scope: !28)
!30 = !DILocation(line: 30, column: 23, scope: !28)
!31 = !DILocation(line: 30, column: 30, scope: !28)
!32 = !DILocation(line: 30, column: 27, scope: !28)
!33 = !DILocation(line: 31, column: 13, scope: !34)
!34 = distinct !DILexicalBlock(scope: !35, file: !9, line: 31, column: 13)
!35 = distinct !DILexicalBlock(scope: !28, file: !9, line: 30, column: 38)
!36 = !DILocation(line: 31, column: 17, scope: !34)
!37 = !DILocation(line: 31, column: 15, scope: !34)
!38 = !DILocation(line: 31, column: 22, scope: !34)
!39 = !DILocation(line: 31, column: 19, scope: !34)
!40 = !DILocation(line: 32, column: 13, scope: !41)
!41 = distinct !DILexicalBlock(scope: !34, file: !9, line: 31, column: 25)
!42 = !DILocation(line: 30, column: 34, scope: !28)
!43 = !DILocation(line: 35, column: 5, scope: !14)
!44 = !DILocation(line: 36, column: 1, scope: !14)
!45 = distinct !DISubprogram(name: "is_fibonacci", scope: !9, file: !9, line: 40, type: !15, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!46 = !DILocalVariable(name: "n", arg: 1, scope: !45, file: !9, line: 40, type: !7)
!47 = !DILocation(line: 40, column: 22, scope: !45)
!48 = !DILocation(line: 41, column: 9, scope: !49)
!49 = distinct !DILexicalBlock(scope: !45, file: !9, line: 41, column: 9)
!50 = !DILocation(line: 41, column: 11, scope: !49)
!51 = !DILocation(line: 42, column: 9, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !9, line: 41, column: 16)
!53 = !DILocalVariable(name: "x", scope: !45, file: !9, line: 44, type: !6)
!54 = !DILocation(line: 44, column: 15, scope: !45)
!55 = !DILocation(line: 44, column: 30, scope: !45)
!56 = !DILocation(line: 44, column: 19, scope: !45)
!57 = !DILocalVariable(name: "test1", scope: !45, file: !9, line: 45, type: !6)
!58 = !DILocation(line: 45, column: 15, scope: !45)
!59 = !DILocation(line: 45, column: 27, scope: !45)
!60 = !DILocation(line: 45, column: 25, scope: !45)
!61 = !DILocation(line: 45, column: 31, scope: !45)
!62 = !DILocation(line: 45, column: 29, scope: !45)
!63 = !DILocation(line: 45, column: 33, scope: !45)
!64 = !DILocalVariable(name: "test2", scope: !45, file: !9, line: 46, type: !6)
!65 = !DILocation(line: 46, column: 15, scope: !45)
!66 = !DILocation(line: 46, column: 27, scope: !45)
!67 = !DILocation(line: 46, column: 25, scope: !45)
!68 = !DILocation(line: 46, column: 31, scope: !45)
!69 = !DILocation(line: 46, column: 29, scope: !45)
!70 = !DILocation(line: 46, column: 33, scope: !45)
!71 = !DILocation(line: 47, column: 35, scope: !45)
!72 = !DILocation(line: 47, column: 30, scope: !45)
!73 = !DILocation(line: 47, column: 12, scope: !45)
!74 = !DILocation(line: 47, column: 68, scope: !45)
!75 = !DILocation(line: 47, column: 63, scope: !45)
!76 = !DILocation(line: 47, column: 45, scope: !45)
!77 = !DILocation(line: 47, column: 42, scope: !45)
!78 = !DILocation(line: 47, column: 5, scope: !45)
!79 = !DILocation(line: 48, column: 1, scope: !45)
!80 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 50, type: !81, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!81 = !DISubroutineType(types: !82)
!82 = !{!7, !7, !83}
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 64)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!85 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!86 = !DILocalVariable(name: "argc", arg: 1, scope: !80, file: !9, line: 50, type: !7)
!87 = !DILocation(line: 50, column: 14, scope: !80)
!88 = !DILocalVariable(name: "argv", arg: 2, scope: !80, file: !9, line: 50, type: !83)
!89 = !DILocation(line: 50, column: 26, scope: !80)
!90 = !DILocation(line: 51, column: 9, scope: !91)
!91 = distinct !DILexicalBlock(scope: !80, file: !9, line: 51, column: 9)
!92 = !DILocation(line: 51, column: 14, scope: !91)
!93 = !DILocation(line: 52, column: 9, scope: !94)
!94 = distinct !DILexicalBlock(scope: !91, file: !9, line: 51, column: 20)
!95 = !DILocalVariable(name: "fibonacci_count", scope: !80, file: !9, line: 55, type: !7)
!96 = !DILocation(line: 55, column: 9, scope: !80)
!97 = !DILocalVariable(name: "i", scope: !98, file: !9, line: 57, type: !7)
!98 = distinct !DILexicalBlock(scope: !80, file: !9, line: 57, column: 5)
!99 = !DILocation(line: 57, column: 14, scope: !98)
!100 = !DILocation(line: 57, column: 21, scope: !101)
!101 = distinct !DILexicalBlock(scope: !98, file: !9, line: 57, column: 5)
!102 = !DILocation(line: 57, column: 25, scope: !101)
!103 = !DILocation(line: 57, column: 23, scope: !101)
!104 = !DILocalVariable(name: "value", scope: !105, file: !9, line: 58, type: !7)
!105 = distinct !DILexicalBlock(scope: !101, file: !9, line: 57, column: 36)
!106 = !DILocation(line: 58, column: 13, scope: !105)
!107 = !DILocation(line: 58, column: 26, scope: !105)
!108 = !DILocation(line: 58, column: 31, scope: !105)
!109 = !DILocation(line: 58, column: 21, scope: !105)
!110 = !DILocation(line: 59, column: 26, scope: !111)
!111 = distinct !DILexicalBlock(scope: !105, file: !9, line: 59, column: 13)
!112 = !DILocation(line: 59, column: 13, scope: !111)
!113 = !DILocation(line: 60, column: 28, scope: !114)
!114 = distinct !DILexicalBlock(scope: !111, file: !9, line: 59, column: 34)
!115 = !DILocation(line: 57, column: 31, scope: !101)
!116 = !DILocation(line: 64, column: 14, scope: !80)
!117 = !DILocation(line: 64, column: 12, scope: !80)
!118 = !DILocation(line: 66, column: 5, scope: !80)
!119 = !DILocation(line: 68, column: 5, scope: !80)
!120 = !DILocation(line: 69, column: 1, scope: !80)

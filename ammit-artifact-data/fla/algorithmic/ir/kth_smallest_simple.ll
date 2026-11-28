; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32*, i32** %a.addr, align 8, !dbg !23
  %1 = load i32, i32* %0, align 4, !dbg !24
  store i32 %1, i32* %tmp, align 4, !dbg !22
  %2 = load i32*, i32** %b.addr, align 8, !dbg !25
  %3 = load i32, i32* %2, align 4, !dbg !26
  %4 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %3, i32* %4, align 4, !dbg !28
  %5 = load i32, i32* %tmp, align 4, !dbg !29
  %6 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %5, i32* %6, align 4, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @bubble_sort(i32* %arr, i32 %n) #0 !dbg !33 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !38, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.declare(metadata i32* %i, metadata !40, metadata !DIExpression()), !dbg !42
  store i32 0, i32* %i, align 4, !dbg !42
  %switchVar = alloca i32
  store i32 -785529900, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar17 = load i32, i32* %switchVar
  switch i32 %switchVar17, label %switchDefault [
    i32 -785529900, label %for.cond
    i32 848675510, label %for.body
    i32 -992459310, label %for.cond1
    i32 -1910977733, label %for.body5
    i32 1577755668, label %if.then
    i32 954170730, label %if.end
    i32 1317105279, label %for.inc
    i32 -2057925103, label %for.end
    i32 1831994462, label %for.inc14
    i32 -401338258, label %for.end16
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !43
  %1 = load i32, i32* %n.addr, align 4, !dbg !45
  %sub = sub nsw i32 %1, 1, !dbg !46
  %cmp = icmp slt i32 %0, %sub, !dbg !47
  %2 = select i1 %cmp, i32 848675510, i32 -401338258
  store i32 %2, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !48, metadata !DIExpression()), !dbg !51
  store i32 0, i32* %j, align 4, !dbg !51
  store i32 -992459310, i32* %switchVar
  br label %loopEnd

for.cond1:                                        ; preds = %loopEntry
  %3 = load i32, i32* %j, align 4, !dbg !52
  %4 = load i32, i32* %n.addr, align 4, !dbg !54
  %5 = load i32, i32* %i, align 4, !dbg !55
  %sub2 = sub nsw i32 %4, %5, !dbg !56
  %sub3 = sub nsw i32 %sub2, 1, !dbg !57
  %cmp4 = icmp slt i32 %3, %sub3, !dbg !58
  %6 = select i1 %cmp4, i32 -1910977733, i32 -2057925103
  store i32 %6, i32* %switchVar
  br label %loopEnd

for.body5:                                        ; preds = %loopEntry
  %7 = load i32*, i32** %arr.addr, align 8, !dbg !59
  %8 = load i32, i32* %j, align 4, !dbg !62
  %idxprom = sext i32 %8 to i64, !dbg !59
  %arrayidx = getelementptr inbounds i32, i32* %7, i64 %idxprom, !dbg !59
  %9 = load i32, i32* %arrayidx, align 4, !dbg !59
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !63
  %11 = load i32, i32* %j, align 4, !dbg !64
  %add = add nsw i32 %11, 1, !dbg !65
  %idxprom6 = sext i32 %add to i64, !dbg !63
  %arrayidx7 = getelementptr inbounds i32, i32* %10, i64 %idxprom6, !dbg !63
  %12 = load i32, i32* %arrayidx7, align 4, !dbg !63
  %cmp8 = icmp sgt i32 %9, %12, !dbg !66
  %13 = select i1 %cmp8, i32 1577755668, i32 954170730
  store i32 %13, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %14 = load i32*, i32** %arr.addr, align 8, !dbg !67
  %15 = load i32, i32* %j, align 4, !dbg !69
  %idxprom9 = sext i32 %15 to i64, !dbg !67
  %arrayidx10 = getelementptr inbounds i32, i32* %14, i64 %idxprom9, !dbg !67
  %16 = load i32*, i32** %arr.addr, align 8, !dbg !70
  %17 = load i32, i32* %j, align 4, !dbg !71
  %add11 = add nsw i32 %17, 1, !dbg !72
  %idxprom12 = sext i32 %add11 to i64, !dbg !70
  %arrayidx13 = getelementptr inbounds i32, i32* %16, i64 %idxprom12, !dbg !70
  call void @swap(i32* %arrayidx10, i32* %arrayidx13), !dbg !73
  store i32 954170730, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 1317105279, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %18 = load i32, i32* %j, align 4, !dbg !74
  %inc = add nsw i32 %18, 1, !dbg !74
  store i32 %inc, i32* %j, align 4, !dbg !74
  store i32 -992459310, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 1831994462, i32* %switchVar
  br label %loopEnd

for.inc14:                                        ; preds = %loopEntry
  %19 = load i32, i32* %i, align 4, !dbg !75
  %inc15 = add nsw i32 %19, 1, !dbg !75
  store i32 %inc15, i32* %i, align 4, !dbg !75
  store i32 -785529900, i32* %switchVar
  br label %loopEnd

for.end16:                                        ; preds = %loopEntry
  ret void, !dbg !76

loopEnd:                                          ; preds = %for.inc14, %for.end, %for.inc, %if.end, %if.then, %for.body5, %for.cond1, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !77 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %k = alloca i32, align 4
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %kth = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !83, metadata !DIExpression()), !dbg !84
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !85, metadata !DIExpression()), !dbg !86
  %0 = load i32, i32* %argc.addr, align 4, !dbg !87
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1073555605, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 -1073555605, label %first
    i32 -664127957, label %if.then
    i32 -88788355, label %if.end
    i32 -1137084749, label %lor.lhs.false
    i32 1153865460, label %if.then3
    i32 1101005207, label %if.end4
    i32 1730276882, label %if.then6
    i32 -370837749, label %if.end7
    i32 -1368045925, label %for.cond
    i32 -158118758, label %for.body
    i32 -1072100029, label %for.inc
    i32 -913142308, label %for.end
    i32 -342562310, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !89
  %1 = select i1 %cmp, i32 -664127957, i32 -88788355
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !90
  store i32 -342562310, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !92, metadata !DIExpression()), !dbg !93
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !94
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !94
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !94
  %call = call i32 @atoi(i8* %3), !dbg !95
  store i32 %call, i32* %k, align 4, !dbg !93
  call void @llvm.dbg.declare(metadata i32* %n, metadata !96, metadata !DIExpression()), !dbg !97
  %4 = load i32, i32* %argc.addr, align 4, !dbg !98
  %sub = sub nsw i32 %4, 2, !dbg !99
  store i32 %sub, i32* %n, align 4, !dbg !97
  %5 = load i32, i32* %k, align 4, !dbg !100
  %cmp1 = icmp slt i32 %5, 1, !dbg !102
  %6 = select i1 %cmp1, i32 1153865460, i32 -1137084749
  store i32 %6, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %7 = load i32, i32* %k, align 4, !dbg !103
  %8 = load i32, i32* %n, align 4, !dbg !104
  %cmp2 = icmp sgt i32 %7, %8, !dbg !105
  %9 = select i1 %cmp2, i32 1153865460, i32 1101005207
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !106
  store i32 -342562310, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !108, metadata !DIExpression()), !dbg !109
  %10 = load i32, i32* %n, align 4, !dbg !110
  %conv = sext i32 %10 to i64, !dbg !110
  %mul = mul i64 %conv, 4, !dbg !111
  %call5 = call i8* @malloc(i64 %mul), !dbg !112
  %11 = bitcast i8* %call5 to i32*, !dbg !113
  store i32* %11, i32** %arr, align 8, !dbg !109
  %12 = load i32*, i32** %arr, align 8, !dbg !114
  %tobool = icmp ne i32* %12, null, !dbg !114
  %13 = select i1 %tobool, i32 -370837749, i32 1730276882
  store i32 %13, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !116
  store i32 -342562310, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !118, metadata !DIExpression()), !dbg !120
  store i32 0, i32* %i, align 4, !dbg !120
  store i32 -1368045925, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %14 = load i32, i32* %i, align 4, !dbg !121
  %15 = load i32, i32* %n, align 4, !dbg !123
  %cmp8 = icmp slt i32 %14, %15, !dbg !124
  %16 = select i1 %cmp8, i32 -158118758, i32 -913142308
  store i32 %16, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %17 = load i8**, i8*** %argv.addr, align 8, !dbg !125
  %18 = load i32, i32* %i, align 4, !dbg !127
  %add = add nsw i32 %18, 2, !dbg !128
  %idxprom = sext i32 %add to i64, !dbg !125
  %arrayidx10 = getelementptr inbounds i8*, i8** %17, i64 %idxprom, !dbg !125
  %19 = load i8*, i8** %arrayidx10, align 8, !dbg !125
  %call11 = call i32 @atoi(i8* %19), !dbg !129
  %20 = load i32*, i32** %arr, align 8, !dbg !130
  %21 = load i32, i32* %i, align 4, !dbg !131
  %idxprom12 = sext i32 %21 to i64, !dbg !130
  %arrayidx13 = getelementptr inbounds i32, i32* %20, i64 %idxprom12, !dbg !130
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !132
  store i32 -1072100029, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %22 = load i32, i32* %i, align 4, !dbg !133
  %inc = add nsw i32 %22, 1, !dbg !133
  store i32 %inc, i32* %i, align 4, !dbg !133
  store i32 -1368045925, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %23 = load i32*, i32** %arr, align 8, !dbg !134
  %24 = load i32, i32* %n, align 4, !dbg !135
  call void @bubble_sort(i32* %23, i32 %24), !dbg !136
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !137, metadata !DIExpression()), !dbg !138
  %25 = load i32*, i32** %arr, align 8, !dbg !139
  %26 = load i32, i32* %k, align 4, !dbg !140
  %sub14 = sub nsw i32 %26, 1, !dbg !141
  %idxprom15 = sext i32 %sub14 to i64, !dbg !139
  %arrayidx16 = getelementptr inbounds i32, i32* %25, i64 %idxprom15, !dbg !139
  %27 = load i32, i32* %arrayidx16, align 4, !dbg !139
  store i32 %27, i32* %kth, align 4, !dbg !138
  %28 = load i32, i32* %kth, align 4, !dbg !142
  store i32 %28, i32* @result, align 4, !dbg !143
  %29 = load i32*, i32** %arr, align 8, !dbg !144
  %30 = bitcast i32* %29 to i8*, !dbg !144
  call void @free(i8* %30), !dbg !145
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !146
  store i32 0, i32* %retval, align 4, !dbg !147
  store i32 -342562310, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %31 = load i32, i32* %retval, align 4, !dbg !148
  ret i32 %31, !dbg !148

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end7, %if.then6, %if.end4, %if.then3, %lor.lhs.false, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 25, type: !6)
!18 = !DILocation(line: 25, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 25, type: !6)
!20 = !DILocation(line: 25, column: 24, scope: !14)
!21 = !DILocalVariable(name: "tmp", scope: !14, file: !9, line: 26, type: !7)
!22 = !DILocation(line: 26, column: 9, scope: !14)
!23 = !DILocation(line: 26, column: 16, scope: !14)
!24 = !DILocation(line: 26, column: 15, scope: !14)
!25 = !DILocation(line: 27, column: 11, scope: !14)
!26 = !DILocation(line: 27, column: 10, scope: !14)
!27 = !DILocation(line: 27, column: 6, scope: !14)
!28 = !DILocation(line: 27, column: 8, scope: !14)
!29 = !DILocation(line: 28, column: 10, scope: !14)
!30 = !DILocation(line: 28, column: 6, scope: !14)
!31 = !DILocation(line: 28, column: 8, scope: !14)
!32 = !DILocation(line: 29, column: 1, scope: !14)
!33 = distinct !DISubprogram(name: "bubble_sort", scope: !9, file: !9, line: 31, type: !34, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{null, !6, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 31, type: !6)
!37 = !DILocation(line: 31, column: 22, scope: !33)
!38 = !DILocalVariable(name: "n", arg: 2, scope: !33, file: !9, line: 31, type: !7)
!39 = !DILocation(line: 31, column: 33, scope: !33)
!40 = !DILocalVariable(name: "i", scope: !41, file: !9, line: 32, type: !7)
!41 = distinct !DILexicalBlock(scope: !33, file: !9, line: 32, column: 5)
!42 = !DILocation(line: 32, column: 14, scope: !41)
!43 = !DILocation(line: 32, column: 21, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 32, column: 5)
!45 = !DILocation(line: 32, column: 25, scope: !44)
!46 = !DILocation(line: 32, column: 27, scope: !44)
!47 = !DILocation(line: 32, column: 23, scope: !44)
!48 = !DILocalVariable(name: "j", scope: !49, file: !9, line: 33, type: !7)
!49 = distinct !DILexicalBlock(scope: !50, file: !9, line: 33, column: 9)
!50 = distinct !DILexicalBlock(scope: !44, file: !9, line: 32, column: 37)
!51 = !DILocation(line: 33, column: 18, scope: !49)
!52 = !DILocation(line: 33, column: 25, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !9, line: 33, column: 9)
!54 = !DILocation(line: 33, column: 29, scope: !53)
!55 = !DILocation(line: 33, column: 33, scope: !53)
!56 = !DILocation(line: 33, column: 31, scope: !53)
!57 = !DILocation(line: 33, column: 35, scope: !53)
!58 = !DILocation(line: 33, column: 27, scope: !53)
!59 = !DILocation(line: 34, column: 17, scope: !60)
!60 = distinct !DILexicalBlock(scope: !61, file: !9, line: 34, column: 17)
!61 = distinct !DILexicalBlock(scope: !53, file: !9, line: 33, column: 45)
!62 = !DILocation(line: 34, column: 21, scope: !60)
!63 = !DILocation(line: 34, column: 26, scope: !60)
!64 = !DILocation(line: 34, column: 30, scope: !60)
!65 = !DILocation(line: 34, column: 32, scope: !60)
!66 = !DILocation(line: 34, column: 24, scope: !60)
!67 = !DILocation(line: 35, column: 23, scope: !68)
!68 = distinct !DILexicalBlock(scope: !60, file: !9, line: 34, column: 38)
!69 = !DILocation(line: 35, column: 27, scope: !68)
!70 = !DILocation(line: 35, column: 32, scope: !68)
!71 = !DILocation(line: 35, column: 36, scope: !68)
!72 = !DILocation(line: 35, column: 38, scope: !68)
!73 = !DILocation(line: 35, column: 17, scope: !68)
!74 = !DILocation(line: 33, column: 40, scope: !53)
!75 = !DILocation(line: 32, column: 32, scope: !44)
!76 = !DILocation(line: 39, column: 1, scope: !33)
!77 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 41, type: !78, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!78 = !DISubroutineType(types: !79)
!79 = !{!7, !7, !80}
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 64)
!82 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!83 = !DILocalVariable(name: "argc", arg: 1, scope: !77, file: !9, line: 41, type: !7)
!84 = !DILocation(line: 41, column: 14, scope: !77)
!85 = !DILocalVariable(name: "argv", arg: 2, scope: !77, file: !9, line: 41, type: !80)
!86 = !DILocation(line: 41, column: 26, scope: !77)
!87 = !DILocation(line: 42, column: 9, scope: !88)
!88 = distinct !DILexicalBlock(scope: !77, file: !9, line: 42, column: 9)
!89 = !DILocation(line: 42, column: 14, scope: !88)
!90 = !DILocation(line: 43, column: 9, scope: !91)
!91 = distinct !DILexicalBlock(scope: !88, file: !9, line: 42, column: 20)
!92 = !DILocalVariable(name: "k", scope: !77, file: !9, line: 46, type: !7)
!93 = !DILocation(line: 46, column: 9, scope: !77)
!94 = !DILocation(line: 46, column: 18, scope: !77)
!95 = !DILocation(line: 46, column: 13, scope: !77)
!96 = !DILocalVariable(name: "n", scope: !77, file: !9, line: 47, type: !7)
!97 = !DILocation(line: 47, column: 9, scope: !77)
!98 = !DILocation(line: 47, column: 13, scope: !77)
!99 = !DILocation(line: 47, column: 18, scope: !77)
!100 = !DILocation(line: 49, column: 9, scope: !101)
!101 = distinct !DILexicalBlock(scope: !77, file: !9, line: 49, column: 9)
!102 = !DILocation(line: 49, column: 11, scope: !101)
!103 = !DILocation(line: 49, column: 18, scope: !101)
!104 = !DILocation(line: 49, column: 22, scope: !101)
!105 = !DILocation(line: 49, column: 20, scope: !101)
!106 = !DILocation(line: 50, column: 9, scope: !107)
!107 = distinct !DILexicalBlock(scope: !101, file: !9, line: 49, column: 25)
!108 = !DILocalVariable(name: "arr", scope: !77, file: !9, line: 53, type: !6)
!109 = !DILocation(line: 53, column: 10, scope: !77)
!110 = !DILocation(line: 53, column: 30, scope: !77)
!111 = !DILocation(line: 53, column: 32, scope: !77)
!112 = !DILocation(line: 53, column: 23, scope: !77)
!113 = !DILocation(line: 53, column: 16, scope: !77)
!114 = !DILocation(line: 54, column: 10, scope: !115)
!115 = distinct !DILexicalBlock(scope: !77, file: !9, line: 54, column: 9)
!116 = !DILocation(line: 55, column: 9, scope: !117)
!117 = distinct !DILexicalBlock(scope: !115, file: !9, line: 54, column: 15)
!118 = !DILocalVariable(name: "i", scope: !119, file: !9, line: 58, type: !7)
!119 = distinct !DILexicalBlock(scope: !77, file: !9, line: 58, column: 5)
!120 = !DILocation(line: 58, column: 14, scope: !119)
!121 = !DILocation(line: 58, column: 21, scope: !122)
!122 = distinct !DILexicalBlock(scope: !119, file: !9, line: 58, column: 5)
!123 = !DILocation(line: 58, column: 25, scope: !122)
!124 = !DILocation(line: 58, column: 23, scope: !122)
!125 = !DILocation(line: 59, column: 23, scope: !126)
!126 = distinct !DILexicalBlock(scope: !122, file: !9, line: 58, column: 33)
!127 = !DILocation(line: 59, column: 28, scope: !126)
!128 = !DILocation(line: 59, column: 30, scope: !126)
!129 = !DILocation(line: 59, column: 18, scope: !126)
!130 = !DILocation(line: 59, column: 9, scope: !126)
!131 = !DILocation(line: 59, column: 13, scope: !126)
!132 = !DILocation(line: 59, column: 16, scope: !126)
!133 = !DILocation(line: 58, column: 28, scope: !122)
!134 = !DILocation(line: 62, column: 17, scope: !77)
!135 = !DILocation(line: 62, column: 22, scope: !77)
!136 = !DILocation(line: 62, column: 5, scope: !77)
!137 = !DILocalVariable(name: "kth", scope: !77, file: !9, line: 64, type: !7)
!138 = !DILocation(line: 64, column: 9, scope: !77)
!139 = !DILocation(line: 64, column: 15, scope: !77)
!140 = !DILocation(line: 64, column: 19, scope: !77)
!141 = !DILocation(line: 64, column: 21, scope: !77)
!142 = !DILocation(line: 66, column: 14, scope: !77)
!143 = !DILocation(line: 66, column: 12, scope: !77)
!144 = !DILocation(line: 68, column: 10, scope: !77)
!145 = !DILocation(line: 68, column: 5, scope: !77)
!146 = !DILocation(line: 70, column: 5, scope: !77)
!147 = !DILocation(line: 71, column: 5, scope: !77)
!148 = !DILocation(line: 72, column: 1, scope: !77)

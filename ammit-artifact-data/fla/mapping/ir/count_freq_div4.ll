; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !18 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %hist = alloca %struct.Pair*, align 8
  %hist_size = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %found = alloca i32, align 4
  %j = alloca i32, align 4
  %count_div4 = alloca i32, align 4
  %i33 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !24, metadata !DIExpression()), !dbg !25
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !26, metadata !DIExpression()), !dbg !27
  %0 = load i32, i32* %argc.addr, align 4, !dbg !28
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 475028282, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar50 = load i32, i32* %switchVar
  switch i32 %switchVar50, label %switchDefault [
    i32 475028282, label %first
    i32 -1086690555, label %if.then
    i32 -2132012342, label %if.end
    i32 -1073877773, label %if.then1
    i32 -1430216117, label %if.end2
    i32 -1830205067, label %for.cond
    i32 -1798873491, label %for.body
    i32 902851564, label %for.cond6
    i32 -1517232344, label %for.body9
    i32 -1375583447, label %if.then15
    i32 -1248859606, label %if.end18
    i32 1751204481, label %for.inc
    i32 -1326779430, label %for.end
    i32 -1801979137, label %if.then21
    i32 -745454926, label %if.end29
    i32 -1119973562, label %for.inc30
    i32 1937645156, label %for.end32
    i32 -2043950207, label %for.cond34
    i32 -471730200, label %for.body37
    i32 -209256011, label %if.then43
    i32 -1619637727, label %if.end45
    i32 -541791890, label %for.inc46
    i32 529607239, label %for.end48
    i32 -2110139506, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !30
  %1 = select i1 %cmp, i32 -1086690555, i32 -2132012342
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !31
  store i32 -2110139506, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !33, metadata !DIExpression()), !dbg !34
  %2 = load i32, i32* %argc.addr, align 4, !dbg !35
  %sub = sub nsw i32 %2, 1, !dbg !36
  %conv = sext i32 %sub to i64, !dbg !37
  %mul = mul i64 %conv, 8, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %3 = bitcast i8* %call to %struct.Pair*, !dbg !40
  store %struct.Pair* %3, %struct.Pair** %hist, align 8, !dbg !34
  %4 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !41
  %tobool = icmp ne %struct.Pair* %4, null, !dbg !41
  %5 = select i1 %tobool, i32 -1430216117, i32 -1073877773
  store i32 %5, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 -2110139506, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !45, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %hist_size, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  store i32 1, i32* %i, align 4, !dbg !49
  store i32 -1830205067, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %6 = load i32, i32* %i, align 4, !dbg !50
  %7 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp3 = icmp slt i32 %6, %7, !dbg !53
  %8 = select i1 %cmp3, i32 -1798873491, i32 1937645156
  store i32 %8, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %10 = load i32, i32* %i, align 4, !dbg !58
  %idxprom = sext i32 %10 to i64, !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %9, i64 %idxprom, !dbg !57
  %11 = load i8*, i8** %arrayidx, align 8, !dbg !57
  %call5 = call i32 @atoi(i8* %11), !dbg !59
  store i32 %call5, i32* %value, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %found, metadata !60, metadata !DIExpression()), !dbg !61
  store i32 0, i32* %found, align 4, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %j, metadata !62, metadata !DIExpression()), !dbg !64
  store i32 0, i32* %j, align 4, !dbg !64
  store i32 902851564, i32* %switchVar
  br label %loopEnd

for.cond6:                                        ; preds = %loopEntry
  %12 = load i32, i32* %j, align 4, !dbg !65
  %13 = load i32, i32* %hist_size, align 4, !dbg !67
  %cmp7 = icmp slt i32 %12, %13, !dbg !68
  %14 = select i1 %cmp7, i32 -1517232344, i32 -1326779430
  store i32 %14, i32* %switchVar
  br label %loopEnd

for.body9:                                        ; preds = %loopEntry
  %15 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !69
  %16 = load i32, i32* %j, align 4, !dbg !72
  %idxprom10 = sext i32 %16 to i64, !dbg !69
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %15, i64 %idxprom10, !dbg !69
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !73
  %17 = load i32, i32* %value12, align 4, !dbg !73
  %18 = load i32, i32* %value, align 4, !dbg !74
  %cmp13 = icmp eq i32 %17, %18, !dbg !75
  %19 = select i1 %cmp13, i32 -1375583447, i32 -1248859606
  store i32 %19, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %20 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !76
  %21 = load i32, i32* %j, align 4, !dbg !78
  %idxprom16 = sext i32 %21 to i64, !dbg !76
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %20, i64 %idxprom16, !dbg !76
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !79
  %22 = load i32, i32* %count, align 4, !dbg !80
  %inc = add nsw i32 %22, 1, !dbg !80
  store i32 %inc, i32* %count, align 4, !dbg !80
  store i32 1, i32* %found, align 4, !dbg !81
  store i32 -1326779430, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  store i32 1751204481, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %23 = load i32, i32* %j, align 4, !dbg !82
  %inc19 = add nsw i32 %23, 1, !dbg !82
  store i32 %inc19, i32* %j, align 4, !dbg !82
  store i32 902851564, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %24 = load i32, i32* %found, align 4, !dbg !83
  %tobool20 = icmp ne i32 %24, 0, !dbg !83
  %25 = select i1 %tobool20, i32 -745454926, i32 -1801979137
  store i32 %25, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  %26 = load i32, i32* %value, align 4, !dbg !85
  %27 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !87
  %28 = load i32, i32* %hist_size, align 4, !dbg !88
  %idxprom22 = sext i32 %28 to i64, !dbg !87
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %27, i64 %idxprom22, !dbg !87
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !89
  store i32 %26, i32* %value24, align 4, !dbg !90
  %29 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !91
  %30 = load i32, i32* %hist_size, align 4, !dbg !92
  %idxprom25 = sext i32 %30 to i64, !dbg !91
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %29, i64 %idxprom25, !dbg !91
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !93
  store i32 1, i32* %count27, align 4, !dbg !94
  %31 = load i32, i32* %hist_size, align 4, !dbg !95
  %inc28 = add nsw i32 %31, 1, !dbg !95
  store i32 %inc28, i32* %hist_size, align 4, !dbg !95
  store i32 -745454926, i32* %switchVar
  br label %loopEnd

if.end29:                                         ; preds = %loopEntry
  store i32 -1119973562, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %32 = load i32, i32* %i, align 4, !dbg !96
  %inc31 = add nsw i32 %32, 1, !dbg !96
  store i32 %inc31, i32* %i, align 4, !dbg !96
  store i32 -1830205067, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count_div4, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 0, i32* %count_div4, align 4, !dbg !98
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !99, metadata !DIExpression()), !dbg !101
  store i32 0, i32* %i33, align 4, !dbg !101
  store i32 -2043950207, i32* %switchVar
  br label %loopEnd

for.cond34:                                       ; preds = %loopEntry
  %33 = load i32, i32* %i33, align 4, !dbg !102
  %34 = load i32, i32* %hist_size, align 4, !dbg !104
  %cmp35 = icmp slt i32 %33, %34, !dbg !105
  %35 = select i1 %cmp35, i32 -471730200, i32 529607239
  store i32 %35, i32* %switchVar
  br label %loopEnd

for.body37:                                       ; preds = %loopEntry
  %36 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !106
  %37 = load i32, i32* %i33, align 4, !dbg !109
  %idxprom38 = sext i32 %37 to i64, !dbg !106
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %36, i64 %idxprom38, !dbg !106
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !110
  %38 = load i32, i32* %count40, align 4, !dbg !110
  %rem = srem i32 %38, 4, !dbg !111
  %cmp41 = icmp eq i32 %rem, 0, !dbg !112
  %39 = select i1 %cmp41, i32 -209256011, i32 -1619637727
  store i32 %39, i32* %switchVar
  br label %loopEnd

if.then43:                                        ; preds = %loopEntry
  %40 = load i32, i32* %count_div4, align 4, !dbg !113
  %inc44 = add nsw i32 %40, 1, !dbg !113
  store i32 %inc44, i32* %count_div4, align 4, !dbg !113
  store i32 -1619637727, i32* %switchVar
  br label %loopEnd

if.end45:                                         ; preds = %loopEntry
  store i32 -541791890, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %41 = load i32, i32* %i33, align 4, !dbg !115
  %inc47 = add nsw i32 %41, 1, !dbg !115
  store i32 %inc47, i32* %i33, align 4, !dbg !115
  store i32 -2043950207, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  %42 = load i32, i32* %count_div4, align 4, !dbg !116
  store i32 %42, i32* @result, align 4, !dbg !117
  %43 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !118
  %44 = bitcast %struct.Pair* %43 to i8*, !dbg !118
  call void @free(i8* %44), !dbg !119
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !120
  store i32 0, i32* %retval, align 4, !dbg !121
  store i32 -2110139506, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %45 = load i32, i32* %retval, align 4, !dbg !122
  ret i32 %45, !dbg !122

loopEnd:                                          ; preds = %for.end48, %for.inc46, %if.end45, %if.then43, %for.body37, %for.cond34, %for.end32, %for.inc30, %if.end29, %if.then21, %for.end, %for.inc, %if.end18, %if.then15, %for.body9, %for.cond6, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_freq_div4.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11, !21}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !DILocalVariable(name: "argc", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!25 = !DILocation(line: 32, column: 14, scope: !18)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !18, file: !8, line: 32, type: !21)
!27 = !DILocation(line: 32, column: 26, scope: !18)
!28 = !DILocation(line: 33, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!30 = !DILocation(line: 33, column: 14, scope: !29)
!31 = !DILocation(line: 34, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !29, file: !8, line: 33, column: 20)
!33 = !DILocalVariable(name: "hist", scope: !18, file: !8, line: 38, type: !6)
!34 = !DILocation(line: 38, column: 18, scope: !18)
!35 = !DILocation(line: 38, column: 48, scope: !18)
!36 = !DILocation(line: 38, column: 53, scope: !18)
!37 = !DILocation(line: 38, column: 47, scope: !18)
!38 = !DILocation(line: 38, column: 58, scope: !18)
!39 = !DILocation(line: 38, column: 40, scope: !18)
!40 = !DILocation(line: 38, column: 25, scope: !18)
!41 = !DILocation(line: 39, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !18, file: !8, line: 39, column: 9)
!43 = !DILocation(line: 40, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !42, file: !8, line: 39, column: 16)
!45 = !DILocalVariable(name: "hist_size", scope: !18, file: !8, line: 43, type: !11)
!46 = !DILocation(line: 43, column: 9, scope: !18)
!47 = !DILocalVariable(name: "i", scope: !48, file: !8, line: 45, type: !11)
!48 = distinct !DILexicalBlock(scope: !18, file: !8, line: 45, column: 5)
!49 = !DILocation(line: 45, column: 14, scope: !48)
!50 = !DILocation(line: 45, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !8, line: 45, column: 5)
!52 = !DILocation(line: 45, column: 25, scope: !51)
!53 = !DILocation(line: 45, column: 23, scope: !51)
!54 = !DILocalVariable(name: "value", scope: !55, file: !8, line: 46, type: !11)
!55 = distinct !DILexicalBlock(scope: !51, file: !8, line: 45, column: 36)
!56 = !DILocation(line: 46, column: 13, scope: !55)
!57 = !DILocation(line: 46, column: 26, scope: !55)
!58 = !DILocation(line: 46, column: 31, scope: !55)
!59 = !DILocation(line: 46, column: 21, scope: !55)
!60 = !DILocalVariable(name: "found", scope: !55, file: !8, line: 47, type: !11)
!61 = !DILocation(line: 47, column: 13, scope: !55)
!62 = !DILocalVariable(name: "j", scope: !63, file: !8, line: 48, type: !11)
!63 = distinct !DILexicalBlock(scope: !55, file: !8, line: 48, column: 9)
!64 = !DILocation(line: 48, column: 18, scope: !63)
!65 = !DILocation(line: 48, column: 25, scope: !66)
!66 = distinct !DILexicalBlock(scope: !63, file: !8, line: 48, column: 9)
!67 = !DILocation(line: 48, column: 29, scope: !66)
!68 = !DILocation(line: 48, column: 27, scope: !66)
!69 = !DILocation(line: 49, column: 17, scope: !70)
!70 = distinct !DILexicalBlock(scope: !71, file: !8, line: 49, column: 17)
!71 = distinct !DILexicalBlock(scope: !66, file: !8, line: 48, column: 45)
!72 = !DILocation(line: 49, column: 22, scope: !70)
!73 = !DILocation(line: 49, column: 25, scope: !70)
!74 = !DILocation(line: 49, column: 34, scope: !70)
!75 = !DILocation(line: 49, column: 31, scope: !70)
!76 = !DILocation(line: 50, column: 17, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !8, line: 49, column: 41)
!78 = !DILocation(line: 50, column: 22, scope: !77)
!79 = !DILocation(line: 50, column: 25, scope: !77)
!80 = !DILocation(line: 50, column: 30, scope: !77)
!81 = !DILocation(line: 51, column: 23, scope: !77)
!82 = !DILocation(line: 48, column: 40, scope: !66)
!83 = !DILocation(line: 55, column: 14, scope: !84)
!84 = distinct !DILexicalBlock(scope: !55, file: !8, line: 55, column: 13)
!85 = !DILocation(line: 56, column: 37, scope: !86)
!86 = distinct !DILexicalBlock(scope: !84, file: !8, line: 55, column: 21)
!87 = !DILocation(line: 56, column: 13, scope: !86)
!88 = !DILocation(line: 56, column: 18, scope: !86)
!89 = !DILocation(line: 56, column: 29, scope: !86)
!90 = !DILocation(line: 56, column: 35, scope: !86)
!91 = !DILocation(line: 57, column: 13, scope: !86)
!92 = !DILocation(line: 57, column: 18, scope: !86)
!93 = !DILocation(line: 57, column: 29, scope: !86)
!94 = !DILocation(line: 57, column: 35, scope: !86)
!95 = !DILocation(line: 58, column: 22, scope: !86)
!96 = !DILocation(line: 45, column: 31, scope: !51)
!97 = !DILocalVariable(name: "count_div4", scope: !18, file: !8, line: 63, type: !11)
!98 = !DILocation(line: 63, column: 9, scope: !18)
!99 = !DILocalVariable(name: "i", scope: !100, file: !8, line: 64, type: !11)
!100 = distinct !DILexicalBlock(scope: !18, file: !8, line: 64, column: 5)
!101 = !DILocation(line: 64, column: 14, scope: !100)
!102 = !DILocation(line: 64, column: 21, scope: !103)
!103 = distinct !DILexicalBlock(scope: !100, file: !8, line: 64, column: 5)
!104 = !DILocation(line: 64, column: 25, scope: !103)
!105 = !DILocation(line: 64, column: 23, scope: !103)
!106 = !DILocation(line: 65, column: 13, scope: !107)
!107 = distinct !DILexicalBlock(scope: !108, file: !8, line: 65, column: 13)
!108 = distinct !DILexicalBlock(scope: !103, file: !8, line: 64, column: 41)
!109 = !DILocation(line: 65, column: 18, scope: !107)
!110 = !DILocation(line: 65, column: 21, scope: !107)
!111 = !DILocation(line: 65, column: 27, scope: !107)
!112 = !DILocation(line: 65, column: 31, scope: !107)
!113 = !DILocation(line: 66, column: 23, scope: !114)
!114 = distinct !DILexicalBlock(scope: !107, file: !8, line: 65, column: 37)
!115 = !DILocation(line: 64, column: 36, scope: !103)
!116 = !DILocation(line: 70, column: 14, scope: !18)
!117 = !DILocation(line: 70, column: 12, scope: !18)
!118 = !DILocation(line: 72, column: 10, scope: !18)
!119 = !DILocation(line: 72, column: 5, scope: !18)
!120 = !DILocation(line: 74, column: 5, scope: !18)
!121 = !DILocation(line: 76, column: 5, scope: !18)
!122 = !DILocation(line: 77, column: 1, scope: !18)

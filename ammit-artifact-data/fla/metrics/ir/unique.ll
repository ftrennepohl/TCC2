; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %unique_count = alloca i32, align 4
  %i8 = alloca i32, align 4
  %is_unique = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1825136906, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar36 = load i32, i32* %switchVar
  switch i32 %switchVar36, label %switchDefault [
    i32 -1825136906, label %first
    i32 -350876341, label %if.then
    i32 363360435, label %if.end
    i32 -1908257901, label %if.then1
    i32 649260263, label %if.end2
    i32 1416256476, label %for.cond
    i32 -1763757208, label %for.body
    i32 -1806831628, label %for.inc
    i32 -1245057253, label %for.end
    i32 -252291352, label %for.cond9
    i32 -552032942, label %for.body12
    i32 1831321872, label %for.cond13
    i32 -1456498266, label %for.body16
    i32 -215675942, label %if.then23
    i32 1192742861, label %if.end24
    i32 -386737303, label %for.inc25
    i32 1257617122, label %for.end27
    i32 2063862723, label %if.then29
    i32 533116080, label %if.end31
    i32 -141872629, label %for.inc32
    i32 -537050801, label %for.end34
    i32 -885487188, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 -350876341, i32 363360435
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 -885487188, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %sub, i32* %count, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %values, metadata !33, metadata !DIExpression()), !dbg !34
  %3 = load i32, i32* %count, align 4, !dbg !35
  %conv = sext i32 %3 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %4 = bitcast i8* %call to i32*, !dbg !38
  store i32* %4, i32** %values, align 8, !dbg !34
  %5 = load i32*, i32** %values, align 8, !dbg !39
  %tobool = icmp ne i32* %5, null, !dbg !39
  %6 = select i1 %tobool, i32 649260263, i32 -1908257901
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -885487188, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 1416256476, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !46
  %8 = load i32, i32* %count, align 4, !dbg !48
  %cmp3 = icmp slt i32 %7, %8, !dbg !49
  %9 = select i1 %cmp3, i32 -1763757208, i32 -1245057253
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %11 = load i32, i32* %i, align 4, !dbg !52
  %add = add nsw i32 %11, 1, !dbg !53
  %idxprom = sext i32 %add to i64, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !50
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call5 = call i32 @atoi(i8* %12), !dbg !54
  %13 = load i32*, i32** %values, align 8, !dbg !55
  %14 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6 = sext i32 %14 to i64, !dbg !55
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !55
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !57
  store i32 -1806831628, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !58
  %inc = add nsw i32 %15, 1, !dbg !58
  store i32 %inc, i32* %i, align 4, !dbg !58
  store i32 1416256476, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %unique_count, metadata !59, metadata !DIExpression()), !dbg !60
  store i32 0, i32* %unique_count, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !61, metadata !DIExpression()), !dbg !63
  store i32 0, i32* %i8, align 4, !dbg !63
  store i32 -252291352, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %16 = load i32, i32* %i8, align 4, !dbg !64
  %17 = load i32, i32* %count, align 4, !dbg !66
  %cmp10 = icmp slt i32 %16, %17, !dbg !67
  %18 = select i1 %cmp10, i32 -552032942, i32 -537050801
  store i32 %18, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %is_unique, metadata !68, metadata !DIExpression()), !dbg !70
  store i32 1, i32* %is_unique, align 4, !dbg !70
  call void @llvm.dbg.declare(metadata i32* %j, metadata !71, metadata !DIExpression()), !dbg !73
  store i32 0, i32* %j, align 4, !dbg !73
  store i32 1831321872, i32* %switchVar
  br label %loopEnd

for.cond13:                                       ; preds = %loopEntry
  %19 = load i32, i32* %j, align 4, !dbg !74
  %20 = load i32, i32* %i8, align 4, !dbg !76
  %cmp14 = icmp slt i32 %19, %20, !dbg !77
  %21 = select i1 %cmp14, i32 -1456498266, i32 1257617122
  store i32 %21, i32* %switchVar
  br label %loopEnd

for.body16:                                       ; preds = %loopEntry
  %22 = load i32*, i32** %values, align 8, !dbg !78
  %23 = load i32, i32* %i8, align 4, !dbg !81
  %idxprom17 = sext i32 %23 to i64, !dbg !78
  %arrayidx18 = getelementptr inbounds i32, i32* %22, i64 %idxprom17, !dbg !78
  %24 = load i32, i32* %arrayidx18, align 4, !dbg !78
  %25 = load i32*, i32** %values, align 8, !dbg !82
  %26 = load i32, i32* %j, align 4, !dbg !83
  %idxprom19 = sext i32 %26 to i64, !dbg !82
  %arrayidx20 = getelementptr inbounds i32, i32* %25, i64 %idxprom19, !dbg !82
  %27 = load i32, i32* %arrayidx20, align 4, !dbg !82
  %cmp21 = icmp eq i32 %24, %27, !dbg !84
  %28 = select i1 %cmp21, i32 -215675942, i32 1192742861
  store i32 %28, i32* %switchVar
  br label %loopEnd

if.then23:                                        ; preds = %loopEntry
  store i32 0, i32* %is_unique, align 4, !dbg !85
  store i32 1257617122, i32* %switchVar
  br label %loopEnd

if.end24:                                         ; preds = %loopEntry
  store i32 -386737303, i32* %switchVar
  br label %loopEnd

for.inc25:                                        ; preds = %loopEntry
  %29 = load i32, i32* %j, align 4, !dbg !87
  %inc26 = add nsw i32 %29, 1, !dbg !87
  store i32 %inc26, i32* %j, align 4, !dbg !87
  store i32 1831321872, i32* %switchVar
  br label %loopEnd

for.end27:                                        ; preds = %loopEntry
  %30 = load i32, i32* %is_unique, align 4, !dbg !88
  %tobool28 = icmp ne i32 %30, 0, !dbg !88
  %31 = select i1 %tobool28, i32 2063862723, i32 533116080
  store i32 %31, i32* %switchVar
  br label %loopEnd

if.then29:                                        ; preds = %loopEntry
  %32 = load i32, i32* %unique_count, align 4, !dbg !90
  %inc30 = add nsw i32 %32, 1, !dbg !90
  store i32 %inc30, i32* %unique_count, align 4, !dbg !90
  store i32 533116080, i32* %switchVar
  br label %loopEnd

if.end31:                                         ; preds = %loopEntry
  store i32 -141872629, i32* %switchVar
  br label %loopEnd

for.inc32:                                        ; preds = %loopEntry
  %33 = load i32, i32* %i8, align 4, !dbg !92
  %inc33 = add nsw i32 %33, 1, !dbg !92
  store i32 %inc33, i32* %i8, align 4, !dbg !92
  store i32 -252291352, i32* %switchVar
  br label %loopEnd

for.end34:                                        ; preds = %loopEntry
  %34 = load i32, i32* %unique_count, align 4, !dbg !93
  store i32 %34, i32* @result, align 4, !dbg !94
  %35 = load i32*, i32** %values, align 8, !dbg !95
  %36 = bitcast i32* %35 to i8*, !dbg !95
  call void @free(i8* %36), !dbg !96
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !97
  store i32 0, i32* %retval, align 4, !dbg !98
  store i32 -885487188, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %37 = load i32, i32* %retval, align 4, !dbg !99
  ret i32 %37, !dbg !99

loopEnd:                                          ; preds = %for.end34, %for.inc32, %if.end31, %if.then29, %for.end27, %for.inc25, %if.end24, %if.then23, %for.body16, %for.cond13, %for.body12, %for.cond9, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/unique.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 24, type: !7)
!21 = !DILocation(line: 24, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 24, type: !17)
!23 = !DILocation(line: 24, column: 26, scope: !14)
!24 = !DILocation(line: 25, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 25, column: 9)
!26 = !DILocation(line: 25, column: 14, scope: !25)
!27 = !DILocation(line: 26, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 25, column: 20)
!29 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 29, type: !7)
!30 = !DILocation(line: 29, column: 9, scope: !14)
!31 = !DILocation(line: 29, column: 17, scope: !14)
!32 = !DILocation(line: 29, column: 22, scope: !14)
!33 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 30, type: !6)
!34 = !DILocation(line: 30, column: 10, scope: !14)
!35 = !DILocation(line: 30, column: 33, scope: !14)
!36 = !DILocation(line: 30, column: 39, scope: !14)
!37 = !DILocation(line: 30, column: 26, scope: !14)
!38 = !DILocation(line: 30, column: 19, scope: !14)
!39 = !DILocation(line: 31, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!41 = !DILocation(line: 32, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 31, column: 18)
!43 = !DILocalVariable(name: "i", scope: !44, file: !9, line: 36, type: !7)
!44 = distinct !DILexicalBlock(scope: !14, file: !9, line: 36, column: 5)
!45 = !DILocation(line: 36, column: 14, scope: !44)
!46 = !DILocation(line: 36, column: 21, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !9, line: 36, column: 5)
!48 = !DILocation(line: 36, column: 25, scope: !47)
!49 = !DILocation(line: 36, column: 23, scope: !47)
!50 = !DILocation(line: 37, column: 26, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !9, line: 36, column: 37)
!52 = !DILocation(line: 37, column: 31, scope: !51)
!53 = !DILocation(line: 37, column: 33, scope: !51)
!54 = !DILocation(line: 37, column: 21, scope: !51)
!55 = !DILocation(line: 37, column: 9, scope: !51)
!56 = !DILocation(line: 37, column: 16, scope: !51)
!57 = !DILocation(line: 37, column: 19, scope: !51)
!58 = !DILocation(line: 36, column: 32, scope: !47)
!59 = !DILocalVariable(name: "unique_count", scope: !14, file: !9, line: 40, type: !7)
!60 = !DILocation(line: 40, column: 9, scope: !14)
!61 = !DILocalVariable(name: "i", scope: !62, file: !9, line: 43, type: !7)
!62 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!63 = !DILocation(line: 43, column: 14, scope: !62)
!64 = !DILocation(line: 43, column: 21, scope: !65)
!65 = distinct !DILexicalBlock(scope: !62, file: !9, line: 43, column: 5)
!66 = !DILocation(line: 43, column: 25, scope: !65)
!67 = !DILocation(line: 43, column: 23, scope: !65)
!68 = !DILocalVariable(name: "is_unique", scope: !69, file: !9, line: 44, type: !7)
!69 = distinct !DILexicalBlock(scope: !65, file: !9, line: 43, column: 37)
!70 = !DILocation(line: 44, column: 13, scope: !69)
!71 = !DILocalVariable(name: "j", scope: !72, file: !9, line: 45, type: !7)
!72 = distinct !DILexicalBlock(scope: !69, file: !9, line: 45, column: 9)
!73 = !DILocation(line: 45, column: 18, scope: !72)
!74 = !DILocation(line: 45, column: 25, scope: !75)
!75 = distinct !DILexicalBlock(scope: !72, file: !9, line: 45, column: 9)
!76 = !DILocation(line: 45, column: 29, scope: !75)
!77 = !DILocation(line: 45, column: 27, scope: !75)
!78 = !DILocation(line: 46, column: 17, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !9, line: 46, column: 17)
!80 = distinct !DILexicalBlock(scope: !75, file: !9, line: 45, column: 37)
!81 = !DILocation(line: 46, column: 24, scope: !79)
!82 = !DILocation(line: 46, column: 30, scope: !79)
!83 = !DILocation(line: 46, column: 37, scope: !79)
!84 = !DILocation(line: 46, column: 27, scope: !79)
!85 = !DILocation(line: 47, column: 27, scope: !86)
!86 = distinct !DILexicalBlock(scope: !79, file: !9, line: 46, column: 41)
!87 = !DILocation(line: 45, column: 32, scope: !75)
!88 = !DILocation(line: 51, column: 13, scope: !89)
!89 = distinct !DILexicalBlock(scope: !69, file: !9, line: 51, column: 13)
!90 = !DILocation(line: 52, column: 25, scope: !91)
!91 = distinct !DILexicalBlock(scope: !89, file: !9, line: 51, column: 24)
!92 = !DILocation(line: 43, column: 32, scope: !65)
!93 = !DILocation(line: 56, column: 14, scope: !14)
!94 = !DILocation(line: 56, column: 12, scope: !14)
!95 = !DILocation(line: 58, column: 10, scope: !14)
!96 = !DILocation(line: 58, column: 5, scope: !14)
!97 = !DILocation(line: 60, column: 5, scope: !14)
!98 = !DILocation(line: 62, column: 5, scope: !14)
!99 = !DILocation(line: 63, column: 1, scope: !14)

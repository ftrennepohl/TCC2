; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c"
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
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %min = alloca i32, align 4
  %max = alloca i32, align 4
  %i10 = alloca i32, align 4
  %range = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1916227173, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar36 = load i32, i32* %switchVar
  switch i32 %switchVar36, label %switchDefault [
    i32 -1916227173, label %first
    i32 -133804301, label %if.then
    i32 -816434256, label %if.end
    i32 151056510, label %if.then1
    i32 987875814, label %if.end2
    i32 640081260, label %for.cond
    i32 230966860, label %for.body
    i32 1627442312, label %for.inc
    i32 -1777935723, label %for.end
    i32 2023210701, label %for.cond11
    i32 -1932191039, label %for.body14
    i32 1567269621, label %if.then19
    i32 -1746933401, label %if.end22
    i32 -1473750736, label %if.then27
    i32 1790857263, label %if.end30
    i32 -1645823516, label %for.inc31
    i32 -469519958, label %for.end33
    i32 27820003, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 -133804301, i32 -816434256
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 27820003, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %sub, i32* %n, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !33, metadata !DIExpression()), !dbg !34
  %3 = load i32, i32* %n, align 4, !dbg !35
  %conv = sext i32 %3 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %4 = bitcast i8* %call to i32*, !dbg !38
  store i32* %4, i32** %arr, align 8, !dbg !34
  %5 = load i32*, i32** %arr, align 8, !dbg !39
  %tobool = icmp ne i32* %5, null, !dbg !39
  %6 = select i1 %tobool, i32 987875814, i32 151056510
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 27820003, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 640081260, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !46
  %8 = load i32, i32* %n, align 4, !dbg !48
  %cmp3 = icmp slt i32 %7, %8, !dbg !49
  %9 = select i1 %cmp3, i32 230966860, i32 -1777935723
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
  %13 = load i32*, i32** %arr, align 8, !dbg !55
  %14 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6 = sext i32 %14 to i64, !dbg !55
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !55
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !57
  store i32 1627442312, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !58
  %inc = add nsw i32 %15, 1, !dbg !58
  store i32 %inc, i32* %i, align 4, !dbg !58
  store i32 640081260, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min, metadata !59, metadata !DIExpression()), !dbg !60
  %16 = load i32*, i32** %arr, align 8, !dbg !61
  %arrayidx8 = getelementptr inbounds i32, i32* %16, i64 0, !dbg !61
  %17 = load i32, i32* %arrayidx8, align 4, !dbg !61
  store i32 %17, i32* %min, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %max, metadata !62, metadata !DIExpression()), !dbg !63
  %18 = load i32*, i32** %arr, align 8, !dbg !64
  %arrayidx9 = getelementptr inbounds i32, i32* %18, i64 0, !dbg !64
  %19 = load i32, i32* %arrayidx9, align 4, !dbg !64
  store i32 %19, i32* %max, align 4, !dbg !63
  call void @llvm.dbg.declare(metadata i32* %i10, metadata !65, metadata !DIExpression()), !dbg !67
  store i32 1, i32* %i10, align 4, !dbg !67
  store i32 2023210701, i32* %switchVar
  br label %loopEnd

for.cond11:                                       ; preds = %loopEntry
  %20 = load i32, i32* %i10, align 4, !dbg !68
  %21 = load i32, i32* %n, align 4, !dbg !70
  %cmp12 = icmp slt i32 %20, %21, !dbg !71
  %22 = select i1 %cmp12, i32 -1932191039, i32 -469519958
  store i32 %22, i32* %switchVar
  br label %loopEnd

for.body14:                                       ; preds = %loopEntry
  %23 = load i32*, i32** %arr, align 8, !dbg !72
  %24 = load i32, i32* %i10, align 4, !dbg !75
  %idxprom15 = sext i32 %24 to i64, !dbg !72
  %arrayidx16 = getelementptr inbounds i32, i32* %23, i64 %idxprom15, !dbg !72
  %25 = load i32, i32* %arrayidx16, align 4, !dbg !72
  %26 = load i32, i32* %min, align 4, !dbg !76
  %cmp17 = icmp slt i32 %25, %26, !dbg !77
  %27 = select i1 %cmp17, i32 1567269621, i32 -1746933401
  store i32 %27, i32* %switchVar
  br label %loopEnd

if.then19:                                        ; preds = %loopEntry
  %28 = load i32*, i32** %arr, align 8, !dbg !78
  %29 = load i32, i32* %i10, align 4, !dbg !80
  %idxprom20 = sext i32 %29 to i64, !dbg !78
  %arrayidx21 = getelementptr inbounds i32, i32* %28, i64 %idxprom20, !dbg !78
  %30 = load i32, i32* %arrayidx21, align 4, !dbg !78
  store i32 %30, i32* %min, align 4, !dbg !81
  store i32 -1746933401, i32* %switchVar
  br label %loopEnd

if.end22:                                         ; preds = %loopEntry
  %31 = load i32*, i32** %arr, align 8, !dbg !82
  %32 = load i32, i32* %i10, align 4, !dbg !84
  %idxprom23 = sext i32 %32 to i64, !dbg !82
  %arrayidx24 = getelementptr inbounds i32, i32* %31, i64 %idxprom23, !dbg !82
  %33 = load i32, i32* %arrayidx24, align 4, !dbg !82
  %34 = load i32, i32* %max, align 4, !dbg !85
  %cmp25 = icmp sgt i32 %33, %34, !dbg !86
  %35 = select i1 %cmp25, i32 -1473750736, i32 1790857263
  store i32 %35, i32* %switchVar
  br label %loopEnd

if.then27:                                        ; preds = %loopEntry
  %36 = load i32*, i32** %arr, align 8, !dbg !87
  %37 = load i32, i32* %i10, align 4, !dbg !89
  %idxprom28 = sext i32 %37 to i64, !dbg !87
  %arrayidx29 = getelementptr inbounds i32, i32* %36, i64 %idxprom28, !dbg !87
  %38 = load i32, i32* %arrayidx29, align 4, !dbg !87
  store i32 %38, i32* %max, align 4, !dbg !90
  store i32 1790857263, i32* %switchVar
  br label %loopEnd

if.end30:                                         ; preds = %loopEntry
  store i32 -1645823516, i32* %switchVar
  br label %loopEnd

for.inc31:                                        ; preds = %loopEntry
  %39 = load i32, i32* %i10, align 4, !dbg !91
  %inc32 = add nsw i32 %39, 1, !dbg !91
  store i32 %inc32, i32* %i10, align 4, !dbg !91
  store i32 2023210701, i32* %switchVar
  br label %loopEnd

for.end33:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %range, metadata !92, metadata !DIExpression()), !dbg !93
  %40 = load i32, i32* %max, align 4, !dbg !94
  %41 = load i32, i32* %min, align 4, !dbg !95
  %sub34 = sub nsw i32 %40, %41, !dbg !96
  store i32 %sub34, i32* %range, align 4, !dbg !93
  %42 = load i32, i32* %range, align 4, !dbg !97
  store i32 %42, i32* @result, align 4, !dbg !98
  %43 = load i32*, i32** %arr, align 8, !dbg !99
  %44 = bitcast i32* %43 to i8*, !dbg !99
  call void @free(i8* %44), !dbg !100
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !101
  store i32 0, i32* %retval, align 4, !dbg !102
  store i32 27820003, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %45 = load i32, i32* %retval, align 4, !dbg !103
  ret i32 %45, !dbg !103

loopEnd:                                          ; preds = %for.end33, %for.inc31, %if.end30, %if.then27, %if.end22, %if.then19, %for.body14, %for.cond11, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact")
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
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 29, type: !7)
!30 = !DILocation(line: 29, column: 9, scope: !14)
!31 = !DILocation(line: 29, column: 13, scope: !14)
!32 = !DILocation(line: 29, column: 18, scope: !14)
!33 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 30, type: !6)
!34 = !DILocation(line: 30, column: 10, scope: !14)
!35 = !DILocation(line: 30, column: 30, scope: !14)
!36 = !DILocation(line: 30, column: 32, scope: !14)
!37 = !DILocation(line: 30, column: 23, scope: !14)
!38 = !DILocation(line: 30, column: 16, scope: !14)
!39 = !DILocation(line: 31, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!41 = !DILocation(line: 32, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 31, column: 15)
!43 = !DILocalVariable(name: "i", scope: !44, file: !9, line: 35, type: !7)
!44 = distinct !DILexicalBlock(scope: !14, file: !9, line: 35, column: 5)
!45 = !DILocation(line: 35, column: 14, scope: !44)
!46 = !DILocation(line: 35, column: 21, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !9, line: 35, column: 5)
!48 = !DILocation(line: 35, column: 25, scope: !47)
!49 = !DILocation(line: 35, column: 23, scope: !47)
!50 = !DILocation(line: 36, column: 23, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !9, line: 35, column: 33)
!52 = !DILocation(line: 36, column: 28, scope: !51)
!53 = !DILocation(line: 36, column: 30, scope: !51)
!54 = !DILocation(line: 36, column: 18, scope: !51)
!55 = !DILocation(line: 36, column: 9, scope: !51)
!56 = !DILocation(line: 36, column: 13, scope: !51)
!57 = !DILocation(line: 36, column: 16, scope: !51)
!58 = !DILocation(line: 35, column: 28, scope: !47)
!59 = !DILocalVariable(name: "min", scope: !14, file: !9, line: 39, type: !7)
!60 = !DILocation(line: 39, column: 9, scope: !14)
!61 = !DILocation(line: 39, column: 15, scope: !14)
!62 = !DILocalVariable(name: "max", scope: !14, file: !9, line: 40, type: !7)
!63 = !DILocation(line: 40, column: 9, scope: !14)
!64 = !DILocation(line: 40, column: 15, scope: !14)
!65 = !DILocalVariable(name: "i", scope: !66, file: !9, line: 42, type: !7)
!66 = distinct !DILexicalBlock(scope: !14, file: !9, line: 42, column: 5)
!67 = !DILocation(line: 42, column: 14, scope: !66)
!68 = !DILocation(line: 42, column: 21, scope: !69)
!69 = distinct !DILexicalBlock(scope: !66, file: !9, line: 42, column: 5)
!70 = !DILocation(line: 42, column: 25, scope: !69)
!71 = !DILocation(line: 42, column: 23, scope: !69)
!72 = !DILocation(line: 43, column: 13, scope: !73)
!73 = distinct !DILexicalBlock(scope: !74, file: !9, line: 43, column: 13)
!74 = distinct !DILexicalBlock(scope: !69, file: !9, line: 42, column: 33)
!75 = !DILocation(line: 43, column: 17, scope: !73)
!76 = !DILocation(line: 43, column: 22, scope: !73)
!77 = !DILocation(line: 43, column: 20, scope: !73)
!78 = !DILocation(line: 44, column: 19, scope: !79)
!79 = distinct !DILexicalBlock(scope: !73, file: !9, line: 43, column: 27)
!80 = !DILocation(line: 44, column: 23, scope: !79)
!81 = !DILocation(line: 44, column: 17, scope: !79)
!82 = !DILocation(line: 46, column: 13, scope: !83)
!83 = distinct !DILexicalBlock(scope: !74, file: !9, line: 46, column: 13)
!84 = !DILocation(line: 46, column: 17, scope: !83)
!85 = !DILocation(line: 46, column: 22, scope: !83)
!86 = !DILocation(line: 46, column: 20, scope: !83)
!87 = !DILocation(line: 47, column: 19, scope: !88)
!88 = distinct !DILexicalBlock(scope: !83, file: !9, line: 46, column: 27)
!89 = !DILocation(line: 47, column: 23, scope: !88)
!90 = !DILocation(line: 47, column: 17, scope: !88)
!91 = !DILocation(line: 42, column: 28, scope: !69)
!92 = !DILocalVariable(name: "range", scope: !14, file: !9, line: 51, type: !7)
!93 = !DILocation(line: 51, column: 9, scope: !14)
!94 = !DILocation(line: 51, column: 17, scope: !14)
!95 = !DILocation(line: 51, column: 23, scope: !14)
!96 = !DILocation(line: 51, column: 21, scope: !14)
!97 = !DILocation(line: 52, column: 14, scope: !14)
!98 = !DILocation(line: 52, column: 12, scope: !14)
!99 = !DILocation(line: 54, column: 10, scope: !14)
!100 = !DILocation(line: 54, column: 5, scope: !14)
!101 = !DILocation(line: 56, column: 5, scope: !14)
!102 = !DILocation(line: 58, column: 5, scope: !14)
!103 = !DILocation(line: 59, column: 1, scope: !14)

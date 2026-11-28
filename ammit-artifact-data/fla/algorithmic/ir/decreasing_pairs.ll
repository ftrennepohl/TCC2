; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c"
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
  %count = alloca i64, align 8
  %i8 = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1371999512, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar35 = load i32, i32* %switchVar
  switch i32 %switchVar35, label %switchDefault [
    i32 1371999512, label %first
    i32 -1537699798, label %if.then
    i32 1556658158, label %if.end
    i32 -1587087872, label %if.then1
    i32 -1397309716, label %if.end2
    i32 -1198944741, label %for.cond
    i32 -1379716393, label %for.body
    i32 1612833413, label %for.inc
    i32 -203693844, label %for.end
    i32 1505097528, label %for.cond9
    i32 11729307, label %for.body12
    i32 1978622218, label %for.cond14
    i32 1715827920, label %for.body17
    i32 1868513388, label %if.then24
    i32 -469986209, label %if.end26
    i32 2110875849, label %for.inc27
    i32 -1054382521, label %for.end29
    i32 -699867222, label %for.inc30
    i32 -204827242, label %for.end32
    i32 -1885847044, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 -1537699798, i32 1556658158
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 -1885847044, i32* %switchVar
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
  %6 = select i1 %tobool, i32 -1397309716, i32 -1587087872
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -1885847044, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 -1198944741, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !46
  %8 = load i32, i32* %n, align 4, !dbg !48
  %cmp3 = icmp slt i32 %7, %8, !dbg !49
  %9 = select i1 %cmp3, i32 -1379716393, i32 -203693844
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
  store i32 1612833413, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !58
  %inc = add nsw i32 %15, 1, !dbg !58
  store i32 %inc, i32* %i, align 4, !dbg !58
  store i32 -1198944741, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %count, metadata !59, metadata !DIExpression()), !dbg !61
  store i64 0, i64* %count, align 8, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !62, metadata !DIExpression()), !dbg !64
  store i32 0, i32* %i8, align 4, !dbg !64
  store i32 1505097528, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %16 = load i32, i32* %i8, align 4, !dbg !65
  %17 = load i32, i32* %n, align 4, !dbg !67
  %cmp10 = icmp slt i32 %16, %17, !dbg !68
  %18 = select i1 %cmp10, i32 11729307, i32 -204827242
  store i32 %18, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !69, metadata !DIExpression()), !dbg !72
  %19 = load i32, i32* %i8, align 4, !dbg !73
  %add13 = add nsw i32 %19, 1, !dbg !74
  store i32 %add13, i32* %j, align 4, !dbg !72
  store i32 1978622218, i32* %switchVar
  br label %loopEnd

for.cond14:                                       ; preds = %loopEntry
  %20 = load i32, i32* %j, align 4, !dbg !75
  %21 = load i32, i32* %n, align 4, !dbg !77
  %cmp15 = icmp slt i32 %20, %21, !dbg !78
  %22 = select i1 %cmp15, i32 1715827920, i32 -1054382521
  store i32 %22, i32* %switchVar
  br label %loopEnd

for.body17:                                       ; preds = %loopEntry
  %23 = load i32*, i32** %arr, align 8, !dbg !79
  %24 = load i32, i32* %i8, align 4, !dbg !82
  %idxprom18 = sext i32 %24 to i64, !dbg !79
  %arrayidx19 = getelementptr inbounds i32, i32* %23, i64 %idxprom18, !dbg !79
  %25 = load i32, i32* %arrayidx19, align 4, !dbg !79
  %26 = load i32*, i32** %arr, align 8, !dbg !83
  %27 = load i32, i32* %j, align 4, !dbg !84
  %idxprom20 = sext i32 %27 to i64, !dbg !83
  %arrayidx21 = getelementptr inbounds i32, i32* %26, i64 %idxprom20, !dbg !83
  %28 = load i32, i32* %arrayidx21, align 4, !dbg !83
  %cmp22 = icmp sgt i32 %25, %28, !dbg !85
  %29 = select i1 %cmp22, i32 1868513388, i32 -469986209
  store i32 %29, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %30 = load i64, i64* %count, align 8, !dbg !86
  %inc25 = add nsw i64 %30, 1, !dbg !86
  store i64 %inc25, i64* %count, align 8, !dbg !86
  store i32 -469986209, i32* %switchVar
  br label %loopEnd

if.end26:                                         ; preds = %loopEntry
  store i32 2110875849, i32* %switchVar
  br label %loopEnd

for.inc27:                                        ; preds = %loopEntry
  %31 = load i32, i32* %j, align 4, !dbg !88
  %inc28 = add nsw i32 %31, 1, !dbg !88
  store i32 %inc28, i32* %j, align 4, !dbg !88
  store i32 1978622218, i32* %switchVar
  br label %loopEnd

for.end29:                                        ; preds = %loopEntry
  store i32 -699867222, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %32 = load i32, i32* %i8, align 4, !dbg !89
  %inc31 = add nsw i32 %32, 1, !dbg !89
  store i32 %inc31, i32* %i8, align 4, !dbg !89
  store i32 1505097528, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  %33 = load i64, i64* %count, align 8, !dbg !90
  %conv33 = trunc i64 %33 to i32, !dbg !91
  store i32 %conv33, i32* @result, align 4, !dbg !92
  %34 = load i32*, i32** %arr, align 8, !dbg !93
  %35 = bitcast i32* %34 to i8*, !dbg !93
  call void @free(i8* %35), !dbg !94
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  store i32 -1885847044, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %36 = load i32, i32* %retval, align 4, !dbg !97
  ret i32 %36, !dbg !97

loopEnd:                                          ; preds = %for.end32, %for.inc30, %for.end29, %for.inc27, %if.end26, %if.then24, %for.body17, %for.cond14, %for.body12, %for.cond9, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 27, type: !7)
!21 = !DILocation(line: 27, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 27, type: !17)
!23 = !DILocation(line: 27, column: 26, scope: !14)
!24 = !DILocation(line: 28, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 28, column: 9)
!26 = !DILocation(line: 28, column: 14, scope: !25)
!27 = !DILocation(line: 29, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 28, column: 20)
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 32, type: !7)
!30 = !DILocation(line: 32, column: 9, scope: !14)
!31 = !DILocation(line: 32, column: 13, scope: !14)
!32 = !DILocation(line: 32, column: 18, scope: !14)
!33 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 33, type: !6)
!34 = !DILocation(line: 33, column: 10, scope: !14)
!35 = !DILocation(line: 33, column: 30, scope: !14)
!36 = !DILocation(line: 33, column: 32, scope: !14)
!37 = !DILocation(line: 33, column: 23, scope: !14)
!38 = !DILocation(line: 33, column: 16, scope: !14)
!39 = !DILocation(line: 34, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 34, column: 9)
!41 = !DILocation(line: 35, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 34, column: 15)
!43 = !DILocalVariable(name: "i", scope: !44, file: !9, line: 38, type: !7)
!44 = distinct !DILexicalBlock(scope: !14, file: !9, line: 38, column: 5)
!45 = !DILocation(line: 38, column: 14, scope: !44)
!46 = !DILocation(line: 38, column: 21, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !9, line: 38, column: 5)
!48 = !DILocation(line: 38, column: 25, scope: !47)
!49 = !DILocation(line: 38, column: 23, scope: !47)
!50 = !DILocation(line: 39, column: 23, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !9, line: 38, column: 33)
!52 = !DILocation(line: 39, column: 28, scope: !51)
!53 = !DILocation(line: 39, column: 30, scope: !51)
!54 = !DILocation(line: 39, column: 18, scope: !51)
!55 = !DILocation(line: 39, column: 9, scope: !51)
!56 = !DILocation(line: 39, column: 13, scope: !51)
!57 = !DILocation(line: 39, column: 16, scope: !51)
!58 = !DILocation(line: 38, column: 28, scope: !47)
!59 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 42, type: !60)
!60 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!61 = !DILocation(line: 42, column: 10, scope: !14)
!62 = !DILocalVariable(name: "i", scope: !63, file: !9, line: 43, type: !7)
!63 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!64 = !DILocation(line: 43, column: 14, scope: !63)
!65 = !DILocation(line: 43, column: 21, scope: !66)
!66 = distinct !DILexicalBlock(scope: !63, file: !9, line: 43, column: 5)
!67 = !DILocation(line: 43, column: 25, scope: !66)
!68 = !DILocation(line: 43, column: 23, scope: !66)
!69 = !DILocalVariable(name: "j", scope: !70, file: !9, line: 44, type: !7)
!70 = distinct !DILexicalBlock(scope: !71, file: !9, line: 44, column: 9)
!71 = distinct !DILexicalBlock(scope: !66, file: !9, line: 43, column: 33)
!72 = !DILocation(line: 44, column: 18, scope: !70)
!73 = !DILocation(line: 44, column: 22, scope: !70)
!74 = !DILocation(line: 44, column: 24, scope: !70)
!75 = !DILocation(line: 44, column: 29, scope: !76)
!76 = distinct !DILexicalBlock(scope: !70, file: !9, line: 44, column: 9)
!77 = !DILocation(line: 44, column: 33, scope: !76)
!78 = !DILocation(line: 44, column: 31, scope: !76)
!79 = !DILocation(line: 45, column: 17, scope: !80)
!80 = distinct !DILexicalBlock(scope: !81, file: !9, line: 45, column: 17)
!81 = distinct !DILexicalBlock(scope: !76, file: !9, line: 44, column: 41)
!82 = !DILocation(line: 45, column: 21, scope: !80)
!83 = !DILocation(line: 45, column: 26, scope: !80)
!84 = !DILocation(line: 45, column: 30, scope: !80)
!85 = !DILocation(line: 45, column: 24, scope: !80)
!86 = !DILocation(line: 46, column: 22, scope: !87)
!87 = distinct !DILexicalBlock(scope: !80, file: !9, line: 45, column: 34)
!88 = !DILocation(line: 44, column: 36, scope: !76)
!89 = !DILocation(line: 43, column: 28, scope: !66)
!90 = !DILocation(line: 51, column: 19, scope: !14)
!91 = !DILocation(line: 51, column: 14, scope: !14)
!92 = !DILocation(line: 51, column: 12, scope: !14)
!93 = !DILocation(line: 53, column: 10, scope: !14)
!94 = !DILocation(line: 53, column: 5, scope: !14)
!95 = !DILocation(line: 55, column: 5, scope: !14)
!96 = !DILocation(line: 56, column: 5, scope: !14)
!97 = !DILocation(line: 57, column: 1, scope: !14)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  %index = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1957100198, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar29 = load i32, i32* %switchVar
  switch i32 %switchVar29, label %switchDefault [
    i32 1957100198, label %first
    i32 -746493673, label %if.then
    i32 -1051075937, label %if.end
    i32 2047122194, label %if.then1
    i32 1020136192, label %if.end2
    i32 2136477883, label %for.cond
    i32 1619311876, label %for.body
    i32 -524514820, label %for.inc
    i32 1407458268, label %for.end
    i32 1801814381, label %while.cond
    i32 547524940, label %while.body
    i32 -787140819, label %lor.lhs.false
    i32 -1775126554, label %if.then19
    i32 661025457, label %if.else
    i32 990993678, label %if.end26
    i32 -822918909, label %while.end
    i32 -1521304422, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -746493673, i32 -1051075937
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 -1521304422, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %2 = load i32, i32* %argc.addr, align 4, !dbg !32
  %sub = sub nsw i32 %2, 1, !dbg !33
  store i32 %sub, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %3 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %3 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %4 = bitcast i8* %call to i32*, !dbg !40
  store i32* %4, i32** %data, align 8, !dbg !35
  %5 = load i32*, i32** %data, align 8, !dbg !41
  %tobool = icmp ne i32* %5, null, !dbg !41
  %6 = select i1 %tobool, i32 1020136192, i32 2047122194
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 -1521304422, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 2136477883, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !47
  %8 = load i32, i32* %n, align 4, !dbg !49
  %cmp3 = icmp slt i32 %7, %8, !dbg !50
  %9 = select i1 %cmp3, i32 1619311876, i32 1407458268
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %11 = load i32, i32* %i, align 4, !dbg !53
  %add = add nsw i32 %11, 1, !dbg !54
  %idxprom = sext i32 %add to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !51
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %12), !dbg !55
  %13 = load i32*, i32** %data, align 8, !dbg !56
  %14 = load i32, i32* %i, align 4, !dbg !57
  %idxprom6 = sext i32 %14 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 -524514820, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !59
  %inc = add nsw i32 %15, 1, !dbg !59
  store i32 %inc, i32* %i, align 4, !dbg !59
  store i32 2136477883, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %index, metadata !60, metadata !DIExpression()), !dbg !61
  store i32 0, i32* %index, align 4, !dbg !61
  store i32 1801814381, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %16 = load i32, i32* %index, align 4, !dbg !62
  %17 = load i32, i32* %n, align 4, !dbg !63
  %cmp8 = icmp slt i32 %16, %17, !dbg !64
  %18 = select i1 %cmp8, i32 547524940, i32 -822918909
  store i32 %18, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %19 = load i32, i32* %index, align 4, !dbg !65
  %cmp10 = icmp eq i32 %19, 0, !dbg !68
  %20 = select i1 %cmp10, i32 -1775126554, i32 -787140819
  store i32 %20, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %21 = load i32*, i32** %data, align 8, !dbg !69
  %22 = load i32, i32* %index, align 4, !dbg !70
  %idxprom12 = sext i32 %22 to i64, !dbg !69
  %arrayidx13 = getelementptr inbounds i32, i32* %21, i64 %idxprom12, !dbg !69
  %23 = load i32, i32* %arrayidx13, align 4, !dbg !69
  %24 = load i32*, i32** %data, align 8, !dbg !71
  %25 = load i32, i32* %index, align 4, !dbg !72
  %sub14 = sub nsw i32 %25, 1, !dbg !73
  %idxprom15 = sext i32 %sub14 to i64, !dbg !71
  %arrayidx16 = getelementptr inbounds i32, i32* %24, i64 %idxprom15, !dbg !71
  %26 = load i32, i32* %arrayidx16, align 4, !dbg !71
  %cmp17 = icmp sge i32 %23, %26, !dbg !74
  %27 = select i1 %cmp17, i32 -1775126554, i32 661025457
  store i32 %27, i32* %switchVar
  br label %loopEnd

if.then19:                                        ; preds = %loopEntry
  %28 = load i32, i32* %index, align 4, !dbg !75
  %inc20 = add nsw i32 %28, 1, !dbg !75
  store i32 %inc20, i32* %index, align 4, !dbg !75
  store i32 990993678, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %29 = load i32*, i32** %data, align 8, !dbg !77
  %30 = load i32, i32* %index, align 4, !dbg !79
  %idxprom21 = sext i32 %30 to i64, !dbg !77
  %arrayidx22 = getelementptr inbounds i32, i32* %29, i64 %idxprom21, !dbg !77
  %31 = load i32*, i32** %data, align 8, !dbg !80
  %32 = load i32, i32* %index, align 4, !dbg !81
  %sub23 = sub nsw i32 %32, 1, !dbg !82
  %idxprom24 = sext i32 %sub23 to i64, !dbg !80
  %arrayidx25 = getelementptr inbounds i32, i32* %31, i64 %idxprom24, !dbg !80
  call void @swap(i32* %arrayidx22, i32* %arrayidx25), !dbg !83
  %33 = load i32, i32* %index, align 4, !dbg !84
  %dec = add nsw i32 %33, -1, !dbg !84
  store i32 %dec, i32* %index, align 4, !dbg !84
  store i32 990993678, i32* %switchVar
  br label %loopEnd

if.end26:                                         ; preds = %loopEntry
  store i32 1801814381, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %34 = load i32*, i32** %data, align 8, !dbg !85
  %arrayidx27 = getelementptr inbounds i32, i32* %34, i64 0, !dbg !85
  %35 = load i32, i32* %arrayidx27, align 4, !dbg !85
  store i32 %35, i32* @result, align 4, !dbg !86
  %36 = load i32*, i32** %data, align 8, !dbg !87
  %37 = bitcast i32* %36 to i8*, !dbg !87
  call void @free(i8* %37), !dbg !88
  %call28 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !89
  store i32 0, i32* %retval, align 4, !dbg !90
  store i32 -1521304422, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %38 = load i32, i32* %retval, align 4, !dbg !91
  ret i32 %38, !dbg !91

loopEnd:                                          ; preds = %while.end, %if.end26, %if.else, %if.then19, %lor.lhs.false, %while.body, %while.cond, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !92 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !95, metadata !DIExpression()), !dbg !96
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !97, metadata !DIExpression()), !dbg !98
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !99, metadata !DIExpression()), !dbg !100
  %0 = load i32*, i32** %a.addr, align 8, !dbg !101
  %1 = load i32, i32* %0, align 4, !dbg !102
  store i32 %1, i32* %tmp, align 4, !dbg !100
  %2 = load i32*, i32** %b.addr, align 8, !dbg !103
  %3 = load i32, i32* %2, align 4, !dbg !104
  %4 = load i32*, i32** %a.addr, align 8, !dbg !105
  store i32 %3, i32* %4, align 4, !dbg !106
  %5 = load i32, i32* %tmp, align 4, !dbg !107
  %6 = load i32*, i32** %b.addr, align 8, !dbg !108
  store i32 %5, i32* %6, align 4, !dbg !109
  ret void, !dbg !110
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/gnome_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 28, type: !16, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 28, type: !7)
!22 = !DILocation(line: 28, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 28, type: !18)
!24 = !DILocation(line: 28, column: 26, scope: !15)
!25 = !DILocation(line: 30, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!27 = !DILocation(line: 30, column: 14, scope: !26)
!28 = !DILocation(line: 31, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 30, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 34, type: !7)
!31 = !DILocation(line: 34, column: 9, scope: !15)
!32 = !DILocation(line: 34, column: 13, scope: !15)
!33 = !DILocation(line: 34, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 37, type: !6)
!35 = !DILocation(line: 37, column: 10, scope: !15)
!36 = !DILocation(line: 37, column: 46, scope: !15)
!37 = !DILocation(line: 37, column: 31, scope: !15)
!38 = !DILocation(line: 37, column: 48, scope: !15)
!39 = !DILocation(line: 37, column: 24, scope: !15)
!40 = !DILocation(line: 37, column: 17, scope: !15)
!41 = !DILocation(line: 38, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 38, column: 9)
!43 = !DILocation(line: 38, column: 16, scope: !42)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 41, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 41, column: 5)
!46 = !DILocation(line: 41, column: 14, scope: !45)
!47 = !DILocation(line: 41, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 41, column: 5)
!49 = !DILocation(line: 41, column: 25, scope: !48)
!50 = !DILocation(line: 41, column: 23, scope: !48)
!51 = !DILocation(line: 42, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 41, column: 33)
!53 = !DILocation(line: 42, column: 29, scope: !52)
!54 = !DILocation(line: 42, column: 31, scope: !52)
!55 = !DILocation(line: 42, column: 19, scope: !52)
!56 = !DILocation(line: 42, column: 9, scope: !52)
!57 = !DILocation(line: 42, column: 14, scope: !52)
!58 = !DILocation(line: 42, column: 17, scope: !52)
!59 = !DILocation(line: 41, column: 28, scope: !48)
!60 = !DILocalVariable(name: "index", scope: !15, file: !10, line: 46, type: !7)
!61 = !DILocation(line: 46, column: 9, scope: !15)
!62 = !DILocation(line: 47, column: 12, scope: !15)
!63 = !DILocation(line: 47, column: 20, scope: !15)
!64 = !DILocation(line: 47, column: 18, scope: !15)
!65 = !DILocation(line: 48, column: 13, scope: !66)
!66 = distinct !DILexicalBlock(scope: !67, file: !10, line: 48, column: 13)
!67 = distinct !DILexicalBlock(scope: !15, file: !10, line: 47, column: 23)
!68 = !DILocation(line: 48, column: 19, scope: !66)
!69 = !DILocation(line: 48, column: 27, scope: !66)
!70 = !DILocation(line: 48, column: 32, scope: !66)
!71 = !DILocation(line: 48, column: 42, scope: !66)
!72 = !DILocation(line: 48, column: 47, scope: !66)
!73 = !DILocation(line: 48, column: 53, scope: !66)
!74 = !DILocation(line: 48, column: 39, scope: !66)
!75 = !DILocation(line: 49, column: 13, scope: !76)
!76 = distinct !DILexicalBlock(scope: !66, file: !10, line: 48, column: 59)
!77 = !DILocation(line: 51, column: 19, scope: !78)
!78 = distinct !DILexicalBlock(scope: !66, file: !10, line: 50, column: 16)
!79 = !DILocation(line: 51, column: 24, scope: !78)
!80 = !DILocation(line: 51, column: 33, scope: !78)
!81 = !DILocation(line: 51, column: 38, scope: !78)
!82 = !DILocation(line: 51, column: 44, scope: !78)
!83 = !DILocation(line: 51, column: 13, scope: !78)
!84 = !DILocation(line: 52, column: 13, scope: !78)
!85 = !DILocation(line: 57, column: 14, scope: !15)
!86 = !DILocation(line: 57, column: 12, scope: !15)
!87 = !DILocation(line: 59, column: 10, scope: !15)
!88 = !DILocation(line: 59, column: 5, scope: !15)
!89 = !DILocation(line: 61, column: 5, scope: !15)
!90 = !DILocation(line: 62, column: 5, scope: !15)
!91 = !DILocation(line: 63, column: 1, scope: !15)
!92 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 21, type: !93, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !6, !6}
!95 = !DILocalVariable(name: "a", arg: 1, scope: !92, file: !10, line: 21, type: !6)
!96 = !DILocation(line: 21, column: 30, scope: !92)
!97 = !DILocalVariable(name: "b", arg: 2, scope: !92, file: !10, line: 21, type: !6)
!98 = !DILocation(line: 21, column: 38, scope: !92)
!99 = !DILocalVariable(name: "tmp", scope: !92, file: !10, line: 23, type: !7)
!100 = !DILocation(line: 23, column: 9, scope: !92)
!101 = !DILocation(line: 23, column: 16, scope: !92)
!102 = !DILocation(line: 23, column: 15, scope: !92)
!103 = !DILocation(line: 24, column: 11, scope: !92)
!104 = !DILocation(line: 24, column: 10, scope: !92)
!105 = !DILocation(line: 24, column: 6, scope: !92)
!106 = !DILocation(line: 24, column: 8, scope: !92)
!107 = !DILocation(line: 25, column: 10, scope: !92)
!108 = !DILocation(line: 25, column: 6, scope: !92)
!109 = !DILocation(line: 25, column: 8, scope: !92)
!110 = !DILocation(line: 26, column: 1, scope: !92)

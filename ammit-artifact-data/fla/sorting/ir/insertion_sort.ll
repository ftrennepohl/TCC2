; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c"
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
  %i8 = alloca i32, align 4
  %key = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 2106257352, i32* %switchVar
  %.reg2mem36 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar35 = load i32, i32* %switchVar
  switch i32 %switchVar35, label %switchDefault [
    i32 2106257352, label %first
    i32 1826723054, label %if.then
    i32 1130137983, label %if.end
    i32 -300382794, label %if.then1
    i32 489388392, label %if.end2
    i32 130014606, label %for.cond
    i32 -1372142076, label %for.body
    i32 1258327619, label %for.inc
    i32 -818180307, label %for.end
    i32 1026107346, label %for.cond9
    i32 -300892904, label %for.body12
    i32 772595429, label %while.cond
    i32 2012747137, label %land.rhs
    i32 -1100662652, label %land.end
    i32 -2012962951, label %while.body
    i32 -877008865, label %while.end
    i32 -1664360341, label %for.inc30
    i32 -586457334, label %for.end32
    i32 1385678363, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 1826723054, i32 1130137983
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 1385678363, i32* %switchVar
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
  %6 = select i1 %tobool, i32 489388392, i32 -300382794
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 1385678363, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 130014606, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !47
  %8 = load i32, i32* %n, align 4, !dbg !49
  %cmp3 = icmp slt i32 %7, %8, !dbg !50
  %9 = select i1 %cmp3, i32 -1372142076, i32 -818180307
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
  store i32 1258327619, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !59
  %inc = add nsw i32 %15, 1, !dbg !59
  store i32 %inc, i32* %i, align 4, !dbg !59
  store i32 130014606, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !60, metadata !DIExpression()), !dbg !62
  store i32 1, i32* %i8, align 4, !dbg !62
  store i32 1026107346, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %16 = load i32, i32* %i8, align 4, !dbg !63
  %17 = load i32, i32* %n, align 4, !dbg !65
  %cmp10 = icmp slt i32 %16, %17, !dbg !66
  %18 = select i1 %cmp10, i32 -300892904, i32 -586457334
  store i32 %18, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %key, metadata !67, metadata !DIExpression()), !dbg !69
  %19 = load i32*, i32** %data, align 8, !dbg !70
  %20 = load i32, i32* %i8, align 4, !dbg !71
  %idxprom13 = sext i32 %20 to i64, !dbg !70
  %arrayidx14 = getelementptr inbounds i32, i32* %19, i64 %idxprom13, !dbg !70
  %21 = load i32, i32* %arrayidx14, align 4, !dbg !70
  store i32 %21, i32* %key, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %j, metadata !72, metadata !DIExpression()), !dbg !73
  %22 = load i32, i32* %i8, align 4, !dbg !74
  %sub15 = sub nsw i32 %22, 1, !dbg !75
  store i32 %sub15, i32* %j, align 4, !dbg !73
  store i32 772595429, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %23 = load i32, i32* %j, align 4, !dbg !76
  %cmp16 = icmp sge i32 %23, 0, !dbg !77
  %24 = select i1 %cmp16, i32 2012747137, i32 -1100662652
  store i32 %24, i32* %switchVar
  store i1 false, i1* %.reg2mem36
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %25 = load i32*, i32** %data, align 8, !dbg !78
  %26 = load i32, i32* %j, align 4, !dbg !79
  %idxprom18 = sext i32 %26 to i64, !dbg !78
  %arrayidx19 = getelementptr inbounds i32, i32* %25, i64 %idxprom18, !dbg !78
  %27 = load i32, i32* %arrayidx19, align 4, !dbg !78
  %28 = load i32, i32* %key, align 4, !dbg !80
  %cmp20 = icmp sgt i32 %27, %28, !dbg !81
  store i32 -1100662652, i32* %switchVar
  store i1 %cmp20, i1* %.reg2mem36
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload37 = load i1, i1* %.reg2mem36
  %29 = select i1 %.reload37, i32 -2012962951, i32 -877008865
  store i32 %29, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %30 = load i32*, i32** %data, align 8, !dbg !82
  %31 = load i32, i32* %j, align 4, !dbg !84
  %idxprom22 = sext i32 %31 to i64, !dbg !82
  %arrayidx23 = getelementptr inbounds i32, i32* %30, i64 %idxprom22, !dbg !82
  %32 = load i32, i32* %arrayidx23, align 4, !dbg !82
  %33 = load i32*, i32** %data, align 8, !dbg !85
  %34 = load i32, i32* %j, align 4, !dbg !86
  %add24 = add nsw i32 %34, 1, !dbg !87
  %idxprom25 = sext i32 %add24 to i64, !dbg !85
  %arrayidx26 = getelementptr inbounds i32, i32* %33, i64 %idxprom25, !dbg !85
  store i32 %32, i32* %arrayidx26, align 4, !dbg !88
  %35 = load i32, i32* %j, align 4, !dbg !89
  %dec = add nsw i32 %35, -1, !dbg !89
  store i32 %dec, i32* %j, align 4, !dbg !89
  store i32 772595429, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %36 = load i32, i32* %key, align 4, !dbg !90
  %37 = load i32*, i32** %data, align 8, !dbg !91
  %38 = load i32, i32* %j, align 4, !dbg !92
  %add27 = add nsw i32 %38, 1, !dbg !93
  %idxprom28 = sext i32 %add27 to i64, !dbg !91
  %arrayidx29 = getelementptr inbounds i32, i32* %37, i64 %idxprom28, !dbg !91
  store i32 %36, i32* %arrayidx29, align 4, !dbg !94
  store i32 -1664360341, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %39 = load i32, i32* %i8, align 4, !dbg !95
  %inc31 = add nsw i32 %39, 1, !dbg !95
  store i32 %inc31, i32* %i8, align 4, !dbg !95
  store i32 1026107346, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  %40 = load i32*, i32** %data, align 8, !dbg !96
  %arrayidx33 = getelementptr inbounds i32, i32* %40, i64 0, !dbg !96
  %41 = load i32, i32* %arrayidx33, align 4, !dbg !96
  store i32 %41, i32* @result, align 4, !dbg !97
  %42 = load i32*, i32** %data, align 8, !dbg !98
  %43 = bitcast i32* %42 to i8*, !dbg !98
  call void @free(i8* %43), !dbg !99
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !100
  store i32 0, i32* %retval, align 4, !dbg !101
  store i32 1385678363, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %44 = load i32, i32* %retval, align 4, !dbg !102
  ret i32 %44, !dbg !102

loopEnd:                                          ; preds = %for.end32, %for.inc30, %while.end, %while.body, %land.end, %land.rhs, %while.cond, %for.body12, %for.cond9, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/insertion_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 21, type: !7)
!22 = !DILocation(line: 21, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 21, type: !18)
!24 = !DILocation(line: 21, column: 26, scope: !15)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 23, column: 9)
!27 = !DILocation(line: 23, column: 14, scope: !26)
!28 = !DILocation(line: 24, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 23, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 27, type: !7)
!31 = !DILocation(line: 27, column: 9, scope: !15)
!32 = !DILocation(line: 27, column: 13, scope: !15)
!33 = !DILocation(line: 27, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 30, type: !6)
!35 = !DILocation(line: 30, column: 10, scope: !15)
!36 = !DILocation(line: 30, column: 46, scope: !15)
!37 = !DILocation(line: 30, column: 31, scope: !15)
!38 = !DILocation(line: 30, column: 48, scope: !15)
!39 = !DILocation(line: 30, column: 24, scope: !15)
!40 = !DILocation(line: 30, column: 17, scope: !15)
!41 = !DILocation(line: 31, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 31, column: 9)
!43 = !DILocation(line: 31, column: 16, scope: !42)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 34, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 5)
!46 = !DILocation(line: 34, column: 14, scope: !45)
!47 = !DILocation(line: 34, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 34, column: 5)
!49 = !DILocation(line: 34, column: 25, scope: !48)
!50 = !DILocation(line: 34, column: 23, scope: !48)
!51 = !DILocation(line: 35, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 34, column: 33)
!53 = !DILocation(line: 35, column: 29, scope: !52)
!54 = !DILocation(line: 35, column: 31, scope: !52)
!55 = !DILocation(line: 35, column: 19, scope: !52)
!56 = !DILocation(line: 35, column: 9, scope: !52)
!57 = !DILocation(line: 35, column: 14, scope: !52)
!58 = !DILocation(line: 35, column: 17, scope: !52)
!59 = !DILocation(line: 34, column: 28, scope: !48)
!60 = !DILocalVariable(name: "i", scope: !61, file: !10, line: 39, type: !7)
!61 = distinct !DILexicalBlock(scope: !15, file: !10, line: 39, column: 5)
!62 = !DILocation(line: 39, column: 14, scope: !61)
!63 = !DILocation(line: 39, column: 21, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !10, line: 39, column: 5)
!65 = !DILocation(line: 39, column: 25, scope: !64)
!66 = !DILocation(line: 39, column: 23, scope: !64)
!67 = !DILocalVariable(name: "key", scope: !68, file: !10, line: 40, type: !7)
!68 = distinct !DILexicalBlock(scope: !64, file: !10, line: 39, column: 33)
!69 = !DILocation(line: 40, column: 13, scope: !68)
!70 = !DILocation(line: 40, column: 19, scope: !68)
!71 = !DILocation(line: 40, column: 24, scope: !68)
!72 = !DILocalVariable(name: "j", scope: !68, file: !10, line: 41, type: !7)
!73 = !DILocation(line: 41, column: 13, scope: !68)
!74 = !DILocation(line: 41, column: 19, scope: !68)
!75 = !DILocation(line: 41, column: 21, scope: !68)
!76 = !DILocation(line: 43, column: 16, scope: !68)
!77 = !DILocation(line: 43, column: 18, scope: !68)
!78 = !DILocation(line: 43, column: 26, scope: !68)
!79 = !DILocation(line: 43, column: 31, scope: !68)
!80 = !DILocation(line: 43, column: 36, scope: !68)
!81 = !DILocation(line: 43, column: 34, scope: !68)
!82 = !DILocation(line: 44, column: 27, scope: !83)
!83 = distinct !DILexicalBlock(scope: !68, file: !10, line: 43, column: 41)
!84 = !DILocation(line: 44, column: 32, scope: !83)
!85 = !DILocation(line: 44, column: 13, scope: !83)
!86 = !DILocation(line: 44, column: 18, scope: !83)
!87 = !DILocation(line: 44, column: 20, scope: !83)
!88 = !DILocation(line: 44, column: 25, scope: !83)
!89 = !DILocation(line: 45, column: 13, scope: !83)
!90 = !DILocation(line: 47, column: 23, scope: !68)
!91 = !DILocation(line: 47, column: 9, scope: !68)
!92 = !DILocation(line: 47, column: 14, scope: !68)
!93 = !DILocation(line: 47, column: 16, scope: !68)
!94 = !DILocation(line: 47, column: 21, scope: !68)
!95 = !DILocation(line: 39, column: 28, scope: !64)
!96 = !DILocation(line: 51, column: 14, scope: !15)
!97 = !DILocation(line: 51, column: 12, scope: !15)
!98 = !DILocation(line: 53, column: 10, scope: !15)
!99 = !DILocation(line: 53, column: 5, scope: !15)
!100 = !DILocation(line: 55, column: 5, scope: !15)
!101 = !DILocation(line: 56, column: 5, scope: !15)
!102 = !DILocation(line: 57, column: 1, scope: !15)

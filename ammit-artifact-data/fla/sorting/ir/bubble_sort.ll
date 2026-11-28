; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c"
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
  %swapped = alloca i32, align 4
  %i8 = alloca i32, align 4
  %tmp = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1827329692, i32* %switchVar
  %.reg2mem42 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar41 = load i32, i32* %switchVar
  switch i32 %switchVar41, label %switchDefault [
    i32 1827329692, label %first
    i32 -566596512, label %if.then
    i32 -387345491, label %if.end
    i32 -1294886416, label %if.then1
    i32 -525936398, label %if.end2
    i32 680278571, label %for.cond
    i32 -914009764, label %for.body
    i32 631067112, label %for.inc
    i32 -1792824394, label %for.end
    i32 576267081, label %do.body
    i32 1767746028, label %for.cond9
    i32 971453550, label %for.body13
    i32 -1100717339, label %if.then21
    i32 1420054305, label %if.end32
    i32 333812585, label %for.inc33
    i32 1689413428, label %for.end35
    i32 -2052693803, label %do.cond
    i32 -241798305, label %land.rhs
    i32 2086216722, label %land.end
    i32 1466036081, label %do.end
    i32 1108242393, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -566596512, i32 -387345491
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 1108242393, i32* %switchVar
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
  %6 = select i1 %tobool, i32 -525936398, i32 -1294886416
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 1108242393, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 680278571, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !47
  %8 = load i32, i32* %n, align 4, !dbg !49
  %cmp3 = icmp slt i32 %7, %8, !dbg !50
  %9 = select i1 %cmp3, i32 -914009764, i32 -1792824394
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
  store i32 631067112, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !59
  %inc = add nsw i32 %15, 1, !dbg !59
  store i32 %inc, i32* %i, align 4, !dbg !59
  store i32 680278571, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %swapped, metadata !60, metadata !DIExpression()), !dbg !61
  store i32 576267081, i32* %switchVar
  br label %loopEnd

do.body:                                          ; preds = %loopEntry
  store i32 0, i32* %swapped, align 4, !dbg !62
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !64, metadata !DIExpression()), !dbg !66
  store i32 0, i32* %i8, align 4, !dbg !66
  store i32 1767746028, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %16 = load i32, i32* %i8, align 4, !dbg !67
  %17 = load i32, i32* %n, align 4, !dbg !69
  %sub10 = sub nsw i32 %17, 1, !dbg !70
  %cmp11 = icmp slt i32 %16, %sub10, !dbg !71
  %18 = select i1 %cmp11, i32 971453550, i32 1689413428
  store i32 %18, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  %19 = load i32*, i32** %data, align 8, !dbg !72
  %20 = load i32, i32* %i8, align 4, !dbg !75
  %idxprom14 = sext i32 %20 to i64, !dbg !72
  %arrayidx15 = getelementptr inbounds i32, i32* %19, i64 %idxprom14, !dbg !72
  %21 = load i32, i32* %arrayidx15, align 4, !dbg !72
  %22 = load i32*, i32** %data, align 8, !dbg !76
  %23 = load i32, i32* %i8, align 4, !dbg !77
  %add16 = add nsw i32 %23, 1, !dbg !78
  %idxprom17 = sext i32 %add16 to i64, !dbg !76
  %arrayidx18 = getelementptr inbounds i32, i32* %22, i64 %idxprom17, !dbg !76
  %24 = load i32, i32* %arrayidx18, align 4, !dbg !76
  %cmp19 = icmp sgt i32 %21, %24, !dbg !79
  %25 = select i1 %cmp19, i32 -1100717339, i32 1420054305
  store i32 %25, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !80, metadata !DIExpression()), !dbg !82
  %26 = load i32*, i32** %data, align 8, !dbg !83
  %27 = load i32, i32* %i8, align 4, !dbg !84
  %idxprom22 = sext i32 %27 to i64, !dbg !83
  %arrayidx23 = getelementptr inbounds i32, i32* %26, i64 %idxprom22, !dbg !83
  %28 = load i32, i32* %arrayidx23, align 4, !dbg !83
  store i32 %28, i32* %tmp, align 4, !dbg !82
  %29 = load i32*, i32** %data, align 8, !dbg !85
  %30 = load i32, i32* %i8, align 4, !dbg !86
  %add24 = add nsw i32 %30, 1, !dbg !87
  %idxprom25 = sext i32 %add24 to i64, !dbg !85
  %arrayidx26 = getelementptr inbounds i32, i32* %29, i64 %idxprom25, !dbg !85
  %31 = load i32, i32* %arrayidx26, align 4, !dbg !85
  %32 = load i32*, i32** %data, align 8, !dbg !88
  %33 = load i32, i32* %i8, align 4, !dbg !89
  %idxprom27 = sext i32 %33 to i64, !dbg !88
  %arrayidx28 = getelementptr inbounds i32, i32* %32, i64 %idxprom27, !dbg !88
  store i32 %31, i32* %arrayidx28, align 4, !dbg !90
  %34 = load i32, i32* %tmp, align 4, !dbg !91
  %35 = load i32*, i32** %data, align 8, !dbg !92
  %36 = load i32, i32* %i8, align 4, !dbg !93
  %add29 = add nsw i32 %36, 1, !dbg !94
  %idxprom30 = sext i32 %add29 to i64, !dbg !92
  %arrayidx31 = getelementptr inbounds i32, i32* %35, i64 %idxprom30, !dbg !92
  store i32 %34, i32* %arrayidx31, align 4, !dbg !95
  store i32 1, i32* %swapped, align 4, !dbg !96
  store i32 1420054305, i32* %switchVar
  br label %loopEnd

if.end32:                                         ; preds = %loopEntry
  store i32 333812585, i32* %switchVar
  br label %loopEnd

for.inc33:                                        ; preds = %loopEntry
  %37 = load i32, i32* %i8, align 4, !dbg !97
  %inc34 = add nsw i32 %37, 1, !dbg !97
  store i32 %inc34, i32* %i8, align 4, !dbg !97
  store i32 1767746028, i32* %switchVar
  br label %loopEnd

for.end35:                                        ; preds = %loopEntry
  %38 = load i32, i32* %n, align 4, !dbg !98
  %dec = add nsw i32 %38, -1, !dbg !98
  store i32 %dec, i32* %n, align 4, !dbg !98
  store i32 -2052693803, i32* %switchVar
  br label %loopEnd

do.cond:                                          ; preds = %loopEntry
  %39 = load i32, i32* %swapped, align 4, !dbg !99
  %tobool36 = icmp ne i32 %39, 0, !dbg !99
  %40 = select i1 %tobool36, i32 -241798305, i32 2086216722
  store i32 %40, i32* %switchVar
  store i1 false, i1* %.reg2mem42
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %41 = load i32, i32* %n, align 4, !dbg !100
  %cmp37 = icmp sgt i32 %41, 1, !dbg !101
  store i32 2086216722, i32* %switchVar
  store i1 %cmp37, i1* %.reg2mem42
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload43 = load i1, i1* %.reg2mem42
  %42 = select i1 %.reload43, i32 576267081, i32 1466036081
  store i32 %42, i32* %switchVar
  br label %loopEnd

do.end:                                           ; preds = %loopEntry
  %43 = load i32*, i32** %data, align 8, !dbg !102
  %arrayidx39 = getelementptr inbounds i32, i32* %43, i64 0, !dbg !102
  %44 = load i32, i32* %arrayidx39, align 4, !dbg !102
  store i32 %44, i32* @result, align 4, !dbg !103
  %45 = load i32*, i32** %data, align 8, !dbg !104
  %46 = bitcast i32* %45 to i8*, !dbg !104
  call void @free(i8* %46), !dbg !105
  %call40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !106
  store i32 0, i32* %retval, align 4, !dbg !107
  store i32 1108242393, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %47 = load i32, i32* %retval, align 4, !dbg !108
  ret i32 %47, !dbg !108

loopEnd:                                          ; preds = %do.end, %land.end, %land.rhs, %do.cond, %for.end35, %for.inc33, %if.end32, %if.then21, %for.body13, %for.cond9, %do.body, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact")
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
!60 = !DILocalVariable(name: "swapped", scope: !15, file: !10, line: 39, type: !7)
!61 = !DILocation(line: 39, column: 9, scope: !15)
!62 = !DILocation(line: 41, column: 17, scope: !63)
!63 = distinct !DILexicalBlock(scope: !15, file: !10, line: 40, column: 8)
!64 = !DILocalVariable(name: "i", scope: !65, file: !10, line: 42, type: !7)
!65 = distinct !DILexicalBlock(scope: !63, file: !10, line: 42, column: 9)
!66 = !DILocation(line: 42, column: 18, scope: !65)
!67 = !DILocation(line: 42, column: 25, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !10, line: 42, column: 9)
!69 = !DILocation(line: 42, column: 29, scope: !68)
!70 = !DILocation(line: 42, column: 31, scope: !68)
!71 = !DILocation(line: 42, column: 27, scope: !68)
!72 = !DILocation(line: 43, column: 17, scope: !73)
!73 = distinct !DILexicalBlock(scope: !74, file: !10, line: 43, column: 17)
!74 = distinct !DILexicalBlock(scope: !68, file: !10, line: 42, column: 41)
!75 = !DILocation(line: 43, column: 22, scope: !73)
!76 = !DILocation(line: 43, column: 27, scope: !73)
!77 = !DILocation(line: 43, column: 32, scope: !73)
!78 = !DILocation(line: 43, column: 34, scope: !73)
!79 = !DILocation(line: 43, column: 25, scope: !73)
!80 = !DILocalVariable(name: "tmp", scope: !81, file: !10, line: 44, type: !7)
!81 = distinct !DILexicalBlock(scope: !73, file: !10, line: 43, column: 40)
!82 = !DILocation(line: 44, column: 21, scope: !81)
!83 = !DILocation(line: 44, column: 31, scope: !81)
!84 = !DILocation(line: 44, column: 36, scope: !81)
!85 = !DILocation(line: 45, column: 31, scope: !81)
!86 = !DILocation(line: 45, column: 36, scope: !81)
!87 = !DILocation(line: 45, column: 38, scope: !81)
!88 = !DILocation(line: 45, column: 17, scope: !81)
!89 = !DILocation(line: 45, column: 22, scope: !81)
!90 = !DILocation(line: 45, column: 29, scope: !81)
!91 = !DILocation(line: 46, column: 31, scope: !81)
!92 = !DILocation(line: 46, column: 17, scope: !81)
!93 = !DILocation(line: 46, column: 22, scope: !81)
!94 = !DILocation(line: 46, column: 24, scope: !81)
!95 = !DILocation(line: 46, column: 29, scope: !81)
!96 = !DILocation(line: 47, column: 25, scope: !81)
!97 = !DILocation(line: 42, column: 36, scope: !68)
!98 = !DILocation(line: 52, column: 9, scope: !63)
!99 = !DILocation(line: 53, column: 14, scope: !15)
!100 = !DILocation(line: 53, column: 25, scope: !15)
!101 = !DILocation(line: 53, column: 27, scope: !15)
!102 = !DILocation(line: 56, column: 14, scope: !15)
!103 = !DILocation(line: 56, column: 12, scope: !15)
!104 = !DILocation(line: 58, column: 10, scope: !15)
!105 = !DILocation(line: 58, column: 5, scope: !15)
!106 = !DILocation(line: 60, column: 5, scope: !15)
!107 = !DILocation(line: 61, column: 5, scope: !15)
!108 = !DILocation(line: 62, column: 1, scope: !15)

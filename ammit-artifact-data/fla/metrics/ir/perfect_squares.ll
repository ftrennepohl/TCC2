; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect_square(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 950931296, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar4 = load i32, i32* %switchVar
  switch i32 %switchVar4, label %switchDefault [
    i32 950931296, label %first
    i32 -1802307338, label %if.then
    i32 1895249693, label %if.end
    i32 1959889214, label %while.cond
    i32 1137429750, label %while.body
    i32 -843353717, label %while.end
    i32 2067288188, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 -1802307338, i32 1895249693
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 2067288188, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %x, metadata !22, metadata !DIExpression()), !dbg !23
  store i32 0, i32* %x, align 4, !dbg !23
  store i32 1959889214, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %2 = load i32, i32* %x, align 4, !dbg !24
  %3 = load i32, i32* %x, align 4, !dbg !25
  %mul = mul nsw i32 %2, %3, !dbg !26
  %4 = load i32, i32* %n.addr, align 4, !dbg !27
  %cmp1 = icmp slt i32 %mul, %4, !dbg !28
  %5 = select i1 %cmp1, i32 1137429750, i32 -843353717
  store i32 %5, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %6 = load i32, i32* %x, align 4, !dbg !29
  %inc = add nsw i32 %6, 1, !dbg !29
  store i32 %inc, i32* %x, align 4, !dbg !29
  store i32 1959889214, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %7 = load i32, i32* %x, align 4, !dbg !31
  %8 = load i32, i32* %x, align 4, !dbg !32
  %mul2 = mul nsw i32 %7, %8, !dbg !33
  %9 = load i32, i32* %n.addr, align 4, !dbg !34
  %cmp3 = icmp eq i32 %mul2, %9, !dbg !35
  %conv = zext i1 %cmp3 to i32, !dbg !35
  store i32 %conv, i32* %retval, align 4, !dbg !36
  store i32 2067288188, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %10 = load i32, i32* %retval, align 4, !dbg !37
  ret i32 %10, !dbg !37

loopEnd:                                          ; preds = %while.end, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !38 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !44, metadata !DIExpression()), !dbg !45
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !46, metadata !DIExpression()), !dbg !47
  %0 = load i32, i32* %argc.addr, align 4, !dbg !48
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1645221745, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 1645221745, label %first
    i32 877570177, label %if.then
    i32 689129650, label %if.end
    i32 -237963023, label %for.cond
    i32 1568361331, label %for.body
    i32 1169423976, label %if.then3
    i32 1044166282, label %if.end4
    i32 -1048446472, label %for.inc
    i32 -810973295, label %for.end
    i32 126709279, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !50
  %1 = select i1 %cmp, i32 877570177, i32 689129650
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  store i32 126709279, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !53, metadata !DIExpression()), !dbg !54
  store i32 0, i32* %count, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %i, metadata !55, metadata !DIExpression()), !dbg !57
  store i32 1, i32* %i, align 4, !dbg !57
  store i32 -237963023, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !58
  %3 = load i32, i32* %argc.addr, align 4, !dbg !60
  %cmp1 = icmp slt i32 %2, %3, !dbg !61
  %4 = select i1 %cmp1, i32 1568361331, i32 -810973295
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !62, metadata !DIExpression()), !dbg !64
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !65
  %6 = load i32, i32* %i, align 4, !dbg !66
  %idxprom = sext i32 %6 to i64, !dbg !65
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !65
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !65
  %call = call i32 @atoi(i8* %7), !dbg !67
  store i32 %call, i32* %value, align 4, !dbg !64
  %8 = load i32, i32* %value, align 4, !dbg !68
  %call2 = call i32 @is_perfect_square(i32 %8), !dbg !70
  %tobool = icmp ne i32 %call2, 0, !dbg !70
  %9 = select i1 %tobool, i32 1169423976, i32 1044166282
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %count, align 4, !dbg !71
  %inc = add nsw i32 %10, 1, !dbg !71
  store i32 %inc, i32* %count, align 4, !dbg !71
  store i32 1044166282, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -1048446472, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !73
  %inc5 = add nsw i32 %11, 1, !dbg !73
  store i32 %inc5, i32* %i, align 4, !dbg !73
  store i32 -237963023, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %count, align 4, !dbg !74
  store i32 %12, i32* @result, align 4, !dbg !75
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !76
  store i32 0, i32* %retval, align 4, !dbg !77
  store i32 126709279, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !78
  ret i32 %13, !dbg !78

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/perfect_squares.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect_square", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 27, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!22 = !DILocalVariable(name: "x", scope: !12, file: !6, line: 26, type: !7)
!23 = !DILocation(line: 26, column: 9, scope: !12)
!24 = !DILocation(line: 27, column: 12, scope: !12)
!25 = !DILocation(line: 27, column: 16, scope: !12)
!26 = !DILocation(line: 27, column: 14, scope: !12)
!27 = !DILocation(line: 27, column: 20, scope: !12)
!28 = !DILocation(line: 27, column: 18, scope: !12)
!29 = !DILocation(line: 28, column: 10, scope: !30)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 23)
!31 = !DILocation(line: 30, column: 13, scope: !12)
!32 = !DILocation(line: 30, column: 17, scope: !12)
!33 = !DILocation(line: 30, column: 15, scope: !12)
!34 = !DILocation(line: 30, column: 22, scope: !12)
!35 = !DILocation(line: 30, column: 19, scope: !12)
!36 = !DILocation(line: 30, column: 5, scope: !12)
!37 = !DILocation(line: 31, column: 1, scope: !12)
!38 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 33, type: !39, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!39 = !DISubroutineType(types: !40)
!40 = !{!7, !7, !41}
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!43 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!44 = !DILocalVariable(name: "argc", arg: 1, scope: !38, file: !6, line: 33, type: !7)
!45 = !DILocation(line: 33, column: 14, scope: !38)
!46 = !DILocalVariable(name: "argv", arg: 2, scope: !38, file: !6, line: 33, type: !41)
!47 = !DILocation(line: 33, column: 26, scope: !38)
!48 = !DILocation(line: 34, column: 9, scope: !49)
!49 = distinct !DILexicalBlock(scope: !38, file: !6, line: 34, column: 9)
!50 = !DILocation(line: 34, column: 14, scope: !49)
!51 = !DILocation(line: 35, column: 9, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !6, line: 34, column: 20)
!53 = !DILocalVariable(name: "count", scope: !38, file: !6, line: 38, type: !7)
!54 = !DILocation(line: 38, column: 9, scope: !38)
!55 = !DILocalVariable(name: "i", scope: !56, file: !6, line: 40, type: !7)
!56 = distinct !DILexicalBlock(scope: !38, file: !6, line: 40, column: 5)
!57 = !DILocation(line: 40, column: 14, scope: !56)
!58 = !DILocation(line: 40, column: 21, scope: !59)
!59 = distinct !DILexicalBlock(scope: !56, file: !6, line: 40, column: 5)
!60 = !DILocation(line: 40, column: 25, scope: !59)
!61 = !DILocation(line: 40, column: 23, scope: !59)
!62 = !DILocalVariable(name: "value", scope: !63, file: !6, line: 41, type: !7)
!63 = distinct !DILexicalBlock(scope: !59, file: !6, line: 40, column: 36)
!64 = !DILocation(line: 41, column: 13, scope: !63)
!65 = !DILocation(line: 41, column: 26, scope: !63)
!66 = !DILocation(line: 41, column: 31, scope: !63)
!67 = !DILocation(line: 41, column: 21, scope: !63)
!68 = !DILocation(line: 42, column: 31, scope: !69)
!69 = distinct !DILexicalBlock(scope: !63, file: !6, line: 42, column: 13)
!70 = !DILocation(line: 42, column: 13, scope: !69)
!71 = !DILocation(line: 43, column: 18, scope: !72)
!72 = distinct !DILexicalBlock(scope: !69, file: !6, line: 42, column: 39)
!73 = !DILocation(line: 40, column: 31, scope: !59)
!74 = !DILocation(line: 48, column: 14, scope: !38)
!75 = !DILocation(line: 48, column: 12, scope: !38)
!76 = !DILocation(line: 50, column: 5, scope: !38)
!77 = !DILocation(line: 52, column: 5, scope: !38)
!78 = !DILocation(line: 53, column: 1, scope: !38)

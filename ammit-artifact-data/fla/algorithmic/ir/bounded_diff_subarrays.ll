; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %total = alloca i32, align 4
  %i = alloca i32, align 4
  %current_max = alloca i32, align 4
  %current_min = alloca i32, align 4
  %j = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -732845971, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar26 = load i32, i32* %switchVar
  switch i32 %switchVar26, label %switchDefault [
    i32 -732845971, label %first
    i32 1309985970, label %if.then
    i32 697262601, label %if.end
    i32 -1572051852, label %for.cond
    i32 158923918, label %for.body
    i32 -1298813796, label %for.cond5
    i32 -635601652, label %for.body7
    i32 -605903844, label %if.then12
    i32 2069337295, label %if.end13
    i32 976378000, label %if.then15
    i32 1344012633, label %if.end16
    i32 -819910026, label %if.then19
    i32 -550463033, label %if.end20
    i32 -878006286, label %for.inc
    i32 -2066774346, label %for.end
    i32 -814619656, label %for.inc22
    i32 -1176597859, label %for.end24
    i32 -1310038740, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1309985970, i32 697262601
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1310038740, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* %argc.addr, align 4, !dbg !29
  %sub = sub nsw i32 %2, 1, !dbg !30
  store i32 %sub, i32* %n, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %total, metadata !31, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %total, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 1, i32* %i, align 4, !dbg !35
  store i32 -1572051852, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %3 = load i32, i32* %i, align 4, !dbg !36
  %4 = load i32, i32* %n, align 4, !dbg !38
  %cmp1 = icmp sle i32 %3, %4, !dbg !39
  %5 = select i1 %cmp1, i32 158923918, i32 -1176597859
  store i32 %5, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %current_max, metadata !40, metadata !DIExpression()), !dbg !42
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %7 = load i32, i32* %i, align 4, !dbg !44
  %idxprom = sext i32 %7 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !43
  %8 = load i8*, i8** %arrayidx, align 8, !dbg !43
  %call = call i32 @atoi(i8* %8), !dbg !45
  store i32 %call, i32* %current_max, align 4, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %current_min, metadata !46, metadata !DIExpression()), !dbg !47
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %10 = load i32, i32* %i, align 4, !dbg !49
  %idxprom2 = sext i32 %10 to i64, !dbg !48
  %arrayidx3 = getelementptr inbounds i8*, i8** %9, i64 %idxprom2, !dbg !48
  %11 = load i8*, i8** %arrayidx3, align 8, !dbg !48
  %call4 = call i32 @atoi(i8* %11), !dbg !50
  store i32 %call4, i32* %current_min, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %j, metadata !51, metadata !DIExpression()), !dbg !53
  %12 = load i32, i32* %i, align 4, !dbg !54
  store i32 %12, i32* %j, align 4, !dbg !53
  store i32 -1298813796, i32* %switchVar
  br label %loopEnd

for.cond5:                                        ; preds = %loopEntry
  %13 = load i32, i32* %j, align 4, !dbg !55
  %14 = load i32, i32* %n, align 4, !dbg !57
  %cmp6 = icmp sle i32 %13, %14, !dbg !58
  %15 = select i1 %cmp6, i32 -635601652, i32 -2066774346
  store i32 %15, i32* %switchVar
  br label %loopEnd

for.body7:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !59, metadata !DIExpression()), !dbg !61
  %16 = load i8**, i8*** %argv.addr, align 8, !dbg !62
  %17 = load i32, i32* %j, align 4, !dbg !63
  %idxprom8 = sext i32 %17 to i64, !dbg !62
  %arrayidx9 = getelementptr inbounds i8*, i8** %16, i64 %idxprom8, !dbg !62
  %18 = load i8*, i8** %arrayidx9, align 8, !dbg !62
  %call10 = call i32 @atoi(i8* %18), !dbg !64
  store i32 %call10, i32* %value, align 4, !dbg !61
  %19 = load i32, i32* %value, align 4, !dbg !65
  %20 = load i32, i32* %current_max, align 4, !dbg !67
  %cmp11 = icmp sgt i32 %19, %20, !dbg !68
  %21 = select i1 %cmp11, i32 -605903844, i32 2069337295
  store i32 %21, i32* %switchVar
  br label %loopEnd

if.then12:                                        ; preds = %loopEntry
  %22 = load i32, i32* %value, align 4, !dbg !69
  store i32 %22, i32* %current_max, align 4, !dbg !71
  store i32 2069337295, i32* %switchVar
  br label %loopEnd

if.end13:                                         ; preds = %loopEntry
  %23 = load i32, i32* %value, align 4, !dbg !72
  %24 = load i32, i32* %current_min, align 4, !dbg !74
  %cmp14 = icmp slt i32 %23, %24, !dbg !75
  %25 = select i1 %cmp14, i32 976378000, i32 1344012633
  store i32 %25, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %26 = load i32, i32* %value, align 4, !dbg !76
  store i32 %26, i32* %current_min, align 4, !dbg !78
  store i32 1344012633, i32* %switchVar
  br label %loopEnd

if.end16:                                         ; preds = %loopEntry
  %27 = load i32, i32* %current_max, align 4, !dbg !79
  %28 = load i32, i32* %current_min, align 4, !dbg !81
  %sub17 = sub nsw i32 %27, %28, !dbg !82
  %cmp18 = icmp sle i32 %sub17, 5, !dbg !83
  %29 = select i1 %cmp18, i32 -819910026, i32 -550463033
  store i32 %29, i32* %switchVar
  br label %loopEnd

if.then19:                                        ; preds = %loopEntry
  %30 = load i32, i32* %total, align 4, !dbg !84
  %inc = add nsw i32 %30, 1, !dbg !84
  store i32 %inc, i32* %total, align 4, !dbg !84
  store i32 -550463033, i32* %switchVar
  br label %loopEnd

if.end20:                                         ; preds = %loopEntry
  store i32 -878006286, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %31 = load i32, i32* %j, align 4, !dbg !86
  %inc21 = add nsw i32 %31, 1, !dbg !86
  store i32 %inc21, i32* %j, align 4, !dbg !86
  store i32 -1298813796, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 -814619656, i32* %switchVar
  br label %loopEnd

for.inc22:                                        ; preds = %loopEntry
  %32 = load i32, i32* %i, align 4, !dbg !87
  %inc23 = add nsw i32 %32, 1, !dbg !87
  store i32 %inc23, i32* %i, align 4, !dbg !87
  store i32 -1572051852, i32* %switchVar
  br label %loopEnd

for.end24:                                        ; preds = %loopEntry
  %33 = load i32, i32* %total, align 4, !dbg !88
  store i32 %33, i32* @result, align 4, !dbg !89
  %call25 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !90
  store i32 0, i32* %retval, align 4, !dbg !91
  store i32 -1310038740, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %34 = load i32, i32* %retval, align 4, !dbg !92
  ret i32 %34, !dbg !92

loopEnd:                                          ; preds = %for.end24, %for.inc22, %for.end, %for.inc, %if.end20, %if.then19, %if.end16, %if.then15, %if.end13, %if.then12, %for.body7, %for.cond5, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!27 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocation(line: 31, column: 13, scope: !12)
!30 = !DILocation(line: 31, column: 18, scope: !12)
!31 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 32, type: !7)
!32 = !DILocation(line: 32, column: 9, scope: !12)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 34, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!35 = !DILocation(line: 34, column: 14, scope: !34)
!36 = !DILocation(line: 34, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 34, column: 5)
!38 = !DILocation(line: 34, column: 26, scope: !37)
!39 = !DILocation(line: 34, column: 23, scope: !37)
!40 = !DILocalVariable(name: "current_max", scope: !41, file: !6, line: 35, type: !7)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 34)
!42 = !DILocation(line: 35, column: 13, scope: !41)
!43 = !DILocation(line: 35, column: 32, scope: !41)
!44 = !DILocation(line: 35, column: 37, scope: !41)
!45 = !DILocation(line: 35, column: 27, scope: !41)
!46 = !DILocalVariable(name: "current_min", scope: !41, file: !6, line: 36, type: !7)
!47 = !DILocation(line: 36, column: 13, scope: !41)
!48 = !DILocation(line: 36, column: 32, scope: !41)
!49 = !DILocation(line: 36, column: 37, scope: !41)
!50 = !DILocation(line: 36, column: 27, scope: !41)
!51 = !DILocalVariable(name: "j", scope: !52, file: !6, line: 37, type: !7)
!52 = distinct !DILexicalBlock(scope: !41, file: !6, line: 37, column: 9)
!53 = !DILocation(line: 37, column: 18, scope: !52)
!54 = !DILocation(line: 37, column: 22, scope: !52)
!55 = !DILocation(line: 37, column: 25, scope: !56)
!56 = distinct !DILexicalBlock(scope: !52, file: !6, line: 37, column: 9)
!57 = !DILocation(line: 37, column: 30, scope: !56)
!58 = !DILocation(line: 37, column: 27, scope: !56)
!59 = !DILocalVariable(name: "value", scope: !60, file: !6, line: 38, type: !7)
!60 = distinct !DILexicalBlock(scope: !56, file: !6, line: 37, column: 38)
!61 = !DILocation(line: 38, column: 17, scope: !60)
!62 = !DILocation(line: 38, column: 30, scope: !60)
!63 = !DILocation(line: 38, column: 35, scope: !60)
!64 = !DILocation(line: 38, column: 25, scope: !60)
!65 = !DILocation(line: 39, column: 17, scope: !66)
!66 = distinct !DILexicalBlock(scope: !60, file: !6, line: 39, column: 17)
!67 = !DILocation(line: 39, column: 25, scope: !66)
!68 = !DILocation(line: 39, column: 23, scope: !66)
!69 = !DILocation(line: 40, column: 31, scope: !70)
!70 = distinct !DILexicalBlock(scope: !66, file: !6, line: 39, column: 38)
!71 = !DILocation(line: 40, column: 29, scope: !70)
!72 = !DILocation(line: 42, column: 17, scope: !73)
!73 = distinct !DILexicalBlock(scope: !60, file: !6, line: 42, column: 17)
!74 = !DILocation(line: 42, column: 25, scope: !73)
!75 = !DILocation(line: 42, column: 23, scope: !73)
!76 = !DILocation(line: 43, column: 31, scope: !77)
!77 = distinct !DILexicalBlock(scope: !73, file: !6, line: 42, column: 38)
!78 = !DILocation(line: 43, column: 29, scope: !77)
!79 = !DILocation(line: 45, column: 17, scope: !80)
!80 = distinct !DILexicalBlock(scope: !60, file: !6, line: 45, column: 17)
!81 = !DILocation(line: 45, column: 31, scope: !80)
!82 = !DILocation(line: 45, column: 29, scope: !80)
!83 = !DILocation(line: 45, column: 43, scope: !80)
!84 = !DILocation(line: 46, column: 22, scope: !85)
!85 = distinct !DILexicalBlock(scope: !80, file: !6, line: 45, column: 49)
!86 = !DILocation(line: 37, column: 34, scope: !56)
!87 = !DILocation(line: 34, column: 30, scope: !37)
!88 = !DILocation(line: 52, column: 14, scope: !12)
!89 = !DILocation(line: 52, column: 12, scope: !12)
!90 = !DILocation(line: 54, column: 5, scope: !12)
!91 = !DILocation(line: 56, column: 5, scope: !12)
!92 = !DILocation(line: 57, column: 1, scope: !12)

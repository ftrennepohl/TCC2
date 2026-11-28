; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect_square(i64 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i64
  %retval = alloca i32, align 4
  %n.addr = alloca i64, align 8
  %i = alloca i64, align 8
  store i64 %n, i64* %n.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %n.addr, metadata !16, metadata !DIExpression()), !dbg !17
  %0 = load i64, i64* %n.addr, align 8, !dbg !18
  store i64 %0, i64* %.reg2mem
  %switchVar = alloca i32
  store i32 -130246636, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar6 = load i32, i32* %switchVar
  switch i32 %switchVar6, label %switchDefault [
    i32 -130246636, label %first
    i32 194706433, label %if.then
    i32 72863965, label %if.end
    i32 1119771233, label %while.cond
    i32 -258980620, label %while.body
    i32 -216616043, label %if.then4
    i32 -587181005, label %if.end5
    i32 1656672254, label %while.end
    i32 -2010678182, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i64, i64* %.reg2mem
  %cmp = icmp slt i64 %.reload, 0, !dbg !20
  %1 = select i1 %cmp, i32 194706433, i32 72863965
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !21
  store i32 -2010678182, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %i, metadata !23, metadata !DIExpression()), !dbg !24
  store i64 0, i64* %i, align 8, !dbg !24
  store i32 1119771233, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %2 = load i64, i64* %i, align 8, !dbg !25
  %3 = load i64, i64* %i, align 8, !dbg !26
  %mul = mul nsw i64 %2, %3, !dbg !27
  %4 = load i64, i64* %n.addr, align 8, !dbg !28
  %cmp1 = icmp sle i64 %mul, %4, !dbg !29
  %5 = select i1 %cmp1, i32 -258980620, i32 1656672254
  store i32 %5, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %6 = load i64, i64* %i, align 8, !dbg !30
  %7 = load i64, i64* %i, align 8, !dbg !33
  %mul2 = mul nsw i64 %6, %7, !dbg !34
  %8 = load i64, i64* %n.addr, align 8, !dbg !35
  %cmp3 = icmp eq i64 %mul2, %8, !dbg !36
  %9 = select i1 %cmp3, i32 -216616043, i32 -587181005
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !37
  store i32 -2010678182, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  %10 = load i64, i64* %i, align 8, !dbg !39
  %inc = add nsw i64 %10, 1, !dbg !39
  store i64 %inc, i64* %i, align 8, !dbg !39
  store i32 1119771233, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !40
  store i32 -2010678182, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %11 = load i32, i32* %retval, align 4, !dbg !41
  ret i32 %11, !dbg !41

loopEnd:                                          ; preds = %while.end, %if.end5, %if.then4, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_triangular(i32 %x) #0 !dbg !42 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %x.addr = alloca i32, align 4
  %val = alloca i64, align 8
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !45, metadata !DIExpression()), !dbg !46
  %0 = load i32, i32* %x.addr, align 4, !dbg !47
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1430924227, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1430924227, label %first
    i32 -1371817461, label %if.then
    i32 -788965224, label %if.end
    i32 202678721, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 1, !dbg !49
  %1 = select i1 %cmp, i32 -1371817461, i32 -788965224
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !50
  store i32 202678721, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %val, metadata !52, metadata !DIExpression()), !dbg !53
  %2 = load i32, i32* %x.addr, align 4, !dbg !54
  %conv = sext i32 %2 to i64, !dbg !54
  %mul = mul nsw i64 8, %conv, !dbg !55
  %add = add nsw i64 %mul, 1, !dbg !56
  store i64 %add, i64* %val, align 8, !dbg !53
  %3 = load i64, i64* %val, align 8, !dbg !57
  %call = call i32 @is_perfect_square(i64 %3), !dbg !58
  store i32 %call, i32* %retval, align 4, !dbg !59
  store i32 202678721, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %4 = load i32, i32* %retval, align 4, !dbg !60
  ret i32 %4, !dbg !60

loopEnd:                                          ; preds = %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !61 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %triangular_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !67, metadata !DIExpression()), !dbg !68
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !69, metadata !DIExpression()), !dbg !70
  %0 = load i32, i32* %argc.addr, align 4, !dbg !71
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 786601581, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 786601581, label %first
    i32 1260629906, label %if.then
    i32 -989566561, label %if.end
    i32 348814635, label %for.cond
    i32 -385738992, label %for.body
    i32 -891624583, label %if.then3
    i32 -270106752, label %if.end4
    i32 160505989, label %for.inc
    i32 -1285650530, label %for.end
    i32 -484959689, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !73
  %1 = select i1 %cmp, i32 1260629906, i32 -989566561
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !74
  store i32 -484959689, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %triangular_count, metadata !76, metadata !DIExpression()), !dbg !77
  store i32 0, i32* %triangular_count, align 4, !dbg !77
  call void @llvm.dbg.declare(metadata i32* %i, metadata !78, metadata !DIExpression()), !dbg !80
  store i32 1, i32* %i, align 4, !dbg !80
  store i32 348814635, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !81
  %3 = load i32, i32* %argc.addr, align 4, !dbg !83
  %cmp1 = icmp slt i32 %2, %3, !dbg !84
  %4 = select i1 %cmp1, i32 -385738992, i32 -1285650530
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !85, metadata !DIExpression()), !dbg !87
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !88
  %6 = load i32, i32* %i, align 4, !dbg !89
  %idxprom = sext i32 %6 to i64, !dbg !88
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !88
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !88
  %call = call i32 @atoi(i8* %7), !dbg !90
  store i32 %call, i32* %value, align 4, !dbg !87
  %8 = load i32, i32* %value, align 4, !dbg !91
  %call2 = call i32 @is_triangular(i32 %8), !dbg !93
  %tobool = icmp ne i32 %call2, 0, !dbg !93
  %9 = select i1 %tobool, i32 -891624583, i32 -270106752
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %triangular_count, align 4, !dbg !94
  %inc = add nsw i32 %10, 1, !dbg !94
  store i32 %inc, i32* %triangular_count, align 4, !dbg !94
  store i32 -270106752, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 160505989, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !96
  %inc5 = add nsw i32 %11, 1, !dbg !96
  store i32 %inc5, i32* %i, align 4, !dbg !96
  store i32 348814635, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %triangular_count, align 4, !dbg !97
  store i32 %12, i32* @result, align 4, !dbg !98
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !99
  store i32 0, i32* %retval, align 4, !dbg !100
  store i32 -484959689, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !101
  ret i32 %13, !dbg !101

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect_square", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !15}
!15 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 25, type: !15)
!17 = !DILocation(line: 25, column: 33, scope: !12)
!18 = !DILocation(line: 26, column: 9, scope: !19)
!19 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!20 = !DILocation(line: 26, column: 11, scope: !19)
!21 = !DILocation(line: 27, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !19, file: !6, line: 26, column: 16)
!23 = !DILocalVariable(name: "i", scope: !12, file: !6, line: 29, type: !15)
!24 = !DILocation(line: 29, column: 15, scope: !12)
!25 = !DILocation(line: 30, column: 12, scope: !12)
!26 = !DILocation(line: 30, column: 16, scope: !12)
!27 = !DILocation(line: 30, column: 14, scope: !12)
!28 = !DILocation(line: 30, column: 21, scope: !12)
!29 = !DILocation(line: 30, column: 18, scope: !12)
!30 = !DILocation(line: 31, column: 13, scope: !31)
!31 = distinct !DILexicalBlock(scope: !32, file: !6, line: 31, column: 13)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 24)
!33 = !DILocation(line: 31, column: 17, scope: !31)
!34 = !DILocation(line: 31, column: 15, scope: !31)
!35 = !DILocation(line: 31, column: 22, scope: !31)
!36 = !DILocation(line: 31, column: 19, scope: !31)
!37 = !DILocation(line: 32, column: 13, scope: !38)
!38 = distinct !DILexicalBlock(scope: !31, file: !6, line: 31, column: 25)
!39 = !DILocation(line: 34, column: 10, scope: !32)
!40 = !DILocation(line: 36, column: 5, scope: !12)
!41 = !DILocation(line: 37, column: 1, scope: !12)
!42 = distinct !DISubprogram(name: "is_triangular", scope: !6, file: !6, line: 41, type: !43, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!43 = !DISubroutineType(types: !44)
!44 = !{!7, !7}
!45 = !DILocalVariable(name: "x", arg: 1, scope: !42, file: !6, line: 41, type: !7)
!46 = !DILocation(line: 41, column: 23, scope: !42)
!47 = !DILocation(line: 42, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !42, file: !6, line: 42, column: 9)
!49 = !DILocation(line: 42, column: 11, scope: !48)
!50 = !DILocation(line: 43, column: 9, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !6, line: 42, column: 16)
!52 = !DILocalVariable(name: "val", scope: !42, file: !6, line: 45, type: !15)
!53 = !DILocation(line: 45, column: 15, scope: !42)
!54 = !DILocation(line: 45, column: 27, scope: !42)
!55 = !DILocation(line: 45, column: 25, scope: !42)
!56 = !DILocation(line: 45, column: 29, scope: !42)
!57 = !DILocation(line: 46, column: 30, scope: !42)
!58 = !DILocation(line: 46, column: 12, scope: !42)
!59 = !DILocation(line: 46, column: 5, scope: !42)
!60 = !DILocation(line: 47, column: 1, scope: !42)
!61 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 49, type: !62, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!62 = !DISubroutineType(types: !63)
!63 = !{!7, !7, !64}
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64)
!66 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!67 = !DILocalVariable(name: "argc", arg: 1, scope: !61, file: !6, line: 49, type: !7)
!68 = !DILocation(line: 49, column: 14, scope: !61)
!69 = !DILocalVariable(name: "argv", arg: 2, scope: !61, file: !6, line: 49, type: !64)
!70 = !DILocation(line: 49, column: 26, scope: !61)
!71 = !DILocation(line: 50, column: 9, scope: !72)
!72 = distinct !DILexicalBlock(scope: !61, file: !6, line: 50, column: 9)
!73 = !DILocation(line: 50, column: 14, scope: !72)
!74 = !DILocation(line: 51, column: 9, scope: !75)
!75 = distinct !DILexicalBlock(scope: !72, file: !6, line: 50, column: 20)
!76 = !DILocalVariable(name: "triangular_count", scope: !61, file: !6, line: 54, type: !7)
!77 = !DILocation(line: 54, column: 9, scope: !61)
!78 = !DILocalVariable(name: "i", scope: !79, file: !6, line: 56, type: !7)
!79 = distinct !DILexicalBlock(scope: !61, file: !6, line: 56, column: 5)
!80 = !DILocation(line: 56, column: 14, scope: !79)
!81 = !DILocation(line: 56, column: 21, scope: !82)
!82 = distinct !DILexicalBlock(scope: !79, file: !6, line: 56, column: 5)
!83 = !DILocation(line: 56, column: 25, scope: !82)
!84 = !DILocation(line: 56, column: 23, scope: !82)
!85 = !DILocalVariable(name: "value", scope: !86, file: !6, line: 57, type: !7)
!86 = distinct !DILexicalBlock(scope: !82, file: !6, line: 56, column: 36)
!87 = !DILocation(line: 57, column: 13, scope: !86)
!88 = !DILocation(line: 57, column: 26, scope: !86)
!89 = !DILocation(line: 57, column: 31, scope: !86)
!90 = !DILocation(line: 57, column: 21, scope: !86)
!91 = !DILocation(line: 58, column: 27, scope: !92)
!92 = distinct !DILexicalBlock(scope: !86, file: !6, line: 58, column: 13)
!93 = !DILocation(line: 58, column: 13, scope: !92)
!94 = !DILocation(line: 59, column: 29, scope: !95)
!95 = distinct !DILexicalBlock(scope: !92, file: !6, line: 58, column: 35)
!96 = !DILocation(line: 56, column: 31, scope: !82)
!97 = !DILocation(line: 63, column: 14, scope: !61)
!98 = !DILocation(line: 63, column: 12, scope: !61)
!99 = !DILocation(line: 65, column: 5, scope: !61)
!100 = !DILocation(line: 67, column: 5, scope: !61)
!101 = !DILocation(line: 68, column: 1, scope: !61)

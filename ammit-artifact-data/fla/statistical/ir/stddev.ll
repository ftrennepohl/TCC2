; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isqrt(i32 %n) #0 !dbg !14 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i32, align 4
  %y = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %0 = load i32, i32* %n.addr, align 4, !dbg !19
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -200484661, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar5 = load i32, i32* %switchVar
  switch i32 %switchVar5, label %switchDefault [
    i32 -200484661, label %first
    i32 -1307468164, label %if.then
    i32 -1065096851, label %if.end
    i32 651313470, label %while.cond
    i32 -980202463, label %while.body
    i32 -1473218726, label %while.end
    i32 1788321320, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 0, !dbg !21
  %1 = select i1 %cmp, i32 -1307468164, i32 -1065096851
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !22
  store i32 1788321320, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %x, metadata !23, metadata !DIExpression()), !dbg !24
  %2 = load i32, i32* %n.addr, align 4, !dbg !25
  store i32 %2, i32* %x, align 4, !dbg !24
  call void @llvm.dbg.declare(metadata i32* %y, metadata !26, metadata !DIExpression()), !dbg !27
  %3 = load i32, i32* %x, align 4, !dbg !28
  %add = add nsw i32 %3, 1, !dbg !29
  %div = sdiv i32 %add, 2, !dbg !30
  store i32 %div, i32* %y, align 4, !dbg !27
  store i32 651313470, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %4 = load i32, i32* %y, align 4, !dbg !31
  %5 = load i32, i32* %x, align 4, !dbg !32
  %cmp1 = icmp slt i32 %4, %5, !dbg !33
  %6 = select i1 %cmp1, i32 -980202463, i32 -1473218726
  store i32 %6, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %7 = load i32, i32* %y, align 4, !dbg !34
  store i32 %7, i32* %x, align 4, !dbg !36
  %8 = load i32, i32* %x, align 4, !dbg !37
  %9 = load i32, i32* %n.addr, align 4, !dbg !38
  %10 = load i32, i32* %x, align 4, !dbg !39
  %div2 = sdiv i32 %9, %10, !dbg !40
  %add3 = add nsw i32 %8, %div2, !dbg !41
  %div4 = sdiv i32 %add3, 2, !dbg !42
  store i32 %div4, i32* %y, align 4, !dbg !43
  store i32 651313470, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %11 = load i32, i32* %x, align 4, !dbg !44
  store i32 %11, i32* %retval, align 4, !dbg !45
  store i32 1788321320, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %12 = load i32, i32* %retval, align 4, !dbg !46
  ret i32 %12, !dbg !46

loopEnd:                                          ; preds = %while.end, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !47 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %val = alloca i32, align 4
  %mean = alloca i32, align 4
  %squared_diff_sum = alloca i32, align 4
  %i9 = alloca i32, align 4
  %diff = alloca i32, align 4
  %variance = alloca i32, align 4
  %stddev = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !53, metadata !DIExpression()), !dbg !54
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !55, metadata !DIExpression()), !dbg !56
  %0 = load i32, i32* %argc.addr, align 4, !dbg !57
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1142455879, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar25 = load i32, i32* %switchVar
  switch i32 %switchVar25, label %switchDefault [
    i32 -1142455879, label %first
    i32 404390745, label %if.then
    i32 -304149486, label %if.end
    i32 -939745038, label %if.then1
    i32 -557284164, label %if.end2
    i32 1296989337, label %for.cond
    i32 1720618822, label %for.body
    i32 -582514356, label %for.inc
    i32 -537847595, label %for.end
    i32 211652863, label %for.cond10
    i32 2134726803, label %for.body13
    i32 -1048787669, label %for.inc19
    i32 -1860683997, label %for.end21
    i32 1359057347, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !59
  %1 = select i1 %cmp, i32 404390745, i32 -304149486
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !60
  store i32 1359057347, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !62, metadata !DIExpression()), !dbg !63
  %2 = load i32, i32* %argc.addr, align 4, !dbg !64
  %sub = sub nsw i32 %2, 1, !dbg !65
  store i32 %sub, i32* %n, align 4, !dbg !63
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !66, metadata !DIExpression()), !dbg !67
  %3 = load i32, i32* %n, align 4, !dbg !68
  %conv = sext i32 %3 to i64, !dbg !68
  %mul = mul i64 %conv, 4, !dbg !69
  %call = call i8* @malloc(i64 %mul), !dbg !70
  %4 = bitcast i8* %call to i32*, !dbg !71
  store i32* %4, i32** %arr, align 8, !dbg !67
  %5 = load i32*, i32** %arr, align 8, !dbg !72
  %tobool = icmp ne i32* %5, null, !dbg !72
  %6 = select i1 %tobool, i32 -557284164, i32 -939745038
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !74
  store i32 1359057347, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !76, metadata !DIExpression()), !dbg !77
  store i32 0, i32* %sum, align 4, !dbg !77
  call void @llvm.dbg.declare(metadata i32* %i, metadata !78, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %i, align 4, !dbg !80
  store i32 1296989337, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !81
  %8 = load i32, i32* %n, align 4, !dbg !83
  %cmp3 = icmp slt i32 %7, %8, !dbg !84
  %9 = select i1 %cmp3, i32 1720618822, i32 -537847595
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %val, metadata !85, metadata !DIExpression()), !dbg !87
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !88
  %11 = load i32, i32* %i, align 4, !dbg !89
  %add = add nsw i32 %11, 1, !dbg !90
  %idxprom = sext i32 %add to i64, !dbg !88
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !88
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !88
  %call5 = call i32 @atoi(i8* %12), !dbg !91
  store i32 %call5, i32* %val, align 4, !dbg !87
  %13 = load i32, i32* %val, align 4, !dbg !92
  %14 = load i32*, i32** %arr, align 8, !dbg !93
  %15 = load i32, i32* %i, align 4, !dbg !94
  %idxprom6 = sext i32 %15 to i64, !dbg !93
  %arrayidx7 = getelementptr inbounds i32, i32* %14, i64 %idxprom6, !dbg !93
  store i32 %13, i32* %arrayidx7, align 4, !dbg !95
  %16 = load i32, i32* %val, align 4, !dbg !96
  %17 = load i32, i32* %sum, align 4, !dbg !97
  %add8 = add nsw i32 %17, %16, !dbg !97
  store i32 %add8, i32* %sum, align 4, !dbg !97
  store i32 -582514356, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %18 = load i32, i32* %i, align 4, !dbg !98
  %inc = add nsw i32 %18, 1, !dbg !98
  store i32 %inc, i32* %i, align 4, !dbg !98
  store i32 1296989337, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !99, metadata !DIExpression()), !dbg !100
  %19 = load i32, i32* %sum, align 4, !dbg !101
  %20 = load i32, i32* %n, align 4, !dbg !102
  %div = sdiv i32 %19, %20, !dbg !103
  store i32 %div, i32* %mean, align 4, !dbg !100
  call void @llvm.dbg.declare(metadata i32* %squared_diff_sum, metadata !104, metadata !DIExpression()), !dbg !105
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !105
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !106, metadata !DIExpression()), !dbg !108
  store i32 0, i32* %i9, align 4, !dbg !108
  store i32 211652863, i32* %switchVar
  br label %loopEnd

for.cond10:                                       ; preds = %loopEntry
  %21 = load i32, i32* %i9, align 4, !dbg !109
  %22 = load i32, i32* %n, align 4, !dbg !111
  %cmp11 = icmp slt i32 %21, %22, !dbg !112
  %23 = select i1 %cmp11, i32 2134726803, i32 -1860683997
  store i32 %23, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !113, metadata !DIExpression()), !dbg !115
  %24 = load i32*, i32** %arr, align 8, !dbg !116
  %25 = load i32, i32* %i9, align 4, !dbg !117
  %idxprom14 = sext i32 %25 to i64, !dbg !116
  %arrayidx15 = getelementptr inbounds i32, i32* %24, i64 %idxprom14, !dbg !116
  %26 = load i32, i32* %arrayidx15, align 4, !dbg !116
  %27 = load i32, i32* %mean, align 4, !dbg !118
  %sub16 = sub nsw i32 %26, %27, !dbg !119
  store i32 %sub16, i32* %diff, align 4, !dbg !115
  %28 = load i32, i32* %diff, align 4, !dbg !120
  %29 = load i32, i32* %diff, align 4, !dbg !121
  %mul17 = mul nsw i32 %28, %29, !dbg !122
  %30 = load i32, i32* %squared_diff_sum, align 4, !dbg !123
  %add18 = add nsw i32 %30, %mul17, !dbg !123
  store i32 %add18, i32* %squared_diff_sum, align 4, !dbg !123
  store i32 -1048787669, i32* %switchVar
  br label %loopEnd

for.inc19:                                        ; preds = %loopEntry
  %31 = load i32, i32* %i9, align 4, !dbg !124
  %inc20 = add nsw i32 %31, 1, !dbg !124
  store i32 %inc20, i32* %i9, align 4, !dbg !124
  store i32 211652863, i32* %switchVar
  br label %loopEnd

for.end21:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %variance, metadata !125, metadata !DIExpression()), !dbg !126
  %32 = load i32, i32* %squared_diff_sum, align 4, !dbg !127
  %33 = load i32, i32* %n, align 4, !dbg !128
  %div22 = sdiv i32 %32, %33, !dbg !129
  store i32 %div22, i32* %variance, align 4, !dbg !126
  call void @llvm.dbg.declare(metadata i32* %stddev, metadata !130, metadata !DIExpression()), !dbg !131
  %34 = load i32, i32* %variance, align 4, !dbg !132
  %call23 = call i32 @isqrt(i32 %34), !dbg !133
  store i32 %call23, i32* %stddev, align 4, !dbg !131
  %35 = load i32, i32* %stddev, align 4, !dbg !134
  store i32 %35, i32* @result, align 4, !dbg !135
  %36 = load i32*, i32** %arr, align 8, !dbg !136
  %37 = bitcast i32* %36 to i8*, !dbg !136
  call void @free(i8* %37), !dbg !137
  %call24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !138
  store i32 0, i32* %retval, align 4, !dbg !139
  store i32 1359057347, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %38 = load i32, i32* %retval, align 4, !dbg !140
  ret i32 %38, !dbg !140

loopEnd:                                          ; preds = %for.end21, %for.inc19, %for.body13, %for.cond10, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/stddev.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "isqrt", scope: !9, file: !9, line: 26, type: !15, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7}
!17 = !DILocalVariable(name: "n", arg: 1, scope: !14, file: !9, line: 26, type: !7)
!18 = !DILocation(line: 26, column: 15, scope: !14)
!19 = !DILocation(line: 27, column: 9, scope: !20)
!20 = distinct !DILexicalBlock(scope: !14, file: !9, line: 27, column: 9)
!21 = !DILocation(line: 27, column: 11, scope: !20)
!22 = !DILocation(line: 27, column: 17, scope: !20)
!23 = !DILocalVariable(name: "x", scope: !14, file: !9, line: 28, type: !7)
!24 = !DILocation(line: 28, column: 9, scope: !14)
!25 = !DILocation(line: 28, column: 13, scope: !14)
!26 = !DILocalVariable(name: "y", scope: !14, file: !9, line: 29, type: !7)
!27 = !DILocation(line: 29, column: 9, scope: !14)
!28 = !DILocation(line: 29, column: 14, scope: !14)
!29 = !DILocation(line: 29, column: 16, scope: !14)
!30 = !DILocation(line: 29, column: 21, scope: !14)
!31 = !DILocation(line: 30, column: 12, scope: !14)
!32 = !DILocation(line: 30, column: 16, scope: !14)
!33 = !DILocation(line: 30, column: 14, scope: !14)
!34 = !DILocation(line: 31, column: 13, scope: !35)
!35 = distinct !DILexicalBlock(scope: !14, file: !9, line: 30, column: 19)
!36 = !DILocation(line: 31, column: 11, scope: !35)
!37 = !DILocation(line: 32, column: 14, scope: !35)
!38 = !DILocation(line: 32, column: 18, scope: !35)
!39 = !DILocation(line: 32, column: 22, scope: !35)
!40 = !DILocation(line: 32, column: 20, scope: !35)
!41 = !DILocation(line: 32, column: 16, scope: !35)
!42 = !DILocation(line: 32, column: 25, scope: !35)
!43 = !DILocation(line: 32, column: 11, scope: !35)
!44 = !DILocation(line: 34, column: 12, scope: !14)
!45 = !DILocation(line: 34, column: 5, scope: !14)
!46 = !DILocation(line: 35, column: 1, scope: !14)
!47 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 37, type: !48, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!48 = !DISubroutineType(types: !49)
!49 = !{!7, !7, !50}
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!53 = !DILocalVariable(name: "argc", arg: 1, scope: !47, file: !9, line: 37, type: !7)
!54 = !DILocation(line: 37, column: 14, scope: !47)
!55 = !DILocalVariable(name: "argv", arg: 2, scope: !47, file: !9, line: 37, type: !50)
!56 = !DILocation(line: 37, column: 26, scope: !47)
!57 = !DILocation(line: 38, column: 9, scope: !58)
!58 = distinct !DILexicalBlock(scope: !47, file: !9, line: 38, column: 9)
!59 = !DILocation(line: 38, column: 14, scope: !58)
!60 = !DILocation(line: 39, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !58, file: !9, line: 38, column: 20)
!62 = !DILocalVariable(name: "n", scope: !47, file: !9, line: 42, type: !7)
!63 = !DILocation(line: 42, column: 9, scope: !47)
!64 = !DILocation(line: 42, column: 13, scope: !47)
!65 = !DILocation(line: 42, column: 18, scope: !47)
!66 = !DILocalVariable(name: "arr", scope: !47, file: !9, line: 43, type: !6)
!67 = !DILocation(line: 43, column: 10, scope: !47)
!68 = !DILocation(line: 43, column: 30, scope: !47)
!69 = !DILocation(line: 43, column: 32, scope: !47)
!70 = !DILocation(line: 43, column: 23, scope: !47)
!71 = !DILocation(line: 43, column: 16, scope: !47)
!72 = !DILocation(line: 44, column: 10, scope: !73)
!73 = distinct !DILexicalBlock(scope: !47, file: !9, line: 44, column: 9)
!74 = !DILocation(line: 45, column: 9, scope: !75)
!75 = distinct !DILexicalBlock(scope: !73, file: !9, line: 44, column: 15)
!76 = !DILocalVariable(name: "sum", scope: !47, file: !9, line: 48, type: !7)
!77 = !DILocation(line: 48, column: 9, scope: !47)
!78 = !DILocalVariable(name: "i", scope: !79, file: !9, line: 49, type: !7)
!79 = distinct !DILexicalBlock(scope: !47, file: !9, line: 49, column: 5)
!80 = !DILocation(line: 49, column: 14, scope: !79)
!81 = !DILocation(line: 49, column: 21, scope: !82)
!82 = distinct !DILexicalBlock(scope: !79, file: !9, line: 49, column: 5)
!83 = !DILocation(line: 49, column: 25, scope: !82)
!84 = !DILocation(line: 49, column: 23, scope: !82)
!85 = !DILocalVariable(name: "val", scope: !86, file: !9, line: 50, type: !7)
!86 = distinct !DILexicalBlock(scope: !82, file: !9, line: 49, column: 33)
!87 = !DILocation(line: 50, column: 13, scope: !86)
!88 = !DILocation(line: 50, column: 24, scope: !86)
!89 = !DILocation(line: 50, column: 29, scope: !86)
!90 = !DILocation(line: 50, column: 31, scope: !86)
!91 = !DILocation(line: 50, column: 19, scope: !86)
!92 = !DILocation(line: 51, column: 18, scope: !86)
!93 = !DILocation(line: 51, column: 9, scope: !86)
!94 = !DILocation(line: 51, column: 13, scope: !86)
!95 = !DILocation(line: 51, column: 16, scope: !86)
!96 = !DILocation(line: 52, column: 16, scope: !86)
!97 = !DILocation(line: 52, column: 13, scope: !86)
!98 = !DILocation(line: 49, column: 28, scope: !82)
!99 = !DILocalVariable(name: "mean", scope: !47, file: !9, line: 55, type: !7)
!100 = !DILocation(line: 55, column: 9, scope: !47)
!101 = !DILocation(line: 55, column: 16, scope: !47)
!102 = !DILocation(line: 55, column: 22, scope: !47)
!103 = !DILocation(line: 55, column: 20, scope: !47)
!104 = !DILocalVariable(name: "squared_diff_sum", scope: !47, file: !9, line: 57, type: !7)
!105 = !DILocation(line: 57, column: 9, scope: !47)
!106 = !DILocalVariable(name: "i", scope: !107, file: !9, line: 58, type: !7)
!107 = distinct !DILexicalBlock(scope: !47, file: !9, line: 58, column: 5)
!108 = !DILocation(line: 58, column: 14, scope: !107)
!109 = !DILocation(line: 58, column: 21, scope: !110)
!110 = distinct !DILexicalBlock(scope: !107, file: !9, line: 58, column: 5)
!111 = !DILocation(line: 58, column: 25, scope: !110)
!112 = !DILocation(line: 58, column: 23, scope: !110)
!113 = !DILocalVariable(name: "diff", scope: !114, file: !9, line: 59, type: !7)
!114 = distinct !DILexicalBlock(scope: !110, file: !9, line: 58, column: 33)
!115 = !DILocation(line: 59, column: 13, scope: !114)
!116 = !DILocation(line: 59, column: 20, scope: !114)
!117 = !DILocation(line: 59, column: 24, scope: !114)
!118 = !DILocation(line: 59, column: 29, scope: !114)
!119 = !DILocation(line: 59, column: 27, scope: !114)
!120 = !DILocation(line: 60, column: 29, scope: !114)
!121 = !DILocation(line: 60, column: 36, scope: !114)
!122 = !DILocation(line: 60, column: 34, scope: !114)
!123 = !DILocation(line: 60, column: 26, scope: !114)
!124 = !DILocation(line: 58, column: 28, scope: !110)
!125 = !DILocalVariable(name: "variance", scope: !47, file: !9, line: 63, type: !7)
!126 = !DILocation(line: 63, column: 9, scope: !47)
!127 = !DILocation(line: 63, column: 20, scope: !47)
!128 = !DILocation(line: 63, column: 39, scope: !47)
!129 = !DILocation(line: 63, column: 37, scope: !47)
!130 = !DILocalVariable(name: "stddev", scope: !47, file: !9, line: 64, type: !7)
!131 = !DILocation(line: 64, column: 9, scope: !47)
!132 = !DILocation(line: 64, column: 24, scope: !47)
!133 = !DILocation(line: 64, column: 18, scope: !47)
!134 = !DILocation(line: 66, column: 14, scope: !47)
!135 = !DILocation(line: 66, column: 12, scope: !47)
!136 = !DILocation(line: 68, column: 10, scope: !47)
!137 = !DILocation(line: 68, column: 5, scope: !47)
!138 = !DILocation(line: 70, column: 5, scope: !47)
!139 = !DILocation(line: 72, column: 5, scope: !47)
!140 = !DILocation(line: 73, column: 1, scope: !47)

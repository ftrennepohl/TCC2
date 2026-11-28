; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !15 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !20, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.declare(metadata i32* %t, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32*, i32** %a.addr, align 8, !dbg !24
  %1 = load i32, i32* %0, align 4, !dbg !25
  store i32 %1, i32* %t, align 4, !dbg !23
  %2 = load i32*, i32** %b.addr, align 8, !dbg !26
  %3 = load i32, i32* %2, align 4, !dbg !27
  %4 = load i32*, i32** %a.addr, align 8, !dbg !28
  store i32 %3, i32* %4, align 4, !dbg !29
  %5 = load i32, i32* %t, align 4, !dbg !30
  %6 = load i32*, i32** %b.addr, align 8, !dbg !31
  store i32 %5, i32* %6, align 4, !dbg !32
  ret void, !dbg !33
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @stooge_sort(i32* %arr, i32 %l, i32 %h) #0 !dbg !34 {
entry:
  %.reg2mem19 = alloca i32
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %l.addr = alloca i32, align 4
  %h.addr = alloca i32, align 4
  %t = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !37, metadata !DIExpression()), !dbg !38
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !39, metadata !DIExpression()), !dbg !40
  store i32 %h, i32* %h.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %h.addr, metadata !41, metadata !DIExpression()), !dbg !42
  %0 = load i32, i32* %l.addr, align 4, !dbg !43
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %h.addr, align 4, !dbg !45
  store i32 %1, i32* %.reg2mem19
  %switchVar = alloca i32
  store i32 -2004399469, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 -2004399469, label %first
    i32 442511242, label %if.then
    i32 -1549158434, label %if.end
    i32 -1310497533, label %if.then4
    i32 1767229478, label %if.end9
    i32 -985794883, label %if.then11
    i32 -211887329, label %if.end17
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload20 = load volatile i32, i32* %.reg2mem19
  %cmp = icmp sge i32 %.reload, %.reload20, !dbg !46
  %2 = select i1 %cmp, i32 442511242, i32 -1549158434
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 -211887329, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !47
  %4 = load i32, i32* %l.addr, align 4, !dbg !49
  %idxprom = sext i32 %4 to i64, !dbg !47
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !47
  %5 = load i32, i32* %arrayidx, align 4, !dbg !47
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %7 = load i32, i32* %h.addr, align 4, !dbg !51
  %idxprom1 = sext i32 %7 to i64, !dbg !50
  %arrayidx2 = getelementptr inbounds i32, i32* %6, i64 %idxprom1, !dbg !50
  %8 = load i32, i32* %arrayidx2, align 4, !dbg !50
  %cmp3 = icmp sgt i32 %5, %8, !dbg !52
  %9 = select i1 %cmp3, i32 -1310497533, i32 1767229478
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !53
  %11 = load i32, i32* %l.addr, align 4, !dbg !55
  %idxprom5 = sext i32 %11 to i64, !dbg !53
  %arrayidx6 = getelementptr inbounds i32, i32* %10, i64 %idxprom5, !dbg !53
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !56
  %13 = load i32, i32* %h.addr, align 4, !dbg !57
  %idxprom7 = sext i32 %13 to i64, !dbg !56
  %arrayidx8 = getelementptr inbounds i32, i32* %12, i64 %idxprom7, !dbg !56
  call void @swap(i32* %arrayidx6, i32* %arrayidx8), !dbg !58
  store i32 1767229478, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  %14 = load i32, i32* %h.addr, align 4, !dbg !59
  %15 = load i32, i32* %l.addr, align 4, !dbg !61
  %sub = sub nsw i32 %14, %15, !dbg !62
  %add = add nsw i32 %sub, 1, !dbg !63
  %cmp10 = icmp sgt i32 %add, 2, !dbg !64
  %16 = select i1 %cmp10, i32 -985794883, i32 -211887329
  store i32 %16, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %t, metadata !65, metadata !DIExpression()), !dbg !67
  %17 = load i32, i32* %h.addr, align 4, !dbg !68
  %18 = load i32, i32* %l.addr, align 4, !dbg !69
  %sub12 = sub nsw i32 %17, %18, !dbg !70
  %add13 = add nsw i32 %sub12, 1, !dbg !71
  %div = sdiv i32 %add13, 3, !dbg !72
  store i32 %div, i32* %t, align 4, !dbg !67
  %19 = load i32*, i32** %arr.addr, align 8, !dbg !73
  %20 = load i32, i32* %l.addr, align 4, !dbg !74
  %21 = load i32, i32* %h.addr, align 4, !dbg !75
  %22 = load i32, i32* %t, align 4, !dbg !76
  %sub14 = sub nsw i32 %21, %22, !dbg !77
  call void @stooge_sort(i32* %19, i32 %20, i32 %sub14), !dbg !78
  %23 = load i32*, i32** %arr.addr, align 8, !dbg !79
  %24 = load i32, i32* %l.addr, align 4, !dbg !80
  %25 = load i32, i32* %t, align 4, !dbg !81
  %add15 = add nsw i32 %24, %25, !dbg !82
  %26 = load i32, i32* %h.addr, align 4, !dbg !83
  call void @stooge_sort(i32* %23, i32 %add15, i32 %26), !dbg !84
  %27 = load i32*, i32** %arr.addr, align 8, !dbg !85
  %28 = load i32, i32* %l.addr, align 4, !dbg !86
  %29 = load i32, i32* %h.addr, align 4, !dbg !87
  %30 = load i32, i32* %t, align 4, !dbg !88
  %sub16 = sub nsw i32 %29, %30, !dbg !89
  call void @stooge_sort(i32* %27, i32 %28, i32 %sub16), !dbg !90
  store i32 -211887329, i32* %switchVar
  br label %loopEnd

if.end17:                                         ; preds = %loopEntry
  ret void, !dbg !91

loopEnd:                                          ; preds = %if.then11, %if.end9, %if.then4, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !92 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !98, metadata !DIExpression()), !dbg !99
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !100, metadata !DIExpression()), !dbg !101
  %0 = load i32, i32* %argc.addr, align 4, !dbg !102
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1617726830, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 1617726830, label %first
    i32 908764518, label %if.then
    i32 -919853879, label %if.end
    i32 1580793686, label %if.then1
    i32 341730342, label %if.end2
    i32 -632928577, label %for.cond
    i32 -340635508, label %for.body
    i32 -994784161, label %for.inc
    i32 494478165, label %for.end
    i32 1068055477, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !104
  %1 = select i1 %cmp, i32 908764518, i32 -919853879
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !105
  store i32 1068055477, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !107, metadata !DIExpression()), !dbg !108
  %2 = load i32, i32* %argc.addr, align 4, !dbg !109
  %sub = sub nsw i32 %2, 1, !dbg !110
  store i32 %sub, i32* %n, align 4, !dbg !108
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !111, metadata !DIExpression()), !dbg !112
  %3 = load i32, i32* %n, align 4, !dbg !113
  %conv = sext i32 %3 to i64, !dbg !114
  %mul = mul i64 %conv, 4, !dbg !115
  %call = call i8* @malloc(i64 %mul), !dbg !116
  %4 = bitcast i8* %call to i32*, !dbg !117
  store i32* %4, i32** %arr, align 8, !dbg !112
  %5 = load i32*, i32** %arr, align 8, !dbg !118
  %tobool = icmp ne i32* %5, null, !dbg !118
  %6 = select i1 %tobool, i32 341730342, i32 1580793686
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !120
  store i32 1068055477, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !121, metadata !DIExpression()), !dbg !123
  store i32 0, i32* %i, align 4, !dbg !123
  store i32 -632928577, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !124
  %8 = load i32, i32* %n, align 4, !dbg !126
  %cmp3 = icmp slt i32 %7, %8, !dbg !127
  %9 = select i1 %cmp3, i32 -340635508, i32 494478165
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !128
  %11 = load i32, i32* %i, align 4, !dbg !130
  %add = add nsw i32 %11, 1, !dbg !131
  %idxprom = sext i32 %add to i64, !dbg !128
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !128
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !128
  %call5 = call i32 @atoi(i8* %12), !dbg !132
  %13 = load i32*, i32** %arr, align 8, !dbg !133
  %14 = load i32, i32* %i, align 4, !dbg !134
  %idxprom6 = sext i32 %14 to i64, !dbg !133
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !133
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !135
  store i32 -994784161, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !136
  %inc = add nsw i32 %15, 1, !dbg !136
  store i32 %inc, i32* %i, align 4, !dbg !136
  store i32 -632928577, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %16 = load i32*, i32** %arr, align 8, !dbg !137
  %17 = load i32, i32* %n, align 4, !dbg !138
  %sub8 = sub nsw i32 %17, 1, !dbg !139
  call void @stooge_sort(i32* %16, i32 0, i32 %sub8), !dbg !140
  %18 = load i32*, i32** %arr, align 8, !dbg !141
  %arrayidx9 = getelementptr inbounds i32, i32* %18, i64 0, !dbg !141
  %19 = load i32, i32* %arrayidx9, align 4, !dbg !141
  store i32 %19, i32* @result, align 4, !dbg !142
  %20 = load i32*, i32** %arr, align 8, !dbg !143
  %21 = bitcast i32* %20 to i8*, !dbg !143
  call void @free(i8* %21), !dbg !144
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !145
  store i32 0, i32* %retval, align 4, !dbg !146
  store i32 1068055477, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %22 = load i32, i32* %retval, align 4, !dbg !147
  ret i32 %22, !dbg !147

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/stooge_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 24, type: !16, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !6}
!18 = !DILocalVariable(name: "a", arg: 1, scope: !15, file: !10, line: 24, type: !6)
!19 = !DILocation(line: 24, column: 16, scope: !15)
!20 = !DILocalVariable(name: "b", arg: 2, scope: !15, file: !10, line: 24, type: !6)
!21 = !DILocation(line: 24, column: 24, scope: !15)
!22 = !DILocalVariable(name: "t", scope: !15, file: !10, line: 25, type: !7)
!23 = !DILocation(line: 25, column: 9, scope: !15)
!24 = !DILocation(line: 25, column: 14, scope: !15)
!25 = !DILocation(line: 25, column: 13, scope: !15)
!26 = !DILocation(line: 26, column: 11, scope: !15)
!27 = !DILocation(line: 26, column: 10, scope: !15)
!28 = !DILocation(line: 26, column: 6, scope: !15)
!29 = !DILocation(line: 26, column: 8, scope: !15)
!30 = !DILocation(line: 27, column: 10, scope: !15)
!31 = !DILocation(line: 27, column: 6, scope: !15)
!32 = !DILocation(line: 27, column: 8, scope: !15)
!33 = !DILocation(line: 28, column: 1, scope: !15)
!34 = distinct !DISubprogram(name: "stooge_sort", scope: !10, file: !10, line: 30, type: !35, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!35 = !DISubroutineType(types: !36)
!36 = !{null, !6, !7, !7}
!37 = !DILocalVariable(name: "arr", arg: 1, scope: !34, file: !10, line: 30, type: !6)
!38 = !DILocation(line: 30, column: 23, scope: !34)
!39 = !DILocalVariable(name: "l", arg: 2, scope: !34, file: !10, line: 30, type: !7)
!40 = !DILocation(line: 30, column: 32, scope: !34)
!41 = !DILocalVariable(name: "h", arg: 3, scope: !34, file: !10, line: 30, type: !7)
!42 = !DILocation(line: 30, column: 39, scope: !34)
!43 = !DILocation(line: 31, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !34, file: !10, line: 31, column: 9)
!45 = !DILocation(line: 31, column: 14, scope: !44)
!46 = !DILocation(line: 31, column: 11, scope: !44)
!47 = !DILocation(line: 33, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !34, file: !10, line: 33, column: 9)
!49 = !DILocation(line: 33, column: 13, scope: !48)
!50 = !DILocation(line: 33, column: 18, scope: !48)
!51 = !DILocation(line: 33, column: 22, scope: !48)
!52 = !DILocation(line: 33, column: 16, scope: !48)
!53 = !DILocation(line: 34, column: 15, scope: !54)
!54 = distinct !DILexicalBlock(scope: !48, file: !10, line: 33, column: 26)
!55 = !DILocation(line: 34, column: 19, scope: !54)
!56 = !DILocation(line: 34, column: 24, scope: !54)
!57 = !DILocation(line: 34, column: 28, scope: !54)
!58 = !DILocation(line: 34, column: 9, scope: !54)
!59 = !DILocation(line: 37, column: 9, scope: !60)
!60 = distinct !DILexicalBlock(scope: !34, file: !10, line: 37, column: 9)
!61 = !DILocation(line: 37, column: 13, scope: !60)
!62 = !DILocation(line: 37, column: 11, scope: !60)
!63 = !DILocation(line: 37, column: 15, scope: !60)
!64 = !DILocation(line: 37, column: 19, scope: !60)
!65 = !DILocalVariable(name: "t", scope: !66, file: !10, line: 38, type: !7)
!66 = distinct !DILexicalBlock(scope: !60, file: !10, line: 37, column: 24)
!67 = !DILocation(line: 38, column: 13, scope: !66)
!68 = !DILocation(line: 38, column: 18, scope: !66)
!69 = !DILocation(line: 38, column: 22, scope: !66)
!70 = !DILocation(line: 38, column: 20, scope: !66)
!71 = !DILocation(line: 38, column: 24, scope: !66)
!72 = !DILocation(line: 38, column: 29, scope: !66)
!73 = !DILocation(line: 39, column: 21, scope: !66)
!74 = !DILocation(line: 39, column: 26, scope: !66)
!75 = !DILocation(line: 39, column: 29, scope: !66)
!76 = !DILocation(line: 39, column: 33, scope: !66)
!77 = !DILocation(line: 39, column: 31, scope: !66)
!78 = !DILocation(line: 39, column: 9, scope: !66)
!79 = !DILocation(line: 40, column: 21, scope: !66)
!80 = !DILocation(line: 40, column: 26, scope: !66)
!81 = !DILocation(line: 40, column: 30, scope: !66)
!82 = !DILocation(line: 40, column: 28, scope: !66)
!83 = !DILocation(line: 40, column: 33, scope: !66)
!84 = !DILocation(line: 40, column: 9, scope: !66)
!85 = !DILocation(line: 41, column: 21, scope: !66)
!86 = !DILocation(line: 41, column: 26, scope: !66)
!87 = !DILocation(line: 41, column: 29, scope: !66)
!88 = !DILocation(line: 41, column: 33, scope: !66)
!89 = !DILocation(line: 41, column: 31, scope: !66)
!90 = !DILocation(line: 41, column: 9, scope: !66)
!91 = !DILocation(line: 43, column: 1, scope: !34)
!92 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 45, type: !93, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!93 = !DISubroutineType(types: !94)
!94 = !{!7, !7, !95}
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 64)
!97 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!98 = !DILocalVariable(name: "argc", arg: 1, scope: !92, file: !10, line: 45, type: !7)
!99 = !DILocation(line: 45, column: 14, scope: !92)
!100 = !DILocalVariable(name: "argv", arg: 2, scope: !92, file: !10, line: 45, type: !95)
!101 = !DILocation(line: 45, column: 26, scope: !92)
!102 = !DILocation(line: 46, column: 9, scope: !103)
!103 = distinct !DILexicalBlock(scope: !92, file: !10, line: 46, column: 9)
!104 = !DILocation(line: 46, column: 14, scope: !103)
!105 = !DILocation(line: 47, column: 9, scope: !106)
!106 = distinct !DILexicalBlock(scope: !103, file: !10, line: 46, column: 20)
!107 = !DILocalVariable(name: "n", scope: !92, file: !10, line: 50, type: !7)
!108 = !DILocation(line: 50, column: 9, scope: !92)
!109 = !DILocation(line: 50, column: 13, scope: !92)
!110 = !DILocation(line: 50, column: 18, scope: !92)
!111 = !DILocalVariable(name: "arr", scope: !92, file: !10, line: 51, type: !6)
!112 = !DILocation(line: 51, column: 10, scope: !92)
!113 = !DILocation(line: 51, column: 45, scope: !92)
!114 = !DILocation(line: 51, column: 30, scope: !92)
!115 = !DILocation(line: 51, column: 47, scope: !92)
!116 = !DILocation(line: 51, column: 23, scope: !92)
!117 = !DILocation(line: 51, column: 16, scope: !92)
!118 = !DILocation(line: 52, column: 10, scope: !119)
!119 = distinct !DILexicalBlock(scope: !92, file: !10, line: 52, column: 9)
!120 = !DILocation(line: 52, column: 15, scope: !119)
!121 = !DILocalVariable(name: "i", scope: !122, file: !10, line: 54, type: !7)
!122 = distinct !DILexicalBlock(scope: !92, file: !10, line: 54, column: 5)
!123 = !DILocation(line: 54, column: 14, scope: !122)
!124 = !DILocation(line: 54, column: 21, scope: !125)
!125 = distinct !DILexicalBlock(scope: !122, file: !10, line: 54, column: 5)
!126 = !DILocation(line: 54, column: 25, scope: !125)
!127 = !DILocation(line: 54, column: 23, scope: !125)
!128 = !DILocation(line: 55, column: 23, scope: !129)
!129 = distinct !DILexicalBlock(scope: !125, file: !10, line: 54, column: 33)
!130 = !DILocation(line: 55, column: 28, scope: !129)
!131 = !DILocation(line: 55, column: 30, scope: !129)
!132 = !DILocation(line: 55, column: 18, scope: !129)
!133 = !DILocation(line: 55, column: 9, scope: !129)
!134 = !DILocation(line: 55, column: 13, scope: !129)
!135 = !DILocation(line: 55, column: 16, scope: !129)
!136 = !DILocation(line: 54, column: 28, scope: !125)
!137 = !DILocation(line: 58, column: 17, scope: !92)
!138 = !DILocation(line: 58, column: 25, scope: !92)
!139 = !DILocation(line: 58, column: 27, scope: !92)
!140 = !DILocation(line: 58, column: 5, scope: !92)
!141 = !DILocation(line: 60, column: 14, scope: !92)
!142 = !DILocation(line: 60, column: 12, scope: !92)
!143 = !DILocation(line: 62, column: 10, scope: !92)
!144 = !DILocation(line: 62, column: 5, scope: !92)
!145 = !DILocation(line: 64, column: 5, scope: !92)
!146 = !DILocation(line: 65, column: 5, scope: !92)
!147 = !DILocation(line: 66, column: 1, scope: !92)

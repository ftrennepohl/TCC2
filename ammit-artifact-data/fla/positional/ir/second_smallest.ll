; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c"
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
  %first = alloca i32, align 4
  %second = alloca i32, align 4
  %temp = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1909605384, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 1909605384, label %first17
    i32 566483652, label %if.then
    i32 -136840933, label %if.end
    i32 -484243121, label %if.then4
    i32 -1375505210, label %if.end5
    i32 1624765180, label %for.cond
    i32 209000515, label %for.body
    i32 -548805072, label %if.then10
    i32 704501377, label %if.else
    i32 -1354452639, label %land.lhs.true
    i32 -215303763, label %if.then13
    i32 -1899067438, label %if.end14
    i32 1621711188, label %if.end15
    i32 -239226335, label %for.inc
    i32 -1760181300, label %for.end
    i32 1910924312, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first17:                                          ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !24
  %1 = select i1 %cmp, i32 566483652, i32 -136840933
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 1910924312, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %first, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !29
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %3), !dbg !30
  store i32 %call, i32* %first, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %second, metadata !31, metadata !DIExpression()), !dbg !32
  %4 = load i8**, i8*** %argv.addr, align 8, !dbg !33
  %arrayidx1 = getelementptr inbounds i8*, i8** %4, i64 2, !dbg !33
  %5 = load i8*, i8** %arrayidx1, align 8, !dbg !33
  %call2 = call i32 @atoi(i8* %5), !dbg !34
  store i32 %call2, i32* %second, align 4, !dbg !32
  %6 = load i32, i32* %second, align 4, !dbg !35
  %7 = load i32, i32* %first, align 4, !dbg !37
  %cmp3 = icmp slt i32 %6, %7, !dbg !38
  %8 = select i1 %cmp3, i32 -484243121, i32 -1375505210
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %temp, metadata !39, metadata !DIExpression()), !dbg !41
  %9 = load i32, i32* %first, align 4, !dbg !42
  store i32 %9, i32* %temp, align 4, !dbg !41
  %10 = load i32, i32* %second, align 4, !dbg !43
  store i32 %10, i32* %first, align 4, !dbg !44
  %11 = load i32, i32* %temp, align 4, !dbg !45
  store i32 %11, i32* %second, align 4, !dbg !46
  store i32 -1375505210, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  store i32 3, i32* %i, align 4, !dbg !49
  store i32 1624765180, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %12 = load i32, i32* %i, align 4, !dbg !50
  %13 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp6 = icmp slt i32 %12, %13, !dbg !53
  %14 = select i1 %cmp6, i32 209000515, i32 -1760181300
  store i32 %14, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %15 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %16 = load i32, i32* %i, align 4, !dbg !58
  %idxprom = sext i32 %16 to i64, !dbg !57
  %arrayidx7 = getelementptr inbounds i8*, i8** %15, i64 %idxprom, !dbg !57
  %17 = load i8*, i8** %arrayidx7, align 8, !dbg !57
  %call8 = call i32 @atoi(i8* %17), !dbg !59
  store i32 %call8, i32* %value, align 4, !dbg !56
  %18 = load i32, i32* %value, align 4, !dbg !60
  %19 = load i32, i32* %first, align 4, !dbg !62
  %cmp9 = icmp slt i32 %18, %19, !dbg !63
  %20 = select i1 %cmp9, i32 -548805072, i32 704501377
  store i32 %20, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %21 = load i32, i32* %first, align 4, !dbg !64
  store i32 %21, i32* %second, align 4, !dbg !66
  %22 = load i32, i32* %value, align 4, !dbg !67
  store i32 %22, i32* %first, align 4, !dbg !68
  store i32 1621711188, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %23 = load i32, i32* %value, align 4, !dbg !69
  %24 = load i32, i32* %second, align 4, !dbg !71
  %cmp11 = icmp slt i32 %23, %24, !dbg !72
  %25 = select i1 %cmp11, i32 -1354452639, i32 -1899067438
  store i32 %25, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %26 = load i32, i32* %value, align 4, !dbg !73
  %27 = load i32, i32* %first, align 4, !dbg !74
  %cmp12 = icmp ne i32 %26, %27, !dbg !75
  %28 = select i1 %cmp12, i32 -215303763, i32 -1899067438
  store i32 %28, i32* %switchVar
  br label %loopEnd

if.then13:                                        ; preds = %loopEntry
  %29 = load i32, i32* %value, align 4, !dbg !76
  store i32 %29, i32* %second, align 4, !dbg !78
  store i32 -1899067438, i32* %switchVar
  br label %loopEnd

if.end14:                                         ; preds = %loopEntry
  store i32 1621711188, i32* %switchVar
  br label %loopEnd

if.end15:                                         ; preds = %loopEntry
  store i32 -239226335, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %30 = load i32, i32* %i, align 4, !dbg !79
  %inc = add nsw i32 %30, 1, !dbg !79
  store i32 %inc, i32* %i, align 4, !dbg !79
  store i32 1624765180, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %31 = load i32, i32* %second, align 4, !dbg !80
  store i32 %31, i32* @result, align 4, !dbg !81
  %call16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !82
  store i32 0, i32* %retval, align 4, !dbg !83
  store i32 1910924312, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %32 = load i32, i32* %retval, align 4, !dbg !84
  ret i32 %32, !dbg !84

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end15, %if.end14, %if.then13, %land.lhs.true, %if.else, %if.then10, %for.body, %for.cond, %if.end5, %if.then4, %if.end, %if.then, %first17, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/second_smallest.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 21, type: !7)
!19 = !DILocation(line: 21, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 21, type: !15)
!21 = !DILocation(line: 21, column: 26, scope: !12)
!22 = !DILocation(line: 22, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 22, column: 9)
!24 = !DILocation(line: 22, column: 14, scope: !23)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 22, column: 20)
!27 = !DILocalVariable(name: "first", scope: !12, file: !6, line: 26, type: !7)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocation(line: 26, column: 22, scope: !12)
!30 = !DILocation(line: 26, column: 17, scope: !12)
!31 = !DILocalVariable(name: "second", scope: !12, file: !6, line: 27, type: !7)
!32 = !DILocation(line: 27, column: 9, scope: !12)
!33 = !DILocation(line: 27, column: 23, scope: !12)
!34 = !DILocation(line: 27, column: 18, scope: !12)
!35 = !DILocation(line: 29, column: 9, scope: !36)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!37 = !DILocation(line: 29, column: 18, scope: !36)
!38 = !DILocation(line: 29, column: 16, scope: !36)
!39 = !DILocalVariable(name: "temp", scope: !40, file: !6, line: 30, type: !7)
!40 = distinct !DILexicalBlock(scope: !36, file: !6, line: 29, column: 25)
!41 = !DILocation(line: 30, column: 13, scope: !40)
!42 = !DILocation(line: 30, column: 20, scope: !40)
!43 = !DILocation(line: 31, column: 17, scope: !40)
!44 = !DILocation(line: 31, column: 15, scope: !40)
!45 = !DILocation(line: 32, column: 18, scope: !40)
!46 = !DILocation(line: 32, column: 16, scope: !40)
!47 = !DILocalVariable(name: "i", scope: !48, file: !6, line: 35, type: !7)
!48 = distinct !DILexicalBlock(scope: !12, file: !6, line: 35, column: 5)
!49 = !DILocation(line: 35, column: 14, scope: !48)
!50 = !DILocation(line: 35, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !6, line: 35, column: 5)
!52 = !DILocation(line: 35, column: 25, scope: !51)
!53 = !DILocation(line: 35, column: 23, scope: !51)
!54 = !DILocalVariable(name: "value", scope: !55, file: !6, line: 36, type: !7)
!55 = distinct !DILexicalBlock(scope: !51, file: !6, line: 35, column: 36)
!56 = !DILocation(line: 36, column: 13, scope: !55)
!57 = !DILocation(line: 36, column: 26, scope: !55)
!58 = !DILocation(line: 36, column: 31, scope: !55)
!59 = !DILocation(line: 36, column: 21, scope: !55)
!60 = !DILocation(line: 37, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !55, file: !6, line: 37, column: 13)
!62 = !DILocation(line: 37, column: 21, scope: !61)
!63 = !DILocation(line: 37, column: 19, scope: !61)
!64 = !DILocation(line: 38, column: 22, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !6, line: 37, column: 28)
!66 = !DILocation(line: 38, column: 20, scope: !65)
!67 = !DILocation(line: 39, column: 21, scope: !65)
!68 = !DILocation(line: 39, column: 19, scope: !65)
!69 = !DILocation(line: 40, column: 20, scope: !70)
!70 = distinct !DILexicalBlock(scope: !61, file: !6, line: 40, column: 20)
!71 = !DILocation(line: 40, column: 28, scope: !70)
!72 = !DILocation(line: 40, column: 26, scope: !70)
!73 = !DILocation(line: 40, column: 38, scope: !70)
!74 = !DILocation(line: 40, column: 47, scope: !70)
!75 = !DILocation(line: 40, column: 44, scope: !70)
!76 = !DILocation(line: 41, column: 22, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !6, line: 40, column: 54)
!78 = !DILocation(line: 41, column: 20, scope: !77)
!79 = !DILocation(line: 35, column: 31, scope: !51)
!80 = !DILocation(line: 46, column: 14, scope: !12)
!81 = !DILocation(line: 46, column: 12, scope: !12)
!82 = !DILocation(line: 48, column: 5, scope: !12)
!83 = !DILocation(line: 50, column: 5, scope: !12)
!84 = !DILocation(line: 51, column: 1, scope: !12)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c"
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
  %max_len = alloca i32, align 4
  %current_len = alloca i32, align 4
  %prev = alloca i32, align 4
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
  store i32 1512342763, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 1512342763, label %first
    i32 608550882, label %if.then
    i32 -269508698, label %if.end
    i32 -12139408, label %for.cond
    i32 -1552098341, label %for.body
    i32 1793266107, label %if.then5
    i32 1727620504, label %if.else
    i32 1998644722, label %if.then7
    i32 -130158936, label %if.end8
    i32 -1769306062, label %if.end9
    i32 287039986, label %for.inc
    i32 87658011, label %for.end
    i32 -1084981395, label %if.then12
    i32 -216667588, label %if.end13
    i32 1583293020, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 608550882, i32 -269508698
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 1583293020, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 1, i32* %max_len, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %current_len, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 1, i32* %current_len, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !31, metadata !DIExpression()), !dbg !32
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !33
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !33
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !33
  %call = call i32 @atoi(i8* %3), !dbg !34
  store i32 %call, i32* %prev, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  store i32 -12139408, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %4 = load i32, i32* %i, align 4, !dbg !38
  %5 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp1 = icmp slt i32 %4, %5, !dbg !41
  %6 = select i1 %cmp1, i32 -1552098341, i32 87658011
  store i32 %6, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !42, metadata !DIExpression()), !dbg !44
  %7 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %8 = load i32, i32* %i, align 4, !dbg !46
  %idxprom = sext i32 %8 to i64, !dbg !45
  %arrayidx2 = getelementptr inbounds i8*, i8** %7, i64 %idxprom, !dbg !45
  %9 = load i8*, i8** %arrayidx2, align 8, !dbg !45
  %call3 = call i32 @atoi(i8* %9), !dbg !47
  store i32 %call3, i32* %value, align 4, !dbg !44
  %10 = load i32, i32* %value, align 4, !dbg !48
  %11 = load i32, i32* %prev, align 4, !dbg !50
  %cmp4 = icmp eq i32 %10, %11, !dbg !51
  %12 = select i1 %cmp4, i32 1793266107, i32 1727620504
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %13 = load i32, i32* %current_len, align 4, !dbg !52
  %inc = add nsw i32 %13, 1, !dbg !52
  store i32 %inc, i32* %current_len, align 4, !dbg !52
  store i32 -1769306062, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %14 = load i32, i32* %current_len, align 4, !dbg !54
  %15 = load i32, i32* %max_len, align 4, !dbg !57
  %cmp6 = icmp sgt i32 %14, %15, !dbg !58
  %16 = select i1 %cmp6, i32 1998644722, i32 -130158936
  store i32 %16, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %17 = load i32, i32* %current_len, align 4, !dbg !59
  store i32 %17, i32* %max_len, align 4, !dbg !61
  store i32 -130158936, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 1, i32* %current_len, align 4, !dbg !62
  %18 = load i32, i32* %value, align 4, !dbg !63
  store i32 %18, i32* %prev, align 4, !dbg !64
  store i32 -1769306062, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  store i32 287039986, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %19 = load i32, i32* %i, align 4, !dbg !65
  %inc10 = add nsw i32 %19, 1, !dbg !65
  store i32 %inc10, i32* %i, align 4, !dbg !65
  store i32 -12139408, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %20 = load i32, i32* %current_len, align 4, !dbg !66
  %21 = load i32, i32* %max_len, align 4, !dbg !68
  %cmp11 = icmp sgt i32 %20, %21, !dbg !69
  %22 = select i1 %cmp11, i32 -1084981395, i32 -216667588
  store i32 %22, i32* %switchVar
  br label %loopEnd

if.then12:                                        ; preds = %loopEntry
  %23 = load i32, i32* %current_len, align 4, !dbg !70
  store i32 %23, i32* %max_len, align 4, !dbg !72
  store i32 -216667588, i32* %switchVar
  br label %loopEnd

if.end13:                                         ; preds = %loopEntry
  %24 = load i32, i32* %max_len, align 4, !dbg !73
  store i32 %24, i32* @result, align 4, !dbg !74
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !75
  store i32 0, i32* %retval, align 4, !dbg !76
  store i32 1583293020, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %25 = load i32, i32* %retval, align 4, !dbg !77
  ret i32 %25, !dbg !77

loopEnd:                                          ; preds = %if.end13, %if.then12, %for.end, %for.inc, %if.end9, %if.end8, %if.then7, %if.else, %if.then5, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!19 = !DILocation(line: 24, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 24, type: !15)
!21 = !DILocation(line: 24, column: 26, scope: !12)
!22 = !DILocation(line: 25, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!24 = !DILocation(line: 25, column: 14, scope: !23)
!25 = !DILocation(line: 26, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 25, column: 20)
!27 = !DILocalVariable(name: "max_len", scope: !12, file: !6, line: 29, type: !7)
!28 = !DILocation(line: 29, column: 9, scope: !12)
!29 = !DILocalVariable(name: "current_len", scope: !12, file: !6, line: 30, type: !7)
!30 = !DILocation(line: 30, column: 9, scope: !12)
!31 = !DILocalVariable(name: "prev", scope: !12, file: !6, line: 32, type: !7)
!32 = !DILocation(line: 32, column: 9, scope: !12)
!33 = !DILocation(line: 32, column: 21, scope: !12)
!34 = !DILocation(line: 32, column: 16, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 34, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!37 = !DILocation(line: 34, column: 14, scope: !36)
!38 = !DILocation(line: 34, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 34, column: 5)
!40 = !DILocation(line: 34, column: 25, scope: !39)
!41 = !DILocation(line: 34, column: 23, scope: !39)
!42 = !DILocalVariable(name: "value", scope: !43, file: !6, line: 35, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 34, column: 36)
!44 = !DILocation(line: 35, column: 13, scope: !43)
!45 = !DILocation(line: 35, column: 26, scope: !43)
!46 = !DILocation(line: 35, column: 31, scope: !43)
!47 = !DILocation(line: 35, column: 21, scope: !43)
!48 = !DILocation(line: 36, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 36, column: 13)
!50 = !DILocation(line: 36, column: 22, scope: !49)
!51 = !DILocation(line: 36, column: 19, scope: !49)
!52 = !DILocation(line: 37, column: 24, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 36, column: 28)
!54 = !DILocation(line: 39, column: 17, scope: !55)
!55 = distinct !DILexicalBlock(scope: !56, file: !6, line: 39, column: 17)
!56 = distinct !DILexicalBlock(scope: !49, file: !6, line: 38, column: 16)
!57 = !DILocation(line: 39, column: 31, scope: !55)
!58 = !DILocation(line: 39, column: 29, scope: !55)
!59 = !DILocation(line: 40, column: 27, scope: !60)
!60 = distinct !DILexicalBlock(scope: !55, file: !6, line: 39, column: 40)
!61 = !DILocation(line: 40, column: 25, scope: !60)
!62 = !DILocation(line: 42, column: 25, scope: !56)
!63 = !DILocation(line: 43, column: 20, scope: !56)
!64 = !DILocation(line: 43, column: 18, scope: !56)
!65 = !DILocation(line: 34, column: 31, scope: !39)
!66 = !DILocation(line: 47, column: 9, scope: !67)
!67 = distinct !DILexicalBlock(scope: !12, file: !6, line: 47, column: 9)
!68 = !DILocation(line: 47, column: 23, scope: !67)
!69 = !DILocation(line: 47, column: 21, scope: !67)
!70 = !DILocation(line: 48, column: 19, scope: !71)
!71 = distinct !DILexicalBlock(scope: !67, file: !6, line: 47, column: 32)
!72 = !DILocation(line: 48, column: 17, scope: !71)
!73 = !DILocation(line: 51, column: 14, scope: !12)
!74 = !DILocation(line: 51, column: 12, scope: !12)
!75 = !DILocation(line: 53, column: 5, scope: !12)
!76 = !DILocation(line: 55, column: 5, scope: !12)
!77 = !DILocation(line: 56, column: 1, scope: !12)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c"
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
  %min_value = alloca i32, align 4
  %min_index = alloca i32, align 4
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
  store i32 -1592007150, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 -1592007150, label %first
    i32 1391750553, label %if.then
    i32 1421729454, label %if.end
    i32 1817521779, label %for.cond
    i32 1724415366, label %for.body
    i32 342119097, label %if.then5
    i32 1436366557, label %if.end6
    i32 -1492346215, label %for.inc
    i32 957974576, label %for.end
    i32 -59820103, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1391750553, i32 1421729454
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -59820103, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min_value, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !29
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %3), !dbg !30
  store i32 %call, i32* %min_value, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %min_index, metadata !31, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %min_index, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 2, i32* %i, align 4, !dbg !35
  store i32 1817521779, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %4 = load i32, i32* %i, align 4, !dbg !36
  %5 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %4, %5, !dbg !39
  %6 = select i1 %cmp1, i32 1724415366, i32 957974576
  store i32 %6, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !40, metadata !DIExpression()), !dbg !42
  %7 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %8 = load i32, i32* %i, align 4, !dbg !44
  %idxprom = sext i32 %8 to i64, !dbg !43
  %arrayidx2 = getelementptr inbounds i8*, i8** %7, i64 %idxprom, !dbg !43
  %9 = load i8*, i8** %arrayidx2, align 8, !dbg !43
  %call3 = call i32 @atoi(i8* %9), !dbg !45
  store i32 %call3, i32* %value, align 4, !dbg !42
  %10 = load i32, i32* %value, align 4, !dbg !46
  %11 = load i32, i32* %min_value, align 4, !dbg !48
  %cmp4 = icmp slt i32 %10, %11, !dbg !49
  %12 = select i1 %cmp4, i32 342119097, i32 1436366557
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %13 = load i32, i32* %value, align 4, !dbg !50
  store i32 %13, i32* %min_value, align 4, !dbg !52
  %14 = load i32, i32* %i, align 4, !dbg !53
  %sub = sub nsw i32 %14, 1, !dbg !54
  store i32 %sub, i32* %min_index, align 4, !dbg !55
  store i32 1436366557, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  store i32 -1492346215, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !56
  %inc = add nsw i32 %15, 1, !dbg !56
  store i32 %inc, i32* %i, align 4, !dbg !56
  store i32 1817521779, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %16 = load i32, i32* %min_index, align 4, !dbg !57
  store i32 %16, i32* @result, align 4, !dbg !58
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !59
  store i32 0, i32* %retval, align 4, !dbg !60
  store i32 -59820103, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %17 = load i32, i32* %retval, align 4, !dbg !61
  ret i32 %17, !dbg !61

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end6, %if.then5, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/min_index.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "min_value", scope: !12, file: !6, line: 26, type: !7)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocation(line: 26, column: 26, scope: !12)
!30 = !DILocation(line: 26, column: 21, scope: !12)
!31 = !DILocalVariable(name: "min_index", scope: !12, file: !6, line: 27, type: !7)
!32 = !DILocation(line: 27, column: 9, scope: !12)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 29, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!35 = !DILocation(line: 29, column: 14, scope: !34)
!36 = !DILocation(line: 29, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 29, column: 5)
!38 = !DILocation(line: 29, column: 25, scope: !37)
!39 = !DILocation(line: 29, column: 23, scope: !37)
!40 = !DILocalVariable(name: "value", scope: !41, file: !6, line: 30, type: !7)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 29, column: 36)
!42 = !DILocation(line: 30, column: 13, scope: !41)
!43 = !DILocation(line: 30, column: 26, scope: !41)
!44 = !DILocation(line: 30, column: 31, scope: !41)
!45 = !DILocation(line: 30, column: 21, scope: !41)
!46 = !DILocation(line: 31, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !41, file: !6, line: 31, column: 13)
!48 = !DILocation(line: 31, column: 21, scope: !47)
!49 = !DILocation(line: 31, column: 19, scope: !47)
!50 = !DILocation(line: 32, column: 25, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !6, line: 31, column: 32)
!52 = !DILocation(line: 32, column: 23, scope: !51)
!53 = !DILocation(line: 33, column: 25, scope: !51)
!54 = !DILocation(line: 33, column: 27, scope: !51)
!55 = !DILocation(line: 33, column: 23, scope: !51)
!56 = !DILocation(line: 29, column: 31, scope: !37)
!57 = !DILocation(line: 37, column: 14, scope: !12)
!58 = !DILocation(line: 37, column: 12, scope: !12)
!59 = !DILocation(line: 39, column: 5, scope: !12)
!60 = !DILocation(line: 40, column: 5, scope: !12)
!61 = !DILocation(line: 41, column: 1, scope: !12)

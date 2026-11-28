; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @gcd(i32 %a, i32 %b) #0 !dbg !12 {
entry:
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  %t = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !15, metadata !DIExpression()), !dbg !16
  store i32 %b, i32* %b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %switchVar = alloca i32
  store i32 1045272469, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 1045272469, label %while.cond
    i32 -986338394, label %while.body
    i32 504510805, label %while.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %b.addr, align 4, !dbg !19
  %cmp = icmp ne i32 %0, 0, !dbg !20
  %1 = select i1 %cmp, i32 -986338394, i32 504510805
  store i32 %1, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %t, metadata !21, metadata !DIExpression()), !dbg !23
  %2 = load i32, i32* %b.addr, align 4, !dbg !24
  store i32 %2, i32* %t, align 4, !dbg !23
  %3 = load i32, i32* %a.addr, align 4, !dbg !25
  %4 = load i32, i32* %b.addr, align 4, !dbg !26
  %rem = srem i32 %3, %4, !dbg !27
  store i32 %rem, i32* %b.addr, align 4, !dbg !28
  %5 = load i32, i32* %t, align 4, !dbg !29
  store i32 %5, i32* %a.addr, align 4, !dbg !30
  store i32 1045272469, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %6 = load i32, i32* %a.addr, align 4, !dbg !31
  ret i32 %6, !dbg !32

loopEnd:                                          ; preds = %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !33 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %g = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !39, metadata !DIExpression()), !dbg !40
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !41, metadata !DIExpression()), !dbg !42
  %0 = load i32, i32* %argc.addr, align 4, !dbg !43
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -97689114, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar6 = load i32, i32* %switchVar
  switch i32 %switchVar6, label %switchDefault [
    i32 -97689114, label %first
    i32 1489029606, label %if.then
    i32 667858123, label %if.end
    i32 -1013587831, label %for.cond
    i32 -467674693, label %for.body
    i32 1607063892, label %for.inc
    i32 857353882, label %for.end
    i32 265497665, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !45
  %1 = select i1 %cmp, i32 1489029606, i32 667858123
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !46
  store i32 265497665, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %g, metadata !48, metadata !DIExpression()), !dbg !49
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !50
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call = call i32 @atoi(i8* %3), !dbg !51
  store i32 %call, i32* %g, align 4, !dbg !49
  call void @llvm.dbg.declare(metadata i32* %i, metadata !52, metadata !DIExpression()), !dbg !54
  store i32 2, i32* %i, align 4, !dbg !54
  store i32 -1013587831, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %4 = load i32, i32* %i, align 4, !dbg !55
  %5 = load i32, i32* %argc.addr, align 4, !dbg !57
  %cmp1 = icmp slt i32 %4, %5, !dbg !58
  %6 = select i1 %cmp1, i32 -467674693, i32 857353882
  store i32 %6, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %7 = load i32, i32* %g, align 4, !dbg !59
  %8 = load i8**, i8*** %argv.addr, align 8, !dbg !61
  %9 = load i32, i32* %i, align 4, !dbg !62
  %idxprom = sext i32 %9 to i64, !dbg !61
  %arrayidx2 = getelementptr inbounds i8*, i8** %8, i64 %idxprom, !dbg !61
  %10 = load i8*, i8** %arrayidx2, align 8, !dbg !61
  %call3 = call i32 @atoi(i8* %10), !dbg !63
  %call4 = call i32 @gcd(i32 %7, i32 %call3), !dbg !64
  store i32 %call4, i32* %g, align 4, !dbg !65
  store i32 1607063892, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !66
  %inc = add nsw i32 %11, 1, !dbg !66
  store i32 %inc, i32* %i, align 4, !dbg !66
  store i32 -1013587831, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %g, align 4, !dbg !67
  store i32 %12, i32* @result, align 4, !dbg !68
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !69
  store i32 0, i32* %retval, align 4, !dbg !70
  store i32 265497665, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !71
  ret i32 %13, !dbg !71

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/gcd.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "gcd", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !7}
!15 = !DILocalVariable(name: "a", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!16 = !DILocation(line: 25, column: 13, scope: !12)
!17 = !DILocalVariable(name: "b", arg: 2, scope: !12, file: !6, line: 25, type: !7)
!18 = !DILocation(line: 25, column: 20, scope: !12)
!19 = !DILocation(line: 26, column: 12, scope: !12)
!20 = !DILocation(line: 26, column: 14, scope: !12)
!21 = !DILocalVariable(name: "t", scope: !22, file: !6, line: 27, type: !7)
!22 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 20)
!23 = !DILocation(line: 27, column: 13, scope: !22)
!24 = !DILocation(line: 27, column: 17, scope: !22)
!25 = !DILocation(line: 28, column: 13, scope: !22)
!26 = !DILocation(line: 28, column: 17, scope: !22)
!27 = !DILocation(line: 28, column: 15, scope: !22)
!28 = !DILocation(line: 28, column: 11, scope: !22)
!29 = !DILocation(line: 29, column: 13, scope: !22)
!30 = !DILocation(line: 29, column: 11, scope: !22)
!31 = !DILocation(line: 31, column: 12, scope: !12)
!32 = !DILocation(line: 31, column: 5, scope: !12)
!33 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !34, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{!7, !7, !36}
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!38 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!39 = !DILocalVariable(name: "argc", arg: 1, scope: !33, file: !6, line: 34, type: !7)
!40 = !DILocation(line: 34, column: 14, scope: !33)
!41 = !DILocalVariable(name: "argv", arg: 2, scope: !33, file: !6, line: 34, type: !36)
!42 = !DILocation(line: 34, column: 26, scope: !33)
!43 = !DILocation(line: 35, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !33, file: !6, line: 35, column: 9)
!45 = !DILocation(line: 35, column: 14, scope: !44)
!46 = !DILocation(line: 36, column: 9, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !6, line: 35, column: 20)
!48 = !DILocalVariable(name: "g", scope: !33, file: !6, line: 39, type: !7)
!49 = !DILocation(line: 39, column: 9, scope: !33)
!50 = !DILocation(line: 39, column: 18, scope: !33)
!51 = !DILocation(line: 39, column: 13, scope: !33)
!52 = !DILocalVariable(name: "i", scope: !53, file: !6, line: 41, type: !7)
!53 = distinct !DILexicalBlock(scope: !33, file: !6, line: 41, column: 5)
!54 = !DILocation(line: 41, column: 14, scope: !53)
!55 = !DILocation(line: 41, column: 21, scope: !56)
!56 = distinct !DILexicalBlock(scope: !53, file: !6, line: 41, column: 5)
!57 = !DILocation(line: 41, column: 25, scope: !56)
!58 = !DILocation(line: 41, column: 23, scope: !56)
!59 = !DILocation(line: 42, column: 17, scope: !60)
!60 = distinct !DILexicalBlock(scope: !56, file: !6, line: 41, column: 36)
!61 = !DILocation(line: 42, column: 25, scope: !60)
!62 = !DILocation(line: 42, column: 30, scope: !60)
!63 = !DILocation(line: 42, column: 20, scope: !60)
!64 = !DILocation(line: 42, column: 13, scope: !60)
!65 = !DILocation(line: 42, column: 11, scope: !60)
!66 = !DILocation(line: 41, column: 31, scope: !56)
!67 = !DILocation(line: 45, column: 14, scope: !33)
!68 = !DILocation(line: 45, column: 12, scope: !33)
!69 = !DILocation(line: 47, column: 5, scope: !33)
!70 = !DILocation(line: 49, column: 5, scope: !33)
!71 = !DILocation(line: 50, column: 1, scope: !33)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c"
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
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %is_palindrome = alloca i32, align 4
  %lval = alloca i32, align 4
  %rval = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -55986677, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar9 = load i32, i32* %switchVar
  switch i32 %switchVar9, label %switchDefault [
    i32 -55986677, label %first
    i32 737085013, label %if.then
    i32 997183214, label %if.end
    i32 856438832, label %while.cond
    i32 1632206094, label %while.body
    i32 -1067502641, label %if.then6
    i32 -1606128936, label %if.end7
    i32 1662922828, label %while.end
    i32 -1593024832, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 737085013, i32 997183214
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1593024832, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %left, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 1, i32* %left, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %right, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %sub, i32* %right, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %is_palindrome, metadata !33, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %is_palindrome, align 4, !dbg !34
  store i32 856438832, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %3 = load i32, i32* %left, align 4, !dbg !35
  %4 = load i32, i32* %right, align 4, !dbg !36
  %cmp1 = icmp slt i32 %3, %4, !dbg !37
  %5 = select i1 %cmp1, i32 1632206094, i32 1662922828
  store i32 %5, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %lval, metadata !38, metadata !DIExpression()), !dbg !40
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %7 = load i32, i32* %left, align 4, !dbg !42
  %idxprom = sext i32 %7 to i64, !dbg !41
  %arrayidx = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !41
  %8 = load i8*, i8** %arrayidx, align 8, !dbg !41
  %call = call i32 @atoi(i8* %8), !dbg !43
  store i32 %call, i32* %lval, align 4, !dbg !40
  call void @llvm.dbg.declare(metadata i32* %rval, metadata !44, metadata !DIExpression()), !dbg !45
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %10 = load i32, i32* %right, align 4, !dbg !47
  %idxprom2 = sext i32 %10 to i64, !dbg !46
  %arrayidx3 = getelementptr inbounds i8*, i8** %9, i64 %idxprom2, !dbg !46
  %11 = load i8*, i8** %arrayidx3, align 8, !dbg !46
  %call4 = call i32 @atoi(i8* %11), !dbg !48
  store i32 %call4, i32* %rval, align 4, !dbg !45
  %12 = load i32, i32* %lval, align 4, !dbg !49
  %13 = load i32, i32* %rval, align 4, !dbg !51
  %cmp5 = icmp ne i32 %12, %13, !dbg !52
  %14 = select i1 %cmp5, i32 -1067502641, i32 -1606128936
  store i32 %14, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  store i32 0, i32* %is_palindrome, align 4, !dbg !53
  store i32 1662922828, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  %15 = load i32, i32* %left, align 4, !dbg !55
  %inc = add nsw i32 %15, 1, !dbg !55
  store i32 %inc, i32* %left, align 4, !dbg !55
  %16 = load i32, i32* %right, align 4, !dbg !56
  %dec = add nsw i32 %16, -1, !dbg !56
  store i32 %dec, i32* %right, align 4, !dbg !56
  store i32 856438832, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %17 = load i32, i32* %is_palindrome, align 4, !dbg !57
  store i32 %17, i32* @result, align 4, !dbg !58
  %call8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !59
  store i32 0, i32* %retval, align 4, !dbg !60
  store i32 -1593024832, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %18 = load i32, i32* %retval, align 4, !dbg !61
  ret i32 %18, !dbg !61

loopEnd:                                          ; preds = %while.end, %if.end7, %if.then6, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_palindrome.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 29, type: !7)
!19 = !DILocation(line: 29, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 29, type: !15)
!21 = !DILocation(line: 29, column: 26, scope: !12)
!22 = !DILocation(line: 30, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!24 = !DILocation(line: 30, column: 14, scope: !23)
!25 = !DILocation(line: 31, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 30, column: 20)
!27 = !DILocalVariable(name: "left", scope: !12, file: !6, line: 34, type: !7)
!28 = !DILocation(line: 34, column: 9, scope: !12)
!29 = !DILocalVariable(name: "right", scope: !12, file: !6, line: 35, type: !7)
!30 = !DILocation(line: 35, column: 9, scope: !12)
!31 = !DILocation(line: 35, column: 17, scope: !12)
!32 = !DILocation(line: 35, column: 22, scope: !12)
!33 = !DILocalVariable(name: "is_palindrome", scope: !12, file: !6, line: 36, type: !7)
!34 = !DILocation(line: 36, column: 9, scope: !12)
!35 = !DILocation(line: 38, column: 12, scope: !12)
!36 = !DILocation(line: 38, column: 19, scope: !12)
!37 = !DILocation(line: 38, column: 17, scope: !12)
!38 = !DILocalVariable(name: "lval", scope: !39, file: !6, line: 39, type: !7)
!39 = distinct !DILexicalBlock(scope: !12, file: !6, line: 38, column: 26)
!40 = !DILocation(line: 39, column: 13, scope: !39)
!41 = !DILocation(line: 39, column: 25, scope: !39)
!42 = !DILocation(line: 39, column: 30, scope: !39)
!43 = !DILocation(line: 39, column: 20, scope: !39)
!44 = !DILocalVariable(name: "rval", scope: !39, file: !6, line: 40, type: !7)
!45 = !DILocation(line: 40, column: 13, scope: !39)
!46 = !DILocation(line: 40, column: 25, scope: !39)
!47 = !DILocation(line: 40, column: 30, scope: !39)
!48 = !DILocation(line: 40, column: 20, scope: !39)
!49 = !DILocation(line: 41, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !39, file: !6, line: 41, column: 13)
!51 = !DILocation(line: 41, column: 21, scope: !50)
!52 = !DILocation(line: 41, column: 18, scope: !50)
!53 = !DILocation(line: 42, column: 27, scope: !54)
!54 = distinct !DILexicalBlock(scope: !50, file: !6, line: 41, column: 27)
!55 = !DILocation(line: 45, column: 13, scope: !39)
!56 = !DILocation(line: 46, column: 14, scope: !39)
!57 = !DILocation(line: 50, column: 14, scope: !12)
!58 = !DILocation(line: 50, column: 12, scope: !12)
!59 = !DILocation(line: 52, column: 5, scope: !12)
!60 = !DILocation(line: 54, column: 5, scope: !12)
!61 = !DILocation(line: 55, column: 1, scope: !12)

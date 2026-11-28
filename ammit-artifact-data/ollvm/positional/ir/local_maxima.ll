; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/local_maxima.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/local_maxima.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %left = alloca i32, align 4
  %current = alloca i32, align 4
  %right = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -343791714, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 -343791714, label %first
    i32 -832795965, label %if.then
    i32 112531398, label %if.end
    i32 437971035, label %for.cond
    i32 616267228, label %for.body
    i32 909059372, label %land.lhs.true
    i32 603123990, label %if.then11
    i32 -590515990, label %if.end12
    i32 -1037237506, label %for.inc
    i32 1117718167, label %for.end
    i32 -340043151, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 3, !dbg !24
  %1 = select i1 %cmp, i32 -832795965, i32 112531398
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -340043151, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %count, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %i, align 4, !dbg !31
  store i32 437971035, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !32
  %3 = load i32, i32* %argc.addr, align 4, !dbg !34
  %4 = sub i32 %3, 1929674160
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 1929674160
  %sub = sub nsw i32 %3, 1, !dbg !35
  %cmp1 = icmp slt i32 %2, %6, !dbg !36
  %7 = select i1 %cmp1, i32 616267228, i32 1117718167
  store i32 %7, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %left, metadata !37, metadata !DIExpression()), !dbg !39
  %8 = load i8**, i8*** %argv.addr, align 8, !dbg !40
  %9 = load i32, i32* %i, align 4, !dbg !41
  %10 = sub i32 %9, 1417627138
  %11 = sub i32 %10, 1
  %12 = add i32 %11, 1417627138
  %sub2 = sub nsw i32 %9, 1, !dbg !42
  %idxprom = sext i32 %12 to i64, !dbg !40
  %arrayidx = getelementptr inbounds i8*, i8** %8, i64 %idxprom, !dbg !40
  %13 = load i8*, i8** %arrayidx, align 8, !dbg !40
  %call = call i32 @atoi(i8* %13), !dbg !43
  store i32 %call, i32* %left, align 4, !dbg !39
  call void @llvm.dbg.declare(metadata i32* %current, metadata !44, metadata !DIExpression()), !dbg !45
  %14 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %15 = load i32, i32* %i, align 4, !dbg !47
  %idxprom3 = sext i32 %15 to i64, !dbg !46
  %arrayidx4 = getelementptr inbounds i8*, i8** %14, i64 %idxprom3, !dbg !46
  %16 = load i8*, i8** %arrayidx4, align 8, !dbg !46
  %call5 = call i32 @atoi(i8* %16), !dbg !48
  store i32 %call5, i32* %current, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %right, metadata !49, metadata !DIExpression()), !dbg !50
  %17 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %18 = load i32, i32* %i, align 4, !dbg !52
  %19 = add i32 %18, 304401876
  %20 = add i32 %19, 1
  %21 = sub i32 %20, 304401876
  %add = add nsw i32 %18, 1, !dbg !53
  %idxprom6 = sext i32 %21 to i64, !dbg !51
  %arrayidx7 = getelementptr inbounds i8*, i8** %17, i64 %idxprom6, !dbg !51
  %22 = load i8*, i8** %arrayidx7, align 8, !dbg !51
  %call8 = call i32 @atoi(i8* %22), !dbg !54
  store i32 %call8, i32* %right, align 4, !dbg !50
  %23 = load i32, i32* %current, align 4, !dbg !55
  %24 = load i32, i32* %left, align 4, !dbg !57
  %cmp9 = icmp sgt i32 %23, %24, !dbg !58
  %25 = select i1 %cmp9, i32 909059372, i32 -590515990
  store i32 %25, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %26 = load i32, i32* %current, align 4, !dbg !59
  %27 = load i32, i32* %right, align 4, !dbg !60
  %cmp10 = icmp sgt i32 %26, %27, !dbg !61
  %28 = select i1 %cmp10, i32 603123990, i32 -590515990
  store i32 %28, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  %29 = load i32, i32* %count, align 4, !dbg !62
  %30 = sub i32 0, 1
  %31 = sub i32 %29, %30
  %inc = add nsw i32 %29, 1, !dbg !62
  store i32 %31, i32* %count, align 4, !dbg !62
  store i32 -590515990, i32* %switchVar
  br label %loopEnd

if.end12:                                         ; preds = %loopEntry
  store i32 -1037237506, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %32 = load i32, i32* %i, align 4, !dbg !64
  %33 = add i32 %32, 1808810932
  %34 = add i32 %33, 1
  %35 = sub i32 %34, 1808810932
  %inc13 = add nsw i32 %32, 1, !dbg !64
  store i32 %35, i32* %i, align 4, !dbg !64
  store i32 437971035, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %36 = load i32, i32* %count, align 4, !dbg !65
  store i32 %36, i32* @result, align 4, !dbg !66
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  store i32 0, i32* %retval, align 4, !dbg !68
  store i32 -340043151, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %37 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %37, !dbg !69

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end12, %if.then11, %land.lhs.true, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/local_maxima.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/local_maxima.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!19 = !DILocation(line: 25, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 25, type: !15)
!21 = !DILocation(line: 25, column: 26, scope: !12)
!22 = !DILocation(line: 26, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!24 = !DILocation(line: 26, column: 14, scope: !23)
!25 = !DILocation(line: 27, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 26, column: 20)
!27 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 32, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 5)
!31 = !DILocation(line: 32, column: 14, scope: !30)
!32 = !DILocation(line: 32, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 32, column: 5)
!34 = !DILocation(line: 32, column: 25, scope: !33)
!35 = !DILocation(line: 32, column: 30, scope: !33)
!36 = !DILocation(line: 32, column: 23, scope: !33)
!37 = !DILocalVariable(name: "left", scope: !38, file: !6, line: 33, type: !7)
!38 = distinct !DILexicalBlock(scope: !33, file: !6, line: 32, column: 40)
!39 = !DILocation(line: 33, column: 13, scope: !38)
!40 = !DILocation(line: 33, column: 25, scope: !38)
!41 = !DILocation(line: 33, column: 30, scope: !38)
!42 = !DILocation(line: 33, column: 32, scope: !38)
!43 = !DILocation(line: 33, column: 20, scope: !38)
!44 = !DILocalVariable(name: "current", scope: !38, file: !6, line: 34, type: !7)
!45 = !DILocation(line: 34, column: 13, scope: !38)
!46 = !DILocation(line: 34, column: 28, scope: !38)
!47 = !DILocation(line: 34, column: 33, scope: !38)
!48 = !DILocation(line: 34, column: 23, scope: !38)
!49 = !DILocalVariable(name: "right", scope: !38, file: !6, line: 35, type: !7)
!50 = !DILocation(line: 35, column: 13, scope: !38)
!51 = !DILocation(line: 35, column: 26, scope: !38)
!52 = !DILocation(line: 35, column: 31, scope: !38)
!53 = !DILocation(line: 35, column: 33, scope: !38)
!54 = !DILocation(line: 35, column: 21, scope: !38)
!55 = !DILocation(line: 37, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !38, file: !6, line: 37, column: 13)
!57 = !DILocation(line: 37, column: 23, scope: !56)
!58 = !DILocation(line: 37, column: 21, scope: !56)
!59 = !DILocation(line: 37, column: 31, scope: !56)
!60 = !DILocation(line: 37, column: 41, scope: !56)
!61 = !DILocation(line: 37, column: 39, scope: !56)
!62 = !DILocation(line: 38, column: 18, scope: !63)
!63 = distinct !DILexicalBlock(scope: !56, file: !6, line: 37, column: 48)
!64 = !DILocation(line: 32, column: 35, scope: !33)
!65 = !DILocation(line: 42, column: 14, scope: !12)
!66 = !DILocation(line: 42, column: 12, scope: !12)
!67 = !DILocation(line: 44, column: 5, scope: !12)
!68 = !DILocation(line: 46, column: 5, scope: !12)
!69 = !DILocation(line: 47, column: 1, scope: !12)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c"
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
  %min = alloca i32, align 4
  %max = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %midrange = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -2069829590, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 -2069829590, label %first
    i32 -1622777232, label %if.then
    i32 -1865357243, label %if.end
    i32 911991400, label %for.cond
    i32 -468294799, label %for.body
    i32 940319871, label %if.then5
    i32 29917084, label %if.else
    i32 981246692, label %if.then7
    i32 1570583480, label %if.end8
    i32 -230606683, label %if.end9
    i32 -1326530978, label %for.inc
    i32 -665947598, label %for.end
    i32 797462113, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -1622777232, i32 -1865357243
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 797462113, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !29
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %3), !dbg !30
  store i32 %call, i32* %min, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %max, metadata !31, metadata !DIExpression()), !dbg !32
  %4 = load i32, i32* %min, align 4, !dbg !33
  store i32 %4, i32* %max, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
  store i32 911991400, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %5 = load i32, i32* %i, align 4, !dbg !37
  %6 = load i32, i32* %argc.addr, align 4, !dbg !39
  %cmp1 = icmp slt i32 %5, %6, !dbg !40
  %7 = select i1 %cmp1, i32 -468294799, i32 -665947598
  store i32 %7, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !41, metadata !DIExpression()), !dbg !43
  %8 = load i8**, i8*** %argv.addr, align 8, !dbg !44
  %9 = load i32, i32* %i, align 4, !dbg !45
  %idxprom = sext i32 %9 to i64, !dbg !44
  %arrayidx2 = getelementptr inbounds i8*, i8** %8, i64 %idxprom, !dbg !44
  %10 = load i8*, i8** %arrayidx2, align 8, !dbg !44
  %call3 = call i32 @atoi(i8* %10), !dbg !46
  store i32 %call3, i32* %value, align 4, !dbg !43
  %11 = load i32, i32* %value, align 4, !dbg !47
  %12 = load i32, i32* %min, align 4, !dbg !49
  %cmp4 = icmp slt i32 %11, %12, !dbg !50
  %13 = select i1 %cmp4, i32 940319871, i32 29917084
  store i32 %13, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %14 = load i32, i32* %value, align 4, !dbg !51
  store i32 %14, i32* %min, align 4, !dbg !53
  store i32 -230606683, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %15 = load i32, i32* %value, align 4, !dbg !54
  %16 = load i32, i32* %max, align 4, !dbg !56
  %cmp6 = icmp sgt i32 %15, %16, !dbg !57
  %17 = select i1 %cmp6, i32 981246692, i32 1570583480
  store i32 %17, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %18 = load i32, i32* %value, align 4, !dbg !58
  store i32 %18, i32* %max, align 4, !dbg !60
  store i32 1570583480, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 -230606683, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  store i32 -1326530978, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %19 = load i32, i32* %i, align 4, !dbg !61
  %inc = add nsw i32 %19, 1, !dbg !61
  store i32 %inc, i32* %i, align 4, !dbg !61
  store i32 911991400, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %midrange, metadata !62, metadata !DIExpression()), !dbg !63
  %20 = load i32, i32* %min, align 4, !dbg !64
  %21 = load i32, i32* %max, align 4, !dbg !65
  %add = add nsw i32 %20, %21, !dbg !66
  %div = sdiv i32 %add, 2, !dbg !67
  store i32 %div, i32* %midrange, align 4, !dbg !63
  %22 = load i32, i32* %midrange, align 4, !dbg !68
  store i32 %22, i32* @result, align 4, !dbg !69
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !70
  store i32 0, i32* %retval, align 4, !dbg !71
  store i32 797462113, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %23 = load i32, i32* %retval, align 4, !dbg !72
  ret i32 %23, !dbg !72

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end9, %if.end8, %if.then7, %if.else, %if.then5, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/midrange.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!19 = !DILocation(line: 22, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 22, type: !15)
!21 = !DILocation(line: 22, column: 26, scope: !12)
!22 = !DILocation(line: 23, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!24 = !DILocation(line: 23, column: 14, scope: !23)
!25 = !DILocation(line: 24, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 23, column: 20)
!27 = !DILocalVariable(name: "min", scope: !12, file: !6, line: 27, type: !7)
!28 = !DILocation(line: 27, column: 9, scope: !12)
!29 = !DILocation(line: 27, column: 20, scope: !12)
!30 = !DILocation(line: 27, column: 15, scope: !12)
!31 = !DILocalVariable(name: "max", scope: !12, file: !6, line: 28, type: !7)
!32 = !DILocation(line: 28, column: 9, scope: !12)
!33 = !DILocation(line: 28, column: 15, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 30, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 5)
!36 = !DILocation(line: 30, column: 14, scope: !35)
!37 = !DILocation(line: 30, column: 21, scope: !38)
!38 = distinct !DILexicalBlock(scope: !35, file: !6, line: 30, column: 5)
!39 = !DILocation(line: 30, column: 25, scope: !38)
!40 = !DILocation(line: 30, column: 23, scope: !38)
!41 = !DILocalVariable(name: "value", scope: !42, file: !6, line: 31, type: !7)
!42 = distinct !DILexicalBlock(scope: !38, file: !6, line: 30, column: 36)
!43 = !DILocation(line: 31, column: 13, scope: !42)
!44 = !DILocation(line: 31, column: 26, scope: !42)
!45 = !DILocation(line: 31, column: 31, scope: !42)
!46 = !DILocation(line: 31, column: 21, scope: !42)
!47 = !DILocation(line: 32, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !42, file: !6, line: 32, column: 13)
!49 = !DILocation(line: 32, column: 21, scope: !48)
!50 = !DILocation(line: 32, column: 19, scope: !48)
!51 = !DILocation(line: 33, column: 19, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !6, line: 32, column: 26)
!53 = !DILocation(line: 33, column: 17, scope: !52)
!54 = !DILocation(line: 34, column: 20, scope: !55)
!55 = distinct !DILexicalBlock(scope: !48, file: !6, line: 34, column: 20)
!56 = !DILocation(line: 34, column: 28, scope: !55)
!57 = !DILocation(line: 34, column: 26, scope: !55)
!58 = !DILocation(line: 35, column: 19, scope: !59)
!59 = distinct !DILexicalBlock(scope: !55, file: !6, line: 34, column: 33)
!60 = !DILocation(line: 35, column: 17, scope: !59)
!61 = !DILocation(line: 30, column: 31, scope: !38)
!62 = !DILocalVariable(name: "midrange", scope: !12, file: !6, line: 39, type: !7)
!63 = !DILocation(line: 39, column: 9, scope: !12)
!64 = !DILocation(line: 39, column: 21, scope: !12)
!65 = !DILocation(line: 39, column: 27, scope: !12)
!66 = !DILocation(line: 39, column: 25, scope: !12)
!67 = !DILocation(line: 39, column: 32, scope: !12)
!68 = !DILocation(line: 42, column: 14, scope: !12)
!69 = !DILocation(line: 42, column: 12, scope: !12)
!70 = !DILocation(line: 44, column: 5, scope: !12)
!71 = !DILocation(line: 46, column: 5, scope: !12)
!72 = !DILocation(line: 47, column: 1, scope: !12)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c"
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
  %sum = alloca i32, align 4
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %arg = alloca i8*, align 8
  %value = alloca i32, align 4
  %mean = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1936738088, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 1936738088, label %first
    i32 1155106733, label %if.then
    i32 764958509, label %if.end
    i32 -1480365315, label %for.cond
    i32 125768551, label %for.body
    i32 -1178764501, label %for.inc
    i32 -28304372, label %for.end
    i32 2053133684, label %if.then4
    i32 -495340982, label %if.end5
    i32 -1434388681, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1155106733, i32 764958509
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1434388681, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %sum, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 0, i32* %count, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %i, align 4, !dbg !33
  store i32 -1480365315, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !34
  %3 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %2, %3, !dbg !37
  %4 = select i1 %cmp1, i32 125768551, i32 -28304372
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i8** %arg, metadata !38, metadata !DIExpression()), !dbg !42
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %6 = load i32, i32* %i, align 4, !dbg !44
  %idxprom = sext i32 %6 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !43
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !43
  store i8* %7, i8** %arg, align 8, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %value, metadata !45, metadata !DIExpression()), !dbg !46
  %8 = load i8*, i8** %arg, align 8, !dbg !47
  %call = call i32 @atoi(i8* %8), !dbg !48
  store i32 %call, i32* %value, align 4, !dbg !46
  %9 = load i32, i32* %value, align 4, !dbg !49
  %10 = load i32, i32* %sum, align 4, !dbg !50
  %add = add nsw i32 %10, %9, !dbg !50
  store i32 %add, i32* %sum, align 4, !dbg !50
  %11 = load i32, i32* %count, align 4, !dbg !51
  %inc = add nsw i32 %11, 1, !dbg !51
  store i32 %inc, i32* %count, align 4, !dbg !51
  store i32 -1178764501, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %12 = load i32, i32* %i, align 4, !dbg !52
  %inc2 = add nsw i32 %12, 1, !dbg !52
  store i32 %inc2, i32* %i, align 4, !dbg !52
  store i32 -1480365315, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %13 = load i32, i32* %count, align 4, !dbg !53
  %cmp3 = icmp eq i32 %13, 0, !dbg !55
  %14 = select i1 %cmp3, i32 2053133684, i32 -495340982
  store i32 %14, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !56
  store i32 -1434388681, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !58, metadata !DIExpression()), !dbg !59
  %15 = load i32, i32* %sum, align 4, !dbg !60
  %16 = load i32, i32* %count, align 4, !dbg !61
  %div = sdiv i32 %15, %16, !dbg !62
  store i32 %div, i32* %mean, align 4, !dbg !59
  %17 = load i32, i32* %mean, align 4, !dbg !63
  store i32 %17, i32* @result, align 4, !dbg !64
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !65
  store i32 0, i32* %retval, align 4, !dbg !66
  store i32 -1434388681, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %18 = load i32, i32* %retval, align 4, !dbg !67
  ret i32 %18, !dbg !67

loopEnd:                                          ; preds = %if.end5, %if.then4, %for.end, %for.inc, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/mean.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 26, type: !7)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 27, type: !7)
!30 = !DILocation(line: 27, column: 9, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 29, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!33 = !DILocation(line: 29, column: 14, scope: !32)
!34 = !DILocation(line: 29, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !6, line: 29, column: 5)
!36 = !DILocation(line: 29, column: 25, scope: !35)
!37 = !DILocation(line: 29, column: 23, scope: !35)
!38 = !DILocalVariable(name: "arg", scope: !39, file: !6, line: 30, type: !40)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 29, column: 36)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!41 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!42 = !DILocation(line: 30, column: 21, scope: !39)
!43 = !DILocation(line: 30, column: 27, scope: !39)
!44 = !DILocation(line: 30, column: 32, scope: !39)
!45 = !DILocalVariable(name: "value", scope: !39, file: !6, line: 31, type: !7)
!46 = !DILocation(line: 31, column: 13, scope: !39)
!47 = !DILocation(line: 31, column: 26, scope: !39)
!48 = !DILocation(line: 31, column: 21, scope: !39)
!49 = !DILocation(line: 32, column: 16, scope: !39)
!50 = !DILocation(line: 32, column: 13, scope: !39)
!51 = !DILocation(line: 33, column: 14, scope: !39)
!52 = !DILocation(line: 29, column: 31, scope: !35)
!53 = !DILocation(line: 36, column: 9, scope: !54)
!54 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 9)
!55 = !DILocation(line: 36, column: 15, scope: !54)
!56 = !DILocation(line: 37, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !54, file: !6, line: 36, column: 21)
!58 = !DILocalVariable(name: "mean", scope: !12, file: !6, line: 40, type: !7)
!59 = !DILocation(line: 40, column: 9, scope: !12)
!60 = !DILocation(line: 40, column: 16, scope: !12)
!61 = !DILocation(line: 40, column: 22, scope: !12)
!62 = !DILocation(line: 40, column: 20, scope: !12)
!63 = !DILocation(line: 43, column: 14, scope: !12)
!64 = !DILocation(line: 43, column: 12, scope: !12)
!65 = !DILocation(line: 45, column: 5, scope: !12)
!66 = !DILocation(line: 47, column: 5, scope: !12)
!67 = !DILocation(line: 48, column: 1, scope: !12)

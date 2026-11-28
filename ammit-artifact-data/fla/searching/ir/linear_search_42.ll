; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %target = alloca i32, align 4
  %found_index = alloca i32, align 4
  %i8 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 240311287, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar23 = load i32, i32* %switchVar
  switch i32 %switchVar23, label %switchDefault [
    i32 240311287, label %first
    i32 -1476590842, label %if.then
    i32 -329341082, label %if.end
    i32 -338496851, label %if.then1
    i32 1588656556, label %if.end2
    i32 -1157620993, label %for.cond
    i32 -1164055589, label %for.body
    i32 1480938792, label %for.inc
    i32 -528254690, label %for.end
    i32 2081809744, label %for.cond9
    i32 699832921, label %for.body12
    i32 -1652637425, label %if.then17
    i32 1770340073, label %if.end18
    i32 -383785596, label %for.inc19
    i32 -240453827, label %for.end21
    i32 1413368850, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -1476590842, i32 -329341082
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 1413368850, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !30, metadata !DIExpression()), !dbg !31
  %2 = load i32, i32* %argc.addr, align 4, !dbg !32
  %sub = sub nsw i32 %2, 1, !dbg !33
  store i32 %sub, i32* %count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !34, metadata !DIExpression()), !dbg !35
  %3 = load i32, i32* %count, align 4, !dbg !36
  %conv = sext i32 %3 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %4 = bitcast i8* %call to i32*, !dbg !39
  store i32* %4, i32** %arr, align 8, !dbg !35
  %5 = load i32*, i32** %arr, align 8, !dbg !40
  %tobool = icmp ne i32* %5, null, !dbg !40
  %6 = select i1 %tobool, i32 1588656556, i32 -338496851
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !42
  store i32 1413368850, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 -1157620993, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !47
  %8 = load i32, i32* %count, align 4, !dbg !49
  %cmp3 = icmp slt i32 %7, %8, !dbg !50
  %9 = select i1 %cmp3, i32 -1164055589, i32 -528254690
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %11 = load i32, i32* %i, align 4, !dbg !53
  %add = add nsw i32 %11, 1, !dbg !54
  %idxprom = sext i32 %add to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !51
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %12), !dbg !55
  %13 = load i32*, i32** %arr, align 8, !dbg !56
  %14 = load i32, i32* %i, align 4, !dbg !57
  %idxprom6 = sext i32 %14 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 1480938792, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !59
  %inc = add nsw i32 %15, 1, !dbg !59
  store i32 %inc, i32* %i, align 4, !dbg !59
  store i32 -1157620993, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %target, metadata !60, metadata !DIExpression()), !dbg !61
  store i32 42, i32* %target, align 4, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %found_index, metadata !62, metadata !DIExpression()), !dbg !63
  store i32 -1, i32* %found_index, align 4, !dbg !63
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !64, metadata !DIExpression()), !dbg !66
  store i32 0, i32* %i8, align 4, !dbg !66
  store i32 2081809744, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %16 = load i32, i32* %i8, align 4, !dbg !67
  %17 = load i32, i32* %count, align 4, !dbg !69
  %cmp10 = icmp slt i32 %16, %17, !dbg !70
  %18 = select i1 %cmp10, i32 699832921, i32 -240453827
  store i32 %18, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  %19 = load i32*, i32** %arr, align 8, !dbg !71
  %20 = load i32, i32* %i8, align 4, !dbg !74
  %idxprom13 = sext i32 %20 to i64, !dbg !71
  %arrayidx14 = getelementptr inbounds i32, i32* %19, i64 %idxprom13, !dbg !71
  %21 = load i32, i32* %arrayidx14, align 4, !dbg !71
  %22 = load i32, i32* %target, align 4, !dbg !75
  %cmp15 = icmp eq i32 %21, %22, !dbg !76
  %23 = select i1 %cmp15, i32 -1652637425, i32 1770340073
  store i32 %23, i32* %switchVar
  br label %loopEnd

if.then17:                                        ; preds = %loopEntry
  %24 = load i32, i32* %i8, align 4, !dbg !77
  store i32 %24, i32* %found_index, align 4, !dbg !79
  store i32 -240453827, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  store i32 -383785596, i32* %switchVar
  br label %loopEnd

for.inc19:                                        ; preds = %loopEntry
  %25 = load i32, i32* %i8, align 4, !dbg !80
  %inc20 = add nsw i32 %25, 1, !dbg !80
  store i32 %inc20, i32* %i8, align 4, !dbg !80
  store i32 2081809744, i32* %switchVar
  br label %loopEnd

for.end21:                                        ; preds = %loopEntry
  %26 = load i32, i32* %found_index, align 4, !dbg !81
  store i32 %26, i32* @result, align 4, !dbg !82
  %27 = load i32*, i32** %arr, align 8, !dbg !83
  %28 = bitcast i32* %27 to i8*, !dbg !83
  call void @free(i8* %28), !dbg !84
  %call22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !85
  store i32 0, i32* %retval, align 4, !dbg !86
  store i32 1413368850, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %29 = load i32, i32* %retval, align 4, !dbg !87
  ret i32 %29, !dbg !87

loopEnd:                                          ; preds = %for.end21, %for.inc19, %if.end18, %if.then17, %for.body12, %for.cond9, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/linear_search_42.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 29, type: !16, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 29, type: !7)
!22 = !DILocation(line: 29, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 29, type: !18)
!24 = !DILocation(line: 29, column: 26, scope: !15)
!25 = !DILocation(line: 30, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!27 = !DILocation(line: 30, column: 14, scope: !26)
!28 = !DILocation(line: 31, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 30, column: 20)
!30 = !DILocalVariable(name: "count", scope: !15, file: !10, line: 34, type: !7)
!31 = !DILocation(line: 34, column: 9, scope: !15)
!32 = !DILocation(line: 34, column: 17, scope: !15)
!33 = !DILocation(line: 34, column: 22, scope: !15)
!34 = !DILocalVariable(name: "arr", scope: !15, file: !10, line: 36, type: !6)
!35 = !DILocation(line: 36, column: 10, scope: !15)
!36 = !DILocation(line: 36, column: 48, scope: !15)
!37 = !DILocation(line: 36, column: 54, scope: !15)
!38 = !DILocation(line: 36, column: 24, scope: !15)
!39 = !DILocation(line: 36, column: 16, scope: !15)
!40 = !DILocation(line: 37, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !15, file: !10, line: 37, column: 9)
!42 = !DILocation(line: 38, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !41, file: !10, line: 37, column: 15)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 42, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 42, column: 5)
!46 = !DILocation(line: 42, column: 14, scope: !45)
!47 = !DILocation(line: 42, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 42, column: 5)
!49 = !DILocation(line: 42, column: 25, scope: !48)
!50 = !DILocation(line: 42, column: 23, scope: !48)
!51 = !DILocation(line: 43, column: 23, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 42, column: 37)
!53 = !DILocation(line: 43, column: 28, scope: !52)
!54 = !DILocation(line: 43, column: 30, scope: !52)
!55 = !DILocation(line: 43, column: 18, scope: !52)
!56 = !DILocation(line: 43, column: 9, scope: !52)
!57 = !DILocation(line: 43, column: 13, scope: !52)
!58 = !DILocation(line: 43, column: 16, scope: !52)
!59 = !DILocation(line: 42, column: 32, scope: !48)
!60 = !DILocalVariable(name: "target", scope: !15, file: !10, line: 47, type: !7)
!61 = !DILocation(line: 47, column: 9, scope: !15)
!62 = !DILocalVariable(name: "found_index", scope: !15, file: !10, line: 48, type: !7)
!63 = !DILocation(line: 48, column: 9, scope: !15)
!64 = !DILocalVariable(name: "i", scope: !65, file: !10, line: 49, type: !7)
!65 = distinct !DILexicalBlock(scope: !15, file: !10, line: 49, column: 5)
!66 = !DILocation(line: 49, column: 14, scope: !65)
!67 = !DILocation(line: 49, column: 21, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !10, line: 49, column: 5)
!69 = !DILocation(line: 49, column: 25, scope: !68)
!70 = !DILocation(line: 49, column: 23, scope: !68)
!71 = !DILocation(line: 50, column: 13, scope: !72)
!72 = distinct !DILexicalBlock(scope: !73, file: !10, line: 50, column: 13)
!73 = distinct !DILexicalBlock(scope: !68, file: !10, line: 49, column: 37)
!74 = !DILocation(line: 50, column: 17, scope: !72)
!75 = !DILocation(line: 50, column: 23, scope: !72)
!76 = !DILocation(line: 50, column: 20, scope: !72)
!77 = !DILocation(line: 51, column: 27, scope: !78)
!78 = distinct !DILexicalBlock(scope: !72, file: !10, line: 50, column: 31)
!79 = !DILocation(line: 51, column: 25, scope: !78)
!80 = !DILocation(line: 49, column: 32, scope: !68)
!81 = !DILocation(line: 57, column: 14, scope: !15)
!82 = !DILocation(line: 57, column: 12, scope: !15)
!83 = !DILocation(line: 59, column: 10, scope: !15)
!84 = !DILocation(line: 59, column: 5, scope: !15)
!85 = !DILocation(line: 61, column: 5, scope: !15)
!86 = !DILocation(line: 63, column: 5, scope: !15)
!87 = !DILocation(line: 64, column: 1, scope: !15)

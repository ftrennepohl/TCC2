; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_square_free(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %square = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1513283342, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar9 = load i32, i32* %switchVar
  switch i32 %switchVar9, label %switchDefault [
    i32 -1513283342, label %first
    i32 2095603111, label %if.then
    i32 -328756594, label %if.end
    i32 450155501, label %if.then2
    i32 -530989298, label %if.end3
    i32 -1462350419, label %for.cond
    i32 2016106765, label %for.body
    i32 -856817211, label %if.then7
    i32 1163337221, label %if.end8
    i32 2022325496, label %for.inc
    i32 -1367232450, label %for.end
    i32 -421420195, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp eq i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 2095603111, i32 -328756594
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 -421420195, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp slt i32 %2, 0, !dbg !24
  %3 = select i1 %cmp1, i32 450155501, i32 -530989298
  store i32 %3, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %4 = load i32, i32* %n.addr, align 4, !dbg !25
  %sub = sub nsw i32 0, %4, !dbg !27
  store i32 %sub, i32* %n.addr, align 4, !dbg !28
  store i32 -530989298, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %i, align 4, !dbg !31
  store i32 -1462350419, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %5 = load i32, i32* %i, align 4, !dbg !32
  %6 = load i32, i32* %i, align 4, !dbg !34
  %mul = mul nsw i32 %5, %6, !dbg !35
  %7 = load i32, i32* %n.addr, align 4, !dbg !36
  %cmp4 = icmp sle i32 %mul, %7, !dbg !37
  %8 = select i1 %cmp4, i32 2016106765, i32 -1367232450
  store i32 %8, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %square, metadata !38, metadata !DIExpression()), !dbg !40
  %9 = load i32, i32* %i, align 4, !dbg !41
  %10 = load i32, i32* %i, align 4, !dbg !42
  %mul5 = mul nsw i32 %9, %10, !dbg !43
  store i32 %mul5, i32* %square, align 4, !dbg !40
  %11 = load i32, i32* %n.addr, align 4, !dbg !44
  %12 = load i32, i32* %square, align 4, !dbg !46
  %rem = srem i32 %11, %12, !dbg !47
  %cmp6 = icmp eq i32 %rem, 0, !dbg !48
  %13 = select i1 %cmp6, i32 -856817211, i32 1163337221
  store i32 %13, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !49
  store i32 -421420195, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 2022325496, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %14 = load i32, i32* %i, align 4, !dbg !51
  %inc = add nsw i32 %14, 1, !dbg !51
  store i32 %inc, i32* %i, align 4, !dbg !51
  store i32 -1462350419, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !52
  store i32 -421420195, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %15 = load i32, i32* %retval, align 4, !dbg !53
  ret i32 %15, !dbg !53

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end8, %if.then7, %for.body, %for.cond, %if.end3, %if.then2, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !54 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %square_free_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !60, metadata !DIExpression()), !dbg !61
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !62, metadata !DIExpression()), !dbg !63
  %0 = load i32, i32* %argc.addr, align 4, !dbg !64
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 124526891, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 124526891, label %first
    i32 -2080233508, label %if.then
    i32 -606464673, label %if.end
    i32 -1834177266, label %for.cond
    i32 -1612815203, label %for.body
    i32 1295553569, label %if.then3
    i32 697927800, label %if.end4
    i32 -1175596648, label %for.inc
    i32 -1862659391, label %for.end
    i32 -502778129, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !66
  %1 = select i1 %cmp, i32 -2080233508, i32 -606464673
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !67
  store i32 -502778129, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %square_free_count, metadata !69, metadata !DIExpression()), !dbg !70
  store i32 0, i32* %square_free_count, align 4, !dbg !70
  call void @llvm.dbg.declare(metadata i32* %i, metadata !71, metadata !DIExpression()), !dbg !73
  store i32 1, i32* %i, align 4, !dbg !73
  store i32 -1834177266, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !74
  %3 = load i32, i32* %argc.addr, align 4, !dbg !76
  %cmp1 = icmp slt i32 %2, %3, !dbg !77
  %4 = select i1 %cmp1, i32 -1612815203, i32 -1862659391
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !78, metadata !DIExpression()), !dbg !80
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !81
  %6 = load i32, i32* %i, align 4, !dbg !82
  %idxprom = sext i32 %6 to i64, !dbg !81
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !81
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !81
  %call = call i32 @atoi(i8* %7), !dbg !83
  store i32 %call, i32* %value, align 4, !dbg !80
  %8 = load i32, i32* %value, align 4, !dbg !84
  %call2 = call i32 @is_square_free(i32 %8), !dbg !86
  %tobool = icmp ne i32 %call2, 0, !dbg !86
  %9 = select i1 %tobool, i32 1295553569, i32 697927800
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %square_free_count, align 4, !dbg !87
  %inc = add nsw i32 %10, 1, !dbg !87
  store i32 %inc, i32* %square_free_count, align 4, !dbg !87
  store i32 697927800, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -1175596648, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !89
  %inc5 = add nsw i32 %11, 1, !dbg !89
  store i32 %inc5, i32* %i, align 4, !dbg !89
  store i32 -1834177266, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %square_free_count, align 4, !dbg !90
  store i32 %12, i32* @result, align 4, !dbg !91
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !92
  store i32 0, i32* %retval, align 4, !dbg !93
  store i32 -502778129, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !94
  ret i32 %13, !dbg !94

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/square_free_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_square_free", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 24, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 28, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 17)
!22 = !DILocation(line: 30, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!24 = !DILocation(line: 30, column: 11, scope: !23)
!25 = !DILocation(line: 31, column: 14, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 30, column: 16)
!27 = !DILocation(line: 31, column: 13, scope: !26)
!28 = !DILocation(line: 31, column: 11, scope: !26)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 33, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!31 = !DILocation(line: 33, column: 14, scope: !30)
!32 = !DILocation(line: 33, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 25, scope: !33)
!35 = !DILocation(line: 33, column: 23, scope: !33)
!36 = !DILocation(line: 33, column: 30, scope: !33)
!37 = !DILocation(line: 33, column: 27, scope: !33)
!38 = !DILocalVariable(name: "square", scope: !39, file: !6, line: 34, type: !7)
!39 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 38)
!40 = !DILocation(line: 34, column: 13, scope: !39)
!41 = !DILocation(line: 34, column: 22, scope: !39)
!42 = !DILocation(line: 34, column: 26, scope: !39)
!43 = !DILocation(line: 34, column: 24, scope: !39)
!44 = !DILocation(line: 35, column: 13, scope: !45)
!45 = distinct !DILexicalBlock(scope: !39, file: !6, line: 35, column: 13)
!46 = !DILocation(line: 35, column: 17, scope: !45)
!47 = !DILocation(line: 35, column: 15, scope: !45)
!48 = !DILocation(line: 35, column: 24, scope: !45)
!49 = !DILocation(line: 36, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !45, file: !6, line: 35, column: 30)
!51 = !DILocation(line: 33, column: 34, scope: !33)
!52 = !DILocation(line: 39, column: 5, scope: !12)
!53 = !DILocation(line: 40, column: 1, scope: !12)
!54 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !55, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!55 = !DISubroutineType(types: !56)
!56 = !{!7, !7, !57}
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!59 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!60 = !DILocalVariable(name: "argc", arg: 1, scope: !54, file: !6, line: 42, type: !7)
!61 = !DILocation(line: 42, column: 14, scope: !54)
!62 = !DILocalVariable(name: "argv", arg: 2, scope: !54, file: !6, line: 42, type: !57)
!63 = !DILocation(line: 42, column: 26, scope: !54)
!64 = !DILocation(line: 43, column: 9, scope: !65)
!65 = distinct !DILexicalBlock(scope: !54, file: !6, line: 43, column: 9)
!66 = !DILocation(line: 43, column: 14, scope: !65)
!67 = !DILocation(line: 44, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !6, line: 43, column: 20)
!69 = !DILocalVariable(name: "square_free_count", scope: !54, file: !6, line: 47, type: !7)
!70 = !DILocation(line: 47, column: 9, scope: !54)
!71 = !DILocalVariable(name: "i", scope: !72, file: !6, line: 49, type: !7)
!72 = distinct !DILexicalBlock(scope: !54, file: !6, line: 49, column: 5)
!73 = !DILocation(line: 49, column: 14, scope: !72)
!74 = !DILocation(line: 49, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !72, file: !6, line: 49, column: 5)
!76 = !DILocation(line: 49, column: 25, scope: !75)
!77 = !DILocation(line: 49, column: 23, scope: !75)
!78 = !DILocalVariable(name: "value", scope: !79, file: !6, line: 50, type: !7)
!79 = distinct !DILexicalBlock(scope: !75, file: !6, line: 49, column: 36)
!80 = !DILocation(line: 50, column: 13, scope: !79)
!81 = !DILocation(line: 50, column: 26, scope: !79)
!82 = !DILocation(line: 50, column: 31, scope: !79)
!83 = !DILocation(line: 50, column: 21, scope: !79)
!84 = !DILocation(line: 51, column: 28, scope: !85)
!85 = distinct !DILexicalBlock(scope: !79, file: !6, line: 51, column: 13)
!86 = !DILocation(line: 51, column: 13, scope: !85)
!87 = !DILocation(line: 52, column: 30, scope: !88)
!88 = distinct !DILexicalBlock(scope: !85, file: !6, line: 51, column: 36)
!89 = !DILocation(line: 49, column: 31, scope: !75)
!90 = !DILocation(line: 56, column: 14, scope: !54)
!91 = !DILocation(line: 56, column: 12, scope: !54)
!92 = !DILocation(line: 58, column: 5, scope: !54)
!93 = !DILocation(line: 60, column: 5, scope: !54)
!94 = !DILocation(line: 61, column: 1, scope: !54)

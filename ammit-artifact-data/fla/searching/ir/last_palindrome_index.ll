; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c"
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
  %last_index = alloca i32, align 4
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
  store i32 1302894477, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar6 = load i32, i32* %switchVar
  switch i32 %switchVar6, label %switchDefault [
    i32 1302894477, label %first
    i32 1029575932, label %if.then
    i32 -1769665741, label %if.end
    i32 -1510938094, label %for.cond
    i32 341975661, label %for.body
    i32 1760862842, label %if.then3
    i32 523235263, label %if.end4
    i32 -272316298, label %for.inc
    i32 1713253228, label %for.end
    i32 -1430723670, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1029575932, i32 -1769665741
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1430723670, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %last_index, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 -1, i32* %last_index, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 -1510938094, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !32
  %3 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %2, %3, !dbg !35
  %4 = select i1 %cmp1, i32 341975661, i32 1713253228
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %6 = load i32, i32* %i, align 4, !dbg !40
  %idxprom = sext i32 %6 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !39
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %7), !dbg !41
  store i32 %call, i32* %value, align 4, !dbg !38
  %8 = load i32, i32* %value, align 4, !dbg !42
  %call2 = call i32 @is_palindrome(i32 %8), !dbg !44
  %tobool = icmp ne i32 %call2, 0, !dbg !44
  %9 = select i1 %tobool, i32 1760862842, i32 523235263
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %i, align 4, !dbg !45
  %sub = sub nsw i32 %10, 1, !dbg !47
  store i32 %sub, i32* %last_index, align 4, !dbg !48
  store i32 523235263, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -272316298, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !49
  %inc = add nsw i32 %11, 1, !dbg !49
  store i32 %inc, i32* %i, align 4, !dbg !49
  store i32 -1510938094, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %last_index, align 4, !dbg !50
  store i32 %12, i32* @result, align 4, !dbg !51
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !52
  store i32 0, i32* %retval, align 4, !dbg !53
  store i32 -1430723670, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %13 = load i32, i32* %retval, align 4, !dbg !54
  ret i32 %13, !dbg !54

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @is_palindrome(i32 %n) #0 !dbg !55 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %original = alloca i32, align 4
  %reversed = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !58, metadata !DIExpression()), !dbg !59
  %0 = load i32, i32* %n.addr, align 4, !dbg !60
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1069126855, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar3 = load i32, i32* %switchVar
  switch i32 %switchVar3, label %switchDefault [
    i32 1069126855, label %first
    i32 -1222931764, label %if.then
    i32 780776890, label %if.end
    i32 729552844, label %while.cond
    i32 1980525944, label %while.body
    i32 420216142, label %while.end
    i32 -1788484694, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !62
  %1 = select i1 %cmp, i32 -1222931764, i32 780776890
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !63
  store i32 -1788484694, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %original, metadata !65, metadata !DIExpression()), !dbg !66
  %2 = load i32, i32* %n.addr, align 4, !dbg !67
  store i32 %2, i32* %original, align 4, !dbg !66
  call void @llvm.dbg.declare(metadata i32* %reversed, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 0, i32* %reversed, align 4, !dbg !69
  store i32 729552844, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %3 = load i32, i32* %n.addr, align 4, !dbg !70
  %cmp1 = icmp sgt i32 %3, 0, !dbg !71
  %4 = select i1 %cmp1, i32 1980525944, i32 420216142
  store i32 %4, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !72, metadata !DIExpression()), !dbg !74
  %5 = load i32, i32* %n.addr, align 4, !dbg !75
  %rem = srem i32 %5, 10, !dbg !76
  store i32 %rem, i32* %digit, align 4, !dbg !74
  %6 = load i32, i32* %reversed, align 4, !dbg !77
  %mul = mul nsw i32 %6, 10, !dbg !78
  %7 = load i32, i32* %digit, align 4, !dbg !79
  %add = add nsw i32 %mul, %7, !dbg !80
  store i32 %add, i32* %reversed, align 4, !dbg !81
  %8 = load i32, i32* %n.addr, align 4, !dbg !82
  %div = sdiv i32 %8, 10, !dbg !82
  store i32 %div, i32* %n.addr, align 4, !dbg !82
  store i32 729552844, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %9 = load i32, i32* %original, align 4, !dbg !83
  %10 = load i32, i32* %reversed, align 4, !dbg !84
  %cmp2 = icmp eq i32 %9, %10, !dbg !85
  %conv = zext i1 %cmp2 to i32, !dbg !85
  store i32 %conv, i32* %retval, align 4, !dbg !86
  store i32 -1788484694, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %11 = load i32, i32* %retval, align 4, !dbg !87
  ret i32 %11, !dbg !87

loopEnd:                                          ; preds = %while.end, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 43, type: !13, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 43, type: !7)
!19 = !DILocation(line: 43, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 43, type: !15)
!21 = !DILocation(line: 43, column: 26, scope: !12)
!22 = !DILocation(line: 44, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 44, column: 9)
!24 = !DILocation(line: 44, column: 14, scope: !23)
!25 = !DILocation(line: 45, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 44, column: 20)
!27 = !DILocalVariable(name: "last_index", scope: !12, file: !6, line: 48, type: !7)
!28 = !DILocation(line: 48, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 50, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 50, column: 5)
!31 = !DILocation(line: 50, column: 14, scope: !30)
!32 = !DILocation(line: 50, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 50, column: 5)
!34 = !DILocation(line: 50, column: 25, scope: !33)
!35 = !DILocation(line: 50, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 51, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 50, column: 36)
!38 = !DILocation(line: 51, column: 13, scope: !37)
!39 = !DILocation(line: 51, column: 26, scope: !37)
!40 = !DILocation(line: 51, column: 31, scope: !37)
!41 = !DILocation(line: 51, column: 21, scope: !37)
!42 = !DILocation(line: 52, column: 27, scope: !43)
!43 = distinct !DILexicalBlock(scope: !37, file: !6, line: 52, column: 13)
!44 = !DILocation(line: 52, column: 13, scope: !43)
!45 = !DILocation(line: 53, column: 26, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !6, line: 52, column: 35)
!47 = !DILocation(line: 53, column: 28, scope: !46)
!48 = !DILocation(line: 53, column: 24, scope: !46)
!49 = !DILocation(line: 50, column: 31, scope: !33)
!50 = !DILocation(line: 58, column: 14, scope: !12)
!51 = !DILocation(line: 58, column: 12, scope: !12)
!52 = !DILocation(line: 60, column: 5, scope: !12)
!53 = !DILocation(line: 62, column: 5, scope: !12)
!54 = !DILocation(line: 63, column: 1, scope: !12)
!55 = distinct !DISubprogram(name: "is_palindrome", scope: !6, file: !6, line: 29, type: !56, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!56 = !DISubroutineType(types: !57)
!57 = !{!7, !7}
!58 = !DILocalVariable(name: "n", arg: 1, scope: !55, file: !6, line: 29, type: !7)
!59 = !DILocation(line: 29, column: 30, scope: !55)
!60 = !DILocation(line: 30, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !55, file: !6, line: 30, column: 9)
!62 = !DILocation(line: 30, column: 11, scope: !61)
!63 = !DILocation(line: 31, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !6, line: 30, column: 16)
!65 = !DILocalVariable(name: "original", scope: !55, file: !6, line: 33, type: !7)
!66 = !DILocation(line: 33, column: 9, scope: !55)
!67 = !DILocation(line: 33, column: 20, scope: !55)
!68 = !DILocalVariable(name: "reversed", scope: !55, file: !6, line: 34, type: !7)
!69 = !DILocation(line: 34, column: 9, scope: !55)
!70 = !DILocation(line: 35, column: 12, scope: !55)
!71 = !DILocation(line: 35, column: 14, scope: !55)
!72 = !DILocalVariable(name: "digit", scope: !73, file: !6, line: 36, type: !7)
!73 = distinct !DILexicalBlock(scope: !55, file: !6, line: 35, column: 19)
!74 = !DILocation(line: 36, column: 13, scope: !73)
!75 = !DILocation(line: 36, column: 21, scope: !73)
!76 = !DILocation(line: 36, column: 23, scope: !73)
!77 = !DILocation(line: 37, column: 20, scope: !73)
!78 = !DILocation(line: 37, column: 29, scope: !73)
!79 = !DILocation(line: 37, column: 36, scope: !73)
!80 = !DILocation(line: 37, column: 34, scope: !73)
!81 = !DILocation(line: 37, column: 18, scope: !73)
!82 = !DILocation(line: 38, column: 11, scope: !73)
!83 = !DILocation(line: 40, column: 12, scope: !55)
!84 = !DILocation(line: 40, column: 24, scope: !55)
!85 = !DILocation(line: 40, column: 21, scope: !55)
!86 = !DILocation(line: 40, column: 5, scope: !55)
!87 = !DILocation(line: 41, column: 1, scope: !55)

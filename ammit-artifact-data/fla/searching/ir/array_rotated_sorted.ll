; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c"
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
  %count_breaks = alloca i32, align 4
  %i = alloca i32, align 4
  %prev = alloca i32, align 4
  %curr = alloca i32, align 4
  %first = alloca i32, align 4
  %last = alloca i32, align 4
  %is_rotated_sorted = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -560782035, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar22 = load i32, i32* %switchVar
  switch i32 %switchVar22, label %switchDefault [
    i32 -560782035, label %first21
    i32 340214916, label %if.then
    i32 912847044, label %if.end
    i32 -1326695775, label %for.cond
    i32 -1119576988, label %for.body
    i32 -1683126751, label %if.then6
    i32 -1749393547, label %if.end7
    i32 -12399304, label %for.inc
    i32 -546878516, label %for.end
    i32 -734997918, label %if.then16
    i32 -376316290, label %if.end18
    i32 -453804933, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first21:                                          ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 340214916, i32 912847044
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -453804933, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count_breaks, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 0, i32* %count_breaks, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %i, align 4, !dbg !31
  store i32 -1326695775, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !32
  %3 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %2, %3, !dbg !35
  %4 = select i1 %cmp1, i32 -1119576988, i32 -546878516
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !36, metadata !DIExpression()), !dbg !38
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %6 = load i32, i32* %i, align 4, !dbg !40
  %sub = sub nsw i32 %6, 1, !dbg !41
  %idxprom = sext i32 %sub to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !39
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %7), !dbg !42
  store i32 %call, i32* %prev, align 4, !dbg !38
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !43, metadata !DIExpression()), !dbg !44
  %8 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %9 = load i32, i32* %i, align 4, !dbg !46
  %idxprom2 = sext i32 %9 to i64, !dbg !45
  %arrayidx3 = getelementptr inbounds i8*, i8** %8, i64 %idxprom2, !dbg !45
  %10 = load i8*, i8** %arrayidx3, align 8, !dbg !45
  %call4 = call i32 @atoi(i8* %10), !dbg !47
  store i32 %call4, i32* %curr, align 4, !dbg !44
  %11 = load i32, i32* %curr, align 4, !dbg !48
  %12 = load i32, i32* %prev, align 4, !dbg !50
  %cmp5 = icmp slt i32 %11, %12, !dbg !51
  %13 = select i1 %cmp5, i32 -1683126751, i32 -1749393547
  store i32 %13, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %14 = load i32, i32* %count_breaks, align 4, !dbg !52
  %inc = add nsw i32 %14, 1, !dbg !52
  store i32 %inc, i32* %count_breaks, align 4, !dbg !52
  store i32 -1749393547, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  store i32 -12399304, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !54
  %inc8 = add nsw i32 %15, 1, !dbg !54
  store i32 %inc8, i32* %i, align 4, !dbg !54
  store i32 -1326695775, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %first, metadata !55, metadata !DIExpression()), !dbg !56
  %16 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %arrayidx9 = getelementptr inbounds i8*, i8** %16, i64 1, !dbg !57
  %17 = load i8*, i8** %arrayidx9, align 8, !dbg !57
  %call10 = call i32 @atoi(i8* %17), !dbg !58
  store i32 %call10, i32* %first, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %last, metadata !59, metadata !DIExpression()), !dbg !60
  %18 = load i8**, i8*** %argv.addr, align 8, !dbg !61
  %19 = load i32, i32* %argc.addr, align 4, !dbg !62
  %sub11 = sub nsw i32 %19, 1, !dbg !63
  %idxprom12 = sext i32 %sub11 to i64, !dbg !61
  %arrayidx13 = getelementptr inbounds i8*, i8** %18, i64 %idxprom12, !dbg !61
  %20 = load i8*, i8** %arrayidx13, align 8, !dbg !61
  %call14 = call i32 @atoi(i8* %20), !dbg !64
  store i32 %call14, i32* %last, align 4, !dbg !60
  %21 = load i32, i32* %first, align 4, !dbg !65
  %22 = load i32, i32* %last, align 4, !dbg !67
  %cmp15 = icmp slt i32 %21, %22, !dbg !68
  %23 = select i1 %cmp15, i32 -734997918, i32 -376316290
  store i32 %23, i32* %switchVar
  br label %loopEnd

if.then16:                                        ; preds = %loopEntry
  %24 = load i32, i32* %count_breaks, align 4, !dbg !69
  %inc17 = add nsw i32 %24, 1, !dbg !69
  store i32 %inc17, i32* %count_breaks, align 4, !dbg !69
  store i32 -376316290, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %is_rotated_sorted, metadata !71, metadata !DIExpression()), !dbg !72
  %25 = load i32, i32* %count_breaks, align 4, !dbg !73
  %cmp19 = icmp sle i32 %25, 1, !dbg !74
  %conv = zext i1 %cmp19 to i32, !dbg !74
  store i32 %conv, i32* %is_rotated_sorted, align 4, !dbg !72
  %26 = load i32, i32* %is_rotated_sorted, align 4, !dbg !75
  store i32 %26, i32* @result, align 4, !dbg !76
  %call20 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  store i32 -453804933, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %27 = load i32, i32* %retval, align 4, !dbg !79
  ret i32 %27, !dbg !79

loopEnd:                                          ; preds = %if.end18, %if.then16, %for.end, %for.inc, %if.end7, %if.then6, %for.body, %for.cond, %if.end, %if.then, %first21, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_rotated_sorted.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "count_breaks", scope: !12, file: !6, line: 34, type: !7)
!28 = !DILocation(line: 34, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 36, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!31 = !DILocation(line: 36, column: 14, scope: !30)
!32 = !DILocation(line: 36, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 36, column: 5)
!34 = !DILocation(line: 36, column: 25, scope: !33)
!35 = !DILocation(line: 36, column: 23, scope: !33)
!36 = !DILocalVariable(name: "prev", scope: !37, file: !6, line: 37, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 36, column: 36)
!38 = !DILocation(line: 37, column: 13, scope: !37)
!39 = !DILocation(line: 37, column: 25, scope: !37)
!40 = !DILocation(line: 37, column: 30, scope: !37)
!41 = !DILocation(line: 37, column: 32, scope: !37)
!42 = !DILocation(line: 37, column: 20, scope: !37)
!43 = !DILocalVariable(name: "curr", scope: !37, file: !6, line: 38, type: !7)
!44 = !DILocation(line: 38, column: 13, scope: !37)
!45 = !DILocation(line: 38, column: 25, scope: !37)
!46 = !DILocation(line: 38, column: 30, scope: !37)
!47 = !DILocation(line: 38, column: 20, scope: !37)
!48 = !DILocation(line: 39, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !37, file: !6, line: 39, column: 13)
!50 = !DILocation(line: 39, column: 20, scope: !49)
!51 = !DILocation(line: 39, column: 18, scope: !49)
!52 = !DILocation(line: 40, column: 25, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 39, column: 26)
!54 = !DILocation(line: 36, column: 31, scope: !33)
!55 = !DILocalVariable(name: "first", scope: !12, file: !6, line: 45, type: !7)
!56 = !DILocation(line: 45, column: 9, scope: !12)
!57 = !DILocation(line: 45, column: 22, scope: !12)
!58 = !DILocation(line: 45, column: 17, scope: !12)
!59 = !DILocalVariable(name: "last", scope: !12, file: !6, line: 46, type: !7)
!60 = !DILocation(line: 46, column: 9, scope: !12)
!61 = !DILocation(line: 46, column: 21, scope: !12)
!62 = !DILocation(line: 46, column: 26, scope: !12)
!63 = !DILocation(line: 46, column: 31, scope: !12)
!64 = !DILocation(line: 46, column: 16, scope: !12)
!65 = !DILocation(line: 47, column: 9, scope: !66)
!66 = distinct !DILexicalBlock(scope: !12, file: !6, line: 47, column: 9)
!67 = !DILocation(line: 47, column: 17, scope: !66)
!68 = !DILocation(line: 47, column: 15, scope: !66)
!69 = !DILocation(line: 48, column: 21, scope: !70)
!70 = distinct !DILexicalBlock(scope: !66, file: !6, line: 47, column: 23)
!71 = !DILocalVariable(name: "is_rotated_sorted", scope: !12, file: !6, line: 52, type: !7)
!72 = !DILocation(line: 52, column: 9, scope: !12)
!73 = !DILocation(line: 52, column: 30, scope: !12)
!74 = !DILocation(line: 52, column: 43, scope: !12)
!75 = !DILocation(line: 55, column: 14, scope: !12)
!76 = !DILocation(line: 55, column: 12, scope: !12)
!77 = !DILocation(line: 57, column: 5, scope: !12)
!78 = !DILocation(line: 59, column: 5, scope: !12)
!79 = !DILocation(line: 60, column: 1, scope: !12)

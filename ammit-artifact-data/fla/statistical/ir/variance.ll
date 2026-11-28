; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %values = alloca i32*, align 8
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %val = alloca i32, align 4
  %mean = alloca i32, align 4
  %squared_diff_sum = alloca i32, align 4
  %i9 = alloca i32, align 4
  %diff = alloca i32, align 4
  %variance = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -901911896, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar24 = load i32, i32* %switchVar
  switch i32 %switchVar24, label %switchDefault [
    i32 -901911896, label %first
    i32 -82942521, label %if.then
    i32 -391543804, label %if.end
    i32 770873834, label %if.then1
    i32 1654359389, label %if.end2
    i32 1570065386, label %for.cond
    i32 -500389985, label %for.body
    i32 -450706228, label %for.inc
    i32 225869250, label %for.end
    i32 -760611103, label %for.cond10
    i32 961191654, label %for.body13
    i32 636894571, label %for.inc19
    i32 219629229, label %for.end21
    i32 -1661889917, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 -82942521, i32 -391543804
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 -1661889917, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %sub, i32* %n, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %values, metadata !33, metadata !DIExpression()), !dbg !34
  %3 = load i32, i32* %n, align 4, !dbg !35
  %conv = sext i32 %3 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %4 = bitcast i8* %call to i32*, !dbg !38
  store i32* %4, i32** %values, align 8, !dbg !34
  %5 = load i32*, i32** %values, align 8, !dbg !39
  %tobool = icmp ne i32* %5, null, !dbg !39
  %6 = select i1 %tobool, i32 1654359389, i32 770873834
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -1661889917, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !43, metadata !DIExpression()), !dbg !44
  store i32 0, i32* %sum, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %i, align 4, !dbg !47
  store i32 1570065386, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !48
  %8 = load i32, i32* %n, align 4, !dbg !50
  %cmp3 = icmp slt i32 %7, %8, !dbg !51
  %9 = select i1 %cmp3, i32 -500389985, i32 225869250
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %val, metadata !52, metadata !DIExpression()), !dbg !54
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %11 = load i32, i32* %i, align 4, !dbg !56
  %add = add nsw i32 %11, 1, !dbg !57
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !55
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %12), !dbg !58
  store i32 %call5, i32* %val, align 4, !dbg !54
  %13 = load i32, i32* %val, align 4, !dbg !59
  %14 = load i32*, i32** %values, align 8, !dbg !60
  %15 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %15 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %14, i64 %idxprom6, !dbg !60
  store i32 %13, i32* %arrayidx7, align 4, !dbg !62
  %16 = load i32, i32* %val, align 4, !dbg !63
  %17 = load i32, i32* %sum, align 4, !dbg !64
  %add8 = add nsw i32 %17, %16, !dbg !64
  store i32 %add8, i32* %sum, align 4, !dbg !64
  store i32 -450706228, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %18 = load i32, i32* %i, align 4, !dbg !65
  %inc = add nsw i32 %18, 1, !dbg !65
  store i32 %inc, i32* %i, align 4, !dbg !65
  store i32 1570065386, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !66, metadata !DIExpression()), !dbg !67
  %19 = load i32, i32* %sum, align 4, !dbg !68
  %20 = load i32, i32* %n, align 4, !dbg !69
  %div = sdiv i32 %19, %20, !dbg !70
  store i32 %div, i32* %mean, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata i32* %squared_diff_sum, metadata !71, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !72
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !73, metadata !DIExpression()), !dbg !75
  store i32 0, i32* %i9, align 4, !dbg !75
  store i32 -760611103, i32* %switchVar
  br label %loopEnd

for.cond10:                                       ; preds = %loopEntry
  %21 = load i32, i32* %i9, align 4, !dbg !76
  %22 = load i32, i32* %n, align 4, !dbg !78
  %cmp11 = icmp slt i32 %21, %22, !dbg !79
  %23 = select i1 %cmp11, i32 961191654, i32 219629229
  store i32 %23, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !80, metadata !DIExpression()), !dbg !82
  %24 = load i32*, i32** %values, align 8, !dbg !83
  %25 = load i32, i32* %i9, align 4, !dbg !84
  %idxprom14 = sext i32 %25 to i64, !dbg !83
  %arrayidx15 = getelementptr inbounds i32, i32* %24, i64 %idxprom14, !dbg !83
  %26 = load i32, i32* %arrayidx15, align 4, !dbg !83
  %27 = load i32, i32* %mean, align 4, !dbg !85
  %sub16 = sub nsw i32 %26, %27, !dbg !86
  store i32 %sub16, i32* %diff, align 4, !dbg !82
  %28 = load i32, i32* %diff, align 4, !dbg !87
  %29 = load i32, i32* %diff, align 4, !dbg !88
  %mul17 = mul nsw i32 %28, %29, !dbg !89
  %30 = load i32, i32* %squared_diff_sum, align 4, !dbg !90
  %add18 = add nsw i32 %30, %mul17, !dbg !90
  store i32 %add18, i32* %squared_diff_sum, align 4, !dbg !90
  store i32 636894571, i32* %switchVar
  br label %loopEnd

for.inc19:                                        ; preds = %loopEntry
  %31 = load i32, i32* %i9, align 4, !dbg !91
  %inc20 = add nsw i32 %31, 1, !dbg !91
  store i32 %inc20, i32* %i9, align 4, !dbg !91
  store i32 -760611103, i32* %switchVar
  br label %loopEnd

for.end21:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %variance, metadata !92, metadata !DIExpression()), !dbg !93
  %32 = load i32, i32* %squared_diff_sum, align 4, !dbg !94
  %33 = load i32, i32* %n, align 4, !dbg !95
  %div22 = sdiv i32 %32, %33, !dbg !96
  store i32 %div22, i32* %variance, align 4, !dbg !93
  %34 = load i32, i32* %variance, align 4, !dbg !97
  store i32 %34, i32* @result, align 4, !dbg !98
  %35 = load i32*, i32** %values, align 8, !dbg !99
  %36 = bitcast i32* %35 to i8*, !dbg !99
  call void @free(i8* %36), !dbg !100
  %call23 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !101
  store i32 0, i32* %retval, align 4, !dbg !102
  store i32 -1661889917, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %37 = load i32, i32* %retval, align 4, !dbg !103
  ret i32 %37, !dbg !103

loopEnd:                                          ; preds = %for.end21, %for.inc19, %for.body13, %for.cond10, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 24, type: !7)
!21 = !DILocation(line: 24, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 24, type: !17)
!23 = !DILocation(line: 24, column: 26, scope: !14)
!24 = !DILocation(line: 25, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 25, column: 9)
!26 = !DILocation(line: 25, column: 14, scope: !25)
!27 = !DILocation(line: 26, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 25, column: 20)
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 29, type: !7)
!30 = !DILocation(line: 29, column: 9, scope: !14)
!31 = !DILocation(line: 29, column: 13, scope: !14)
!32 = !DILocation(line: 29, column: 18, scope: !14)
!33 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 30, type: !6)
!34 = !DILocation(line: 30, column: 10, scope: !14)
!35 = !DILocation(line: 30, column: 33, scope: !14)
!36 = !DILocation(line: 30, column: 35, scope: !14)
!37 = !DILocation(line: 30, column: 26, scope: !14)
!38 = !DILocation(line: 30, column: 19, scope: !14)
!39 = !DILocation(line: 31, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!41 = !DILocation(line: 32, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 31, column: 18)
!43 = !DILocalVariable(name: "sum", scope: !14, file: !9, line: 35, type: !7)
!44 = !DILocation(line: 35, column: 9, scope: !14)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 36, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 36, column: 5)
!47 = !DILocation(line: 36, column: 14, scope: !46)
!48 = !DILocation(line: 36, column: 21, scope: !49)
!49 = distinct !DILexicalBlock(scope: !46, file: !9, line: 36, column: 5)
!50 = !DILocation(line: 36, column: 25, scope: !49)
!51 = !DILocation(line: 36, column: 23, scope: !49)
!52 = !DILocalVariable(name: "val", scope: !53, file: !9, line: 37, type: !7)
!53 = distinct !DILexicalBlock(scope: !49, file: !9, line: 36, column: 33)
!54 = !DILocation(line: 37, column: 13, scope: !53)
!55 = !DILocation(line: 37, column: 24, scope: !53)
!56 = !DILocation(line: 37, column: 29, scope: !53)
!57 = !DILocation(line: 37, column: 31, scope: !53)
!58 = !DILocation(line: 37, column: 19, scope: !53)
!59 = !DILocation(line: 38, column: 21, scope: !53)
!60 = !DILocation(line: 38, column: 9, scope: !53)
!61 = !DILocation(line: 38, column: 16, scope: !53)
!62 = !DILocation(line: 38, column: 19, scope: !53)
!63 = !DILocation(line: 39, column: 16, scope: !53)
!64 = !DILocation(line: 39, column: 13, scope: !53)
!65 = !DILocation(line: 36, column: 28, scope: !49)
!66 = !DILocalVariable(name: "mean", scope: !14, file: !9, line: 42, type: !7)
!67 = !DILocation(line: 42, column: 9, scope: !14)
!68 = !DILocation(line: 42, column: 16, scope: !14)
!69 = !DILocation(line: 42, column: 22, scope: !14)
!70 = !DILocation(line: 42, column: 20, scope: !14)
!71 = !DILocalVariable(name: "squared_diff_sum", scope: !14, file: !9, line: 44, type: !7)
!72 = !DILocation(line: 44, column: 9, scope: !14)
!73 = !DILocalVariable(name: "i", scope: !74, file: !9, line: 45, type: !7)
!74 = distinct !DILexicalBlock(scope: !14, file: !9, line: 45, column: 5)
!75 = !DILocation(line: 45, column: 14, scope: !74)
!76 = !DILocation(line: 45, column: 21, scope: !77)
!77 = distinct !DILexicalBlock(scope: !74, file: !9, line: 45, column: 5)
!78 = !DILocation(line: 45, column: 25, scope: !77)
!79 = !DILocation(line: 45, column: 23, scope: !77)
!80 = !DILocalVariable(name: "diff", scope: !81, file: !9, line: 46, type: !7)
!81 = distinct !DILexicalBlock(scope: !77, file: !9, line: 45, column: 33)
!82 = !DILocation(line: 46, column: 13, scope: !81)
!83 = !DILocation(line: 46, column: 20, scope: !81)
!84 = !DILocation(line: 46, column: 27, scope: !81)
!85 = !DILocation(line: 46, column: 32, scope: !81)
!86 = !DILocation(line: 46, column: 30, scope: !81)
!87 = !DILocation(line: 47, column: 29, scope: !81)
!88 = !DILocation(line: 47, column: 36, scope: !81)
!89 = !DILocation(line: 47, column: 34, scope: !81)
!90 = !DILocation(line: 47, column: 26, scope: !81)
!91 = !DILocation(line: 45, column: 28, scope: !77)
!92 = !DILocalVariable(name: "variance", scope: !14, file: !9, line: 50, type: !7)
!93 = !DILocation(line: 50, column: 9, scope: !14)
!94 = !DILocation(line: 50, column: 20, scope: !14)
!95 = !DILocation(line: 50, column: 39, scope: !14)
!96 = !DILocation(line: 50, column: 37, scope: !14)
!97 = !DILocation(line: 52, column: 14, scope: !14)
!98 = !DILocation(line: 52, column: 12, scope: !14)
!99 = !DILocation(line: 54, column: 10, scope: !14)
!100 = !DILocation(line: 54, column: 5, scope: !14)
!101 = !DILocation(line: 56, column: 5, scope: !14)
!102 = !DILocation(line: 58, column: 5, scope: !14)
!103 = !DILocation(line: 59, column: 1, scope: !14)

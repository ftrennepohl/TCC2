; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c"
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
  %value = alloca i32, align 4
  %mean = alloca i32, align 4
  %count_above = alloca i32, align 4
  %i9 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1663890673, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar25 = load i32, i32* %switchVar
  switch i32 %switchVar25, label %switchDefault [
    i32 -1663890673, label %first
    i32 -697912591, label %if.then
    i32 -417271663, label %if.end
    i32 870650590, label %if.then1
    i32 -1551740458, label %if.end2
    i32 1776118866, label %for.cond
    i32 1744693329, label %for.body
    i32 -660303259, label %for.inc
    i32 -1119076067, label %for.end
    i32 -899681377, label %for.cond10
    i32 999490587, label %for.body13
    i32 479133741, label %if.then18
    i32 1177561933, label %if.end20
    i32 488224778, label %for.inc21
    i32 -2139212367, label %for.end23
    i32 185191695, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 -697912591, i32 -417271663
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 185191695, i32* %switchVar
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
  %6 = select i1 %tobool, i32 -1551740458, i32 870650590
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 185191695, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !43, metadata !DIExpression()), !dbg !44
  store i32 0, i32* %sum, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %i, align 4, !dbg !47
  store i32 1776118866, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !48
  %8 = load i32, i32* %n, align 4, !dbg !50
  %cmp3 = icmp slt i32 %7, %8, !dbg !51
  %9 = select i1 %cmp3, i32 1744693329, i32 -1119076067
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !52, metadata !DIExpression()), !dbg !54
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %11 = load i32, i32* %i, align 4, !dbg !56
  %add = add nsw i32 %11, 1, !dbg !57
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !55
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %12), !dbg !58
  store i32 %call5, i32* %value, align 4, !dbg !54
  %13 = load i32, i32* %value, align 4, !dbg !59
  %14 = load i32*, i32** %values, align 8, !dbg !60
  %15 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %15 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %14, i64 %idxprom6, !dbg !60
  store i32 %13, i32* %arrayidx7, align 4, !dbg !62
  %16 = load i32, i32* %value, align 4, !dbg !63
  %17 = load i32, i32* %sum, align 4, !dbg !64
  %add8 = add nsw i32 %17, %16, !dbg !64
  store i32 %add8, i32* %sum, align 4, !dbg !64
  store i32 -660303259, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %18 = load i32, i32* %i, align 4, !dbg !65
  %inc = add nsw i32 %18, 1, !dbg !65
  store i32 %inc, i32* %i, align 4, !dbg !65
  store i32 1776118866, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !66, metadata !DIExpression()), !dbg !67
  %19 = load i32, i32* %sum, align 4, !dbg !68
  %20 = load i32, i32* %n, align 4, !dbg !69
  %div = sdiv i32 %19, %20, !dbg !70
  store i32 %div, i32* %mean, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata i32* %count_above, metadata !71, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %count_above, align 4, !dbg !72
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !73, metadata !DIExpression()), !dbg !75
  store i32 0, i32* %i9, align 4, !dbg !75
  store i32 -899681377, i32* %switchVar
  br label %loopEnd

for.cond10:                                       ; preds = %loopEntry
  %21 = load i32, i32* %i9, align 4, !dbg !76
  %22 = load i32, i32* %n, align 4, !dbg !78
  %cmp11 = icmp slt i32 %21, %22, !dbg !79
  %23 = select i1 %cmp11, i32 999490587, i32 -2139212367
  store i32 %23, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  %24 = load i32*, i32** %values, align 8, !dbg !80
  %25 = load i32, i32* %i9, align 4, !dbg !83
  %idxprom14 = sext i32 %25 to i64, !dbg !80
  %arrayidx15 = getelementptr inbounds i32, i32* %24, i64 %idxprom14, !dbg !80
  %26 = load i32, i32* %arrayidx15, align 4, !dbg !80
  %27 = load i32, i32* %mean, align 4, !dbg !84
  %cmp16 = icmp sgt i32 %26, %27, !dbg !85
  %28 = select i1 %cmp16, i32 479133741, i32 1177561933
  store i32 %28, i32* %switchVar
  br label %loopEnd

if.then18:                                        ; preds = %loopEntry
  %29 = load i32, i32* %count_above, align 4, !dbg !86
  %inc19 = add nsw i32 %29, 1, !dbg !86
  store i32 %inc19, i32* %count_above, align 4, !dbg !86
  store i32 1177561933, i32* %switchVar
  br label %loopEnd

if.end20:                                         ; preds = %loopEntry
  store i32 488224778, i32* %switchVar
  br label %loopEnd

for.inc21:                                        ; preds = %loopEntry
  %30 = load i32, i32* %i9, align 4, !dbg !88
  %inc22 = add nsw i32 %30, 1, !dbg !88
  store i32 %inc22, i32* %i9, align 4, !dbg !88
  store i32 -899681377, i32* %switchVar
  br label %loopEnd

for.end23:                                        ; preds = %loopEntry
  %31 = load i32, i32* %count_above, align 4, !dbg !89
  store i32 %31, i32* @result, align 4, !dbg !90
  %32 = load i32*, i32** %values, align 8, !dbg !91
  %33 = bitcast i32* %32 to i8*, !dbg !91
  call void @free(i8* %33), !dbg !92
  %call24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  store i32 0, i32* %retval, align 4, !dbg !94
  store i32 185191695, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %34 = load i32, i32* %retval, align 4, !dbg !95
  ret i32 %34, !dbg !95

loopEnd:                                          ; preds = %for.end23, %for.inc21, %if.end20, %if.then18, %for.body13, %for.cond10, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_above_mean.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 25, type: !7)
!21 = !DILocation(line: 25, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 25, type: !17)
!23 = !DILocation(line: 25, column: 26, scope: !14)
!24 = !DILocation(line: 26, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 26, column: 9)
!26 = !DILocation(line: 26, column: 14, scope: !25)
!27 = !DILocation(line: 27, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 26, column: 20)
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 30, type: !7)
!30 = !DILocation(line: 30, column: 9, scope: !14)
!31 = !DILocation(line: 30, column: 13, scope: !14)
!32 = !DILocation(line: 30, column: 18, scope: !14)
!33 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 31, type: !6)
!34 = !DILocation(line: 31, column: 10, scope: !14)
!35 = !DILocation(line: 31, column: 33, scope: !14)
!36 = !DILocation(line: 31, column: 35, scope: !14)
!37 = !DILocation(line: 31, column: 26, scope: !14)
!38 = !DILocation(line: 31, column: 19, scope: !14)
!39 = !DILocation(line: 32, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 32, column: 9)
!41 = !DILocation(line: 33, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 32, column: 18)
!43 = !DILocalVariable(name: "sum", scope: !14, file: !9, line: 36, type: !7)
!44 = !DILocation(line: 36, column: 9, scope: !14)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 37, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 37, column: 5)
!47 = !DILocation(line: 37, column: 14, scope: !46)
!48 = !DILocation(line: 37, column: 21, scope: !49)
!49 = distinct !DILexicalBlock(scope: !46, file: !9, line: 37, column: 5)
!50 = !DILocation(line: 37, column: 25, scope: !49)
!51 = !DILocation(line: 37, column: 23, scope: !49)
!52 = !DILocalVariable(name: "value", scope: !53, file: !9, line: 38, type: !7)
!53 = distinct !DILexicalBlock(scope: !49, file: !9, line: 37, column: 33)
!54 = !DILocation(line: 38, column: 13, scope: !53)
!55 = !DILocation(line: 38, column: 26, scope: !53)
!56 = !DILocation(line: 38, column: 31, scope: !53)
!57 = !DILocation(line: 38, column: 33, scope: !53)
!58 = !DILocation(line: 38, column: 21, scope: !53)
!59 = !DILocation(line: 39, column: 21, scope: !53)
!60 = !DILocation(line: 39, column: 9, scope: !53)
!61 = !DILocation(line: 39, column: 16, scope: !53)
!62 = !DILocation(line: 39, column: 19, scope: !53)
!63 = !DILocation(line: 40, column: 16, scope: !53)
!64 = !DILocation(line: 40, column: 13, scope: !53)
!65 = !DILocation(line: 37, column: 28, scope: !49)
!66 = !DILocalVariable(name: "mean", scope: !14, file: !9, line: 43, type: !7)
!67 = !DILocation(line: 43, column: 9, scope: !14)
!68 = !DILocation(line: 43, column: 16, scope: !14)
!69 = !DILocation(line: 43, column: 22, scope: !14)
!70 = !DILocation(line: 43, column: 20, scope: !14)
!71 = !DILocalVariable(name: "count_above", scope: !14, file: !9, line: 45, type: !7)
!72 = !DILocation(line: 45, column: 9, scope: !14)
!73 = !DILocalVariable(name: "i", scope: !74, file: !9, line: 46, type: !7)
!74 = distinct !DILexicalBlock(scope: !14, file: !9, line: 46, column: 5)
!75 = !DILocation(line: 46, column: 14, scope: !74)
!76 = !DILocation(line: 46, column: 21, scope: !77)
!77 = distinct !DILexicalBlock(scope: !74, file: !9, line: 46, column: 5)
!78 = !DILocation(line: 46, column: 25, scope: !77)
!79 = !DILocation(line: 46, column: 23, scope: !77)
!80 = !DILocation(line: 47, column: 13, scope: !81)
!81 = distinct !DILexicalBlock(scope: !82, file: !9, line: 47, column: 13)
!82 = distinct !DILexicalBlock(scope: !77, file: !9, line: 46, column: 33)
!83 = !DILocation(line: 47, column: 20, scope: !81)
!84 = !DILocation(line: 47, column: 25, scope: !81)
!85 = !DILocation(line: 47, column: 23, scope: !81)
!86 = !DILocation(line: 48, column: 24, scope: !87)
!87 = distinct !DILexicalBlock(scope: !81, file: !9, line: 47, column: 31)
!88 = !DILocation(line: 46, column: 28, scope: !77)
!89 = !DILocation(line: 52, column: 14, scope: !14)
!90 = !DILocation(line: 52, column: 12, scope: !14)
!91 = !DILocation(line: 54, column: 10, scope: !14)
!92 = !DILocation(line: 54, column: 5, scope: !14)
!93 = !DILocation(line: 56, column: 5, scope: !14)
!94 = !DILocation(line: 58, column: 5, scope: !14)
!95 = !DILocation(line: 59, column: 1, scope: !14)

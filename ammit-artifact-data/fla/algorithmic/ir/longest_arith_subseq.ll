; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c"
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
  %max_len = alloca i32, align 4
  %current_len = alloca i32, align 4
  %prev1 = alloca i32, align 4
  %prev2 = alloca i32, align 4
  %diff = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %new_diff = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1496301691, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 -1496301691, label %first
    i32 723714752, label %if.then
    i32 210652513, label %if.end
    i32 328361420, label %for.cond
    i32 2083284540, label %for.body
    i32 -1223339365, label %if.then8
    i32 628034221, label %if.else
    i32 688406136, label %if.then10
    i32 -67921922, label %if.end11
    i32 562787770, label %if.end12
    i32 -1509509076, label %for.inc
    i32 1015671373, label %for.end
    i32 1092279558, label %if.then15
    i32 -198327229, label %if.end16
    i32 59269743, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !24
  %1 = select i1 %cmp, i32 723714752, i32 210652513
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 59269743, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 2, i32* %max_len, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %current_len, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 2, i32* %current_len, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %prev1, metadata !31, metadata !DIExpression()), !dbg !32
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !33
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !33
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !33
  %call = call i32 @atoi(i8* %3), !dbg !34
  store i32 %call, i32* %prev1, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %prev2, metadata !35, metadata !DIExpression()), !dbg !36
  %4 = load i8**, i8*** %argv.addr, align 8, !dbg !37
  %arrayidx1 = getelementptr inbounds i8*, i8** %4, i64 2, !dbg !37
  %5 = load i8*, i8** %arrayidx1, align 8, !dbg !37
  %call2 = call i32 @atoi(i8* %5), !dbg !38
  store i32 %call2, i32* %prev2, align 4, !dbg !36
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !39, metadata !DIExpression()), !dbg !40
  %6 = load i32, i32* %prev2, align 4, !dbg !41
  %7 = load i32, i32* %prev1, align 4, !dbg !42
  %sub = sub nsw i32 %6, %7, !dbg !43
  store i32 %sub, i32* %diff, align 4, !dbg !40
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 3, i32* %i, align 4, !dbg !46
  store i32 328361420, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %8 = load i32, i32* %i, align 4, !dbg !47
  %9 = load i32, i32* %argc.addr, align 4, !dbg !49
  %cmp3 = icmp slt i32 %8, %9, !dbg !50
  %10 = select i1 %cmp3, i32 2083284540, i32 1015671373
  store i32 %10, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !51, metadata !DIExpression()), !dbg !53
  %11 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %12 = load i32, i32* %i, align 4, !dbg !55
  %idxprom = sext i32 %12 to i64, !dbg !54
  %arrayidx4 = getelementptr inbounds i8*, i8** %11, i64 %idxprom, !dbg !54
  %13 = load i8*, i8** %arrayidx4, align 8, !dbg !54
  %call5 = call i32 @atoi(i8* %13), !dbg !56
  store i32 %call5, i32* %value, align 4, !dbg !53
  call void @llvm.dbg.declare(metadata i32* %new_diff, metadata !57, metadata !DIExpression()), !dbg !58
  %14 = load i32, i32* %value, align 4, !dbg !59
  %15 = load i32, i32* %prev2, align 4, !dbg !60
  %sub6 = sub nsw i32 %14, %15, !dbg !61
  store i32 %sub6, i32* %new_diff, align 4, !dbg !58
  %16 = load i32, i32* %new_diff, align 4, !dbg !62
  %17 = load i32, i32* %diff, align 4, !dbg !64
  %cmp7 = icmp eq i32 %16, %17, !dbg !65
  %18 = select i1 %cmp7, i32 -1223339365, i32 628034221
  store i32 %18, i32* %switchVar
  br label %loopEnd

if.then8:                                         ; preds = %loopEntry
  %19 = load i32, i32* %current_len, align 4, !dbg !66
  %inc = add nsw i32 %19, 1, !dbg !66
  store i32 %inc, i32* %current_len, align 4, !dbg !66
  store i32 562787770, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %20 = load i32, i32* %current_len, align 4, !dbg !68
  %21 = load i32, i32* %max_len, align 4, !dbg !71
  %cmp9 = icmp sgt i32 %20, %21, !dbg !72
  %22 = select i1 %cmp9, i32 688406136, i32 -67921922
  store i32 %22, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %23 = load i32, i32* %current_len, align 4, !dbg !73
  store i32 %23, i32* %max_len, align 4, !dbg !75
  store i32 -67921922, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 2, i32* %current_len, align 4, !dbg !76
  %24 = load i32, i32* %new_diff, align 4, !dbg !77
  store i32 %24, i32* %diff, align 4, !dbg !78
  store i32 562787770, i32* %switchVar
  br label %loopEnd

if.end12:                                         ; preds = %loopEntry
  %25 = load i32, i32* %prev2, align 4, !dbg !79
  store i32 %25, i32* %prev1, align 4, !dbg !80
  %26 = load i32, i32* %value, align 4, !dbg !81
  store i32 %26, i32* %prev2, align 4, !dbg !82
  store i32 -1509509076, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %27 = load i32, i32* %i, align 4, !dbg !83
  %inc13 = add nsw i32 %27, 1, !dbg !83
  store i32 %inc13, i32* %i, align 4, !dbg !83
  store i32 328361420, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %28 = load i32, i32* %current_len, align 4, !dbg !84
  %29 = load i32, i32* %max_len, align 4, !dbg !86
  %cmp14 = icmp sgt i32 %28, %29, !dbg !87
  %30 = select i1 %cmp14, i32 1092279558, i32 -198327229
  store i32 %30, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %31 = load i32, i32* %current_len, align 4, !dbg !88
  store i32 %31, i32* %max_len, align 4, !dbg !90
  store i32 -198327229, i32* %switchVar
  br label %loopEnd

if.end16:                                         ; preds = %loopEntry
  %32 = load i32, i32* %max_len, align 4, !dbg !91
  store i32 %32, i32* @result, align 4, !dbg !92
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  store i32 0, i32* %retval, align 4, !dbg !94
  store i32 59269743, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %33 = load i32, i32* %retval, align 4, !dbg !95
  ret i32 %33, !dbg !95

loopEnd:                                          ; preds = %if.end16, %if.then15, %for.end, %for.inc, %if.end12, %if.end11, %if.then10, %if.else, %if.then8, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!19 = !DILocation(line: 24, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 24, type: !15)
!21 = !DILocation(line: 24, column: 26, scope: !12)
!22 = !DILocation(line: 25, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!24 = !DILocation(line: 25, column: 14, scope: !23)
!25 = !DILocation(line: 26, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 25, column: 20)
!27 = !DILocalVariable(name: "max_len", scope: !12, file: !6, line: 29, type: !7)
!28 = !DILocation(line: 29, column: 9, scope: !12)
!29 = !DILocalVariable(name: "current_len", scope: !12, file: !6, line: 30, type: !7)
!30 = !DILocation(line: 30, column: 9, scope: !12)
!31 = !DILocalVariable(name: "prev1", scope: !12, file: !6, line: 32, type: !7)
!32 = !DILocation(line: 32, column: 9, scope: !12)
!33 = !DILocation(line: 32, column: 22, scope: !12)
!34 = !DILocation(line: 32, column: 17, scope: !12)
!35 = !DILocalVariable(name: "prev2", scope: !12, file: !6, line: 33, type: !7)
!36 = !DILocation(line: 33, column: 9, scope: !12)
!37 = !DILocation(line: 33, column: 22, scope: !12)
!38 = !DILocation(line: 33, column: 17, scope: !12)
!39 = !DILocalVariable(name: "diff", scope: !12, file: !6, line: 34, type: !7)
!40 = !DILocation(line: 34, column: 9, scope: !12)
!41 = !DILocation(line: 34, column: 16, scope: !12)
!42 = !DILocation(line: 34, column: 24, scope: !12)
!43 = !DILocation(line: 34, column: 22, scope: !12)
!44 = !DILocalVariable(name: "i", scope: !45, file: !6, line: 36, type: !7)
!45 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!46 = !DILocation(line: 36, column: 14, scope: !45)
!47 = !DILocation(line: 36, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !6, line: 36, column: 5)
!49 = !DILocation(line: 36, column: 25, scope: !48)
!50 = !DILocation(line: 36, column: 23, scope: !48)
!51 = !DILocalVariable(name: "value", scope: !52, file: !6, line: 37, type: !7)
!52 = distinct !DILexicalBlock(scope: !48, file: !6, line: 36, column: 36)
!53 = !DILocation(line: 37, column: 13, scope: !52)
!54 = !DILocation(line: 37, column: 26, scope: !52)
!55 = !DILocation(line: 37, column: 31, scope: !52)
!56 = !DILocation(line: 37, column: 21, scope: !52)
!57 = !DILocalVariable(name: "new_diff", scope: !52, file: !6, line: 38, type: !7)
!58 = !DILocation(line: 38, column: 13, scope: !52)
!59 = !DILocation(line: 38, column: 24, scope: !52)
!60 = !DILocation(line: 38, column: 32, scope: !52)
!61 = !DILocation(line: 38, column: 30, scope: !52)
!62 = !DILocation(line: 40, column: 13, scope: !63)
!63 = distinct !DILexicalBlock(scope: !52, file: !6, line: 40, column: 13)
!64 = !DILocation(line: 40, column: 25, scope: !63)
!65 = !DILocation(line: 40, column: 22, scope: !63)
!66 = !DILocation(line: 41, column: 24, scope: !67)
!67 = distinct !DILexicalBlock(scope: !63, file: !6, line: 40, column: 31)
!68 = !DILocation(line: 43, column: 17, scope: !69)
!69 = distinct !DILexicalBlock(scope: !70, file: !6, line: 43, column: 17)
!70 = distinct !DILexicalBlock(scope: !63, file: !6, line: 42, column: 16)
!71 = !DILocation(line: 43, column: 31, scope: !69)
!72 = !DILocation(line: 43, column: 29, scope: !69)
!73 = !DILocation(line: 44, column: 27, scope: !74)
!74 = distinct !DILexicalBlock(scope: !69, file: !6, line: 43, column: 40)
!75 = !DILocation(line: 44, column: 25, scope: !74)
!76 = !DILocation(line: 46, column: 25, scope: !70)
!77 = !DILocation(line: 47, column: 20, scope: !70)
!78 = !DILocation(line: 47, column: 18, scope: !70)
!79 = !DILocation(line: 50, column: 17, scope: !52)
!80 = !DILocation(line: 50, column: 15, scope: !52)
!81 = !DILocation(line: 51, column: 17, scope: !52)
!82 = !DILocation(line: 51, column: 15, scope: !52)
!83 = !DILocation(line: 36, column: 31, scope: !48)
!84 = !DILocation(line: 54, column: 9, scope: !85)
!85 = distinct !DILexicalBlock(scope: !12, file: !6, line: 54, column: 9)
!86 = !DILocation(line: 54, column: 23, scope: !85)
!87 = !DILocation(line: 54, column: 21, scope: !85)
!88 = !DILocation(line: 55, column: 19, scope: !89)
!89 = distinct !DILexicalBlock(scope: !85, file: !6, line: 54, column: 32)
!90 = !DILocation(line: 55, column: 17, scope: !89)
!91 = !DILocation(line: 58, column: 14, scope: !12)
!92 = !DILocation(line: 58, column: 12, scope: !12)
!93 = !DILocation(line: 60, column: 5, scope: !12)
!94 = !DILocation(line: 62, column: 5, scope: !12)
!95 = !DILocation(line: 63, column: 1, scope: !12)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c"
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
  %min_val = alloca i32, align 4
  %max_val = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %diff = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -694662776, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar13 = load i32, i32* %switchVar
  switch i32 %switchVar13, label %switchDefault [
    i32 -694662776, label %first
    i32 609460649, label %if.then
    i32 923980361, label %if.end
    i32 1197087977, label %for.cond
    i32 2063638369, label %for.body
    i32 -52696618, label %if.then7
    i32 -1418612783, label %if.end8
    i32 -1259711942, label %if.then10
    i32 2099275722, label %if.end11
    i32 334319707, label %for.inc
    i32 -1002171498, label %for.end
    i32 -1732326738, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 609460649, i32 923980361
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1732326738, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min_val, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !29
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %3), !dbg !30
  store i32 %call, i32* %min_val, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %max_val, metadata !31, metadata !DIExpression()), !dbg !32
  %4 = load i8**, i8*** %argv.addr, align 8, !dbg !33
  %arrayidx1 = getelementptr inbounds i8*, i8** %4, i64 1, !dbg !33
  %5 = load i8*, i8** %arrayidx1, align 8, !dbg !33
  %call2 = call i32 @atoi(i8* %5), !dbg !34
  store i32 %call2, i32* %max_val, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  store i32 1197087977, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %6 = load i32, i32* %i, align 4, !dbg !38
  %7 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp3 = icmp slt i32 %6, %7, !dbg !41
  %8 = select i1 %cmp3, i32 2063638369, i32 -1002171498
  store i32 %8, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !42, metadata !DIExpression()), !dbg !44
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %10 = load i32, i32* %i, align 4, !dbg !46
  %idxprom = sext i32 %10 to i64, !dbg !45
  %arrayidx4 = getelementptr inbounds i8*, i8** %9, i64 %idxprom, !dbg !45
  %11 = load i8*, i8** %arrayidx4, align 8, !dbg !45
  %call5 = call i32 @atoi(i8* %11), !dbg !47
  store i32 %call5, i32* %value, align 4, !dbg !44
  %12 = load i32, i32* %value, align 4, !dbg !48
  %13 = load i32, i32* %min_val, align 4, !dbg !50
  %cmp6 = icmp slt i32 %12, %13, !dbg !51
  %14 = select i1 %cmp6, i32 -52696618, i32 -1418612783
  store i32 %14, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %15 = load i32, i32* %value, align 4, !dbg !52
  store i32 %15, i32* %min_val, align 4, !dbg !54
  store i32 -1418612783, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  %16 = load i32, i32* %value, align 4, !dbg !55
  %17 = load i32, i32* %max_val, align 4, !dbg !57
  %cmp9 = icmp sgt i32 %16, %17, !dbg !58
  %18 = select i1 %cmp9, i32 -1259711942, i32 2099275722
  store i32 %18, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %19 = load i32, i32* %value, align 4, !dbg !59
  store i32 %19, i32* %max_val, align 4, !dbg !61
  store i32 2099275722, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 334319707, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %20 = load i32, i32* %i, align 4, !dbg !62
  %inc = add nsw i32 %20, 1, !dbg !62
  store i32 %inc, i32* %i, align 4, !dbg !62
  store i32 1197087977, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !63, metadata !DIExpression()), !dbg !64
  %21 = load i32, i32* %max_val, align 4, !dbg !65
  %22 = load i32, i32* %min_val, align 4, !dbg !66
  %sub = sub nsw i32 %21, %22, !dbg !67
  store i32 %sub, i32* %diff, align 4, !dbg !64
  %23 = load i32, i32* %diff, align 4, !dbg !68
  store i32 %23, i32* @result, align 4, !dbg !69
  %call12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !70
  store i32 0, i32* %retval, align 4, !dbg !71
  store i32 -1732326738, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %24 = load i32, i32* %retval, align 4, !dbg !72
  ret i32 %24, !dbg !72

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end11, %if.then10, %if.end8, %if.then7, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/max_difference.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/max_difference.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "min_val", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocation(line: 30, column: 24, scope: !12)
!30 = !DILocation(line: 30, column: 19, scope: !12)
!31 = !DILocalVariable(name: "max_val", scope: !12, file: !6, line: 31, type: !7)
!32 = !DILocation(line: 31, column: 9, scope: !12)
!33 = !DILocation(line: 31, column: 24, scope: !12)
!34 = !DILocation(line: 31, column: 19, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 33, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!37 = !DILocation(line: 33, column: 14, scope: !36)
!38 = !DILocation(line: 33, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 33, column: 5)
!40 = !DILocation(line: 33, column: 25, scope: !39)
!41 = !DILocation(line: 33, column: 23, scope: !39)
!42 = !DILocalVariable(name: "value", scope: !43, file: !6, line: 34, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 33, column: 36)
!44 = !DILocation(line: 34, column: 13, scope: !43)
!45 = !DILocation(line: 34, column: 26, scope: !43)
!46 = !DILocation(line: 34, column: 31, scope: !43)
!47 = !DILocation(line: 34, column: 21, scope: !43)
!48 = !DILocation(line: 35, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 35, column: 13)
!50 = !DILocation(line: 35, column: 21, scope: !49)
!51 = !DILocation(line: 35, column: 19, scope: !49)
!52 = !DILocation(line: 36, column: 23, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 35, column: 30)
!54 = !DILocation(line: 36, column: 21, scope: !53)
!55 = !DILocation(line: 38, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !43, file: !6, line: 38, column: 13)
!57 = !DILocation(line: 38, column: 21, scope: !56)
!58 = !DILocation(line: 38, column: 19, scope: !56)
!59 = !DILocation(line: 39, column: 23, scope: !60)
!60 = distinct !DILexicalBlock(scope: !56, file: !6, line: 38, column: 30)
!61 = !DILocation(line: 39, column: 21, scope: !60)
!62 = !DILocation(line: 33, column: 31, scope: !39)
!63 = !DILocalVariable(name: "diff", scope: !12, file: !6, line: 43, type: !7)
!64 = !DILocation(line: 43, column: 9, scope: !12)
!65 = !DILocation(line: 43, column: 16, scope: !12)
!66 = !DILocation(line: 43, column: 26, scope: !12)
!67 = !DILocation(line: 43, column: 24, scope: !12)
!68 = !DILocation(line: 45, column: 14, scope: !12)
!69 = !DILocation(line: 45, column: 12, scope: !12)
!70 = !DILocation(line: 47, column: 5, scope: !12)
!71 = !DILocation(line: 49, column: 5, scope: !12)
!72 = !DILocation(line: 50, column: 1, scope: !12)

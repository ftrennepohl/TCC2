; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c"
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
  %current_min = alloca i32, align 4
  %global_min = alloca i32, align 4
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
  store i32 -708627660, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar12 = load i32, i32* %switchVar
  switch i32 %switchVar12, label %switchDefault [
    i32 -708627660, label %first
    i32 487155205, label %if.then
    i32 -106810856, label %if.end
    i32 1343155837, label %for.cond
    i32 -1819444580, label %for.body
    i32 -2070925416, label %if.then5
    i32 -2081089425, label %if.else
    i32 1634431061, label %if.end7
    i32 -634172943, label %if.then9
    i32 -2023664190, label %if.end10
    i32 1918256383, label %for.inc
    i32 -1371507603, label %for.end
    i32 -2068395058, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 487155205, i32 -106810856
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -2068395058, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %current_min, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !29
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %3), !dbg !30
  store i32 %call, i32* %current_min, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %global_min, metadata !31, metadata !DIExpression()), !dbg !32
  %4 = load i32, i32* %current_min, align 4, !dbg !33
  store i32 %4, i32* %global_min, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
  store i32 1343155837, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %5 = load i32, i32* %i, align 4, !dbg !37
  %6 = load i32, i32* %argc.addr, align 4, !dbg !39
  %cmp1 = icmp slt i32 %5, %6, !dbg !40
  %7 = select i1 %cmp1, i32 -1819444580, i32 -1371507603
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
  %11 = load i32, i32* %current_min, align 4, !dbg !47
  %12 = load i32, i32* %value, align 4, !dbg !49
  %add = add nsw i32 %11, %12, !dbg !50
  %13 = load i32, i32* %value, align 4, !dbg !51
  %cmp4 = icmp slt i32 %add, %13, !dbg !52
  %14 = select i1 %cmp4, i32 -2070925416, i32 -2081089425
  store i32 %14, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %15 = load i32, i32* %current_min, align 4, !dbg !53
  %16 = load i32, i32* %value, align 4, !dbg !55
  %add6 = add nsw i32 %15, %16, !dbg !56
  store i32 %add6, i32* %current_min, align 4, !dbg !57
  store i32 1634431061, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %17 = load i32, i32* %value, align 4, !dbg !58
  store i32 %17, i32* %current_min, align 4, !dbg !60
  store i32 1634431061, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  %18 = load i32, i32* %current_min, align 4, !dbg !61
  %19 = load i32, i32* %global_min, align 4, !dbg !63
  %cmp8 = icmp slt i32 %18, %19, !dbg !64
  %20 = select i1 %cmp8, i32 -634172943, i32 -2023664190
  store i32 %20, i32* %switchVar
  br label %loopEnd

if.then9:                                         ; preds = %loopEntry
  %21 = load i32, i32* %current_min, align 4, !dbg !65
  store i32 %21, i32* %global_min, align 4, !dbg !67
  store i32 -2023664190, i32* %switchVar
  br label %loopEnd

if.end10:                                         ; preds = %loopEntry
  store i32 1918256383, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %22 = load i32, i32* %i, align 4, !dbg !68
  %inc = add nsw i32 %22, 1, !dbg !68
  store i32 %inc, i32* %i, align 4, !dbg !68
  store i32 1343155837, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %23 = load i32, i32* %global_min, align 4, !dbg !69
  store i32 %23, i32* @result, align 4, !dbg !70
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !71
  store i32 0, i32* %retval, align 4, !dbg !72
  store i32 -2068395058, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %24 = load i32, i32* %retval, align 4, !dbg !73
  ret i32 %24, !dbg !73

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end10, %if.then9, %if.end7, %if.else, %if.then5, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "current_min", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocation(line: 30, column: 28, scope: !12)
!30 = !DILocation(line: 30, column: 23, scope: !12)
!31 = !DILocalVariable(name: "global_min", scope: !12, file: !6, line: 31, type: !7)
!32 = !DILocation(line: 31, column: 9, scope: !12)
!33 = !DILocation(line: 31, column: 22, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 33, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!36 = !DILocation(line: 33, column: 14, scope: !35)
!37 = !DILocation(line: 33, column: 21, scope: !38)
!38 = distinct !DILexicalBlock(scope: !35, file: !6, line: 33, column: 5)
!39 = !DILocation(line: 33, column: 25, scope: !38)
!40 = !DILocation(line: 33, column: 23, scope: !38)
!41 = !DILocalVariable(name: "value", scope: !42, file: !6, line: 34, type: !7)
!42 = distinct !DILexicalBlock(scope: !38, file: !6, line: 33, column: 36)
!43 = !DILocation(line: 34, column: 13, scope: !42)
!44 = !DILocation(line: 34, column: 26, scope: !42)
!45 = !DILocation(line: 34, column: 31, scope: !42)
!46 = !DILocation(line: 34, column: 21, scope: !42)
!47 = !DILocation(line: 35, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !42, file: !6, line: 35, column: 13)
!49 = !DILocation(line: 35, column: 27, scope: !48)
!50 = !DILocation(line: 35, column: 25, scope: !48)
!51 = !DILocation(line: 35, column: 35, scope: !48)
!52 = !DILocation(line: 35, column: 33, scope: !48)
!53 = !DILocation(line: 36, column: 27, scope: !54)
!54 = distinct !DILexicalBlock(scope: !48, file: !6, line: 35, column: 42)
!55 = !DILocation(line: 36, column: 41, scope: !54)
!56 = !DILocation(line: 36, column: 39, scope: !54)
!57 = !DILocation(line: 36, column: 25, scope: !54)
!58 = !DILocation(line: 38, column: 27, scope: !59)
!59 = distinct !DILexicalBlock(scope: !48, file: !6, line: 37, column: 16)
!60 = !DILocation(line: 38, column: 25, scope: !59)
!61 = !DILocation(line: 40, column: 13, scope: !62)
!62 = distinct !DILexicalBlock(scope: !42, file: !6, line: 40, column: 13)
!63 = !DILocation(line: 40, column: 27, scope: !62)
!64 = !DILocation(line: 40, column: 25, scope: !62)
!65 = !DILocation(line: 41, column: 26, scope: !66)
!66 = distinct !DILexicalBlock(scope: !62, file: !6, line: 40, column: 39)
!67 = !DILocation(line: 41, column: 24, scope: !66)
!68 = !DILocation(line: 33, column: 31, scope: !38)
!69 = !DILocation(line: 46, column: 14, scope: !12)
!70 = !DILocation(line: 46, column: 12, scope: !12)
!71 = !DILocation(line: 48, column: 5, scope: !12)
!72 = !DILocation(line: 50, column: 5, scope: !12)
!73 = !DILocation(line: 51, column: 1, scope: !12)

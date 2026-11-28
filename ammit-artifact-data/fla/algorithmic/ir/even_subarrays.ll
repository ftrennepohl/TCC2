; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c"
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
  %n = alloca i32, align 4
  %total = alloca i32, align 4
  %length = alloca i32, align 4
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
  store i32 1447281827, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 1447281827, label %first
    i32 -1878802509, label %if.then
    i32 -904589617, label %if.end
    i32 -914477772, label %for.cond
    i32 2049681201, label %for.body
    i32 -1948069127, label %if.then3
    i32 635269549, label %if.else
    i32 621918016, label %if.end4
    i32 -1602915672, label %for.inc
    i32 -1707319460, label %for.end
    i32 -1040413175, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -1878802509, i32 -904589617
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1040413175, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* %argc.addr, align 4, !dbg !29
  %sub = sub nsw i32 %2, 1, !dbg !30
  store i32 %sub, i32* %n, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %total, metadata !31, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %total, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %length, metadata !33, metadata !DIExpression()), !dbg !34
  store i32 0, i32* %length, align 4, !dbg !34
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 1, i32* %i, align 4, !dbg !37
  store i32 -914477772, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %3 = load i32, i32* %i, align 4, !dbg !38
  %4 = load i32, i32* %n, align 4, !dbg !40
  %cmp1 = icmp sle i32 %3, %4, !dbg !41
  %5 = select i1 %cmp1, i32 2049681201, i32 -1707319460
  store i32 %5, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !42, metadata !DIExpression()), !dbg !44
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %7 = load i32, i32* %i, align 4, !dbg !46
  %idxprom = sext i32 %7 to i64, !dbg !45
  %arrayidx = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !45
  %8 = load i8*, i8** %arrayidx, align 8, !dbg !45
  %call = call i32 @atoi(i8* %8), !dbg !47
  store i32 %call, i32* %value, align 4, !dbg !44
  %9 = load i32, i32* %value, align 4, !dbg !48
  %and = and i32 %9, 1, !dbg !50
  %cmp2 = icmp eq i32 %and, 0, !dbg !51
  %10 = select i1 %cmp2, i32 -1948069127, i32 635269549
  store i32 %10, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %11 = load i32, i32* %length, align 4, !dbg !52
  %inc = add nsw i32 %11, 1, !dbg !52
  store i32 %inc, i32* %length, align 4, !dbg !52
  %12 = load i32, i32* %length, align 4, !dbg !54
  %13 = load i32, i32* %total, align 4, !dbg !55
  %add = add nsw i32 %13, %12, !dbg !55
  store i32 %add, i32* %total, align 4, !dbg !55
  store i32 621918016, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  store i32 0, i32* %length, align 4, !dbg !56
  store i32 621918016, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -1602915672, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %14 = load i32, i32* %i, align 4, !dbg !58
  %inc5 = add nsw i32 %14, 1, !dbg !58
  store i32 %inc5, i32* %i, align 4, !dbg !58
  store i32 -914477772, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %15 = load i32, i32* %total, align 4, !dbg !59
  store i32 %15, i32* @result, align 4, !dbg !60
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !61
  store i32 0, i32* %retval, align 4, !dbg !62
  store i32 -1040413175, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %16 = load i32, i32* %retval, align 4, !dbg !63
  ret i32 %16, !dbg !63

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end4, %if.else, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/even_subarrays.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!27 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocation(line: 31, column: 13, scope: !12)
!30 = !DILocation(line: 31, column: 18, scope: !12)
!31 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 32, type: !7)
!32 = !DILocation(line: 32, column: 9, scope: !12)
!33 = !DILocalVariable(name: "length", scope: !12, file: !6, line: 33, type: !7)
!34 = !DILocation(line: 33, column: 9, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 35, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 35, column: 5)
!37 = !DILocation(line: 35, column: 14, scope: !36)
!38 = !DILocation(line: 35, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 35, column: 5)
!40 = !DILocation(line: 35, column: 26, scope: !39)
!41 = !DILocation(line: 35, column: 23, scope: !39)
!42 = !DILocalVariable(name: "value", scope: !43, file: !6, line: 36, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 35, column: 34)
!44 = !DILocation(line: 36, column: 13, scope: !43)
!45 = !DILocation(line: 36, column: 26, scope: !43)
!46 = !DILocation(line: 36, column: 31, scope: !43)
!47 = !DILocation(line: 36, column: 21, scope: !43)
!48 = !DILocation(line: 37, column: 14, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 37, column: 13)
!50 = !DILocation(line: 37, column: 20, scope: !49)
!51 = !DILocation(line: 37, column: 25, scope: !49)
!52 = !DILocation(line: 39, column: 19, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 37, column: 31)
!54 = !DILocation(line: 40, column: 22, scope: !53)
!55 = !DILocation(line: 40, column: 19, scope: !53)
!56 = !DILocation(line: 43, column: 20, scope: !57)
!57 = distinct !DILexicalBlock(scope: !49, file: !6, line: 41, column: 16)
!58 = !DILocation(line: 35, column: 30, scope: !39)
!59 = !DILocation(line: 48, column: 14, scope: !12)
!60 = !DILocation(line: 48, column: 12, scope: !12)
!61 = !DILocation(line: 50, column: 5, scope: !12)
!62 = !DILocation(line: 52, column: 5, scope: !12)
!63 = !DILocation(line: 53, column: 1, scope: !12)

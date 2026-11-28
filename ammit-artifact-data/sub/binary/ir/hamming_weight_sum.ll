; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %hamming = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %0, 1, !dbg !24
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 0, i32* %sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !34
  %2 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %1, %2, !dbg !37
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !39, metadata !DIExpression()), !dbg !41
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %4 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %4 to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !42
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %5), !dbg !44
  store i32 %call, i32* %value, align 4, !dbg !41
  %6 = load i32, i32* %value, align 4, !dbg !45
  %7 = load i32, i32* %sum, align 4, !dbg !46
  %8 = add i32 %7, -1820708567
  %9 = add i32 %8, %6
  %10 = sub i32 %9, -1820708567
  %add = add nsw i32 %7, %6, !dbg !46
  store i32 %10, i32* %sum, align 4, !dbg !46
  br label %for.inc, !dbg !47

for.inc:                                          ; preds = %for.body
  %11 = load i32, i32* %i, align 4, !dbg !48
  %12 = add i32 %11, -1422989209
  %13 = add i32 %12, 1
  %14 = sub i32 %13, -1422989209
  %inc = add nsw i32 %11, 1, !dbg !48
  store i32 %14, i32* %i, align 4, !dbg !48
  br label %for.cond, !dbg !49, !llvm.loop !50

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %hamming, metadata !52, metadata !DIExpression()), !dbg !53
  %15 = load i32, i32* %sum, align 4, !dbg !54
  %call2 = call i32 @bitcount(i32 %15), !dbg !55
  store i32 %call2, i32* %hamming, align 4, !dbg !53
  %16 = load i32, i32* %hamming, align 4, !dbg !56
  store i32 %16, i32* @result, align 4, !dbg !57
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !58
  store i32 0, i32* %retval, align 4, !dbg !59
  br label %return, !dbg !59

return:                                           ; preds = %for.end, %if.then
  %17 = load i32, i32* %retval, align 4, !dbg !60
  ret i32 %17, !dbg !60
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @bitcount(i32 %n) #0 !dbg !61 {
entry:
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !64, metadata !DIExpression()), !dbg !65
  call void @llvm.dbg.declare(metadata i32* %count, metadata !66, metadata !DIExpression()), !dbg !67
  store i32 0, i32* %count, align 4, !dbg !67
  br label %while.cond, !dbg !68

while.cond:                                       ; preds = %while.body, %entry
  %0 = load i32, i32* %n.addr, align 4, !dbg !69
  %tobool = icmp ne i32 %0, 0, !dbg !68
  br i1 %tobool, label %while.body, label %while.end, !dbg !68

while.body:                                       ; preds = %while.cond
  %1 = load i32, i32* %n.addr, align 4, !dbg !70
  %2 = xor i32 %1, -1
  %3 = xor i32 1, -1
  %4 = xor i32 -1607445383, -1
  %5 = or i32 %2, %3
  %6 = or i32 -1607445383, %4
  %7 = xor i32 %5, -1
  %8 = and i32 %7, %6
  %and = and i32 %1, 1, !dbg !72
  %9 = load i32, i32* %count, align 4, !dbg !73
  %10 = sub i32 %9, -1979759665
  %11 = add i32 %10, %8
  %12 = add i32 %11, -1979759665
  %add = add nsw i32 %9, %8, !dbg !73
  store i32 %12, i32* %count, align 4, !dbg !73
  %13 = load i32, i32* %n.addr, align 4, !dbg !74
  %shr = ashr i32 %13, 1, !dbg !74
  store i32 %shr, i32* %n.addr, align 4, !dbg !74
  br label %while.cond, !dbg !68, !llvm.loop !75

while.end:                                        ; preds = %while.cond
  %14 = load i32, i32* %count, align 4, !dbg !77
  ret i32 %14, !dbg !78
}

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/hamming_weight_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 32, type: !13, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 32, type: !7)
!19 = !DILocation(line: 32, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 32, type: !15)
!21 = !DILocation(line: 32, column: 26, scope: !12)
!22 = !DILocation(line: 33, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 9)
!24 = !DILocation(line: 33, column: 14, scope: !23)
!25 = !DILocation(line: 33, column: 9, scope: !12)
!26 = !DILocation(line: 34, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 33, column: 20)
!28 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 37, type: !7)
!29 = !DILocation(line: 37, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 39, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 39, column: 5)
!32 = !DILocation(line: 39, column: 14, scope: !31)
!33 = !DILocation(line: 39, column: 10, scope: !31)
!34 = !DILocation(line: 39, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 39, column: 5)
!36 = !DILocation(line: 39, column: 25, scope: !35)
!37 = !DILocation(line: 39, column: 23, scope: !35)
!38 = !DILocation(line: 39, column: 5, scope: !31)
!39 = !DILocalVariable(name: "value", scope: !40, file: !6, line: 40, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 39, column: 36)
!41 = !DILocation(line: 40, column: 13, scope: !40)
!42 = !DILocation(line: 40, column: 26, scope: !40)
!43 = !DILocation(line: 40, column: 31, scope: !40)
!44 = !DILocation(line: 40, column: 21, scope: !40)
!45 = !DILocation(line: 41, column: 16, scope: !40)
!46 = !DILocation(line: 41, column: 13, scope: !40)
!47 = !DILocation(line: 42, column: 5, scope: !40)
!48 = !DILocation(line: 39, column: 31, scope: !35)
!49 = !DILocation(line: 39, column: 5, scope: !35)
!50 = distinct !{!50, !38, !51}
!51 = !DILocation(line: 42, column: 5, scope: !31)
!52 = !DILocalVariable(name: "hamming", scope: !12, file: !6, line: 44, type: !7)
!53 = !DILocation(line: 44, column: 9, scope: !12)
!54 = !DILocation(line: 44, column: 28, scope: !12)
!55 = !DILocation(line: 44, column: 19, scope: !12)
!56 = !DILocation(line: 47, column: 14, scope: !12)
!57 = !DILocation(line: 47, column: 12, scope: !12)
!58 = !DILocation(line: 49, column: 5, scope: !12)
!59 = !DILocation(line: 51, column: 5, scope: !12)
!60 = !DILocation(line: 52, column: 1, scope: !12)
!61 = distinct !DISubprogram(name: "bitcount", scope: !6, file: !6, line: 23, type: !62, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!62 = !DISubroutineType(types: !63)
!63 = !{!7, !7}
!64 = !DILocalVariable(name: "n", arg: 1, scope: !61, file: !6, line: 23, type: !7)
!65 = !DILocation(line: 23, column: 25, scope: !61)
!66 = !DILocalVariable(name: "count", scope: !61, file: !6, line: 24, type: !7)
!67 = !DILocation(line: 24, column: 9, scope: !61)
!68 = !DILocation(line: 25, column: 5, scope: !61)
!69 = !DILocation(line: 25, column: 12, scope: !61)
!70 = !DILocation(line: 26, column: 19, scope: !71)
!71 = distinct !DILexicalBlock(scope: !61, file: !6, line: 25, column: 15)
!72 = !DILocation(line: 26, column: 21, scope: !71)
!73 = !DILocation(line: 26, column: 15, scope: !71)
!74 = !DILocation(line: 27, column: 11, scope: !71)
!75 = distinct !{!75, !68, !76}
!76 = !DILocation(line: 28, column: 5, scope: !61)
!77 = !DILocation(line: 29, column: 12, scope: !61)
!78 = !DILocation(line: 29, column: 5, scope: !61)

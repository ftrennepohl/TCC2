; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_sum_is_odd(i32 %n) #0 !dbg !12 {
entry:
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp slt i32 %0, 0, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  %1 = load i32, i32* %n.addr, align 4, !dbg !21
  %2 = sub i32 0, -1738476604
  %3 = sub i32 %2, %1
  %4 = add i32 %3, -1738476604
  %sub = sub nsw i32 0, %1, !dbg !23
  store i32 %4, i32* %n.addr, align 4, !dbg !24
  br label %if.end, !dbg !25

if.end:                                           ; preds = %if.then, %entry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !26, metadata !DIExpression()), !dbg !27
  store i32 0, i32* %sum, align 4, !dbg !27
  br label %while.cond, !dbg !28

while.cond:                                       ; preds = %while.body, %if.end
  %5 = load i32, i32* %n.addr, align 4, !dbg !29
  %cmp1 = icmp sgt i32 %5, 0, !dbg !30
  br i1 %cmp1, label %while.body, label %while.end, !dbg !28

while.body:                                       ; preds = %while.cond
  %6 = load i32, i32* %n.addr, align 4, !dbg !31
  %rem = srem i32 %6, 10, !dbg !33
  %7 = load i32, i32* %sum, align 4, !dbg !34
  %8 = sub i32 0, %7
  %9 = sub i32 0, %rem
  %10 = add i32 %8, %9
  %11 = sub i32 0, %10
  %add = add nsw i32 %7, %rem, !dbg !34
  store i32 %11, i32* %sum, align 4, !dbg !34
  %12 = load i32, i32* %n.addr, align 4, !dbg !35
  %div = sdiv i32 %12, 10, !dbg !35
  store i32 %div, i32* %n.addr, align 4, !dbg !35
  br label %while.cond, !dbg !28, !llvm.loop !36

while.end:                                        ; preds = %while.cond
  %13 = load i32, i32* %sum, align 4, !dbg !38
  %rem2 = srem i32 %13, 2, !dbg !39
  %cmp3 = icmp eq i32 %rem2, 1, !dbg !40
  %conv = zext i1 %cmp3 to i32, !dbg !40
  ret i32 %conv, !dbg !41
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !42 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !48, metadata !DIExpression()), !dbg !49
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !50, metadata !DIExpression()), !dbg !51
  %0 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp = icmp sle i32 %0, 1, !dbg !54
  br i1 %cmp, label %if.then, label %if.end, !dbg !55

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !56
  br label %return, !dbg !56

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !58, metadata !DIExpression()), !dbg !59
  store i32 0, i32* %count, align 4, !dbg !59
  call void @llvm.dbg.declare(metadata i32* %i, metadata !60, metadata !DIExpression()), !dbg !62
  store i32 1, i32* %i, align 4, !dbg !62
  br label %for.cond, !dbg !63

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !64
  %2 = load i32, i32* %argc.addr, align 4, !dbg !66
  %cmp1 = icmp slt i32 %1, %2, !dbg !67
  br i1 %cmp1, label %for.body, label %for.end, !dbg !68

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !69, metadata !DIExpression()), !dbg !71
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !72
  %4 = load i32, i32* %i, align 4, !dbg !73
  %idxprom = sext i32 %4 to i64, !dbg !72
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !72
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !72
  %call = call i32 @atoi(i8* %5), !dbg !74
  store i32 %call, i32* %value, align 4, !dbg !71
  %6 = load i32, i32* %value, align 4, !dbg !75
  %call2 = call i32 @digit_sum_is_odd(i32 %6), !dbg !77
  %tobool = icmp ne i32 %call2, 0, !dbg !77
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !78

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %count, align 4, !dbg !79
  %8 = sub i32 0, 1
  %9 = sub i32 %7, %8
  %inc = add nsw i32 %7, 1, !dbg !79
  store i32 %9, i32* %count, align 4, !dbg !79
  br label %if.end4, !dbg !81

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !82

for.inc:                                          ; preds = %if.end4
  %10 = load i32, i32* %i, align 4, !dbg !83
  %11 = sub i32 %10, 1716883491
  %12 = add i32 %11, 1
  %13 = add i32 %12, 1716883491
  %inc5 = add nsw i32 %10, 1, !dbg !83
  store i32 %13, i32* %i, align 4, !dbg !83
  br label %for.cond, !dbg !84, !llvm.loop !85

for.end:                                          ; preds = %for.cond
  %14 = load i32, i32* %count, align 4, !dbg !87
  store i32 %14, i32* @result, align 4, !dbg !88
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !89
  store i32 0, i32* %retval, align 4, !dbg !90
  br label %return, !dbg !90

return:                                           ; preds = %for.end, %if.then
  %15 = load i32, i32* %retval, align 4, !dbg !91
  ret i32 %15, !dbg !91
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/odd_digit_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_sum_is_odd", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 26, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 23, column: 9, scope: !12)
!21 = !DILocation(line: 24, column: 14, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!23 = !DILocation(line: 24, column: 13, scope: !22)
!24 = !DILocation(line: 24, column: 11, scope: !22)
!25 = !DILocation(line: 25, column: 5, scope: !22)
!26 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 26, type: !7)
!27 = !DILocation(line: 26, column: 9, scope: !12)
!28 = !DILocation(line: 27, column: 5, scope: !12)
!29 = !DILocation(line: 27, column: 12, scope: !12)
!30 = !DILocation(line: 27, column: 14, scope: !12)
!31 = !DILocation(line: 28, column: 16, scope: !32)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 19)
!33 = !DILocation(line: 28, column: 18, scope: !32)
!34 = !DILocation(line: 28, column: 13, scope: !32)
!35 = !DILocation(line: 29, column: 11, scope: !32)
!36 = distinct !{!36, !28, !37}
!37 = !DILocation(line: 30, column: 5, scope: !12)
!38 = !DILocation(line: 31, column: 13, scope: !12)
!39 = !DILocation(line: 31, column: 17, scope: !12)
!40 = !DILocation(line: 31, column: 21, scope: !12)
!41 = !DILocation(line: 31, column: 5, scope: !12)
!42 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !43, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!43 = !DISubroutineType(types: !44)
!44 = !{!7, !7, !45}
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!47 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!48 = !DILocalVariable(name: "argc", arg: 1, scope: !42, file: !6, line: 34, type: !7)
!49 = !DILocation(line: 34, column: 14, scope: !42)
!50 = !DILocalVariable(name: "argv", arg: 2, scope: !42, file: !6, line: 34, type: !45)
!51 = !DILocation(line: 34, column: 26, scope: !42)
!52 = !DILocation(line: 35, column: 9, scope: !53)
!53 = distinct !DILexicalBlock(scope: !42, file: !6, line: 35, column: 9)
!54 = !DILocation(line: 35, column: 14, scope: !53)
!55 = !DILocation(line: 35, column: 9, scope: !42)
!56 = !DILocation(line: 36, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !53, file: !6, line: 35, column: 20)
!58 = !DILocalVariable(name: "count", scope: !42, file: !6, line: 39, type: !7)
!59 = !DILocation(line: 39, column: 9, scope: !42)
!60 = !DILocalVariable(name: "i", scope: !61, file: !6, line: 41, type: !7)
!61 = distinct !DILexicalBlock(scope: !42, file: !6, line: 41, column: 5)
!62 = !DILocation(line: 41, column: 14, scope: !61)
!63 = !DILocation(line: 41, column: 10, scope: !61)
!64 = !DILocation(line: 41, column: 21, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !6, line: 41, column: 5)
!66 = !DILocation(line: 41, column: 25, scope: !65)
!67 = !DILocation(line: 41, column: 23, scope: !65)
!68 = !DILocation(line: 41, column: 5, scope: !61)
!69 = !DILocalVariable(name: "value", scope: !70, file: !6, line: 42, type: !7)
!70 = distinct !DILexicalBlock(scope: !65, file: !6, line: 41, column: 36)
!71 = !DILocation(line: 42, column: 13, scope: !70)
!72 = !DILocation(line: 42, column: 26, scope: !70)
!73 = !DILocation(line: 42, column: 31, scope: !70)
!74 = !DILocation(line: 42, column: 21, scope: !70)
!75 = !DILocation(line: 43, column: 30, scope: !76)
!76 = distinct !DILexicalBlock(scope: !70, file: !6, line: 43, column: 13)
!77 = !DILocation(line: 43, column: 13, scope: !76)
!78 = !DILocation(line: 43, column: 13, scope: !70)
!79 = !DILocation(line: 44, column: 18, scope: !80)
!80 = distinct !DILexicalBlock(scope: !76, file: !6, line: 43, column: 38)
!81 = !DILocation(line: 45, column: 9, scope: !80)
!82 = !DILocation(line: 46, column: 5, scope: !70)
!83 = !DILocation(line: 41, column: 31, scope: !65)
!84 = !DILocation(line: 41, column: 5, scope: !65)
!85 = distinct !{!85, !68, !86}
!86 = !DILocation(line: 46, column: 5, scope: !61)
!87 = !DILocation(line: 49, column: 14, scope: !42)
!88 = !DILocation(line: 49, column: 12, scope: !42)
!89 = !DILocation(line: 51, column: 5, scope: !42)
!90 = !DILocation(line: 53, column: 5, scope: !42)
!91 = !DILocation(line: 54, column: 1, scope: !42)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c"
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
  %n = alloca i32, align 4
  %total = alloca i32, align 4
  %i = alloca i32, align 4
  %current_max = alloca i32, align 4
  %current_min = alloca i32, align 4
  %j = alloca i32, align 4
  %value = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %n, metadata !28, metadata !DIExpression()), !dbg !29
  %1 = load i32, i32* %argc.addr, align 4, !dbg !30
  %2 = add i32 %1, -1909404320
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -1909404320
  %sub = sub nsw i32 %1, 1, !dbg !31
  store i32 %4, i32* %n, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %total, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %total, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  store i32 1, i32* %i, align 4, !dbg !36
  br label %for.cond, !dbg !37

for.cond:                                         ; preds = %for.inc22, %if.end
  %5 = load i32, i32* %i, align 4, !dbg !38
  %6 = load i32, i32* %n, align 4, !dbg !40
  %cmp1 = icmp sle i32 %5, %6, !dbg !41
  br i1 %cmp1, label %for.body, label %for.end24, !dbg !42

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %current_max, metadata !43, metadata !DIExpression()), !dbg !45
  %7 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %8 = load i32, i32* %i, align 4, !dbg !47
  %idxprom = sext i32 %8 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i8*, i8** %7, i64 %idxprom, !dbg !46
  %9 = load i8*, i8** %arrayidx, align 8, !dbg !46
  %call = call i32 @atoi(i8* %9), !dbg !48
  store i32 %call, i32* %current_max, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %current_min, metadata !49, metadata !DIExpression()), !dbg !50
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %11 = load i32, i32* %i, align 4, !dbg !52
  %idxprom2 = sext i32 %11 to i64, !dbg !51
  %arrayidx3 = getelementptr inbounds i8*, i8** %10, i64 %idxprom2, !dbg !51
  %12 = load i8*, i8** %arrayidx3, align 8, !dbg !51
  %call4 = call i32 @atoi(i8* %12), !dbg !53
  store i32 %call4, i32* %current_min, align 4, !dbg !50
  call void @llvm.dbg.declare(metadata i32* %j, metadata !54, metadata !DIExpression()), !dbg !56
  %13 = load i32, i32* %i, align 4, !dbg !57
  store i32 %13, i32* %j, align 4, !dbg !56
  br label %for.cond5, !dbg !58

for.cond5:                                        ; preds = %for.inc, %for.body
  %14 = load i32, i32* %j, align 4, !dbg !59
  %15 = load i32, i32* %n, align 4, !dbg !61
  %cmp6 = icmp sle i32 %14, %15, !dbg !62
  br i1 %cmp6, label %for.body7, label %for.end, !dbg !63

for.body7:                                        ; preds = %for.cond5
  call void @llvm.dbg.declare(metadata i32* %value, metadata !64, metadata !DIExpression()), !dbg !66
  %16 = load i8**, i8*** %argv.addr, align 8, !dbg !67
  %17 = load i32, i32* %j, align 4, !dbg !68
  %idxprom8 = sext i32 %17 to i64, !dbg !67
  %arrayidx9 = getelementptr inbounds i8*, i8** %16, i64 %idxprom8, !dbg !67
  %18 = load i8*, i8** %arrayidx9, align 8, !dbg !67
  %call10 = call i32 @atoi(i8* %18), !dbg !69
  store i32 %call10, i32* %value, align 4, !dbg !66
  %19 = load i32, i32* %value, align 4, !dbg !70
  %20 = load i32, i32* %current_max, align 4, !dbg !72
  %cmp11 = icmp sgt i32 %19, %20, !dbg !73
  br i1 %cmp11, label %if.then12, label %if.end13, !dbg !74

if.then12:                                        ; preds = %for.body7
  %21 = load i32, i32* %value, align 4, !dbg !75
  store i32 %21, i32* %current_max, align 4, !dbg !77
  br label %if.end13, !dbg !78

if.end13:                                         ; preds = %if.then12, %for.body7
  %22 = load i32, i32* %value, align 4, !dbg !79
  %23 = load i32, i32* %current_min, align 4, !dbg !81
  %cmp14 = icmp slt i32 %22, %23, !dbg !82
  br i1 %cmp14, label %if.then15, label %if.end16, !dbg !83

if.then15:                                        ; preds = %if.end13
  %24 = load i32, i32* %value, align 4, !dbg !84
  store i32 %24, i32* %current_min, align 4, !dbg !86
  br label %if.end16, !dbg !87

if.end16:                                         ; preds = %if.then15, %if.end13
  %25 = load i32, i32* %current_max, align 4, !dbg !88
  %26 = load i32, i32* %current_min, align 4, !dbg !90
  %27 = add i32 %25, 552225146
  %28 = sub i32 %27, %26
  %29 = sub i32 %28, 552225146
  %sub17 = sub nsw i32 %25, %26, !dbg !91
  %cmp18 = icmp sle i32 %29, 5, !dbg !92
  br i1 %cmp18, label %if.then19, label %if.end20, !dbg !93

if.then19:                                        ; preds = %if.end16
  %30 = load i32, i32* %total, align 4, !dbg !94
  %31 = sub i32 0, %30
  %32 = sub i32 0, 1
  %33 = add i32 %31, %32
  %34 = sub i32 0, %33
  %inc = add nsw i32 %30, 1, !dbg !94
  store i32 %34, i32* %total, align 4, !dbg !94
  br label %if.end20, !dbg !96

if.end20:                                         ; preds = %if.then19, %if.end16
  br label %for.inc, !dbg !97

for.inc:                                          ; preds = %if.end20
  %35 = load i32, i32* %j, align 4, !dbg !98
  %36 = sub i32 0, 1
  %37 = sub i32 %35, %36
  %inc21 = add nsw i32 %35, 1, !dbg !98
  store i32 %37, i32* %j, align 4, !dbg !98
  br label %for.cond5, !dbg !99, !llvm.loop !100

for.end:                                          ; preds = %for.cond5
  br label %for.inc22, !dbg !102

for.inc22:                                        ; preds = %for.end
  %38 = load i32, i32* %i, align 4, !dbg !103
  %39 = add i32 %38, -1824573864
  %40 = add i32 %39, 1
  %41 = sub i32 %40, -1824573864
  %inc23 = add nsw i32 %38, 1, !dbg !103
  store i32 %41, i32* %i, align 4, !dbg !103
  br label %for.cond, !dbg !104, !llvm.loop !105

for.end24:                                        ; preds = %for.cond
  %42 = load i32, i32* %total, align 4, !dbg !107
  store i32 %42, i32* @result, align 4, !dbg !108
  %call25 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !109
  store i32 0, i32* %retval, align 4, !dbg !110
  br label %return, !dbg !110

return:                                           ; preds = %for.end24, %if.then
  %43 = load i32, i32* %retval, align 4, !dbg !111
  ret i32 %43, !dbg !111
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact")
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
!25 = !DILocation(line: 27, column: 9, scope: !12)
!26 = !DILocation(line: 28, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!28 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocation(line: 31, column: 13, scope: !12)
!31 = !DILocation(line: 31, column: 18, scope: !12)
!32 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 32, type: !7)
!33 = !DILocation(line: 32, column: 9, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 34, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!36 = !DILocation(line: 34, column: 14, scope: !35)
!37 = !DILocation(line: 34, column: 10, scope: !35)
!38 = !DILocation(line: 34, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 34, column: 5)
!40 = !DILocation(line: 34, column: 26, scope: !39)
!41 = !DILocation(line: 34, column: 23, scope: !39)
!42 = !DILocation(line: 34, column: 5, scope: !35)
!43 = !DILocalVariable(name: "current_max", scope: !44, file: !6, line: 35, type: !7)
!44 = distinct !DILexicalBlock(scope: !39, file: !6, line: 34, column: 34)
!45 = !DILocation(line: 35, column: 13, scope: !44)
!46 = !DILocation(line: 35, column: 32, scope: !44)
!47 = !DILocation(line: 35, column: 37, scope: !44)
!48 = !DILocation(line: 35, column: 27, scope: !44)
!49 = !DILocalVariable(name: "current_min", scope: !44, file: !6, line: 36, type: !7)
!50 = !DILocation(line: 36, column: 13, scope: !44)
!51 = !DILocation(line: 36, column: 32, scope: !44)
!52 = !DILocation(line: 36, column: 37, scope: !44)
!53 = !DILocation(line: 36, column: 27, scope: !44)
!54 = !DILocalVariable(name: "j", scope: !55, file: !6, line: 37, type: !7)
!55 = distinct !DILexicalBlock(scope: !44, file: !6, line: 37, column: 9)
!56 = !DILocation(line: 37, column: 18, scope: !55)
!57 = !DILocation(line: 37, column: 22, scope: !55)
!58 = !DILocation(line: 37, column: 14, scope: !55)
!59 = !DILocation(line: 37, column: 25, scope: !60)
!60 = distinct !DILexicalBlock(scope: !55, file: !6, line: 37, column: 9)
!61 = !DILocation(line: 37, column: 30, scope: !60)
!62 = !DILocation(line: 37, column: 27, scope: !60)
!63 = !DILocation(line: 37, column: 9, scope: !55)
!64 = !DILocalVariable(name: "value", scope: !65, file: !6, line: 38, type: !7)
!65 = distinct !DILexicalBlock(scope: !60, file: !6, line: 37, column: 38)
!66 = !DILocation(line: 38, column: 17, scope: !65)
!67 = !DILocation(line: 38, column: 30, scope: !65)
!68 = !DILocation(line: 38, column: 35, scope: !65)
!69 = !DILocation(line: 38, column: 25, scope: !65)
!70 = !DILocation(line: 39, column: 17, scope: !71)
!71 = distinct !DILexicalBlock(scope: !65, file: !6, line: 39, column: 17)
!72 = !DILocation(line: 39, column: 25, scope: !71)
!73 = !DILocation(line: 39, column: 23, scope: !71)
!74 = !DILocation(line: 39, column: 17, scope: !65)
!75 = !DILocation(line: 40, column: 31, scope: !76)
!76 = distinct !DILexicalBlock(scope: !71, file: !6, line: 39, column: 38)
!77 = !DILocation(line: 40, column: 29, scope: !76)
!78 = !DILocation(line: 41, column: 13, scope: !76)
!79 = !DILocation(line: 42, column: 17, scope: !80)
!80 = distinct !DILexicalBlock(scope: !65, file: !6, line: 42, column: 17)
!81 = !DILocation(line: 42, column: 25, scope: !80)
!82 = !DILocation(line: 42, column: 23, scope: !80)
!83 = !DILocation(line: 42, column: 17, scope: !65)
!84 = !DILocation(line: 43, column: 31, scope: !85)
!85 = distinct !DILexicalBlock(scope: !80, file: !6, line: 42, column: 38)
!86 = !DILocation(line: 43, column: 29, scope: !85)
!87 = !DILocation(line: 44, column: 13, scope: !85)
!88 = !DILocation(line: 45, column: 17, scope: !89)
!89 = distinct !DILexicalBlock(scope: !65, file: !6, line: 45, column: 17)
!90 = !DILocation(line: 45, column: 31, scope: !89)
!91 = !DILocation(line: 45, column: 29, scope: !89)
!92 = !DILocation(line: 45, column: 43, scope: !89)
!93 = !DILocation(line: 45, column: 17, scope: !65)
!94 = !DILocation(line: 46, column: 22, scope: !95)
!95 = distinct !DILexicalBlock(scope: !89, file: !6, line: 45, column: 49)
!96 = !DILocation(line: 47, column: 13, scope: !95)
!97 = !DILocation(line: 48, column: 9, scope: !65)
!98 = !DILocation(line: 37, column: 34, scope: !60)
!99 = !DILocation(line: 37, column: 9, scope: !60)
!100 = distinct !{!100, !63, !101}
!101 = !DILocation(line: 48, column: 9, scope: !55)
!102 = !DILocation(line: 49, column: 5, scope: !44)
!103 = !DILocation(line: 34, column: 30, scope: !39)
!104 = !DILocation(line: 34, column: 5, scope: !39)
!105 = distinct !{!105, !42, !106}
!106 = !DILocation(line: 49, column: 5, scope: !35)
!107 = !DILocation(line: 52, column: 14, scope: !12)
!108 = !DILocation(line: 52, column: 12, scope: !12)
!109 = !DILocation(line: 54, column: 5, scope: !12)
!110 = !DILocation(line: 56, column: 5, scope: !12)
!111 = !DILocation(line: 57, column: 1, scope: !12)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp sle i32 %0, 1, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  %1 = load i32, i32* %n.addr, align 4, !dbg !23
  %cmp1 = icmp eq i32 %1, 2, !dbg !25
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !26

if.then2:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !27
  br label %return, !dbg !27

if.end3:                                          ; preds = %if.end
  %2 = load i32, i32* %n.addr, align 4, !dbg !29
  %rem = srem i32 %2, 2, !dbg !31
  %cmp4 = icmp eq i32 %rem, 0, !dbg !32
  br i1 %cmp4, label %if.then5, label %if.end6, !dbg !33

if.then5:                                         ; preds = %if.end3
  store i32 0, i32* %retval, align 4, !dbg !34
  br label %return, !dbg !34

if.end6:                                          ; preds = %if.end3
  call void @llvm.dbg.declare(metadata i32* %i, metadata !36, metadata !DIExpression()), !dbg !38
  store i32 3, i32* %i, align 4, !dbg !38
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %if.end6
  %3 = load i32, i32* %i, align 4, !dbg !40
  %4 = load i32, i32* %i, align 4, !dbg !42
  %mul = mul nsw i32 %3, %4, !dbg !43
  %5 = load i32, i32* %n.addr, align 4, !dbg !44
  %cmp7 = icmp sle i32 %mul, %5, !dbg !45
  br i1 %cmp7, label %for.body, label %for.end, !dbg !46

for.body:                                         ; preds = %for.cond
  %6 = load i32, i32* %n.addr, align 4, !dbg !47
  %7 = load i32, i32* %i, align 4, !dbg !50
  %rem8 = srem i32 %6, %7, !dbg !51
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !52
  br i1 %cmp9, label %if.then10, label %if.end11, !dbg !53

if.then10:                                        ; preds = %for.body
  store i32 0, i32* %retval, align 4, !dbg !54
  br label %return, !dbg !54

if.end11:                                         ; preds = %for.body
  br label %for.inc, !dbg !56

for.inc:                                          ; preds = %if.end11
  %8 = load i32, i32* %i, align 4, !dbg !57
  %9 = add i32 %8, -1805315865
  %10 = add i32 %9, 2
  %11 = sub i32 %10, -1805315865
  %add = add nsw i32 %8, 2, !dbg !57
  store i32 %11, i32* %i, align 4, !dbg !57
  br label %for.cond, !dbg !58, !llvm.loop !59

for.end:                                          ; preds = %for.cond
  store i32 1, i32* %retval, align 4, !dbg !61
  br label %return, !dbg !61

return:                                           ; preds = %for.end, %if.then10, %if.then5, %if.then2, %if.then
  %12 = load i32, i32* %retval, align 4, !dbg !62
  ret i32 %12, !dbg !62
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !63 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %smallest_prime = alloca i32, align 4
  %found = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !69, metadata !DIExpression()), !dbg !70
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !71, metadata !DIExpression()), !dbg !72
  %0 = load i32, i32* %argc.addr, align 4, !dbg !73
  %cmp = icmp sle i32 %0, 1, !dbg !75
  br i1 %cmp, label %if.then, label %if.end, !dbg !76

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !77
  br label %return, !dbg !77

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %smallest_prime, metadata !79, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %smallest_prime, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %found, metadata !81, metadata !DIExpression()), !dbg !82
  store i32 0, i32* %found, align 4, !dbg !82
  call void @llvm.dbg.declare(metadata i32* %i, metadata !83, metadata !DIExpression()), !dbg !85
  store i32 1, i32* %i, align 4, !dbg !85
  br label %for.cond, !dbg !86

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !87
  %2 = load i32, i32* %argc.addr, align 4, !dbg !89
  %cmp1 = icmp slt i32 %1, %2, !dbg !90
  br i1 %cmp1, label %for.body, label %for.end, !dbg !91

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !92, metadata !DIExpression()), !dbg !94
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !95
  %4 = load i32, i32* %i, align 4, !dbg !96
  %idxprom = sext i32 %4 to i64, !dbg !95
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !95
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !95
  %call = call i32 @atoi(i8* %5), !dbg !97
  store i32 %call, i32* %value, align 4, !dbg !94
  %6 = load i32, i32* %value, align 4, !dbg !98
  %call2 = call i32 @is_prime(i32 %6), !dbg !100
  %tobool = icmp ne i32 %call2, 0, !dbg !100
  br i1 %tobool, label %if.then3, label %if.end8, !dbg !101

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %found, align 4, !dbg !102
  %tobool4 = icmp ne i32 %7, 0, !dbg !102
  br i1 %tobool4, label %lor.lhs.false, label %if.then6, !dbg !105

lor.lhs.false:                                    ; preds = %if.then3
  %8 = load i32, i32* %value, align 4, !dbg !106
  %9 = load i32, i32* %smallest_prime, align 4, !dbg !107
  %cmp5 = icmp slt i32 %8, %9, !dbg !108
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !109

if.then6:                                         ; preds = %lor.lhs.false, %if.then3
  %10 = load i32, i32* %value, align 4, !dbg !110
  store i32 %10, i32* %smallest_prime, align 4, !dbg !112
  store i32 1, i32* %found, align 4, !dbg !113
  br label %if.end7, !dbg !114

if.end7:                                          ; preds = %if.then6, %lor.lhs.false
  br label %if.end8, !dbg !115

if.end8:                                          ; preds = %if.end7, %for.body
  br label %for.inc, !dbg !116

for.inc:                                          ; preds = %if.end8
  %11 = load i32, i32* %i, align 4, !dbg !117
  %12 = add i32 %11, -2031035555
  %13 = add i32 %12, 1
  %14 = sub i32 %13, -2031035555
  %inc = add nsw i32 %11, 1, !dbg !117
  store i32 %14, i32* %i, align 4, !dbg !117
  br label %for.cond, !dbg !118, !llvm.loop !119

for.end:                                          ; preds = %for.cond
  %15 = load i32, i32* %found, align 4, !dbg !121
  %tobool9 = icmp ne i32 %15, 0, !dbg !121
  br i1 %tobool9, label %if.then10, label %if.else, !dbg !123

if.then10:                                        ; preds = %for.end
  %16 = load i32, i32* %smallest_prime, align 4, !dbg !124
  store i32 %16, i32* @result, align 4, !dbg !126
  br label %if.end11, !dbg !127

if.else:                                          ; preds = %for.end
  store i32 -1, i32* @result, align 4, !dbg !128
  br label %if.end11

if.end11:                                         ; preds = %if.else, %if.then10
  %call12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !130
  store i32 0, i32* %retval, align 4, !dbg !131
  br label %return, !dbg !131

return:                                           ; preds = %if.end11, %if.then
  %17 = load i32, i32* %retval, align 4, !dbg !132
  ret i32 %17, !dbg !132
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 18, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 23, column: 9, scope: !12)
!21 = !DILocation(line: 24, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 17)
!23 = !DILocation(line: 26, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!25 = !DILocation(line: 26, column: 11, scope: !24)
!26 = !DILocation(line: 26, column: 9, scope: !12)
!27 = !DILocation(line: 27, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !24, file: !6, line: 26, column: 17)
!29 = !DILocation(line: 29, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!31 = !DILocation(line: 29, column: 11, scope: !30)
!32 = !DILocation(line: 29, column: 15, scope: !30)
!33 = !DILocation(line: 29, column: 9, scope: !12)
!34 = !DILocation(line: 30, column: 9, scope: !35)
!35 = distinct !DILexicalBlock(scope: !30, file: !6, line: 29, column: 21)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 32, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 5)
!38 = !DILocation(line: 32, column: 14, scope: !37)
!39 = !DILocation(line: 32, column: 10, scope: !37)
!40 = !DILocation(line: 32, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 32, column: 5)
!42 = !DILocation(line: 32, column: 25, scope: !41)
!43 = !DILocation(line: 32, column: 23, scope: !41)
!44 = !DILocation(line: 32, column: 30, scope: !41)
!45 = !DILocation(line: 32, column: 27, scope: !41)
!46 = !DILocation(line: 32, column: 5, scope: !37)
!47 = !DILocation(line: 33, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !49, file: !6, line: 33, column: 13)
!49 = distinct !DILexicalBlock(scope: !41, file: !6, line: 32, column: 41)
!50 = !DILocation(line: 33, column: 17, scope: !48)
!51 = !DILocation(line: 33, column: 15, scope: !48)
!52 = !DILocation(line: 33, column: 19, scope: !48)
!53 = !DILocation(line: 33, column: 13, scope: !49)
!54 = !DILocation(line: 34, column: 13, scope: !55)
!55 = distinct !DILexicalBlock(scope: !48, file: !6, line: 33, column: 25)
!56 = !DILocation(line: 36, column: 5, scope: !49)
!57 = !DILocation(line: 32, column: 35, scope: !41)
!58 = !DILocation(line: 32, column: 5, scope: !41)
!59 = distinct !{!59, !46, !60}
!60 = !DILocation(line: 36, column: 5, scope: !37)
!61 = !DILocation(line: 37, column: 5, scope: !12)
!62 = !DILocation(line: 38, column: 1, scope: !12)
!63 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 40, type: !64, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!64 = !DISubroutineType(types: !65)
!65 = !{!7, !7, !66}
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!68 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!69 = !DILocalVariable(name: "argc", arg: 1, scope: !63, file: !6, line: 40, type: !7)
!70 = !DILocation(line: 40, column: 14, scope: !63)
!71 = !DILocalVariable(name: "argv", arg: 2, scope: !63, file: !6, line: 40, type: !66)
!72 = !DILocation(line: 40, column: 26, scope: !63)
!73 = !DILocation(line: 41, column: 9, scope: !74)
!74 = distinct !DILexicalBlock(scope: !63, file: !6, line: 41, column: 9)
!75 = !DILocation(line: 41, column: 14, scope: !74)
!76 = !DILocation(line: 41, column: 9, scope: !63)
!77 = !DILocation(line: 42, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !74, file: !6, line: 41, column: 20)
!79 = !DILocalVariable(name: "smallest_prime", scope: !63, file: !6, line: 45, type: !7)
!80 = !DILocation(line: 45, column: 9, scope: !63)
!81 = !DILocalVariable(name: "found", scope: !63, file: !6, line: 46, type: !7)
!82 = !DILocation(line: 46, column: 9, scope: !63)
!83 = !DILocalVariable(name: "i", scope: !84, file: !6, line: 48, type: !7)
!84 = distinct !DILexicalBlock(scope: !63, file: !6, line: 48, column: 5)
!85 = !DILocation(line: 48, column: 14, scope: !84)
!86 = !DILocation(line: 48, column: 10, scope: !84)
!87 = !DILocation(line: 48, column: 21, scope: !88)
!88 = distinct !DILexicalBlock(scope: !84, file: !6, line: 48, column: 5)
!89 = !DILocation(line: 48, column: 25, scope: !88)
!90 = !DILocation(line: 48, column: 23, scope: !88)
!91 = !DILocation(line: 48, column: 5, scope: !84)
!92 = !DILocalVariable(name: "value", scope: !93, file: !6, line: 49, type: !7)
!93 = distinct !DILexicalBlock(scope: !88, file: !6, line: 48, column: 36)
!94 = !DILocation(line: 49, column: 13, scope: !93)
!95 = !DILocation(line: 49, column: 26, scope: !93)
!96 = !DILocation(line: 49, column: 31, scope: !93)
!97 = !DILocation(line: 49, column: 21, scope: !93)
!98 = !DILocation(line: 50, column: 22, scope: !99)
!99 = distinct !DILexicalBlock(scope: !93, file: !6, line: 50, column: 13)
!100 = !DILocation(line: 50, column: 13, scope: !99)
!101 = !DILocation(line: 50, column: 13, scope: !93)
!102 = !DILocation(line: 51, column: 18, scope: !103)
!103 = distinct !DILexicalBlock(scope: !104, file: !6, line: 51, column: 17)
!104 = distinct !DILexicalBlock(scope: !99, file: !6, line: 50, column: 30)
!105 = !DILocation(line: 51, column: 24, scope: !103)
!106 = !DILocation(line: 51, column: 27, scope: !103)
!107 = !DILocation(line: 51, column: 35, scope: !103)
!108 = !DILocation(line: 51, column: 33, scope: !103)
!109 = !DILocation(line: 51, column: 17, scope: !104)
!110 = !DILocation(line: 52, column: 34, scope: !111)
!111 = distinct !DILexicalBlock(scope: !103, file: !6, line: 51, column: 51)
!112 = !DILocation(line: 52, column: 32, scope: !111)
!113 = !DILocation(line: 53, column: 23, scope: !111)
!114 = !DILocation(line: 54, column: 13, scope: !111)
!115 = !DILocation(line: 55, column: 9, scope: !104)
!116 = !DILocation(line: 56, column: 5, scope: !93)
!117 = !DILocation(line: 48, column: 31, scope: !88)
!118 = !DILocation(line: 48, column: 5, scope: !88)
!119 = distinct !{!119, !91, !120}
!120 = !DILocation(line: 56, column: 5, scope: !84)
!121 = !DILocation(line: 58, column: 9, scope: !122)
!122 = distinct !DILexicalBlock(scope: !63, file: !6, line: 58, column: 9)
!123 = !DILocation(line: 58, column: 9, scope: !63)
!124 = !DILocation(line: 59, column: 18, scope: !125)
!125 = distinct !DILexicalBlock(scope: !122, file: !6, line: 58, column: 16)
!126 = !DILocation(line: 59, column: 16, scope: !125)
!127 = !DILocation(line: 60, column: 5, scope: !125)
!128 = !DILocation(line: 61, column: 16, scope: !129)
!129 = distinct !DILexicalBlock(scope: !122, file: !6, line: 60, column: 12)
!130 = !DILocation(line: 64, column: 5, scope: !63)
!131 = !DILocation(line: 66, column: 5, scope: !63)
!132 = !DILocation(line: 67, column: 1, scope: !63)

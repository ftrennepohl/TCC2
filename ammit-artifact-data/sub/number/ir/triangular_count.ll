; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect_square(i64 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i64, align 8
  %i = alloca i64, align 8
  store i64 %n, i64* %n.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %n.addr, metadata !16, metadata !DIExpression()), !dbg !17
  %0 = load i64, i64* %n.addr, align 8, !dbg !18
  %cmp = icmp slt i64 %0, 0, !dbg !20
  br i1 %cmp, label %if.then, label %if.end, !dbg !21

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !22
  br label %return, !dbg !22

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i64* %i, metadata !24, metadata !DIExpression()), !dbg !25
  store i64 0, i64* %i, align 8, !dbg !25
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %if.end5, %if.end
  %1 = load i64, i64* %i, align 8, !dbg !27
  %2 = load i64, i64* %i, align 8, !dbg !28
  %mul = mul nsw i64 %1, %2, !dbg !29
  %3 = load i64, i64* %n.addr, align 8, !dbg !30
  %cmp1 = icmp sle i64 %mul, %3, !dbg !31
  br i1 %cmp1, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %4 = load i64, i64* %i, align 8, !dbg !32
  %5 = load i64, i64* %i, align 8, !dbg !35
  %mul2 = mul nsw i64 %4, %5, !dbg !36
  %6 = load i64, i64* %n.addr, align 8, !dbg !37
  %cmp3 = icmp eq i64 %mul2, %6, !dbg !38
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !39

if.then4:                                         ; preds = %while.body
  store i32 1, i32* %retval, align 4, !dbg !40
  br label %return, !dbg !40

if.end5:                                          ; preds = %while.body
  %7 = load i64, i64* %i, align 8, !dbg !42
  %8 = sub i64 0, %7
  %9 = sub i64 0, 1
  %10 = add i64 %8, %9
  %11 = sub i64 0, %10
  %inc = add nsw i64 %7, 1, !dbg !42
  store i64 %11, i64* %i, align 8, !dbg !42
  br label %while.cond, !dbg !26, !llvm.loop !43

while.end:                                        ; preds = %while.cond
  store i32 0, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

return:                                           ; preds = %while.end, %if.then4, %if.then
  %12 = load i32, i32* %retval, align 4, !dbg !46
  ret i32 %12, !dbg !46
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_triangular(i32 %x) #0 !dbg !47 {
entry:
  %retval = alloca i32, align 4
  %x.addr = alloca i32, align 4
  %val = alloca i64, align 8
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !50, metadata !DIExpression()), !dbg !51
  %0 = load i32, i32* %x.addr, align 4, !dbg !52
  %cmp = icmp slt i32 %0, 1, !dbg !54
  br i1 %cmp, label %if.then, label %if.end, !dbg !55

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !56
  br label %return, !dbg !56

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i64* %val, metadata !58, metadata !DIExpression()), !dbg !59
  %1 = load i32, i32* %x.addr, align 4, !dbg !60
  %conv = sext i32 %1 to i64, !dbg !60
  %mul = mul nsw i64 8, %conv, !dbg !61
  %2 = add i64 %mul, -1248701128870804185
  %3 = add i64 %2, 1
  %4 = sub i64 %3, -1248701128870804185
  %add = add nsw i64 %mul, 1, !dbg !62
  store i64 %4, i64* %val, align 8, !dbg !59
  %5 = load i64, i64* %val, align 8, !dbg !63
  %call = call i32 @is_perfect_square(i64 %5), !dbg !64
  store i32 %call, i32* %retval, align 4, !dbg !65
  br label %return, !dbg !65

return:                                           ; preds = %if.end, %if.then
  %6 = load i32, i32* %retval, align 4, !dbg !66
  ret i32 %6, !dbg !66
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !67 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %triangular_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !73, metadata !DIExpression()), !dbg !74
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !75, metadata !DIExpression()), !dbg !76
  %0 = load i32, i32* %argc.addr, align 4, !dbg !77
  %cmp = icmp sle i32 %0, 1, !dbg !79
  br i1 %cmp, label %if.then, label %if.end, !dbg !80

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !81
  br label %return, !dbg !81

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %triangular_count, metadata !83, metadata !DIExpression()), !dbg !84
  store i32 0, i32* %triangular_count, align 4, !dbg !84
  call void @llvm.dbg.declare(metadata i32* %i, metadata !85, metadata !DIExpression()), !dbg !87
  store i32 1, i32* %i, align 4, !dbg !87
  br label %for.cond, !dbg !88

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !89
  %2 = load i32, i32* %argc.addr, align 4, !dbg !91
  %cmp1 = icmp slt i32 %1, %2, !dbg !92
  br i1 %cmp1, label %for.body, label %for.end, !dbg !93

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !94, metadata !DIExpression()), !dbg !96
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !97
  %4 = load i32, i32* %i, align 4, !dbg !98
  %idxprom = sext i32 %4 to i64, !dbg !97
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !97
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !97
  %call = call i32 @atoi(i8* %5), !dbg !99
  store i32 %call, i32* %value, align 4, !dbg !96
  %6 = load i32, i32* %value, align 4, !dbg !100
  %call2 = call i32 @is_triangular(i32 %6), !dbg !102
  %tobool = icmp ne i32 %call2, 0, !dbg !102
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !103

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %triangular_count, align 4, !dbg !104
  %8 = sub i32 0, %7
  %9 = sub i32 0, 1
  %10 = add i32 %8, %9
  %11 = sub i32 0, %10
  %inc = add nsw i32 %7, 1, !dbg !104
  store i32 %11, i32* %triangular_count, align 4, !dbg !104
  br label %if.end4, !dbg !106

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !107

for.inc:                                          ; preds = %if.end4
  %12 = load i32, i32* %i, align 4, !dbg !108
  %13 = sub i32 0, %12
  %14 = sub i32 0, 1
  %15 = add i32 %13, %14
  %16 = sub i32 0, %15
  %inc5 = add nsw i32 %12, 1, !dbg !108
  store i32 %16, i32* %i, align 4, !dbg !108
  br label %for.cond, !dbg !109, !llvm.loop !110

for.end:                                          ; preds = %for.cond
  %17 = load i32, i32* %triangular_count, align 4, !dbg !112
  store i32 %17, i32* @result, align 4, !dbg !113
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !114
  store i32 0, i32* %retval, align 4, !dbg !115
  br label %return, !dbg !115

return:                                           ; preds = %for.end, %if.then
  %18 = load i32, i32* %retval, align 4, !dbg !116
  ret i32 %18, !dbg !116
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect_square", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !15}
!15 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 25, type: !15)
!17 = !DILocation(line: 25, column: 33, scope: !12)
!18 = !DILocation(line: 26, column: 9, scope: !19)
!19 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!20 = !DILocation(line: 26, column: 11, scope: !19)
!21 = !DILocation(line: 26, column: 9, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !19, file: !6, line: 26, column: 16)
!24 = !DILocalVariable(name: "i", scope: !12, file: !6, line: 29, type: !15)
!25 = !DILocation(line: 29, column: 15, scope: !12)
!26 = !DILocation(line: 30, column: 5, scope: !12)
!27 = !DILocation(line: 30, column: 12, scope: !12)
!28 = !DILocation(line: 30, column: 16, scope: !12)
!29 = !DILocation(line: 30, column: 14, scope: !12)
!30 = !DILocation(line: 30, column: 21, scope: !12)
!31 = !DILocation(line: 30, column: 18, scope: !12)
!32 = !DILocation(line: 31, column: 13, scope: !33)
!33 = distinct !DILexicalBlock(scope: !34, file: !6, line: 31, column: 13)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 24)
!35 = !DILocation(line: 31, column: 17, scope: !33)
!36 = !DILocation(line: 31, column: 15, scope: !33)
!37 = !DILocation(line: 31, column: 22, scope: !33)
!38 = !DILocation(line: 31, column: 19, scope: !33)
!39 = !DILocation(line: 31, column: 13, scope: !34)
!40 = !DILocation(line: 32, column: 13, scope: !41)
!41 = distinct !DILexicalBlock(scope: !33, file: !6, line: 31, column: 25)
!42 = !DILocation(line: 34, column: 10, scope: !34)
!43 = distinct !{!43, !26, !44}
!44 = !DILocation(line: 35, column: 5, scope: !12)
!45 = !DILocation(line: 36, column: 5, scope: !12)
!46 = !DILocation(line: 37, column: 1, scope: !12)
!47 = distinct !DISubprogram(name: "is_triangular", scope: !6, file: !6, line: 41, type: !48, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!48 = !DISubroutineType(types: !49)
!49 = !{!7, !7}
!50 = !DILocalVariable(name: "x", arg: 1, scope: !47, file: !6, line: 41, type: !7)
!51 = !DILocation(line: 41, column: 23, scope: !47)
!52 = !DILocation(line: 42, column: 9, scope: !53)
!53 = distinct !DILexicalBlock(scope: !47, file: !6, line: 42, column: 9)
!54 = !DILocation(line: 42, column: 11, scope: !53)
!55 = !DILocation(line: 42, column: 9, scope: !47)
!56 = !DILocation(line: 43, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !53, file: !6, line: 42, column: 16)
!58 = !DILocalVariable(name: "val", scope: !47, file: !6, line: 45, type: !15)
!59 = !DILocation(line: 45, column: 15, scope: !47)
!60 = !DILocation(line: 45, column: 27, scope: !47)
!61 = !DILocation(line: 45, column: 25, scope: !47)
!62 = !DILocation(line: 45, column: 29, scope: !47)
!63 = !DILocation(line: 46, column: 30, scope: !47)
!64 = !DILocation(line: 46, column: 12, scope: !47)
!65 = !DILocation(line: 46, column: 5, scope: !47)
!66 = !DILocation(line: 47, column: 1, scope: !47)
!67 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 49, type: !68, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!68 = !DISubroutineType(types: !69)
!69 = !{!7, !7, !70}
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!72 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!73 = !DILocalVariable(name: "argc", arg: 1, scope: !67, file: !6, line: 49, type: !7)
!74 = !DILocation(line: 49, column: 14, scope: !67)
!75 = !DILocalVariable(name: "argv", arg: 2, scope: !67, file: !6, line: 49, type: !70)
!76 = !DILocation(line: 49, column: 26, scope: !67)
!77 = !DILocation(line: 50, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !67, file: !6, line: 50, column: 9)
!79 = !DILocation(line: 50, column: 14, scope: !78)
!80 = !DILocation(line: 50, column: 9, scope: !67)
!81 = !DILocation(line: 51, column: 9, scope: !82)
!82 = distinct !DILexicalBlock(scope: !78, file: !6, line: 50, column: 20)
!83 = !DILocalVariable(name: "triangular_count", scope: !67, file: !6, line: 54, type: !7)
!84 = !DILocation(line: 54, column: 9, scope: !67)
!85 = !DILocalVariable(name: "i", scope: !86, file: !6, line: 56, type: !7)
!86 = distinct !DILexicalBlock(scope: !67, file: !6, line: 56, column: 5)
!87 = !DILocation(line: 56, column: 14, scope: !86)
!88 = !DILocation(line: 56, column: 10, scope: !86)
!89 = !DILocation(line: 56, column: 21, scope: !90)
!90 = distinct !DILexicalBlock(scope: !86, file: !6, line: 56, column: 5)
!91 = !DILocation(line: 56, column: 25, scope: !90)
!92 = !DILocation(line: 56, column: 23, scope: !90)
!93 = !DILocation(line: 56, column: 5, scope: !86)
!94 = !DILocalVariable(name: "value", scope: !95, file: !6, line: 57, type: !7)
!95 = distinct !DILexicalBlock(scope: !90, file: !6, line: 56, column: 36)
!96 = !DILocation(line: 57, column: 13, scope: !95)
!97 = !DILocation(line: 57, column: 26, scope: !95)
!98 = !DILocation(line: 57, column: 31, scope: !95)
!99 = !DILocation(line: 57, column: 21, scope: !95)
!100 = !DILocation(line: 58, column: 27, scope: !101)
!101 = distinct !DILexicalBlock(scope: !95, file: !6, line: 58, column: 13)
!102 = !DILocation(line: 58, column: 13, scope: !101)
!103 = !DILocation(line: 58, column: 13, scope: !95)
!104 = !DILocation(line: 59, column: 29, scope: !105)
!105 = distinct !DILexicalBlock(scope: !101, file: !6, line: 58, column: 35)
!106 = !DILocation(line: 60, column: 9, scope: !105)
!107 = !DILocation(line: 61, column: 5, scope: !95)
!108 = !DILocation(line: 56, column: 31, scope: !90)
!109 = !DILocation(line: 56, column: 5, scope: !90)
!110 = distinct !{!110, !93, !111}
!111 = !DILocation(line: 61, column: 5, scope: !86)
!112 = !DILocation(line: 63, column: 14, scope: !67)
!113 = !DILocation(line: 63, column: 12, scope: !67)
!114 = !DILocation(line: 65, column: 5, scope: !67)
!115 = !DILocation(line: 67, column: 5, scope: !67)
!116 = !DILocation(line: 68, column: 1, scope: !67)

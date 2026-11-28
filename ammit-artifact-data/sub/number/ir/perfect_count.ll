; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !23, metadata !DIExpression()), !dbg !24
  store i32 1, i32* %sum, align 4, !dbg !24
  call void @llvm.dbg.declare(metadata i32* %i, metadata !25, metadata !DIExpression()), !dbg !27
  store i32 2, i32* %i, align 4, !dbg !27
  br label %for.cond, !dbg !28

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !29
  %2 = load i32, i32* %i, align 4, !dbg !31
  %mul = mul nsw i32 %1, %2, !dbg !32
  %3 = load i32, i32* %n.addr, align 4, !dbg !33
  %cmp1 = icmp sle i32 %mul, %3, !dbg !34
  br i1 %cmp1, label %for.body, label %for.end, !dbg !35

for.body:                                         ; preds = %for.cond
  %4 = load i32, i32* %n.addr, align 4, !dbg !36
  %5 = load i32, i32* %i, align 4, !dbg !39
  %rem = srem i32 %4, %5, !dbg !40
  %cmp2 = icmp eq i32 %rem, 0, !dbg !41
  br i1 %cmp2, label %if.then3, label %if.end9, !dbg !42

if.then3:                                         ; preds = %for.body
  %6 = load i32, i32* %i, align 4, !dbg !43
  %7 = load i32, i32* %sum, align 4, !dbg !45
  %8 = sub i32 0, %6
  %9 = sub i32 %7, %8
  %add = add nsw i32 %7, %6, !dbg !45
  store i32 %9, i32* %sum, align 4, !dbg !45
  %10 = load i32, i32* %i, align 4, !dbg !46
  %11 = load i32, i32* %n.addr, align 4, !dbg !48
  %12 = load i32, i32* %i, align 4, !dbg !49
  %div = sdiv i32 %11, %12, !dbg !50
  %cmp4 = icmp ne i32 %10, %div, !dbg !51
  br i1 %cmp4, label %if.then5, label %if.end8, !dbg !52

if.then5:                                         ; preds = %if.then3
  %13 = load i32, i32* %n.addr, align 4, !dbg !53
  %14 = load i32, i32* %i, align 4, !dbg !55
  %div6 = sdiv i32 %13, %14, !dbg !56
  %15 = load i32, i32* %sum, align 4, !dbg !57
  %16 = sub i32 %15, -660320231
  %17 = add i32 %16, %div6
  %18 = add i32 %17, -660320231
  %add7 = add nsw i32 %15, %div6, !dbg !57
  store i32 %18, i32* %sum, align 4, !dbg !57
  br label %if.end8, !dbg !58

if.end8:                                          ; preds = %if.then5, %if.then3
  br label %if.end9, !dbg !59

if.end9:                                          ; preds = %if.end8, %for.body
  br label %for.inc, !dbg !60

for.inc:                                          ; preds = %if.end9
  %19 = load i32, i32* %i, align 4, !dbg !61
  %20 = sub i32 %19, -1968397657
  %21 = add i32 %20, 1
  %22 = add i32 %21, -1968397657
  %inc = add nsw i32 %19, 1, !dbg !61
  store i32 %22, i32* %i, align 4, !dbg !61
  br label %for.cond, !dbg !62, !llvm.loop !63

for.end:                                          ; preds = %for.cond
  %23 = load i32, i32* %sum, align 4, !dbg !65
  %24 = load i32, i32* %n.addr, align 4, !dbg !66
  %cmp10 = icmp eq i32 %23, %24, !dbg !67
  %conv = zext i1 %cmp10 to i32, !dbg !67
  store i32 %conv, i32* %retval, align 4, !dbg !68
  br label %return, !dbg !68

return:                                           ; preds = %for.end, %if.then
  %25 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %25, !dbg !69
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !70 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %perfect_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !76, metadata !DIExpression()), !dbg !77
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !78, metadata !DIExpression()), !dbg !79
  %0 = load i32, i32* %argc.addr, align 4, !dbg !80
  %cmp = icmp sle i32 %0, 1, !dbg !82
  br i1 %cmp, label %if.then, label %if.end, !dbg !83

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !84
  br label %return, !dbg !84

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %perfect_count, metadata !86, metadata !DIExpression()), !dbg !87
  store i32 0, i32* %perfect_count, align 4, !dbg !87
  call void @llvm.dbg.declare(metadata i32* %i, metadata !88, metadata !DIExpression()), !dbg !90
  store i32 1, i32* %i, align 4, !dbg !90
  br label %for.cond, !dbg !91

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !92
  %2 = load i32, i32* %argc.addr, align 4, !dbg !94
  %cmp1 = icmp slt i32 %1, %2, !dbg !95
  br i1 %cmp1, label %for.body, label %for.end, !dbg !96

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !97, metadata !DIExpression()), !dbg !99
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !100
  %4 = load i32, i32* %i, align 4, !dbg !101
  %idxprom = sext i32 %4 to i64, !dbg !100
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !100
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !100
  %call = call i32 @atoi(i8* %5), !dbg !102
  store i32 %call, i32* %value, align 4, !dbg !99
  %6 = load i32, i32* %value, align 4, !dbg !103
  %call2 = call i32 @is_perfect(i32 %6), !dbg !105
  %tobool = icmp ne i32 %call2, 0, !dbg !105
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !106

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %perfect_count, align 4, !dbg !107
  %8 = sub i32 %7, -17405946
  %9 = add i32 %8, 1
  %10 = add i32 %9, -17405946
  %inc = add nsw i32 %7, 1, !dbg !107
  store i32 %10, i32* %perfect_count, align 4, !dbg !107
  br label %if.end4, !dbg !109

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !110

for.inc:                                          ; preds = %if.end4
  %11 = load i32, i32* %i, align 4, !dbg !111
  %12 = sub i32 0, %11
  %13 = sub i32 0, 1
  %14 = add i32 %12, %13
  %15 = sub i32 0, %14
  %inc5 = add nsw i32 %11, 1, !dbg !111
  store i32 %15, i32* %i, align 4, !dbg !111
  br label %for.cond, !dbg !112, !llvm.loop !113

for.end:                                          ; preds = %for.cond
  %16 = load i32, i32* %perfect_count, align 4, !dbg !115
  store i32 %16, i32* @result, align 4, !dbg !116
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !117
  store i32 0, i32* %retval, align 4, !dbg !118
  br label %return, !dbg !118

return:                                           ; preds = %for.end, %if.then
  %17 = load i32, i32* %retval, align 4, !dbg !119
  ret i32 %17, !dbg !119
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 20, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 27, column: 9, scope: !12)
!21 = !DILocation(line: 28, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 17)
!23 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 30, type: !7)
!24 = !DILocation(line: 30, column: 9, scope: !12)
!25 = !DILocalVariable(name: "i", scope: !26, file: !6, line: 31, type: !7)
!26 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 5)
!27 = !DILocation(line: 31, column: 14, scope: !26)
!28 = !DILocation(line: 31, column: 10, scope: !26)
!29 = !DILocation(line: 31, column: 21, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !6, line: 31, column: 5)
!31 = !DILocation(line: 31, column: 25, scope: !30)
!32 = !DILocation(line: 31, column: 23, scope: !30)
!33 = !DILocation(line: 31, column: 30, scope: !30)
!34 = !DILocation(line: 31, column: 27, scope: !30)
!35 = !DILocation(line: 31, column: 5, scope: !26)
!36 = !DILocation(line: 32, column: 13, scope: !37)
!37 = distinct !DILexicalBlock(scope: !38, file: !6, line: 32, column: 13)
!38 = distinct !DILexicalBlock(scope: !30, file: !6, line: 31, column: 38)
!39 = !DILocation(line: 32, column: 17, scope: !37)
!40 = !DILocation(line: 32, column: 15, scope: !37)
!41 = !DILocation(line: 32, column: 19, scope: !37)
!42 = !DILocation(line: 32, column: 13, scope: !38)
!43 = !DILocation(line: 33, column: 20, scope: !44)
!44 = distinct !DILexicalBlock(scope: !37, file: !6, line: 32, column: 25)
!45 = !DILocation(line: 33, column: 17, scope: !44)
!46 = !DILocation(line: 34, column: 17, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !6, line: 34, column: 17)
!48 = !DILocation(line: 34, column: 22, scope: !47)
!49 = !DILocation(line: 34, column: 26, scope: !47)
!50 = !DILocation(line: 34, column: 24, scope: !47)
!51 = !DILocation(line: 34, column: 19, scope: !47)
!52 = !DILocation(line: 34, column: 17, scope: !44)
!53 = !DILocation(line: 35, column: 24, scope: !54)
!54 = distinct !DILexicalBlock(scope: !47, file: !6, line: 34, column: 29)
!55 = !DILocation(line: 35, column: 28, scope: !54)
!56 = !DILocation(line: 35, column: 26, scope: !54)
!57 = !DILocation(line: 35, column: 21, scope: !54)
!58 = !DILocation(line: 36, column: 13, scope: !54)
!59 = !DILocation(line: 37, column: 9, scope: !44)
!60 = !DILocation(line: 38, column: 5, scope: !38)
!61 = !DILocation(line: 31, column: 34, scope: !30)
!62 = !DILocation(line: 31, column: 5, scope: !30)
!63 = distinct !{!63, !35, !64}
!64 = !DILocation(line: 38, column: 5, scope: !26)
!65 = !DILocation(line: 39, column: 12, scope: !12)
!66 = !DILocation(line: 39, column: 19, scope: !12)
!67 = !DILocation(line: 39, column: 16, scope: !12)
!68 = !DILocation(line: 39, column: 5, scope: !12)
!69 = !DILocation(line: 40, column: 1, scope: !12)
!70 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !71, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!71 = !DISubroutineType(types: !72)
!72 = !{!7, !7, !73}
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!75 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!76 = !DILocalVariable(name: "argc", arg: 1, scope: !70, file: !6, line: 42, type: !7)
!77 = !DILocation(line: 42, column: 14, scope: !70)
!78 = !DILocalVariable(name: "argv", arg: 2, scope: !70, file: !6, line: 42, type: !73)
!79 = !DILocation(line: 42, column: 26, scope: !70)
!80 = !DILocation(line: 43, column: 9, scope: !81)
!81 = distinct !DILexicalBlock(scope: !70, file: !6, line: 43, column: 9)
!82 = !DILocation(line: 43, column: 14, scope: !81)
!83 = !DILocation(line: 43, column: 9, scope: !70)
!84 = !DILocation(line: 44, column: 9, scope: !85)
!85 = distinct !DILexicalBlock(scope: !81, file: !6, line: 43, column: 20)
!86 = !DILocalVariable(name: "perfect_count", scope: !70, file: !6, line: 47, type: !7)
!87 = !DILocation(line: 47, column: 9, scope: !70)
!88 = !DILocalVariable(name: "i", scope: !89, file: !6, line: 49, type: !7)
!89 = distinct !DILexicalBlock(scope: !70, file: !6, line: 49, column: 5)
!90 = !DILocation(line: 49, column: 14, scope: !89)
!91 = !DILocation(line: 49, column: 10, scope: !89)
!92 = !DILocation(line: 49, column: 21, scope: !93)
!93 = distinct !DILexicalBlock(scope: !89, file: !6, line: 49, column: 5)
!94 = !DILocation(line: 49, column: 25, scope: !93)
!95 = !DILocation(line: 49, column: 23, scope: !93)
!96 = !DILocation(line: 49, column: 5, scope: !89)
!97 = !DILocalVariable(name: "value", scope: !98, file: !6, line: 50, type: !7)
!98 = distinct !DILexicalBlock(scope: !93, file: !6, line: 49, column: 36)
!99 = !DILocation(line: 50, column: 13, scope: !98)
!100 = !DILocation(line: 50, column: 26, scope: !98)
!101 = !DILocation(line: 50, column: 31, scope: !98)
!102 = !DILocation(line: 50, column: 21, scope: !98)
!103 = !DILocation(line: 51, column: 24, scope: !104)
!104 = distinct !DILexicalBlock(scope: !98, file: !6, line: 51, column: 13)
!105 = !DILocation(line: 51, column: 13, scope: !104)
!106 = !DILocation(line: 51, column: 13, scope: !98)
!107 = !DILocation(line: 52, column: 26, scope: !108)
!108 = distinct !DILexicalBlock(scope: !104, file: !6, line: 51, column: 32)
!109 = !DILocation(line: 53, column: 9, scope: !108)
!110 = !DILocation(line: 54, column: 5, scope: !98)
!111 = !DILocation(line: 49, column: 31, scope: !93)
!112 = !DILocation(line: 49, column: 5, scope: !93)
!113 = distinct !{!113, !96, !114}
!114 = !DILocation(line: 54, column: 5, scope: !89)
!115 = !DILocation(line: 56, column: 14, scope: !70)
!116 = !DILocation(line: 56, column: 12, scope: !70)
!117 = !DILocation(line: 58, column: 5, scope: !70)
!118 = !DILocation(line: 60, column: 5, scope: !70)
!119 = !DILocation(line: 61, column: 1, scope: !70)
